<?php
/**
 * CAN форма — обработка исходного файла 3upload.json и вывод разметки .can_form.
 *
 * Дерево: марка → модель → год/кузов → список параметров CAN-шины.
 *
 * Запуск:
 *   • как сниппет MODX — [[!can]] в шаблоне страницы (скрипт возвращает строку);
 *   • как отдельный скрипт — /can.php?search=audi
 *
 * Параметры (задаются до подключения файла):
 *   $can_source   — путь или URL исходного JSON;
 *   $can_cache    — файл локального кэша (по умолчанию cache/3upload.json рядом со скриптом);
 *   $can_icon     — картинка в строке поиска;
 *   $can_search   — строка поиска (по умолчанию из $_GET['search']);
 *   $can_placeholder — placeholder поля поиска.
 *
 * Вне MODX скрипт кладёт распакованный ответ в кэш, повторные запросы
 * не требуют ни сети, ни повторного разбора 17 МБ JSON.
 */

// Разбор 17 МБ JSON в PHP-массив требует заметной памяти.
if (function_exists('ini_set')) {
	@ini_set('memory_limit', '512M');
}

$can_source     = isset($can_source) && $can_source ? $can_source : 'https://galileosky.ru/assets/files/configs/can/3upload.json';
$can_cache      = isset($can_cache) && $can_cache ? $can_cache : __DIR__ . '/cache/3upload.json';
$can_icon       = isset($can_icon) ? $can_icon : '/assets/templates/galileotlt/img/can_search.svg';
$can_placeholder = isset($can_placeholder) ? $can_placeholder : 'Поиск по марке, модели или году';
$can_search     = isset($can_search) ? $can_search : (isset($_GET['search']) ? trim($_GET['search']) : '');

// carType из 3upload.json → подпись фильтра в разметке.
// В источнике всего два типа: 1 — легковые, 2 — грузовая и спецтехника,
// поэтому «Грузовые» и «Спецтехника» показывают один и тот же набор.
$can_filters = array(
	'all'       => array('title' => 'Все',         'types' => null),
	'passenger' => array('title' => 'Легковые',    'types' => array('passenger')),
	'truck'     => array('title' => 'Грузовые',    'types' => array('truck')),
	'special'   => array('title' => 'Спецтехника', 'types' => array('truck')),
);

// carType → имя типа для data-type в разметке
$can_types = array(1 => 'passenger', 2 => 'truck');

if (!function_exists('can_local_file')) {
	/**
	 * Отдаёт путь к локальной копии исходного файла, при отсутствии — скачивает её в кэш.
	 */
	function can_local_file($source, $cache) {
		global $modx;

		if (isset($modx) && is_object($modx)) {
			$path = str_replace('//', '/', $modx->getOption('base_path') . $modx->getOption('conf_can_file'));
			if (is_file($path)) {
				return $path;
			}
		}

		if (is_file($cache)) {
			return $cache;
		}

		if (strpos($source, '://') === false) {
			return is_file($source) ? $source : '';
		}

		$dir = dirname($cache);
		if (!is_dir($dir) && !@mkdir($dir, 0775, true) && !is_dir($dir)) {
			return '';
		}

		$tmp  = $cache . '.' . uniqid('', true) . '.tmp';
		$body = @file_get_contents($source);

		if ($body === false || $body === '') {
			@unlink($tmp);
			return '';
		}

		file_put_contents($tmp, $body);
		rename($tmp, $cache);

		return $cache;
	}
}

if (!function_exists('can_rows')) {
	/**
	 * Читает строки исходного файла.
	 */
	function can_rows($file) {
		if ($file === '' || !is_file($file)) {
			return array();
		}

		$data = json_decode(file_get_contents($file), true);

		return isset($data['rows']) && is_array($data['rows']) ? $data['rows'] : array();
	}
}

if (!function_exists('can_build_tree')) {
	/**
	 * Группирует строки 3upload.json в дерево марка → модель → год.
	 */
	function can_build_tree($rows, $types) {
		$marks = array();

		foreach ($rows as $row) {
			if (!isset($row['marka'], $row['model'], $row['Year'], $row['Parametr'])) {
				continue;
			}

			$marka = trim($row['marka']);
			$model = trim($row['model']);
			$year  = trim($row['Year']);

			if ($marka === '' || $model === '' || $year === '') {
				continue;
			}

			if (!isset($marks[$marka][$model][$year])) {
				$marks[$marka][$model][$year] = array(
					'type'    => isset($types[$row['carType']]) ? $types[$row['carType']] : 'truck',
					'comment' => isset($row['Comment']) ? trim($row['Comment']) : '',
					'items'   => array(),
				);
			}

			$marks[$marka][$model][$year]['items'][] = array(
				'name'   => trim($row['Parametr']),
				'status' => isset($row['Status']) ? (int)$row['Status'] : 0,
			);
		}

		foreach ($marks as $marka => $models) {
			foreach ($models as $model => $years) {
				foreach ($years as $year => $data) {
					usort($data['items'], function ($a, $b) {
						return strcmp($a['name'], $b['name']);
					});
					$years[$year] = $data;
				}
				uksort($years, 'strnatcasecmp');
				$models[$model] = $years;
			}
			uksort($models, 'strnatcasecmp');
			$marks[$marka] = $models;
		}

		uksort($marks, 'strnatcasecmp');

		return $marks;
	}
}

