<?php
####################################################  test_exist();
function test_exist( $value ) {

global $tables_on_db;
global $fields_list;

$test=0;
#echo "mysql_update data : $open_tbl, $ID_field = $ID_field_numb<br>\n";
foreach( $tables_on_db as $x=>$tbl_name){ 	if( $tbl_name==$value){ $test=1; }   	}

foreach( $fields_list as $x=>$field_name){ 	if( $field_name==$value){ $test=1; }   	}	

return $test;
}
####################################################  test_exist();
?>