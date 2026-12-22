<?php
####################################################  to_log();
function to_log( $query ) {

global $Now_date;
global $Now_time;
global $Username;
global $file_log;

#echo " $file_log <br>";
// Открываем файл для получения существующего содержимого
$current = file_get_contents($file_log);
// Добавляем нового человека в файл
$current .= "$Now_date $Now_time \n $Username\n $query\n\n";
// Пишем содержимое обратно в файл
file_put_contents($file_log, $current);









}
####################################################  mysql_func();
?>