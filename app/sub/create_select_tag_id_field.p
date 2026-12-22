<?php
####################################################  create_select_tag_id_field();
function create_select_tag_id_field( $field, $table ) {

global $action;

#echo " create_select_tag_id_field $field, $table <br>\n";
$result=mysql_func("SHOW FIELDS FROM $table ;");
$line = mysqli_fetch_array($result, MYSQLI_NUM); # параметры первого столбца таблицы
$field1=$line[0]; # имя первого столбца таблицы
$line = mysqli_fetch_array($result, MYSQLI_NUM); # параметры второго столбца таблицы
$field2=$line[0]; # имя второго столбца таблицы
$line = mysqli_fetch_array($result, MYSQLI_NUM); # параметры второго столбца таблицы
$field3=$line[0]; # имя третьего столбца таблицы

# проверка соответствия третьего столбца переводу второго иначе использование второго
list($N2, $L2) = preg_split("/_/", $field2);
list($N3, $L3) = preg_split("/_/", $field3);
if($N2!=$N3){ $field3=$field2; }
#echo "  $table : $field2 $N2 ==>> $field3 $N3<br>\n";

$WHERE='';
# поправки для разных таблиц 
if( $table=='cann_lines' ){ $by_field=$field1; }else{ $by_field=$field2; }


# growth cancellation_plant
if( $table=='growth' ){ $WHERE='WHERE cancellation_plant NOT LIKE \'%died%\' AND cancellation_plant NOT LIKE \'%not sprout%\' '; }else{  }


$request="SELECT $field, $field2, $field3 FROM $table $WHERE ORDER BY $by_field ;";    #echo "$request <br>";
$result=mysql_func("$request");  
while ($line = mysqli_fetch_array($result, MYSQLI_NUM)) { 
$x=$line[0];
$list[$x]=$line[1];

$a.=$line[0]."\n";
$b.=$line[1]."\n";
$c.=$line[2]."\n";

}

#echo " create_select_tag_id_field = $table : $field ==>> $field2<br>\n";
#$a="1\n2\n3\n4";
#$b="1\n2\n3\n4";
#$c="1\n2\n3\n4";

return array ($a, $b, $c, $field2, $field3) ;

}
####################################################  mysql_func();
?>