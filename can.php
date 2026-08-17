<?php

$json = file_get_contents('https://galileosky.ru/assets/files/configs/can/3upload.json');
$data = json_decode($json, true);

$marks = array();

foreach ($data['rows'] as $row) {
    $marka = $row['marka'];
    $model = $row['model'];
    $year = $row['Year'];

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
        'status' => $row['Status'],
    );
}

$search = isset($_GET['search']) ? trim($_GET['search']) : '';

$outputMarks = array();

ksort($marks);

foreach ($marks as $marka => $models) {
    $markMatch = $search === '' || stripos($marka, $search) !== false;

    $markModels = array();

    ksort($models);

    foreach ($models as $modelName => $years) {
        $modelMatch = $search === '' || stripos($modelName, $search) !== false;

        $modelYears = array();

        ksort($years);

        foreach ($years as $yearName => $parameters) {
            $yearMatch = $search === '' || stripos($yearName, $search) !== false;

            usort($parameters, function ($a, $b) {
                return strcmp($a['name'], $b['name']);
            });

            if ($search === '' || $markMatch || $modelMatch || $yearMatch) {
                $modelYears[] = array(
                    'name'       => $yearName,
                    'parameters' => $parameters,
                );
            }
        }

        if ($search === '' || $markMatch || $modelMatch || !empty($modelYears)) {
            $markModels[] = array(
                'name'  => $modelName,
                'years' => $modelYears,
            );
        }
    }

    if ($search === '' || $markMatch || !empty($markModels)) {
        $outputMarks[] = array(
            'name'   => $marka,
            'models' => $markModels,
        );
    }
}

header('Content-Type: text/html; charset=UTF-8');

echo '<div class="can_form__marks">';
foreach ($outputMarks as $i => $mark) {
    $markName = htmlspecialchars($mark['name'], ENT_QUOTES, 'UTF-8');
    echo '<a href="#" class="can_form__mark" data-index="' . $i . '">' . $markName . '</a>';
}
echo '</div>';

$dataMap = array();
foreach ($outputMarks as $i => $mark) {
    $dataMap[$i] = $mark['models'];
}
echo '<script type="application/json" id="can-data">' . json_encode($dataMap, JSON_UNESCAPED_UNICODE) . '</script>';

echo '<div class="can_form__models">';
echo '<span class="can_form__models_title"></span>';
echo '<div class="can_form__models_links"></div>';
echo '<div class="can_form__models_statuses"></div>';
echo '</div>';

echo '<div class="can_form__message"></div>';
