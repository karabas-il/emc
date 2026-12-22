<?php  

require_once "./variables.p";
require_once "./parameters.p";

require_once "./head_form.p";


$field8=$INPUT['field8'];  #echo "field8 $field8 <br>";
$field8_data=$INPUT['field8_data'];  #echo "field8 $field8 $field_head8 $field8_data<br>";
if(  preg_match('/\w+/', $field8)){   
	$field_head8=$Obj_Field[$field8]->fieldtbl_head; 
	$field8_data=$INPUT[$field8];
	#$field8_data_input="<input class=\"list\" name=\"field8_data\" type=\"text\" value=\"$field8_data\">";
	$field8_data_input=create_input( $field8, $field8_data );
}
else{ $field_head8=$field8_data_input='';}

$type_db=$Obj_Field[$field8]->type_db;   				#echo "<b>$SCRIPT  $field8 type_db=$type_db<br>\n";
$field_type=$Obj_Field[$field8]->fieldtbl_type;			#echo "<b>$SCRIPT  $field8 field_type=$field_type<br>\n";

# field_id_tbls [ growth ] => growth_id 
#echo "<b>$SCRIPT $open_tbl</b> $open_tbl id_field = $id_field <br>\n";


################# создание общей части тега селект $Option 
$tbls_title_name=$tbls_title_head[$open_tbl];
$tbl_head=$tbls_title_head[$open_tbl];
$Option.="<optgroup label=\"$tbl_head\">\n";

# growth_eng
$field_id=$open_tbl.'_id';
$Synonim_id=$Synonims_id[$field_id];
$Synonim_id_list=$Synonim_id.'_list';
$Synonim_id_list_data=$INPUT[$Synonim_id_list];
$field_head_id=$Obj_Field[$Synonim_id]->fieldtbl_head;


#echo "<b> Synonim_id ( $field_head_id ) = $Synonim_id ( $field_id ) $field8 ===>>> $field8_data </b><br>";



if( preg_match('/\w+/', $open_tbl) && preg_match('/(\w+|^%$)/', $Synonim_id_list_data) && 
preg_match('/\w+/', $Synonim_id) && preg_match('/\w+/', $field8_data) &&  $User_permission<4 &&  $User_permission>0 ){
####
$field8_data_array= split("\n", $Synonim_id_list_data);
foreach ($field8_data_array as $key=>$string){ 	$i++;	#echo " $Synonim_id $i<b>[ $key ]</b>= $string <br>\n";
	$string=trim($string);
	$string=preg_replace("/[^a-zA-Z0-9_% ]/iu", "", $string);
	
	##### дополнения для разных таблиц
	if($open_tbl=='growth' && preg_match("/^\d+\w\w\dS\d\d\dP\d\d\d\w?$/",  $string ) )
	{ $string=preg_replace("/(H|F|M)$/i", '', $string); $string.='%';}
	##### /дополнения для разных таблиц
	
	if( preg_match('/\w+/', $string) ){  
		if( $WHERE ==''){ $WHERE.="$Synonim_id LIKE '$string' "; }else{ $WHERE.=" OR $Synonim_id LIKE '$string' "; }
	}
} $WHERE="WHERE $WHERE ";

#echo " $open_tbl $field8 $field_type $field8_data <br>\n";
#echo " $Synonim_id_list_data<br>\n";

if( ($field_type=='area' || $field_type=='text') && preg_match('/^\+/', $field8_data) ){ #echo "<b>$SCRIPT  $field8 field_type=$field_type<br>\n";
$field8_data=preg_replace('/^\+/', '', $field8_data);
$field8_data="\n".$field8_data;  
$SET="$field8=CONCAT( $field8, '$field8_data')"; 
}elseif( $field_type=='date'){ 
$field8_datadb=Date_to_DB($field8_data); 
$SET="$field8='$field8_datadb'";  
}else{ $SET="$field8='$field8_data'"; }
		
$query="UPDATE $open_tbl SET $SET $WHERE ;";			# echo "<br><b>$query</b><br>";   

if( $User_permission<2 ){ echo "<b>$query</b><br>"; }
$rows=mysql_func("$query");
if( $rows>0){ echo " The operation was successful.<br>";  }
if( $User_permission<2 ){ echo "<b>Run : $rows rows editing.</b><br>";  }
####
}

