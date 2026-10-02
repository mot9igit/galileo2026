<?php
$d = json_decode(file_get_contents('cache/3upload.json'), true);
$found = false;
foreach ($d['rows'] as $r) {
  $m = mb_strtolower($r['model'], 'UTF-8');
  if (strpos($m, 'largus') !== false || strpos($m, 'ларгус') !== false || strpos($m, 'аргус') !== false) {
    var_dump($r['marka'], $r['model']);
    $found = true;
    break;
  }
}
if (!$found) echo 'not found';
