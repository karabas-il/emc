<?php

function disable_field( $field ) {
	
global $Obj_Field;
global $Objects_List_FieldsClass;
global $fields_list;

$Obj_Field[$field]=''; 
unset($Obj_Field[$field]); 
foreach(  array_keys($Objects_List_FieldsClass, $field) as $key  ){ unset($Objects_List_FieldsClass[$key]); }
foreach(  array_keys($fields_list, $field) as $key  ){ unset($fields_list[$key]); }



return '1';
}
####################################################  create_input();
?>