<?php
####################################################  mysql_del();
####################### mysql_del.p  ######### создание новой таблицы || нового  столбца
function mysql_del( $open_tbl, $ID_field_numb ) {

#echo 'Text from mysql_del.p OK !!! <br>'; 
global $Obj_Field;    # fieldtbl_permission # tbls_permission
global $INPUT;
global $User_permission;
global $ID_field;
global $tbls_from_id;
global $tbls_permission;
global $field_id_tbls;
global $uploaddir;

$tbl_permission=$tbls_permission[$open_tbl];
				

$field_id_synonim=$INPUT['field_id_synonim'];  
$fieldtbl_eng=preg_replace("/[^a-zA-Z0-9\s]/", '', $fieldtbl_eng);
$fieldtbl_eng=str_replace(' ', '_', $fieldtbl_eng);


### рабочая таблица
if( !preg_match("/\w+/",  $open_tbl) ){ $open_tbl=''; }
### имя новой таблицы
if( !preg_match("/^\d+$/",  $ID_field_numb) ){ $ID_field_numb=''; }
### имя главного столбца в новой таблице
$new_name_field_timestamp=$name_tbls.'_timestamp'; 




#echo "<br>000 User_permission=$User_permission 
#<= tbl_permission=$tbl_permission  
#<= fieldtbl_permission=$fieldtbl_permission  <br>\n";


#if( $User_permission<=$tbl_permission && $User_permission<=$fieldtbl_permission ){

  if( $open_tbl=='tbls' ){ 

		if( $User_permission==1 && $ID_field_numb>5){

		
### получение дополнительных данных о таблице
$query00="SELECT tbls_id, name_tbls, tbls_permission, field_id_tbls FROM tbls WHERE  tbls_id='$ID_field_numb' ; ";    
#echo "<br>00 $query00<br>\n";
$result0=mysql_func("$query00");
$line0 = mysqli_fetch_array($result0, MYSQLI_ASSOC); 
$name_tbls=$line0['name_tbls'];
$field_id_tbls=$line0['field_id_tbls'];
###/ получение дополнительных данных о таблице

# DELETE FROM table_name  [WHERE where_definition]
$query1=" DELETE FROM $open_tbl  WHERE  $ID_field='$ID_field_numb' ; ";      
#echo "<br>1 $query1<br>\n";
$rows=mysql_func($query1);	
# DROP TABLE [IF EXISTS] tbl_name
	if( preg_match("/\w+/",  $name_tbls) ){
	$query2=" DROP TABLE IF EXISTS $name_tbls ; ";      
	#echo "<br>2 $query2<br>\n";
	$rows=mysql_func($query2); $rows+=$rows2;
	}

# DELETE FROM table_name  [WHERE where_definition]
$query0=" DELETE FROM fieldtbl  WHERE  tbls_id='$ID_field_numb'  ; ";      
#echo "<br>1 $query0<br>\n";
$rows=mysql_func($query0);	 $rows+=$rows2;

	
foreach($tbls_from_id as $tbls_id=>$tabl){   #echo " tbls_id ===>>> $tabl<br>\n"; 
if( preg_match("/\w+/",  $tabl) ){ 
	$rows3=mysql_func( "SHOW COLUMNS FROM $tabl WHERE Field LIKE '$field_id_tbls';" );
	$line3 = mysqli_fetch_array($rows3, MYSQLI_ASSOC);
	$F=$line3['Field'];  #echo "<br>3 table=$tabl Field=$F<br>\n";
	if( $F==$field_id_tbls){ 
			$query2=" ALTER  TABLE $tabl DROP $field_id_tbls ; "; 
			echo "<br>2 $query2<br>\n";
			$rows2=mysql_func($query2);  $rows+=$rows2;
							}
						}	
					}	
		} else{  error( $Obj_Field['Text_String001']->title_eng ); }
}

elseif( $open_tbl=='fieldtbl' ){ 

### получение дополнительных данных о столбце
$query00="SELECT fieldtbl.fieldtbl_name, tbls.tbls_permission, tbls.name_tbls 
FROM fieldtbl 
LEFT JOIN tbls  ON (tbls.tbls_id=fieldtbl.tbls_id)
WHERE  fieldtbl.fieldtbl_id='$ID_field_numb' ; ";    
#echo "<br>00 $query00<br>\n";
$result0=mysql_func("$query00");
$line0 = mysqli_fetch_array($result0, MYSQLI_ASSOC); 
$fieldtbl_name=$line0['fieldtbl_name'];
$tbl_permission=$line0['tbls_permission'];
$name_tbls=$line0['name_tbls'];

$T2=0;
if( preg_match("/\w+/",  $name_tbls) ){
$result=mysql_func("SHOW FIELDS FROM $name_tbls ;");
$line = mysqli_fetch_array($result, MYSQLI_NUM); # параметры первого столбца таблицы
$field1=$line[0]; # имя  столбца таблицы
$line = mysqli_fetch_array($result, MYSQLI_NUM); # параметры второго столбца таблицы
$field2=$line[0]; # имя второго столбца таблицы
$line = mysqli_fetch_array($result, MYSQLI_NUM); # параметры второго столбца таблицы
$field3=$line[0]; # имя третьего столбца таблицы
$line = mysqli_fetch_array($result, MYSQLI_NUM); # параметры второго столбца таблицы
$field4=$line[0]; # имя  столбца таблицы

if( $field1==$fieldtbl_name || $field2==$fieldtbl_name || 
$field3==$fieldtbl_name || $field4==$fieldtbl_name ){ $T2=1; }
###/ получение дополнительных данных о столбце
}

if( $User_permission<=$tbl_permission ){
	if( $T2==0 ){ # нельзя удалять базовые столбцы из их таблицы и fieldtbl
# DELETE FROM table_name  [WHERE where_definition]
	$query1=" DELETE FROM $open_tbl  WHERE  $ID_field='$ID_field_numb'  ; ";      
	#echo "<br>1 $query1<br>\n";
	$rows=mysql_func($query1);	
	
# ALTER  TABLE tbl_name DROP [COLUMN] col_name 
	if( preg_match("/\w+/",  $name_tbls) ){ 
	$query2=" ALTER  TABLE $name_tbls DROP $fieldtbl_name ; "; 
	#echo "<br>2 $query2<br>\n";
	$rows2=mysql_func($query2);    $rows+=$rows2;
	}
	
				}
	elseif( $T2==1 ){ # нужно удалить базовые столбцы из сторонних таблиц
foreach($tbls_from_id as $tbls_id=>$tabl){   #echo " $tbls_id ===>>> $tabl ==== $fieldtbl_name <br>\n"; 
if( preg_match("/\w+/",  $tabl) ){ 
	$rows3=mysql_func( "SHOW COLUMNS FROM $tabl WHERE Field LIKE '$fieldtbl_name';" );
	$line3 = mysqli_fetch_array($rows3, MYSQLI_ASSOC);
	$F=$line3['Field']; 		#echo "<br>3 table=$tabl Field=$F<br>\n";
	$FF=$field_id_tbls[$tabl];  #echo "<br>33 F=$F FF=$FF <br>\n";
	if( $F==$fieldtbl_name && $FF!=$fieldtbl_name ){ 
			$query3=" ALTER  TABLE $tabl DROP $fieldtbl_name ; "; 			#echo "<br>2 $query3<br>\n";
			$rows3=mysql_func($query3);  $rows+=$rows2;
							}
						}	
					} 
	}  #/ нужно удалить базовые столбцы из сторонних таблиц
		}		
}
else{

### получение дополнительных данных о столбце
$query00="SELECT tbls.tbls_permission FROM tbls WHERE tbls.name_tbls LIKE '$open_tbl' ; ";    
#echo "<br>00 $query00<br>\n";
$result0=mysql_func("$query00");
$line0 = mysqli_fetch_array($result0, MYSQLI_ASSOC); 
$tbl_permission=$line0['tbls_permission'];

if( $open_tbl=='attach' ){  
$query0="SELECT file_url_eng FROM attach WHERE  $ID_field='$ID_field_numb' ; "; 
$result0=mysql_func("$query0");
$line0 = mysqli_fetch_array($result0, MYSQLI_ASSOC); 
$file_url_eng=$line0['file_url_eng'];
#$command='DEL '.$uploaddir."/"."$file_url_eng" ;  	echo "<br>1 $command <br>\n";
unlink( "$uploaddir/$file_url_eng" );
#$out=system(" $command ");							echo "<br>1 out = $out <br>\n";
}

###/ получение дополнительных данных о столбце

			if( $User_permission<=$tbl_permission ){
# DELETE FROM table_name  [WHERE where_definition]
$query1=" DELETE FROM $open_tbl  WHERE  $ID_field='$ID_field_numb' ; ";      
#echo "<br>1 $query1<br>\n";
 $rows=mysql_func($query1);	
			}
}
			

return $rows;
}
####################################################  mysql_del();
?>