if (!function_exists('can_filter_tree')) {
	/**
	 * Оставляет марки/модели/годы, совпадающие с запросом.
	 * Совпадение по марке или модели оставляет все годы — как в прежней версии формы.
	 */
	function can_filter_tree($marks, $search) {
		$search = trim($search);
		if ($search === '') {
			return $marks;
		}

		$result = array();

		foreach ($marks as $marka => $models) {
			$markMatch = stripos($marka, $search) !== false;
			$markModels = array();

			foreach ($models as $model => $years) {
				$modelMatch = stripos($model, $search) !== false;
				$modelYears = array();

				foreach ($years as $year => $data) {
					if ($markMatch || $modelMatch || stripos($year, $search) !== false) {
						$modelYears[$year] = $data;
					}
				}

				if (!empty($modelYears)) {
					$markModels[$model] = $modelYears;
				}
			}

			if (!empty($markModels)) {
				$result[$marka] = $markModels;
			}
		}

		return $result;
	}
}

if (!function_exists('can_esc')) {
	function can_esc($value) {
		return htmlspecialchars($value, ENT_QUOTES, 'UTF-8');
	}
}

if (!function_exists('can_year_label')) {
	/**
	 * «2018 - 2023 (GB)» → «2018–2023 (GB)».
	 */
	function can_year_label($year) {
		return str_replace(' - ', '–', $year);
	}
}

if (!function_exists('can_version_badge')) {
	/**
	 * «Доступно с прошивки 6.0» → «v6.0».
	 */
	function can_version_badge($comment) {
		if ($comment === '') {
			return '';
		}

		$parts = preg_split('/\s+/u', $comment);
		$version = trim(array_pop($parts));

		if ($version === '') {
			return '';
		}

		return preg_match('/^v/i', $version) ? $version : 'v' . $version;
	}
}

if (!function_exists('can_payload')) {
	/**
	 * Упаковывает дерево в компактный JSON для клиентской части:
	 * словарь названий параметров + словарь комментариев + дерево индексов.
	 *
	 * Список параметров отдаётся плоским: [индекс, статус, индекс, статус, ...].
	 * Вложенные массивы нельзя — MODX повторно разбирает вывод сниппета и
	 * вырезает «[[...]]» как свои теги, из-за чего JSON становится невалидным.
	 */
	function can_payload($marks, $filters) {
		$params   = array();
		$comments = array('');

		$paramIndex   = array();
		$commentIndex = array('' => 0);
		$data = array();

		foreach ($marks as $marka => $models) {
			$data[$marka] = array();

			foreach ($models as $model => $years) {
				$data[$marka][$model] = array();

				foreach ($years as $year => $yearData) {
					$items = array();

					foreach ($yearData['items'] as $item) {
						if (!isset($paramIndex[$item['name']])) {
							$paramIndex[$item['name']] = count($params);
							$params[] = $item['name'];
						}
						$items[] = $paramIndex[$item['name']];
					$items[] = $item['status'];
					}

					if (!isset($commentIndex[$yearData['comment']])) {
						$commentIndex[$yearData['comment']] = count($comments);
						$comments[] = $yearData['comment'];
					}

					$data[$marka][$model][$year] = array(
						'c' => $commentIndex[$yearData['comment']],
						'p' => $items,
					);
				}
			}
		}

		$filtersMap = array();
		foreach ($filters as $key => $filter) {
			$filtersMap[$key] = $filter['types'];
		}

		return array(
			'filters'  => $filtersMap,
			'comments' => $comments,
			'params'   => $params,
			'marks'    => $data,
		);
	}
}

