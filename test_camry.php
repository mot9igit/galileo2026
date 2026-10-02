<?php
$_GET['search'] = 'Toyota Camry';
$_GET['format'] = 'json';
ob_start();
require 'can_old.php';
$c = ob_get_clean();
$d = json_decode($c, true);
var_dump(count($d));
