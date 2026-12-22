<?php
####################################################  mysql_update();
function mysql_update( $INPUT_to_db, $open_tbl, $ID_field, $ID_field_numb ) {

global $timestamp;
global $timestamp_data;
global $User_permission;


if( 
$open_tbl=='location' ||
$open_tbl=='growth'|| 
$open_tbl=='pollen'|| 
$open_tbl=='grown'|| 
$open_tbl=='cann_lines'|| 
$open_tbl=='request' 
){ 
$ENG=$open_tbl.'_eng';
$HEB=$open_tbl.'_heb';
if(  preg_match("/\w+/i", $INPUT_to_db[$ENG] ) && !preg_match("/\w+/i", $INPUT_to_db[$HEB] )  ){ $INPUT_to_db[$HEB]=$INPUT_to_db[$ENG]; }
elseif( !preg_match("/\w+/i", $INPUT_to_db[$ENG] ) &&  preg_match("/\w+/i", $INPUT_to_db[$HEB] )  ){ $INPUT_to_db[$ENG]=$INPUT_to_db[$HEB]; }
else{ $INPUT_to_db[$HEB]=$INPUT_to_db[$ENG]; }
 }
 
if($open_tbl=='attach'){ 
$ENG='file_name_eng';
$HEB='file_name_heb';
if(  preg_match("/\w+/i", $INPUT_to_db[$ENG] ) && !preg_match("/\w+/i", $INPUT_to_db[$HEB] )  ){ $INPUT_to_db[$HEB]=$INPUT_to_db[$ENG]; }
elseif( !preg_match("/\w+/i", $INPUT_to_db[$ENG] ) &&  preg_match("/\w+/i", $INPUT_to_db[$HEB] )  ){ $INPUT_to_db[$ENG]=$INPUT_to_db[$HEB]; }
else{ $INPUT_to_db[$HEB]=$INPUT_to_db[$ENG]; }
 } 
###################################################################################################
if($timestamp!='' && $timestamp_data!='' && $timestamp_data!='0000-00-00 00:00:00' ){ $WHERE_ADD=" AND $timestamp=? "; $has_ts=1; }
else{ $WHERE_ADD=''; }


$vars=''; $params=array();
#echo "mysql_update data : $open_tbl, $ID_field = $ID_field_numb<br>\n";
foreach($INPUT_to_db as $field=>$value){ 
	#echo "Hesh \$INPUT_to_db write: $field ===>>> $value<br>\n"; 
	$vars.="$field=?, ";
	$params[]=$value;
	}
$vars=substr($vars, 0, -2);
$params[]=$ID_field_numb;
if( isset($has_ts) ){ $params[]=$timestamp_data; }        # удаление  разделителя ", " после последнего значения

$query=" UPDATE $open_tbl SET  $vars  
WHERE $ID_field=?  $WHERE_ADD ;";

if($User_permission==1){ echo " $query <br>\n"; }


$rows=Protected_MySQL_php($query, $params);

return $rows;
}
####################################################  mysql_func();
?>