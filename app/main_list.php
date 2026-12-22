
<?php  
####################################################
require "./variables.p";
#echo "<br><br><b>variables.p</b> <br>\n";
require "./parameters.p";
#echo "<br><br><b>parameters.p</b> <br>\n";
require "./head_list.p";
#echo "<br><br><b>head_list.p</b> <br>\n";
require "./menu.p";
#echo "<br><br><b>menu.p</b> <br>\n";

$field1=$INPUT['field1'];
$field2=$INPUT['field2'];
$field3=$INPUT['field3'];
$field4=$INPUT['field4'];
$field5=$INPUT['field5'];
$field6=$INPUT['field6'];
$field7=$INPUT['field7'];

$field1_data=$INPUT['field1_data'];
$field2_data=$INPUT['field2_data'];
$field3_data=$INPUT['field3_data'];
$field4_data=$INPUT['field4_data'];
$field5_data=$INPUT['field5_data'];
$field6_data=$INPUT['field6_data'];
$field7_data=$INPUT['field7_data'];

$limit=$INPUT['limit'];  
if($limit==''){ $limit=10;}
# security: LIMIT goes straight into SQL — accept only a number (max 5 digits) or 'all', else default 10.
if( $limit!=='all' && !preg_match('/^[1-9][0-9]{0,4}$/', (string)$limit) ){ $limit=10; } # сделать проверку параметра
$option_limit=$option_list[limit];

$REVERS=$INPUT['REVERS'];  
if($REVERS==''){ $REVERS='DESC';}
# security: REVERS goes into ORDER BY — accept only ASC or DESC, else default DESC.
$REVERS = ( strtoupper($REVERS)==='ASC' ) ? 'ASC' : 'DESC'; # сделать проверку параметра
$option_REVERS=$option_list[REVERS];

$field8=$INPUT['field8'];  #echo "field8 $field8 <br>";
$field8_data=$INPUT['field8_data'];  #echo "field8 $field8 $field_head8 $field8_data<br>";
if(  preg_match('/\w+/', $field8)){   
	$field_head8=$Obj_Field[$field8]->fieldtbl_head; 
	$field8_data_array= preg_split("/\n/", $field8_data);
}

require_once "./tbl_open_fields.p";  	#echo "55 Fields $Fields <br>";
$WHERE='';
$ORDER='';

####################################################
$SCRIPT=basename(__FILE__);
##################################### вывод выбора полей для таблицы и шаблона поиска

# добавление в $Fields дополнительных столбцов для запроса
$Fields.=", $open_tbl.$ID_field"; # !!!восмой элемент в массиве !!!!!
#/ добавление в $Fields дополнительных столбцов для запроса	



# заголовок для таблицы в главном окне
$i=1;
$x=0;
$list= preg_split("/,/", $Fields);  #echo "$Fields <br>";

		foreach ($list as $key=>$field_t) { 
		$field_t=trim($field_t);
		list($t, $field) = preg_split('/\./', $field_t);
		$list_JS_id[]=$field; # первые 7 должны быть полями в таблице вывода, ниже ещё добавится поле создания новой строки INSERT в функции create_item()
		$field_head=$Obj_Field[$field]->fieldtbl_head; 
		
		if( $Lang=='heb'){ $title=$Obj_Field[$field]->title_heb; }else{ $title=$Obj_Field[$field]->title_eng; }
		if( $title!=''){ $Title="data-hint=\"$title\""; }else{ $Title='';}
		
		
													#echo " field  $field = $field_head <br>";
		if($key<7){ 
			$Sort_By.="$field_t $REVERS, ";
			$tbl_head_tmp.="<td class=\"list_head_tbl\" $Title >$field_head</td>\n"; 
			$i_stolb++;  $Options[$i_stolb]="<option selected value=\"$field\">$field_head</option>\n". $Option ;
			### создание заголовков (первая строка), для вывода в файл exel
			$for_exel[$i][]=$field_head;
			}
		}
$Sort_By=substr($Sort_By, 0, -2);		
#/ заголовок для таблицы в главном окне

