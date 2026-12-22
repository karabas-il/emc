<?php
####################################################  mysql_create();
####################### mysql_create.p  ######### создание новой таблицы || нового  столбца
function mysql_create( $open_tbl ) {

global $Obj_Field;
global $INPUT;
global $User_profile_hesh;
global $tbls_from_id;
global $User_permission;

### рабочая таблица
if( !preg_match("/\w+/",  $open_tbl) ){ $open_tbl=''; }

	
############################################################################################
if( $open_tbl=='tbls' ){# $name_tbls,  $new_name_field_id

# получение и проверка исходных данных
if( preg_match("/\w+/", $INPUT['tbls_title_eng_add_new']) ){ $name_tbls=$INPUT['tbls_title_eng_add_new']; }
elseif( preg_match("/\w+/", $INPUT['tbls_title_heb_add_new']) ){ $name_tbls=$INPUT['tbls_title_heb_add_new']; }

# standards-valid identifier check (see test_create_name): reject an invalid new-table name.
$name_tbls = test_create_name($name_tbls);
if( $name_tbls=='' ){ error("Invalid table name. Start with a letter; use only letters, digits and underscores."); }
$INPUT['tbls_title_heb']=$INPUT['tbls_title_eng']=$name_tbls;


### имена главных столбцов в новой таблице
$new_name_field_id=$name_tbls.'_id'; 
$new_name_field_timestamp=$name_tbls.'_timestamp'; 
### имя столбца-синонима главного столбца в новой таблице
$field_id_synonim_eng=$name_tbls.'_eng';
$field_id_synonim_heb=$name_tbls.'_heb';



#echo " mysql_create.p : создание новой таблицы 1<br>\n";
#echo " mysql_create.p : $open_tbl >>> $name_tbls,  $new_name_field_id <br>\n";

# проверка на существование таблицы
$T=test_exist( $name_tbls );

#echo  " mysql_create.p : проверка имени таблицы  name_tbls=$name_tbls  $T<br>\n";

if( $name_tbls!='' && $T==0){   

######### создание новой таблицы
$query1="CREATE TABLE IF NOT EXISTS `$name_tbls` ( 
  `$new_name_field_id` int(11) NOT NULL AUTO_INCREMENT,
  `$field_id_synonim_eng` varchar(64) COLLATE 'utf8_general_ci' NOT NULL DEFAULT '',
  `$field_id_synonim_heb` varchar(64) COLLATE 'utf8_general_ci' NOT NULL DEFAULT '',
  `$new_name_field_timestamp` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`$new_name_field_id`) USING BTREE,
  UNIQUE KEY `$new_name_field_id` (`$new_name_field_id`)
  ) ENGINE=InnoDB 
  AUTO_INCREMENT=4 
  COLLATE=utf8_general_ci ;  
  ";
 #echo  "<br>1 $query1\n";
 $rows=mysql_func($query1);   						
  #echo  "<br>2 query1 : $rows<br>\n";
  
		###запись данных о новой таблице в tbls 
$query2="INSERT INTO tbls ( 
name_tbls, field_id_tbls, field_timestamp_tbls, tbls_title_eng, tbls_title_heb, tbls_permission 
) VALUES ( 
'$name_tbls', '$new_name_field_id', '$new_name_field_timestamp', '$name_tbls', '$name_tbls', '1' 
 ) ;  ";
  #echo  "<br>$query2<br>\n";  
 if($rows>0){ $last_id2=mysql_func($query2); } 
$tbls_id=$last_id=$last_id2;
 #echo  "query2 : $last_id2<br>\n";  

		### запись данных о её столбцах в fieldtbl
$query31="INSERT INTO fieldtbl ( 
fieldtbl_name, fieldtbl_eng, fieldtbl_heb, tbls_id, fieldtbl_type, fieldtbl_permission 
) VALUES ( 
'$new_name_field_id', '$new_name_field_id', '$new_name_field_id', '$tbls_id', 'int', '1' 
) ;";
 #echo  "<br>$query31<br>\n"; 
 if($last_id2>0){ $last_id31=mysql_func($query31); }
 #echo  "query31 : $last_id31<br>\n";   
  
		### запись данных о её столбцах в fieldtbl
$query32="INSERT INTO fieldtbl ( 
fieldtbl_name, fieldtbl_eng, fieldtbl_heb, tbls_id, fieldtbl_type, fieldtbl_permission 
) VALUES ( 
'$field_id_synonim_eng', '$field_id_synonim_eng', '$field_id_synonim_eng', '$tbls_id', 'text', '1' 
) ;";
 #echo  "<br>$query32\n"; 
 if($last_id31>0){ $last_id32=mysql_func($query32); }
 #echo  "<br>query33 : $last_id32<br>\n";
  
 		### запись данных о её столбцах в fieldtbl
$query33="INSERT INTO fieldtbl ( 
fieldtbl_name, fieldtbl_eng, fieldtbl_heb, tbls_id, fieldtbl_type, fieldtbl_permission 
) VALUES ( 
'$field_id_synonim_heb', '$field_id_synonim_heb', '$field_id_synonim_heb', '$tbls_id', 'text', '1' 
) ;";
 #echo  "<br>$query33\n"; 
 if($last_id32>0){ $last_id33=mysql_func($query33); }
 #echo  "<br>query33 : $last_id33<br>\n"; 


		### запись данных о её столбцах в fieldtbl
