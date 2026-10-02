<?php
$d = json_decode(file_get_contents('cache/3upload.json'), true);
foreach ($d['rows'] as $r) {
  if (strpos(mb_strtolower($r['model'], 'UTF-8'), 'аргус') !== false) {
    echo $r['marka'].' '.$r['model'];
    break;
  }
}
