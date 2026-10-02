<?php
if (isset($modx) && is_object($modx)) {
    if (method_exists($modx, 'lexicon')) {
        $modx->lexicon->load('babel:site');
    }
    if (defined('MODX_CORE_PATH') && !$modx->loadClass('pdofetch', MODX_CORE_PATH . 'components/pdotools/model/pdotools/', false, true)) {
        // Don't fail hard if running outside MODX context
    }
}

$config = '';
if (isset($modx) && is_object($modx) && method_exists($modx, 'getOption')) {
    $config = str_replace("//", "/", $modx->getOption("base_path") . $modx->getOption("conf_can_file"));
}
if (empty($config) || !file_exists($config)) {
    $config = __DIR__ . '/cache/3upload.json';
}
$data = json_decode(file_get_contents($config), 1);

$marks = array();

foreach ($data['rows'] as $row) {
    $marka = isset($row['marka']) ? $row['marka'] : '';
    $model = isset($row['model']) ? $row['model'] : '';
    $year = isset($row['Year']) ? $row['Year'] : '';

    if (empty($marka) || empty($model) || empty($year)) {
        continue;
    }

    if (!isset($marks[$marka])) {
        $marks[$marka] = array();
    }

    if (!isset($marks[$marka][$model])) {
        $marks[$marka][$model] = array();
    }

    if (!isset($marks[$marka][$model][$year])) {
        $marks[$marka][$model][$year] = array();
    }

    $marks[$marka][$model][$year][] = array(
        'name'   => $row['Parametr'],
        'status' => isset($row['Status']) ? intval($row['Status']) : 0,
    );
}

$search = isset($_GET['search']) ? trim($_GET['search']) : '';
$format = isset($_GET['format']) ? strtolower(trim($_GET['format'])) : '';

// Preserve old can_action params if present (for backward compatibility)
$canAction = isset($_GET['can_action']) ? strtolower(trim($_GET['can_action'])) : '';
$markParam = isset($_GET['mark']) ? trim($_GET['mark']) : '';
$modelParam = isset($_GET['model']) ? trim($_GET['model']) : '';

$output = array();

ksort($marks);

foreach ($marks as $marka => $models) {
    ksort($models);

    foreach ($models as $modelName => $years) {
        ksort($years);
        foreach ($years as $yearName => $parameters) {
            usort($parameters, function ($a, $b) {
                return strcmp($a['name'], $b['name']);
            });
        }
    }
}

// Normalize search
$searchLower = '';
if ($search !== '') {
    $searchLower = mb_strtolower($search, 'UTF-8');
    $searchLower = str_replace('ё', 'е', $searchLower);
}

// Improved search: match if search is empty, or if mark/model/year contains search, or if combined "mark model" contains search
$foundItems = array();

// Helper to normalize strings
$normalize = function ($s) {
    if ($s === null) return '';
    $s = mb_strtolower($s, 'UTF-8');
    return str_replace('ё', 'е', $s);
};

$searchTokens = array();
if ($search !== '') {
    // Split by whitespace
    $tokens = preg_split('/\s+/u', $search);
    foreach ($tokens as $t) {
        $t = trim($t);
        if ($t === '') continue;
        $searchTokens[] = $normalize($t);
    }
}

foreach ($marks as $marka => $models) {
    foreach ($models as $modelName => $years) {
        $markLowerN = $normalize($marka);
        $modelLowerN = $normalize($modelName);
        $combined = $markLowerN . ' ' . $modelLowerN;
        $combinedReverse = $modelLowerN . ' ' . $markLowerN;

        $matches = ($search === '');
        if (!$matches) {
            if (empty($searchTokens)) {
                // Fallback to substring/mb_stripos
                if (mb_stripos($marka, $search, 0, 'UTF-8') !== false || mb_stripos($modelName, $search, 0, 'UTF-8') !== false) {
                    $matches = true;
                }
                if (strpos($markLowerN, $searchLower) !== false || strpos($modelLowerN, $searchLower) !== false) {
                    $matches = true;
                }
                if (strpos($combined, $searchLower) !== false || strpos($combinedReverse, $searchLower) !== false) {
                    $matches = true;
                }
            } else {
                // All tokens must match somewhere in mark or model (supports "mark model")
                $allMatch = true;
                foreach ($searchTokens as $tok) {
                    $tokMatch = false;
                    if (strpos($markLowerN, $tok) !== false || strpos($modelLowerN, $tok) !== false) {
                        $tokMatch = true;
                    }
                    if (strpos($combined, $tok) !== false || strpos($combinedReverse, $tok) !== false) {
                        $tokMatch = true;
                    }
                    if (!$tokMatch) {
                        $allMatch = false;
                        break;
                    }
                }
                if ($allMatch) {
                    $matches = true;
                }
            }
        }

        if ($matches) {
            foreach ($years as $yearName => $parameters) {
                // Sort parameters by name
                $paramsSorted = $parameters;
                usort($paramsSorted, function ($a, $b) {
                    return strcmp($a['name'], $b['name']);
                });
                $foundItems[] = array(
                    'mark' => $marka,
                    'model' => $modelName,
                    'generation' => $yearName,
                    'parameters' => $paramsSorted,
                );
            }
        } else {
            // Check if any year matches
            foreach ($years as $yearName => $parameters) {
                $yearLowerN = $normalize($yearName);
                $yearMatch = false;
                if (empty($searchTokens)) {
                    if (strpos($yearLowerN, $searchLower) !== false) {
                        $yearMatch = true;
                    }
                } else {
                    foreach ($searchTokens as $tok) {
                        if (strpos($yearLowerN, $tok) !== false) {
                            $yearMatch = true;
                            break;
                        }
                    }
                }
                if ($yearMatch) {
                    $paramsSorted = $parameters;
                    usort($paramsSorted, function ($a, $b) {
                        return strcmp($a['name'], $b['name']);
                    });
                    $foundItems[] = array(
                        'mark' => $marka,
                        'model' => $modelName,
                        'generation' => $yearName,
                        'parameters' => $paramsSorted,
                    );
                }
            }
        }
    }
}