if (!function_exists('can_render_tree')) {
	function can_render_tree($marks) {
		$arrow = '<svg class="can_tree__arrow" viewBox="0 0 24 24" width="14" height="14" fill="none" stroke="currentColor" stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M9 18l6-6-6-6"/></svg>';
		$open  = true;
		$out   = '<ul class="can_tree">';

		foreach ($marks as $marka => $models) {
			$types = array();
			foreach ($models as $years) {
				foreach ($years as $data) {
					$types[$data['type']] = true;
				}
			}
			$typeAttr = count($types) === 1 ? ' data-type="' . can_esc(key($types)) . '"' : '';

			$out .= '<li class="can_tree__item"' . $typeAttr . '>';
			$out .= '<button type="button" class="can_tree__toggle" aria-expanded="' . ($open ? 'true' : 'false') . '">'
				. $arrow
				. '<span class="can_tree__label">' . can_esc($marka) . '</span>'
				. '<span class="can_tree__count">' . count($models) . '</span>'
				. '</button>';
			$out .= '<ul class="can_tree__sub"' . ($open ? '' : ' hidden') . '>';

			foreach ($models as $model => $years) {
				$out .= '<li class="can_tree__item">';
				$out .= '<button type="button" class="can_tree__toggle" aria-expanded="false">'
					. $arrow
					. '<span class="can_tree__label">' . can_esc($model) . '</span>'
					. '</button>';
				$out .= '<ul class="can_tree__sub" hidden>';

				foreach ($years as $year => $data) {
					$badge = can_version_badge($data['comment']);
					$out .= '<li class="can_tree__leaf">'
						. '<a href="#" class="can_tree__link" data-type="' . can_esc($data['type']) . '"'
						. ' data-year="' . can_esc($year) . '"'
						. ' data-vehicle="' . can_esc($marka . ' ' . $model . ' ' . can_year_label($year)) . '">'
						. '<span class="can_tree__text">' . can_esc(can_year_label($year)) . '</span>'
						. ($badge !== '' ? '<span class="can_tree__badge">' . can_esc($badge) . '</span>' : '')
						. '</a></li>';
				}

				$out .= '</ul></li>';
			}

			$out .= '</ul></li>';
			$open = false;
		}

		$out .= '</ul>';

		return $out;
	}
}

// ─── Сборка формы ────────────────────────────────────────────────────────────

$can_file = can_local_file($can_source, $can_cache);
$can_rows_data = $can_file === '' ? array() : can_rows($can_file);

$can_marks = can_filter_tree(can_build_tree($can_rows_data, $can_types), $can_search);
unset($can_rows_data);

$can_json = json_encode(can_payload($can_marks, $can_filters), JSON_UNESCAPED_UNICODE | JSON_UNESCAPED_SLASHES);

if ($can_json === false) {
	$can_json = json_encode(array(
		'filters'  => array(),
		'comments' => array(''),
		'params'   => array(),
		'marks'    => array(),
	), JSON_UNESCAPED_UNICODE | JSON_UNESCAPED_SLASHES);
}

$can_json = str_replace(array('</', '<!--'), array('<\/', '<\!--'), (string)$can_json);

$out  = '<div class="can_form__grid">';

$out .= '<div class="can_form__selector">';

$out .= '<form action="" method="get" class="can_form__search" data-can-search>';
$out .= '<img src="' . can_esc($can_icon) . '" alt="">';
$out .= '<input type="text" name="search" value="' . can_esc($can_search) . '" placeholder="' . can_esc($can_placeholder) . '" autocomplete="off">';
$out .= '</form>';

$out .= '<div class="can_form__buttons" data-can-filters>';
foreach ($can_filters as $key => $filter) {
	$out .= '<button type="button" class="can_form__button' . ($key === 'all' ? ' can_form__button-active' : '') . '" data-type="' . can_esc($key) . '">' . can_esc($filter['title']) . '</button>';
}
$out .= '</div>';

$out .= '<div class="can_form__tree" data-can-tree>';
if ($can_marks) {
	$out .= can_render_tree($can_marks);
} else {
	$out .= '<p class="can_form__empty">Ничего не найдено</p>';
}
$out .= '<script type="application/json" id="can-data">' . $can_json . '</script>';
$out .= '</div>';

$out .= '</div>';

$out .= '<div class="can_form__message" data-can-message>';
$out .= '<div class="message">';
$out .= '<h4>Выберите автомобиль</h4>';
$out .= '<p class="can_form__hint">Параметры, найденные в CAN-шине, появятся здесь</p>';
$out .= '</div>';
$out .= '</div>';

$out .= '</div>';

// MODX прогоняет результат сниппета через свой парсер и считает «[[...]]» своими
// тегами, удаляя их. Плоский JSON уже не содержит вложенных массивов, а эта
// страховка закрывает случай с «[[» внутри названий марок, моделей или параметров.
$out = str_replace('[[', '[ ', $out);

if (isset($modx) && is_object($modx)) {
	return $out;
}

echo $out;
