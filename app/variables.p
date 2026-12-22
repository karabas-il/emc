<?php 

$Now_date=date("d/m/Y");
$Now_date_db=date("Y-m-d");
$Now_time=date("H:i:s");

#echo "<br><br><b>variables.p</b> <br>\n";

#echo "<br><br><b>variables.p 2</b> <br>\n";

$dir='@@APP_DIR@@';
$dir_web='@@WEB@@';
$ajax_script=$dir_web.'/ajax_script.php';
$uploaddir='@@APP_DIR@@/attach';
$xls_tmp='@@APP_DIR@@/xls_tmp';
$attach_web=$dir_web.'/attach';    
$autocomlete_script='@@WEB@@/adds/autocomplete_select.php';
$dir_forms='@@APP_DIR@@/forms/';
# Log directory (inside the copy). install.sh denies HTTP access to it in Apache: logs hold SQL incl. passwords.
$log_dir='@@LOG_DIR@@';
$file_log=$log_dir.'/' . date("m.Y") .'.txt' ;

#echo "<br><br><b>variables.p 3</b> <br>\n";

require '@@DB_CONF@@';
$link_DB;


#echo "<br><br><b>variables.p 4</b> <br>\n";

$BUTTON_Edit="<button name=\"submit\" value=\"submit\" type=\"submit\">
<IMG src=\"$dir_web/img/edit-mini.png\" width=16 height=16 border=0 title=\"Edit\">
</button>";

$BUTTON_New="<button name=\"submit\" value=\"submit\" type=\"submit\">
<IMG src=\"$dir_web/img/add-mini.png\" width=16 height=16 border=0 title=\"New\">
</button>";

$BUTTON_Del="<button name=\"submit\" value=\"submit\" 
type=\"submit\" onClick=\" if( window.confirm('It is necessary to remove  ?')==true)	return true; else return false; \">
<IMG src=\"$dir_web/img/delete-mini.png\" width=16 height=16 border=0 title=\"Delete Item\">
</button>";
##############################################################################################################################
$SCRIPT=basename(__FILE__);
#echo " ================================================== 0 variables.p <br>";
ini_set('default_charset', 'UTF-8');
class FieldsClass {  }
#############################################################################################
#### загрузка продпрограмм (функций)
if ($handle = opendir('./sub')) {
    while (false !== ($entry = readdir($handle))) {         #echo "$entry<br>\n";
			if( preg_match('/\.p$/', $entry) ){ require_once "./sub/$entry"; }	} 	}
#echo " ================================================== 1 variables.p <br>";
#### загрузка списка файлов готовых форм
if ($handle = opendir('./forms')) {
    while (false !== ($entry = readdir($handle))) {         #echo "$entry<br>\n";
			if( preg_match('/\.p$/', $entry) ){   $tables_forms[]=$entry;  }     }	} 
#echo " ================================================== 11 variables.p <br>";
##################################################################
$result=mysql_func("SHOW TABLES;");
while ($line = mysqli_fetch_array($result, MYSQLI_ASSOC)) { foreach ($line as $id=>$col_value) {   #echo "$col_value<br>\n";
	$tables_on_db[]=$col_value;  }  	} 
	## создание массива имён таблиц $tables_on_db[]=имя таблицы
	
	#foreach($tables_on_db as $key=>$table){      echo "1 table = $table<br>\n";  }
#############################################################################################
	foreach($tables_on_db as $key=>$table){      									#echo "1 table = $table<br>\n";
	$result=mysql_func("SHOW FIELDS FROM $table ;");
		while ($line = mysqli_fetch_array($result, MYSQLI_NUM)) {
			$field=$line[0];														#echo "2 field = $field<br>\n";
			$$table[$field]=$table;  ### создание списка столбцов таблицы
			list($type, $size, $xxx) = preg_split("/[()]/", $line[1] );				#echo "3 type=$type size=$size<br><br>\n";
			### создание массива имён столбцов: $fields_list[]=имя столбца
			if (in_array($field, $fields_list) ) {     }
			else{       														#echo  "4 $table ==> $field <br>";
			$fields_list[] = $field;  ### добавление в массив списка столбцов таблиц
			$Objects_List_FieldsClass[] = $field; ### добавление в массив списка имён обьектов класса FieldsClass
			$obj=new FieldsClass;     ### создание обьекта класса FieldsClass
			$obj->name_db=$field;
			$obj->type_db=$type;
			$obj->size_db=$size;
			$obj->table_db=$table;
			$Obj_Field[$field] = $obj;
#echo "5 table=<b>$table</b> | field name=<b>$obj->name_db</b> | type=<b>$obj->type_db</b> |	size=<b>$obj->size_db</b><br>";
			} ### 
		} 
	}
