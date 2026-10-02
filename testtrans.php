<?php
$s = mb_strtolower('lada largus', 'UTF-8');
$q = mb_strtolower('Ларгус', 'UTF-8');
var_dump(mb_strpos($s, $q, 0, 'UTF-8'));
var_dump(strpos($s, $q));
