<?php
#################################################### create_item(  );
function create_item( $open_tbl,  $ID_field ) {

	global $Obj_Field;
	global $INPUT;
	global $User_profile_hesh;
	global $Lang;
	global $BUTTON_New;
	global $list_JS_id;
	global $Synonims_id;
	$field_id_synonim=$Synonims_id[$ID_field];
	$type_db=$Obj_Field[$field_id_synonim]->type_db;
	$field_type=$Obj_Field[$field_id_synonim]->fieldtbl_type;
	$fieldtbl_head=$Obj_Field[$field_id_synonim]->fieldtbl_head;
	$field_permission=$Obj_Field[$field_id_synonim]->fieldtbl_permission;
	
$class="";

#########################
	

if($open_tbl == 'fieldtbl'){
############ создание дополнительного поля ввода extra_tage_input
$Y=$Obj_Field['tbls_id']->fieldtbl_permission;
$Obj_Field['tbls_id']->fieldtbl_permission=2;
$extra_tage_input1=create_input( 'tbls_id', 'text' );
$Obj_Field['tbls_id']->fieldtbl_permission=$Y;

$Y=$Obj_Field['fieldtbl_type']->fieldtbl_permission;
$Obj_Field['fieldtbl_type']->fieldtbl_permission=2;
$extra_tage_input2=create_input( 'fieldtbl_type', 'text' );
$Obj_Field['fieldtbl_type']->fieldtbl_permission=$Y;

$fieldtbl_head=$Obj_Field['fieldtbl_eng']->fieldtbl_head;

if( $Lang=='heb'){ $title1=$Obj_Field['fieldtbl_eng']->title_heb; }
else{ $title1=$Obj_Field['fieldtbl_eng']->title_eng; }
if( $title1!=''){ $Title1="data-hint=\"$title1\""; }else{ $Title1='';}

if( $Lang=='heb'){ $title2=$Obj_Field['tbls_id']->title_heb; }
else{ $title2=$Obj_Field['tbls_id']->title_eng; }
if( $title2!=''){ $Title2="data-hint=\"$title2\""; }else{ $Title2='';}

if( $Lang=='heb'){ $title3=$Obj_Field['fieldtbl_type']->title_heb; }
else{ $title3=$Obj_Field['fieldtbl_type']->title_eng;  }
if( $title3!=''){ $Title3="data-hint=\"$title3\""; }else{ $Title3='';}

#########################
$out_tag="
<table class=\"form_input_field\"><tr><td>Create new field : </td>
<td class=\"form_input_field\" $Title1 > <input $class name=\"fieldtbl_eng\" type=\"text\" value=\"\" placeholder=\"$fieldtbl_head\"> </td>
<td class=\"form_input_field\" $Title2 > $extra_tage_input1 </td>
<td class=\"form_input_field\" $Title3 > $extra_tage_input2 </td>
<td> $BUTTON_New </td>
</tr></table> ";
}	
else{

if( $Lang=='heb'){ $title=$Obj_Field[$field_id_synonim]->title_heb; }
else{ $title=$Obj_Field[$field_id_synonim]->title_eng; }
if( $title!=''){ $Title="data-hint=\"$title\""; }else{ $Title='';}

 

	  $field_id_synonim.='_add_new'; 
	
	$table=$Obj_Field[$ID_field]->table_name;
	if( $table!=$open_tbl ){ $list_JS_id[]=$field_id_synonim; }   //echo " $table   !=   $open_tbl <br>";
	$tag_input="<input $class id=\"$field_id_synonim\" name=\"$field_id_synonim\" type=\"text\" value=\"\" placeholder=\"$fieldtbl_head\" >";


$out_tag="
<table class=\"form_input_field\"><tr><td>Create new item : </td>
<td class=\"form_input_field\" $Title >$tag_input</td>
<td> $BUTTON_New </td>
</tr></table> ";	
}	
	
	

	
	
	
	return $out_tag;
}
####################################################  create_item();
?>