###################чтение начальных данных о таблицах и создание хешей данных
$query="SELECT * FROM tbls ORDER BY tbls_id ASC;";
$result=mysql_func("$query");
	while ($line = mysqli_fetch_array($result, MYSQLI_ASSOC)) { 
  		$tabl=$line['name_tbls'];
		$tbls_id=$line['tbls_id'];		#$z++;	echo "$z <br>\n";
		$tbls_from_id[$tbls_id]=$tabl;
		foreach ($line as $key=>$value) {  #echo "  $key [ $tabl ] => $value <br>\n";
			${$key}[$tabl]=$value;		}   
# $tbls_id[$tabl] 
# $name_tbls[$tabl]  
# $tbls_timestamp[$tabl]  
# $field_id_tbls[$tabl]  
# $field_timestamp_tbls[$tabl]
# $tbls_img[$tabl] 
# $tbls_title_eng[$tabl]
# $tbls_title_heb[$tabl]
# $tbls_permission[$tabl]
	}
##################/ чтение начальных данных о таблицах
######################################################
####### подготовка массивов настроек полей таблиц
$query="SELECT * FROM fieldtbl LEFT JOIN tbls  ON (fieldtbl.tbls_id=tbls.tbls_id) ;";
$result=mysql_func("$query");
while ($line = mysqli_fetch_array($result, MYSQLI_ASSOC)) { 
		$field=$line['fieldtbl_name'];					#echo "<br><br> = $field =<br>\n";
		$table=$line['name_tbls'];
		$line['table_name']=$table;						#echo "<br><br> = $table =<br>\n";   
		$tables[$table]=$table;
		$types[$line['fieldtbl_type']]=$line['fieldtbl_type']; 
		if (in_array($field, $Objects_List_FieldsClass)) {  }
			else{ 
			$obj=new FieldsClass; 
			$Obj_Field[$field] = $obj; 
			$Objects_List_FieldsClass[] = $field; ### добавление в массив списка имён обьектов класса FieldsClass 
			}
		foreach ($line as $key=>$value) {                 //echo "$key >>>> $value<br>\n";
		# добавление свойств обьекта в классе FieldsClass
		$value=trim($value);
		$Obj_Field[$field]->$key=$value;
	}
	

}

################ поправки
foreach ($tables as $key=>$value) { $tables_list.="$key\n";  }
$Obj_Field['table_name']->select_to_db=
$Obj_Field['table_name']->select_eng=
$Obj_Field['table_name']->select_heb=$tables_list; # echo "tables_list $tables_list <br>\n";
foreach ($types as $key=>$value) { $types_list.="$key\n"; }
$Obj_Field['fieldtbl_type']->select_to_db=
$Obj_Field['fieldtbl_type']->select_eng=
$Obj_Field['fieldtbl_type']->select_heb=$types_list;
#############################################################################################
##################### коды стран в поле country_residence ##################### Country codes to country_residence
$C_select=$C_abbr_select='';
$query="SELECT * FROM country_codes ORDER BY Country ASC;";   #echo "query $query <br>\n";
$result=mysql_func("$query");
	while ($line = mysqli_fetch_array($result, MYSQLI_ASSOC)) { 
  		$Country=$line['Country'];
		$Country_abbreviation=$line['Country_abbreviation'];   #echo "$Country $Country_abbreviation <br>\n";
		$C_select.="$Country\n";
		$C_abbr_select.="$Country_abbreviation\n";  
	}
$Obj_Field['country_residence']->select_to_db=$C_abbr_select;
$Obj_Field['country_residence']->select_eng=$C_select;
$Obj_Field['country_residence']->select_heb=$C_select;
##################### коды стран в поле country_residence ##################### Country codes to country_residence


#echo " ================================================== end variables.p <br>";

 ?>