// New bot-friendly output: search/filtering for can-scanner.html
$isBotSearch = ($search !== '' || $format === 'json' || $format === 'html');

// For old can-form.html calls we preserve legacy behavior below if not bot search
if ($isBotSearch) {
    if ($format === 'json') {
        $result = array();
        foreach ($foundItems as $item) {
            $params = array();
            foreach ($item['parameters'] as $p) {
                $params[] = array(
                    'name' => $p['name'],
                    'status' => intval($p['status']),
                );
            }
            $result[] = array(
                'mark' => $item['mark'],
                'model' => $item['model'],
                'generation' => $item['generation'],
                'parameters' => $params,
            );
        }
        header('Content-Type: application/json; charset=utf-8');
        echo json_encode($result, JSON_UNESCAPED_UNICODE);
        exit;
    }

    // Default HTML output (Variant A) for bot search
    $html = '';
    foreach ($foundItems as $item) {
        $html .= '<li class="can_tree__leaf">' . htmlspecialchars($item['generation'], ENT_QUOTES, 'UTF-8');
        $html .= ' <details><summary>Параметры</summary>';
        $html .= '<ul>';
        foreach ($item['parameters'] as $p) {
            $statusText = intval($p['status']) === 1 ? 'проверен' : 'не проверен';
            $html .= '<li>' . htmlspecialchars($p['name'], ENT_QUOTES, 'UTF-8') . ' (' . $statusText . ')</li>';
        }
        $html .= '</ul>';
        $html .= '</details>';
        $html .= '</li>';
    }
    if ($html === '') {
        $html = '<li>Не найдено</li>';
    }
    echo $html;
    exit;
}

// Legacy can_action support (as before September 2026)
if ($canAction !== '') {
    header('Content-Type: text/plain; charset=utf-8');
    if ($canAction === 'get_models' && $markParam !== '') {
        // Return list of models for mark
        $markParamNorm = $normalize($markParam);
        $modelsList = array();
        foreach ($marks as $marka => $models) {
            if ($normalize($marka) === $markParamNorm || mb_stripos($marka, $markParam, 0, 'UTF-8') !== false) {
                foreach ($models as $modelName => $years) {
                    $modelsList[] = $modelName;
                }
                break;
            }
        }
        sort($modelsList, SORT_LOCALE_STRING);
        echo implode("\n", $modelsList);
        exit;
    }
    if ($canAction === 'get_years' && $markParam !== '' && $modelParam !== '') {
        // Return generations/years for mark+model
        $markParamNorm = $normalize($markParam);
        $modelParamNorm = $normalize($modelParam);
        $yearsList = array();
        foreach ($marks as $marka => $models) {
            $mMatch = ($normalize($marka) === $markParamNorm || mb_stripos($marka, $markParam, 0, 'UTF-8') !== false);
            if (!$mMatch) continue;
            foreach ($models as $modelName => $years) {
                $mdMatch = ($normalize($modelName) === $modelParamNorm || mb_stripos($modelName, $modelParam, 0, 'UTF-8') !== false);
                if (!$mdMatch) continue;
                foreach ($years as $yearName => $parameters) {
                    $yearsList[] = $yearName;
                }
                break 2;
            }
        }
        sort($yearsList, SORT_LOCALE_STRING);
        echo implode("\n", $yearsList);
        exit;
    }
    // Unknown can_action - fallback
    echo '';
    exit;
}

// Fallback to old behavior for MODX context if no search/action specified
if (isset($modx) && is_object($modx) && method_exists($modx, 'getOption')) {
    $output = array();
    $searchLowN = $searchLower;
    foreach ($marks as $marka => $models) {
        $markMatch = $search === '' || stripos($marka, $search) !== false || strpos($normalize($marka), $searchLowN) !== false;
        $markItem = array('name' => $marka, 'models' => array());
        foreach ($models as $modelName => $years) {
            $modelMatch = $search === '' || stripos($modelName, $search) !== false;
            $combined = $normalize($marka) . ' ' . $normalize($modelName);
            if (strpos($combined, $searchLowN) !== false) {
                $modelMatch = true;
                $markMatch = true;
            }
            $modelItem = array('name' => $modelName, 'years' => array());
            foreach ($years as $yearName => $parameters) {
                $yearMatch = $search === '' || stripos($yearName, $search) !== false;
                usort($parameters, function ($a, $b) { return strcmp($a['name'], $b['name']); });
                if ($search === '' || $markMatch || $modelMatch || $yearMatch) {
                    $modelItem['years'][] = array('name' => $yearName, 'parameters' => $parameters);
                }
            }
            if ($search === '' || $markMatch || $modelMatch || !empty($modelItem['years'])) {
                $markItem['models'][] = $modelItem;
            }
        }
        if ($search === '' || $markMatch || !empty($markItem['models'])) {
            $markItem['modelsJSON'] = str_replace("{", "{ ", htmlspecialchars(json_encode($markItem['models'], JSON_UNESCAPED_UNICODE), ENT_QUOTES, 'UTF-8'));
            $output['marks'][] = $markItem;
        }
    }
    if (isset($pdoFetch)) {
        $can_tpl = "@FILE chunks/tpl/can.tpl";
        return $pdoFetch->getChunk($can_tpl, array("data" => $output, "default_name" => $modx->lexicon('site_forms_mark')));
    }
}