$query34="INSERT INTO fieldtbl ( 
fieldtbl_name, fieldtbl_eng, fieldtbl_heb, tbls_id, fieldtbl_type, fieldtbl_permission 
) VALUES ( 
'$new_name_field_timestamp', '$new_name_field_timestamp', '$new_name_field_timestamp', '$tbls_id', 'text', '0' 
) ;";
#echo  "<br>$query34\n"; 
 if($last_id33>0){ $last_id34=mysql_func($query34); } 
#echo  "<br>query34 : $last_id34<br>\n"; 

	
#########/ создание новой таблицы 
		}
		
}				
elseif( $open_tbl=='fieldtbl' ){

### имя нового столбца в одной из существующих таблиц


$INPUT['fieldtbl_eng']=$fieldtbl_eng=test_create_name( $INPUT['fieldtbl_eng'] );
# standards-valid identifier check: reject an invalid new-column name (can't be escaped, only validated).
if( $fieldtbl_eng=='' ){ error("Invalid column name. Start with a letter; use only letters, digits and underscores."); }

### имя существующей таблицы для создаваемого нового столбца
$tbls_id=$INPUT['tbls_id'];
	if($tbls_id==''){$tbls_id=0;}
	$table_name=$tbls_from_id[$tbls_id];
if( !preg_match("/\w+/",  $table_name) ){ $table_name=''; }

### тип ввода данных для нового столбца
$fieldtbl_type=$INPUT['fieldtbl_type'];  $fieldtbl_type = strtolower($fieldtbl_type);
if( !preg_match("/\w+/",  $fieldtbl_type) ){ $fieldtbl_type=''; }

#echo " mysql_create.p : $open_tbl >>> $fieldtbl_eng, $fieldtbl_type, $table_name <br>\n";
# проверка на существование таблицы
$tbl_OK=0;
foreach ($tbls_from_id as $key=>$value){ if( $table_name==$value && $table_name!='' ){ $tbl_OK=1; }  }

# проверка на существование столбца  в этой таблице
if( $tbl_OK==1 ){
$fld_tbl_OK=0;
$result0=mysql_func("SHOW FIELDS FROM $table_name ;");
		while ($line = mysqli_fetch_array($result0, MYSQLI_NUM)) {
			$field=$line[0];
			if($field==$fieldtbl_eng){ $fld_tbl_OK=1; }
			}
}
# проверка на существование столбца вообще...
$fld_OK=0;
foreach ($fields_list as $key=>$value){ if( $fieldtbl_eng==$value && $fieldtbl_eng!='' ){ $fld_OK=1; } }


if( $tbl_OK==1 && $fld_tbl_OK==0){		
### создание нового  столбца в таблице
		#### определение типа создаваемого столбца
		    if(preg_match("/int/i",  $fieldtbl_type)){ 
				$F_type="INTEGER(20) NOT NULL DEFAULT '0'"; }
		elseif(preg_match("/decimal/i",  $fieldtbl_type)){ 
				$F_type="DECIMAL(11,4) DEFAULT '0.0000'"; }
		elseif(preg_match("/date/i",  $fieldtbl_type)){ 
				$F_type="DATE NOT NULL DEFAULT '0000-00-00'"; }
		elseif(preg_match("/area/i",  $fieldtbl_type)){ 
				$F_type="VARCHAR(2048) COLLATE utf8_unicode_ci NOT NULL DEFAULT ''"; }
		else  { $F_type="VARCHAR(64) COLLATE utf8_general_ci NOT NULL DEFAULT ''"; }
		
# `$new_name_field_id` int(11) NOT NULL AUTO_INCREMENT,
# `$field_id_synonim` varchar(64) COLLATE 'utf8_general_ci' NOT NULL DEFAULT '',

$query1="ALTER TABLE `$table_name` ADD COLUMN `$fieldtbl_eng` $F_type ;";		#echo " mysql_create.p : <br>$query1<br>\n";
$rows=mysql_func($query1);							 						#echo "<br> query1 : $rows<br>\n";

	} #  else {  error( " ошибка! Столбец в таблице существует ! " ) }

		### запись данных о столбцe в fieldtbl
if( !preg_match("/_id$/i",  $fieldtbl_eng) && $fld_OK==0 ){  
$query2="INSERT INTO fieldtbl ( 
fieldtbl_name, fieldtbl_eng, fieldtbl_heb, tbls_id, fieldtbl_type, fieldtbl_permission 
) VALUES ( 
'$fieldtbl_eng', '$fieldtbl_eng', '$fieldtbl_eng', '$tbls_id', '$fieldtbl_type', '2' ) ;";
 #echo " mysql_create.p : <br>$query2<br>\n";		
 $last_id=mysql_func($query2);  											#echo "<br> query2 : $last_id2<br>\n";
	}	
######### создание нового  столбца

}
			
return $last_id;

################
}
####################################################  mysql_create();

?>