################################# Шапка главного окна после основного меню
$target='_blank';
$script_name='form.php';
//echo " $open_tbl, $ID_field<br>";
$INPUT_insert=create_item( $open_tbl, $ID_field ); # в функции ещё добавляется поле в массив $list_JS_id[] - есть определённая очерёдность

	if( $User_permission<=$tbls_permission[$open_tbl] ){ # форма создания новой строки - INSERT

if( $open_tbl=='attach'){
$Button_new="<form enctype=\"multipart/form-data\" action=\"$dir_web/$script_name\" method=\"post\">
<input name=\"lang\" type=\"hidden\" value=\"$Lang\">
<input name=\"action\" type=\"hidden\"  value=\"new\">
<input name=\"tofes\" type=\"hidden\" value=\"$tofes\">
<input name=\"table\" type=\"hidden\" value=\"$open_tbl\">
<input name=\"username_login\" type=\"hidden\" value=\"$Username\">
<input name=\"MD5_password_login\" type=\"hidden\" value=\"$MD5_password\">
<nobr> Upload file : <input name=\"userfile\" type=\"file\" >$BUTTON_New </nobr></form>";
$Button_edit_list="";
}
else{
$Button_new="<form  name=\"forma\" action=\"$dir_web/$script_name\" method=\"post\" target=\"$target\">
<input name=\"lang\" type=\"hidden\" value=\"$Lang\">
<input name=\"action\" type=\"hidden\"  value=\"new\">
<input name=\"tofes\" type=\"hidden\" value=\"$tofes\">
<input name=\"table\" type=\"hidden\" value=\"$open_tbl\">
<input name=\"username_login\" type=\"hidden\" value=\"$Username\">
<input name=\"MD5_password_login\" type=\"hidden\" value=\"$MD5_password\">
<nobr>$INPUT_insert </nobr></form>";

$Button_edit_list="<form  name=\"forma\" action=\"$dir_web/list_edit.p\" method=\"post\" target=\"_blank\">
<input name=\"lang\" type=\"hidden\" value=\"$Lang\">
<input name=\"tofes\" type=\"hidden\" value=\"list_edit\">
<input name=\"table\" type=\"hidden\" value=\"$open_tbl\">
<input name=\"username_login\" type=\"hidden\" value=\"$Username\">
<input name=\"MD5_password_login\" type=\"hidden\" value=\"$MD5_password\">
<nobr>$BUTTON_Edit</nobr></form>";
}

	}else{ $Button_new='';} ##########/ форма создания новой строки - INSERT
$tbls_title_name=$tbls_title_head[$open_tbl];

 if( $User_permission>2 && $open_tbl!='growth' && $open_tbl!='pollen' && $open_tbl!='manipulation'   ){ $Button_edit_list=""; } ##### ограничение по редактированию по списку
 if( $open_tbl=='address' ){ $Fields.=', address.permission'; }
 
$Row_insert_new= "<div id=\"list-table\"><table border=\"0\" style=\"width:99%;\" ><tr>\n
<td width=20%><div id=\"list-head\" title=\"$open_tbl\"> $tbls_title_name </div></td>\n
<td width=20%><font size=1 color=midnightblue >Feedback :</font><font size=1 color=red id=result1 ></font></td>\n
<td width=60%> $Button_new </td>\n
<td width=60%> $Button_edit_list </td>\n
</tr></table>";
#################################/ Шапка главного окна после основного меню
# Вывод строки с формой создания новой строки - INSERT
$HTML_OUT.= $Row_insert_new; 
# Вывод заголовка таблицы вывода данных
$HTML_OUT.= "<table class=\"list\">";#
$HTML_OUT.= "<tr><td class=\"list_head_tbl\"></td>$tbl_head_tmp
<td class=\"list_head_tbl\"></td><td class=\"list_head_tbl\"></td></tr>\n"; #


# формирования WHERE для запроса
$WHERE=$WHERE_all='';
#echo "<br> $key $field1  $field1_data <br>";
if($field1_data!='' && $field1!=''){ 	$tmp=Create_Where_field( $field1, $field1_data ); 
	if($tmp!=''){ if($WHERE_all==''){ $WHERE_all.="$tmp";}else{$WHERE_all.=" AND $tmp";}  	} }
if($field2_data!='' && $field2!=''){ 	$tmp=Create_Where_field( $field2, $field2_data ); 
	if($tmp!=''){ if($WHERE_all==''){ $WHERE_all.="$tmp";}else{$WHERE_all.=" AND $tmp";}  	} }
