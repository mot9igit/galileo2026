<?php
$_GET['search'] = 'Ларгус';
$_GET['format'] = 'json';
ob_start();
require 'can_old.php';
$c = ob_get_clean();
echo $c;