################################################################################## 
	foreach( ${$open_tbl} as $field=>$table){ #echo "<b> === $field => $table ===Synonim_id=$Synonim_id</b><br>";

		# формирование общей чести тега select
			if( !preg_match("/_eng$/", $field) && !preg_match("/_heb$/", $field) && !preg_match("/^$Synonim_id$/", $field) && 
		!preg_match("/_id$/", $field) && !preg_match("/_timestamp$/", $field) && !preg_match("/passw/", $field) ){
		$X=$Obj_Field[$field]->name_db;  #echo "X <b> $X </b><br>";
		$field_head=$Obj_Field[$X]->fieldtbl_head; #echo "$field ====>>>> $field_head <br>";
		$Option.="<option value=\"$X\">$field_head</option>\n";
			}
	}
#################/ создание общей части тега селект $Option 


##################################################################################
 ?>

 <br>
<center>


<?php 

require_once "./menu.p";
##################################################################################
$SCRIPT=basename(__FILE__);
#echo "<b>$SCRIPT Hesh \$INPUT_to_db :</b><br>\n";
#foreach($INPUT_to_db as $input=>$value){ echo " $input ===>>> $value<br>\n"; }
##################################################################################





##################################################################################


################################################################################################### вывод информации для редактирования

echo "
<form name=\"list_editing\" action=\"$dir_web/$SCRIPT\" method=\"post\" target=_self>
<input name=\"lang\" type=\"hidden\" value=\"$Lang\">
<input name=\"action\" type=\"hidden\" value=\"list_edit\">
<input name=\"tofes\" type=\"hidden\" value=\"list_edit\">
<input name=\"table\" type=\"hidden\" value=\"$open_tbl\">
<input name=\"username_login\" type=\"hidden\" value=\"$Username\">
<input name=\"MD5_password_login\" type=\"hidden\" value=\"$MD5_password\">
\n";




####################
echo " <br>

<table border=\"0\" style=\"width:99%;\" >
<tr>

<td width=25% style=\"vertical-align: top;\">
<br>
Table : <b> $tbls_title_name </b><br>
<br>
<b> $User_profile_hesh[fullname_eng] </b><br>
 $User_permission_head <br>
<br>
<IMG src=\"@@WEB@@/img/logo_150x150.png\" >
<br>
</td>

<td width=25% style=\"vertical-align: top;\">
<br>
<b>$field_head_id</b> (% for all)
<br>
<textarea class=\"list\" name=\"$Synonim_id_list\" style=\" height: 300px ; \">$Synonim_id_list_data</textarea>
</td>

<td width=25% style=\"vertical-align: top;\">
<br>
<b>$field_head8 (+ for add text)</b>
<br>
$field8_data_input
</td>


<td width=25% style=\"vertical-align: top;\">
<br>
<b>Select field</b>
<br>
<select class=\"list\" name=\"field8\" onchange=\"this.form.submit();\" >
<option selected value=\"$field8\">$field_head8</option>
$Option</select>
<br>

<br>
<br>
 	<BUTTON class=\"form\" name=\"my-submit\" value=\"submit\" type=\"submit\">
	<IMG src=\"$dir_web/img/save.png\" width=32 height=32  title=\"Save form\">
	</BUTTON>
<br>
</td>

  </tr>
</table>
<br><br>

 </forma>
 ";

 
 
 
 
 ?>
 <br><br><br><br><br><br><br><br><br><br><br><br><br><br><br><br><br>
 </center>
 
 </body>
 
  <?php  
  
  require_once "./adds/calendar-js.p";  
  
  require_once "./adds/autocomplete.p";
  
  ?>
  </html>