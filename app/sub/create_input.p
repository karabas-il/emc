<?php
if( !function_exists('h') ){
	# html-escape helper: use wherever dynamic data is written into HTML (XSS defense).
	function h($s){ return htmlspecialchars( (string)$s, ENT_QUOTES, 'UTF-8' ); }
}
#################################################### create_input(  );
function create_input( $field, $field_data ) {

	global $Obj_Field;
	global $INPUT;
	global $User_profile_hesh;
	$type_db=$Obj_Field[$field]->type_db;
	$field_type=$Obj_Field[$field]->fieldtbl_type;
	$fieldtbl_head=$Obj_Field[$field]->fieldtbl_head;
	$field_permission=$Obj_Field[$field]->fieldtbl_permission;
	#echo  " create_input(  ); $field => $field_permission =?= $User_profile_hesh[permission] <br>";
	
$TextArea_id=$field.'_TextArea';	
$TextAreaAdd="id=\"$TextArea_id\" onDblClick=\"document.getElementById('$TextArea_id').value=value+date_out_for_area('$User_profile_hesh[fullname_eng]');\" ";	
	
$JS_id="id=\"$field\"";
 
$class="";
######################################### create $out_tag
if( $User_profile_hesh[permission] > $field_permission ){ $dis="disabled"; } else{ $dis=''; }

if( preg_match("/_heb$/", $field) ){ $dir='dir=rtl';  }else{ $dir=''; } # dir=rtl
#### обработка данных и создание поля ввода
if( $field=='MD5_password' ){  ### Исключение по полю MD5_password для смены пароля и его кодирования 
#$out_tag="<input $class name=\"New_password\" $JS_id type=\"password\" value=\"\" placeholder=\"New password\" $dis />";
	if( $User_profile_hesh[permission] <= 2 )
	{ $out_tag="<input $class name=\"New_password\" $JS_id type=\"password\" value=\"\" placeholder=\"New password\" $dis />";  }
	else{ $out_tag=''; }
}
elseif( $field=='user_password' ){ $dis="disabled";    ### Исключение по полю user_password запоминание оригинального пароля
	if(  $User_profile_hesh[permission] > $field_permission ){ 
			$out_tag="<input $class name=\"tmp\" $JS_id type=\"text\" value=\"Hidden data\"  $dis />";
	}else{	$out_tag="<input $class name=\"tmp\" $JS_id type=\"text\" value=\"".h($field_data)."\"  $dis />"; }
}

	
elseif( $field_type=='text' && $type_db=='varchar' ){  
$out_tag="<input $class name=\"$field\" $JS_id type=\"text\" value=\"".h($field_data)."\" placeholder=\"$fieldtbl_head\" $dis $dir />";
}
elseif( $field_type=='date' && $type_db=='date' ){
$field_data=Date_DB_to_Date($field_data); ## изменение формата вывода даты
$out_tag="<input $class name=\"$field\" onDblClick=\"ds_sh(this);\" type=\"text\" $JS_id 
value=\"".h($field_data)."\" placeholder=\"$fieldtbl_head\" $dis />";  ### ???
}
elseif( $field_type=='int' && $type_db=='int' ){
$out_tag="<input name=\"$field\" $JS_id type=\"text\" value=\"".h($field_data)."\" placeholder=\"$fieldtbl_head\" $dis />";
}
elseif( $field_type=='decimal' && $type_db=='DECIMAL' ){
$out_tag="<input name=\"$field\" $JS_id type=\"text\" value=\"".h($field_data)."\" placeholder=\"$fieldtbl_head\" $dis />";
}
elseif( $field_type=='box' && $type_db=='varchar' ){
$out_tag="<input $class name=\"$field\"  type=\"hidden\" value=\"\" />
<input name=\"$field\" type=\"checkbox\" value ='checked' $field_data $dis />";
}
elseif( $field_type=='area' && $type_db=='varchar' ){

	$out_tag="\n<textarea $class name=\"$field\" placeholder=\"$field\" $TextAreaAdd $dis $dir >".h($field_data)."</textarea>\n";

}
elseif( $field_type=='select' ){
############ Select 
$Select_to_db=$Obj_Field[$field]->select_to_db;
$Select=$Obj_Field[$field]->select;
# формирование части option тега select
	$Selects=preg_split("/\n/", $Select_to_db);
	$Selects_head=preg_split("/\n/", $Select);
	
$x=0;
$Sel_x=0;
$Option="<option value=\"\"></option>\n";
foreach ($Selects as $key=>$string){
	if( preg_match("/\w+/", $string) ){  #echo  "$key ==> $field <br>";

	$string=trim($string);                   	#echo  "$string=====$field_data<br>";
	if( $string==$field_data ){ $Sel="selected"; $Sel_x=1;}	else{ $Sel=''; }
	
	$head=$Selects_head[$x]; $head=trim($head);
	$Option.="<option $Sel value=\"".h($string)."\">".h($head)."</option>\n";
	$x++;
	}
		}
if($Sel_x==0){ $Option.="<option selected value=\"\"></option>\n"; }
$out_tag="\n<select  name=\"$field\" $dis >\n $Option</select>\n";

############/ Select
}
elseif( $field_type=='multi'){
############  Multi
$Select_to_db=$Obj_Field[$field]->select_to_db;
$Select=$Obj_Field[$field]->select;
# формирование части option тега select
	$Selects=preg_split("/\n/", $Select_to_db);
	$Selects_head=preg_split("/\n/", $Select);
	$Field_datas=preg_split("/,/", $field_data);
	
$x=0;
	
foreach ($Selects as $key=>$string){  #echo  "$key ==> $field <br>";

	$string=trim($string);                   	#echo  "$string=====$field_data<br>";
	$Sel='';
	foreach ($Field_datas as $k=>$data){ 
				$data=trim($data); 
				if( $string==$data ){ 
					$Sel="selected"; 
					}  
	}
	$head=$Selects_head[$x]; $head=trim($head);
	if($head!=''){  
		$Option.="<option $Sel value=\"".h($string)."\">".h($head)."</option>\n";	
		if( $Sel!='' ){ $str_out_view.=$head.', '; } 
		}
	$x++;
	}
	
$str_out_view=substr($str_out_view, 0, -2);
                          ######### разобраться с выключением поля ввода !!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
if($dis==''){
$out_tag="\n\n<select $class multiple name=\"$field".'[]'."\" size=\"1\" id=\"$field\" $dis >\n $Option</select>\n
<input name=\"$field".'[]'."\" type='hidden' value='' $dis >\n
<script type=\"text/javascript\"> 
\$(\"#$field\").dropdownchecklist({ maxDropHeight: 200 }); \n
</script>\n ";   }
else{ $out_tag="<b> $str_out_view </b>"; }

#пустое поле для записи пустой строки в поле с мультиселект
# иначе JQuery совсем не отсылает это поле формы и нельзя записать пустое поле
############/  Multi
}
else{ 
$out_tag="\n<input $class name=\"$field\" $JS_id type=\"text\" value=\"".h($field_data)."\" placeholder=\"$field\" $dis />\n"; 
}
#########################################/ create $out_tag
if( $field_type=='' && $type_db=='' ){ $out_tag='';} # $field_type

return $out_tag;
}
####################################################  create_input();
?>