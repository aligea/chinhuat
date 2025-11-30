<?php
require 'config.php';
require 'libraries/class/izyredbean.php';

$row = izy::findOne('tb_setting', 'nama=?', array('asd'));

echo floatval($row->nama);

?>