if($field3_data!='' && $field3!=''){ 	$tmp=Create_Where_field( $field3, $field3_data ); 
	if($tmp!=''){ if($WHERE_all==''){ $WHERE_all.="$tmp";}else{$WHERE_all.=" AND $tmp";}  	} }
if($field4_data!='' && $field4!=''){ 	$tmp=Create_Where_field( $field4, $field4_data ); 
	if($tmp!=''){ if($WHERE_all==''){ $WHERE_all.="$tmp";}else{$WHERE_all.=" AND $tmp";}  	} }
if($field5_data!='' && $field5!=''){ 	$tmp=Create_Where_field( $field5, $field5_data ); 
	if($tmp!=''){ if($WHERE_all==''){ $WHERE_all.="$tmp";}else{$WHERE_all.=" AND $tmp";}  	} }
if($field6_data!='' && $field6!=''){ 	$tmp=Create_Where_field( $field6, $field6_data ); 
	if($tmp!=''){ if($WHERE_all==''){ $WHERE_all.="$tmp";}else{$WHERE_all.=" AND $tmp";}  	} }
if($field7_data!='' && $field7!=''){ 	$tmp=Create_Where_field( $field7, $field7_data ); 
	if($tmp!=''){ if($WHERE_all==''){ $WHERE_all.="$tmp";}else{$WHERE_all.=" AND $tmp";}  	} }



foreach ($field8_data_array as $key=>$field8_data_x) {    #echo "<br> $key $field8 $field8_data_x <br>";
	$field8_data_x=trim($field8_data_x);
	if($field8_data_x!=''){$tmp=Create_Where_field( $field8, $field8_data_x );}else{$tmp='';}
	if($tmp!=''){ if($WHERE_8==''){ $WHERE_8.="$tmp";}else{$WHERE_8.=" OR $tmp";}  	}

}
if( $WHERE_8!='' ){
	if($WHERE_all=='' ){ $WHERE_all.="$WHERE_8";}else{$WHERE_all.=" AND ( $WHERE_8 )";}  }
	
if($WHERE_all!=''){$WHERE="WHERE $WHERE_all";}else{ $WHERE=''; }
#/ формирования WHERE для запроса

# ограничение результатов
if($limit=='all'){$LIMIT='';}else{$LIMIT="LIMIT $limit";}

# запрос и вывод данных в таблицу		
$request="SELECT $Fields FROM $open_tbl $ADD_LEFT_JOIN $WHERE ORDER BY $Sort_By $LIMIT ;";  
 #$HTML_OUT.= "$request <br>";
if($action!='del' && $action!='xls' && $User_permission==1){ echo "$request <br>"; } #echo "$request <br>";
 
$result=mysql_func("$request");
 
