<?php  
#####################################################################################

#echo  " <br> Form01  тестовый вариант .<br> ";

################################################################################
echo  " 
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
#####################
	foreach ($row as $field=>$field_data) {  	 # echo  "2 $field=>$field_data <br>";
		if( $field != $ID_field ){
					$list_JS_id[]=$field;
				#### создание поля ввода и редактирования				
				$tage_input=create_input( $field, $field_data );			
				#### создание ячейки для формы
				$field_head=$Obj_Field[$field]->fieldtbl_head;
				$fieldset_input[$field]=form_input($field, $field_head, $tage_input);
				#echo  "$fieldset_input <br><br>";
					}
				}
#####################
#echo  "$ID_field $INPUT[$ID_field] <br>" ;

  ?>

<table class="tbl_form" >
<tr>

<td class="td_form"><?php echo  $fieldset_input['type_main'] ; ?></td>
<td class="td_form"><?php echo  $fieldset_input['manufactured'] ; ?></td>
<td class="td_form"><?php echo  $fieldset_input['model_name_main'] ; ?></td>
<td class="td_form"><?php echo  $fieldset_input['model_main'] ; ?></td>
</tr>
<tr>
<td class="td_form"><?php echo  $fieldset_input['number'] ; ?></td>
<td class="td_form"></td>
<td class="td_form"><?php echo  $fieldset_input['imei_1'] ; ?></td>
<td class="td_form"><?php echo  $fieldset_input['imei_2'] ; ?></td>
</tr>
<tr>
<td colspan="4" class="td_form"><?php echo  $fieldset_input['comments_main'] ; ?></td>
</tr>
<tr>
<td class="td_form"><?php echo  $fieldset_input['creator_name'] ; ?></td>
<td class="td_form"><?php echo  $fieldset_input['confirm_main'] ; ?></td>
<td class="td_form"><?php echo  $fieldset_input['confirm_date_main'] ; ?></td>
<td class="td_form"><?php echo  $fieldset_input['test_multi_select'] ; ?></td>
</tr>




<tr>
<td class="td_form"><?php echo  $fieldset_input[''] ; ?></td>
<td class="td_form"><?php echo  $fieldset_input[''] ; ?></td>
<td class="td_form"><?php echo  $fieldset_input[''] ; ?></td>
<td class="td_form"><?php echo  $fieldset_input[''] ; ?></td>
</tr>






<tr>
<td class="td_form" colspan=4><center> 

<?php 
echo "<BUTTON class=\"form\" name=\"submit\" value=\"submit\" type=\"submit\">
<IMG src=\"$dir_web/img/save.png\" width=32 height=32  title=\"Save form\">
</BUTTON> ";
  ?>


</center></td>
</tr>


</table>
 <br>
 </form>
 
 
 