<?php  

require_once "./variables.p";
require_once "./parameters.p";
require_once "./head_form.p";
 ?>
<center>
<?php 
##################################################################################
$SCRIPT=basename(__FILE__);
#echo "<b>$SCRIPT Hesh \$INPUT_to_db :</b><br>\n";
#foreach($INPUT_to_db as $input=>$value){ echo " $input ===>>> $value<br>\n"; }

####################################################################################
# запрос и вывод данных 
$WHERE="WHERE $ID_field = $ID_field_numb";		
$request="SELECT * FROM $open_tbl $WHERE ;";  #echo  "<br>$request <br><br>";
$result=mysql_func("$request");
$row = mysqli_fetch_assoc($result);
# вывод данных
$F_timestamp=$open_tbl."_timestamp";
$F_timestamp_data=$row[$F_timestamp];

$link_to_attach='';

if($open_tbl=='attach' ){
	if( $Lang=='heb'){ $attach_name=$row['file_url_heb']; }
	else{ $attach_name=$row['file_url_eng']; }
 $path_info = pathinfo("$uploaddir\\$attach_name");
 $ext=$path_info['extension'];
	if( preg_match("/(jpg|png|gif)/i", $ext) ){  
		$link_to_attach="<IMG src=\"$attach_web/$attach_name\" width=200   title=\" $filename \"><br>"; }
	else{ $link_to_attach="<a href=\"$attach_web/$attach_name\" > Download file </a><br> "; }
}

if($open_tbl=='main' ){
$main_id=$row['main_id'];
$number=$row['number'];
#### поиск файла и создание линка на него
$link_to_attach='';	

if( preg_match("/\w\w\w+/i", $number) ){ $link_to_attach.=linked_files( $number, '' ); }	#echo " 1 link_to_attach = $link_to_attach <br>";		
#### поиск файла и создание линка на него
}



if( $open_tbl=='address'){  
$permission=$row['permission'];
$address_id=$row['address_id']; 
if( $User_profile_hesh[permission]>=$permission && $User_profile_hesh[address_id]!=$address_id )
{ $User_permission=$User_profile_hesh[permission]=9;  } 	}


################################################################################################### вывод информации для редактирования
require_once "./menu.p";
																					#echo " 1 tofes = $tofes <br>";
$form_key=-1;#																				
foreach ($tables_forms as $key=>$form_name) {
	if( $form_name === $open_tbl.'.p' ){ $form_key=$key;  }  }   # exact name: forms/main.p for main, forms/main_old.p for main_old																		
###  в отдельные формы или в автоматическом режиме
		if(  $form_key>=0  ){ 	$tofes=$tables_forms[$form_key];  
		require $dir_forms."$tofes";  
		}
		else{ 																		
############################################################################
echo "<br>
<form name=\"main_list\" action=\"$dir_web/form.php\" method=\"post\">
	<input name=\"lang\" type=\"hidden\" value=\"$Lang\">
	<input name=\"action\" type=\"hidden\" value=\"save\">
	<input name=\"tofes\" type=\"hidden\" value=\"$tofes\">
	<input name=\"$ID_field\" type=\"hidden\" value=\"$INPUT[$ID_field]\">
	<input name=\"table\" type=\"hidden\" value=\"$open_tbl\">
	<input name=\"username_login\" type=\"hidden\" value=\"$Username\">
	<input name=\"MD5_password_login\" type=\"hidden\" value=\"$MD5_password\">
	<input name=\"$F_timestamp\" type=\"hidden\" value=\"$F_timestamp_data\">
";
##################### автоматический вывод полей для редактирования
	foreach ($row as $field=>$field_data) {  	#echo  "1 $field =>  $field_data <br>";
		if( $field != $ID_field ){
					$list_JS_id[]=$field;
				#### создание поля ввода и редактирования				
				$tage_input=create_input( $field, $field_data );			
				#### создание ячейки для формы
				$field_head=$Obj_Field[$field]->fieldtbl_head;
				$fieldset_input=form_input($field, $field_head, $tage_input);
				echo  "$fieldset_input <br><br>";
					}
				}
##################### /автоматический вывод полей для редактирования

echo " <br><br><br>
 	<BUTTON class=\"form\" name=\"submit\" value=\"submit\" type=\"submit\">
	<IMG src=\"$dir_web/img/save.png\" width=32 height=32  title=\"Save form\">
	</BUTTON>
 </forma>
 ";
 
 
 
 
############################################################################
}
####################

echo "<br> $link_to_attach <br>"; 
 
 
 
 ?>
 <br><br><br><br><br><br><br><br><br><br><br><br><br><br><br><br><br>
 </center>
 
 </body>
 
  <?php  
  
  require_once "./adds/calendar-js.p";  
  
  require_once "./adds/autocomplete.p";
  
  ?>
  </html>