# вывод данных в таблицу		
while ($line = mysqli_fetch_array($result, MYSQLI_NUM)) 
{  $x++;  
	$i++;  # подсчёт строк для файла exel
######################################## создание форм кнопки редактирования
$target="_blank";
$script_name='form.php';

$Fields_tmp=preg_split("/, /", $Fields); 
 # !!! поиск запись номер id в рабочей таблице
foreach($Fields_tmp as $xx=>$F_tmp){  
		$F_tmp=trim($F_tmp);
		list($t, $F) = preg_split('/\./', $F_tmp);
		$Fields_arr[]=$F;	# массив имён полей вывода
		if( $field_id_tbls[$open_tbl]==$F){ $ID=$line[$xx]; }
		
		if( $open_tbl=='address' && $F=='permission'){  $line_permission=$line[$xx]; }
		
}

#echo " field_id_tbls $ID <br>";
$Button_edit="<form  name=\"forma\" action=\"$dir_web/$script_name\" method=\"post\" target=\"$target\">
<input name=\"lang\" type=\"hidden\" value=\"$Lang\">
<input name=\"action\" type=\"hidden\"  value=\"edit\">
<input name=\"tofes\" type=\"hidden\" value=\"$tofes\">
<input name=\"$ID_field\" type=\"hidden\"  value=\"$ID\">
<input name=\"table\" type=\"hidden\" value=\"$open_tbl\">
<input name=\"username_login\" type=\"hidden\" value=\"$Username\">
<input name=\"MD5_password_login\" type=\"hidden\" value=\"$MD5_password\">
$BUTTON_Edit</form>";



if( $User_permission<=$tbls_permission[$open_tbl] ){
$Button_del="<form  action=\"#\" onSubmit=\"Del_Accnumb('del_$ID'); 
tr_$x.style.visibility='hidden'; 
return false;\" 
class=\"myforms\" id=\"del_$ID\" >
<input name=\"lang\" type=\"hidden\" value=\"$Lang\">
<input name=\"action\" type=\"hidden\"  value=\"del\">
<input name=\"tofes\" type=\"hidden\" value=\"$tofes\">
<input name=\"$ID_field\" type=\"hidden\"  value=\"$ID\">
<input name=\"table\" type=\"hidden\" value=\"$open_tbl\">
<input name=\"username_login\" type=\"hidden\" value=\"$Username\">
<input name=\"MD5_password_login\" type=\"hidden\" value=\"$MD5_password\">
$BUTTON_Del</form>";}
else{$Button_del='';}
### запрет на удаление системных таблиц и столбцов
if(($open_tbl=='fieldtbl' || $open_tbl=='tbls') && $ID<=5){ $Button_del=''; }


if( $open_tbl=='address' && $User_permission>=$line_permission ){ $Button_del=''; } 
#$HTML_OUT.= " 1=$open_tbl 2=$line_permission 3=$User_permission\n";
######################################## /создание форм кнопки редактирования
if($x%2==0){  $tr_class="class=\"list_tbl2\"";} else{$tr_class="class=\"list_tbl1\"";}
$td_class="class=\"list_tbl\"";
array_splice( $line, 7);
$HTML_OUT.= "<tr $tr_class id=\"tr_$x\">\n<td $td_class><font color=green size=2> $x </font></td>\n";
		foreach ($line as $key=>$value) {
					$out_data='';
					$F=$Fields_arr[$key]; # поиск имени  поля
					$field_type=$Obj_Field[$F]->fieldtbl_type; # поиск типя поля
					$field_selects_db=$Obj_Field[$F]->select_to_db;
					$field_selects_out=$Obj_Field[$F]->select;
					#echo "$key $F $value <br>";
				# обработка вывода данных по типу поля
				    if( preg_match('/^date$/', $field_type) ){  $out_data=Date_DB_to_Date($value); }
				elseif( preg_match('/select|multi/', $field_type)){
						$Select_db=preg_split("/\n/", $field_selects_db);
						$Select_out=preg_split("/\n/", $field_selects_out);
						
						if(preg_match('/select/', $field_type)){ 
							foreach ($Select_db as $key0=>$string){ 
								$string=trim($string);
								if( $string==$value ){$out_data=$Select_out[$key0]; }
							}
						}
						if(preg_match('/multi/', $field_type)){
							$values=preg_split("/,/", $value);
							foreach ($values as $k=>$data){
								$data=trim($data);
									foreach ($Select_db as $key0=>$string){ 
										$string=trim($string);
										if( $string==$data ){$out_data.=$Select_out[$key0].', '; }
									}
							}
							$out_data=substr($out_data, 0, -2); 			
						}
#HTML_OUT.= "$F $key0 ==>  $string == $value <br>";		
					}
				elseif( preg_match('/^box$/', $field_type) && preg_match('/\w/', $value) ){ $out_data='&#10004;'; 	}
				else{ $out_data=$value; }				
				#$out_data=$out_data.'('.$value.')' ;
				
				# /обработка вывода данных по типу поля
					
		# вывод в ячейку таблицы вывода
# XSS: escape cell data for HTML, but keep the box check-mark entity literal. Excel export below stays raw.
if( preg_match('/^box$/', $field_type) ){ $out_html=$out_data; } else{ $out_html=h($out_data); }
$HTML_OUT.= "<td $td_class>$out_html</td>\n";
### создание массива для вывода в файл exel
$for_exel[$i][]=$out_data;																    #echo "$i $out_data<br>" ;

				
		}
$HTML_OUT.= "<td $td_class>$Button_edit</td><td $td_class>$Button_del</td></tr>\n";
}   
######################################################################################/ вывод данных в таблицу	
 $xls_file_name=to_exel( $for_exel );											# echo $HTML_OUT ; 	

$x_stolb=$i_stolb+3;
$HTML_OUT.= "<tr class=\"list_tbl\"><td colspan=\"$x_stolb\"><br><br></td></tr>\n";


$HTML_OUT.= "
<form name=\"list_main_form\" action=\"$dir_web/main_list.php\" method=\"post\" target=_self>
<input name=\"lang\" type=\"hidden\" value=\"$Lang\">
<input name=\"action\" type=\"hidden\" value=\"list\">
<input name=\"tofes\" type=\"hidden\" value=\"$tofes\">
<input name=\"table\" type=\"hidden\" value=\"$open_tbl\">
<input name=\"username_login\" type=\"hidden\" value=\"$Username\">
<input name=\"MD5_password_login\" type=\"hidden\" value=\"$MD5_password\">
\n";

$HTML_OUT.= "<tr>\n<td class=\"list_head_tbl\">  </td>\n";
# формирование и вывод полей ввода select field1 field3 field
$X=1;
foreach ($list as $key=>$value){  
		$F='field'.$X; # HTML_OUT.=  " $F = $value<br>"; $Field_name[$F]=$value; 
		$Opt_tmp=$Options[$X];
	if(  $key < $i_stolb ){    #	echo " ------ $i_stolb  $key   ";
		$HTML_OUT.= "<td class=\"list_head_tbl\">\n
			<select class=\"list\" name=\"$F\" onChange=\"this.form.submit()\" >\n 
			$Opt_tmp 
			</select>\n</td>\n"; 
	} 
	$X++; 
}		
$HTML_OUT.= "<td class=\"list_head_tbl\"></td><td class=\"list_head_tbl\"></td></tr>\n";

##################################################################
$HTML_OUT.= "<tr><td class=\"list_head_tbl\"></td>\n";
$field1=$list_JS_id[0];
$field2=$list_JS_id[1];
$field3=$list_JS_id[2];
$field4=$list_JS_id[3];
$field5=$list_JS_id[4];
$field6=$list_JS_id[5];
$field7=$list_JS_id[6];

if(  $i_stolb>0 ){ 
$HTML_OUT.= "<td class=\"list_head_tbl\">
<input class=\"list\" name=\"field1_data\" id=\"$field1\" type=\"text\" value=\"$field1_data\"></td>\n";  
}
if(  $i_stolb>1 ){ 
$HTML_OUT.= "<td class=\"list_head_tbl\">
<input class=\"list\" name=\"field2_data\" id=\"$field2\" type=\"text\" value=\"$field2_data\"></td>\n";  
}
if(  $i_stolb>2 ){ 
$HTML_OUT.= "<td class=\"list_head_tbl\">
<input class=\"list\" name=\"field3_data\" id=\"$field3\" type=\"text\" value=\"$field3_data\"></td>\n";  
}
if(  $i_stolb>3 ){ 
$HTML_OUT.= "<td class=\"list_head_tbl\">
<input class=\"list\" name=\"field4_data\" id=\"$field4\" type=\"text\" value=\"$field4_data\"></td>\n";  
}
if(  $i_stolb>4 ){ 
$HTML_OUT.= "<td class=\"list_head_tbl\">
<input class=\"list\" name=\"field5_data\" id=\"$field5\" type=\"text\" value=\"$field5_data\"></td>\n";  
}
if(  $i_stolb>5 ){ 
$HTML_OUT.= "<td class=\"list_head_tbl\">
<input class=\"list\" name=\"field6_data\" id=\"$field6\" type=\"text\" value=\"$field6_data\"></td>\n";  
}
if(  $i_stolb>6 ){ 
$HTML_OUT.= "<td class=\"list_head_tbl\">
<input class=\"list\" name=\"field7_data\" id=\"$field7\" type=\"text\" value=\"$field7_data\"></td>\n";  
}

$HTML_OUT.= "<td class=\"list_head_tbl\"></td><td class=\"list_head_tbl\"></td>\n
<tr>\n</table><br><br>\n
";
	
require_once "./main_list_form_add.p";
#foreach ($List_select_teg as $key=>$field){ $HTML_OUT.= " ------> $field<br>\n"; }	


$HTML_OUT.= "</form><br><br>";


$HTML_OUT.= "<br><br>
 
</div></center><br>";
########################## OUT HTML 


 echo $HTML_OUT ; 

 # autocomplete для поля создания новой строки
# if( $open_tbl == 'medical' ){   $list_JS_id[]='main_id_add_new'; }

require_once "./adds/main_ajax.p";

require_once "./adds/autocomplete.p";
##########################
require_once "./end.p";
############	
 ?>
