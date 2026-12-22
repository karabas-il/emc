<?php
####################################################
		#echo "<br><br><b>0 parameters.p</b> <br>\n";
############################################ чтение из COOKIE
#  $_COOKIE['username_login'];
#  $_COOKIE['MD5_password_login'];
if( isset($_COOKIE['lang']) ){ $COOKIE['lang']=$_COOKIE['lang']; }   # only the language is kept in a cookie now
###########################################/ чтение из COOKIE
############## приём и фильтрация данных от пользователя
																										#echo "  2 parameters.p <br> ";
foreach( $_POST as $key=>$value){   #echo "0 $key ===>>> $value<br>\n";
		$key = preg_replace("/[^a-zA-Z0-9_]/iu", "", $key); 						#echo "1 $key ===>>> $value<br>\n";
		# Removed: the old code stripped  "  `  '  from every value here, which corrupted real data
		# (Hebrew like  דוא"ל , names like O'Brien). Quotes are safe to keep now — values are escaped
		# in queries via Protected_MySQL_php / db_esc, and on output via h(). Field keys are still
		# sanitised just above, so column names stay safe.
		
#######  detect multi select
	if( is_array($value) ){ 
		$value = join(", ", $_POST["$key"]); # преобразование массива в строку
		$value=substr($value, 0, -2);        # удаление  разделителя ", " после последнего значения
	}
$value = trim($value);
#$value = addslashes($value);
#$value = mysql_real_escape_string($value);
$INPUT[$key] = $value;
		
}
# определение языка и его производных
$action=$INPUT['action']; 
$tofes=$INPUT['tofes'];			
$tbls_id=$INPUT['tbls_id'];
$Lang=$INPUT['lang'];
##############################################################################################
require "./lang.p";			
#блок замены столбцов на их синонимы из других таблиц	
require "./synonims_fields.p";	
																										#echo "  3 parameters.p <br> ";
##############################определение основных рабочих переменных
# определение имени таблицы
$open_tbl=$INPUT['table'];		
if($open_tbl==''){ 
$INPUT['table']=$open_tbl='main'; 
if($tofes==''){ $INPUT['tofes']=$tofes='form01'; } 
}

# --- security: $open_tbl is inserted straight into SQL (SELECT/INSERT/UPDATE/DELETE), so it must
# be a real table from the database. $tables_on_db is the SHOW TABLES list built in variables.p.
if( !empty($tables_on_db) && !in_array($open_tbl, $tables_on_db, true) ){ header("HTTP/1.1 400 Bad Request"); exit("Invalid table."); }

$timestamp=$open_tbl."_timestamp";
$timestamp_data=$INPUT[$timestamp];
unset($INPUT[$timestamp]);
#echo "open_tbl = $open_tbl tofes = $tofes<br>";
# определение имени столбца id и его блокировка
$ID_field=$field_id_tbls[$open_tbl];
$ID_field_numb=$INPUT[$ID_field]; if( !is_numeric($ID_field_numb)){$ID_field_numb=0;}
$Obj_Field[$ID_field]->fieldtbl_permission=0;


##################################################################################
$Username=$INPUT[username_login];
if($INPUT[password_login]!=''){ $MD5_password=MD5($INPUT[password_login]);}
else{ $MD5_password=$INPUT[MD5_password_login];}

# CSRF: the login hash is no longer kept in a cookie, so the browser can't auto-send it with a
# forged cross-site request. Authentication comes only from the POST hidden fields the app's forms carry.

unset($INPUT[password_login]);
unset($INPUT[MD5_password_login]);
unset($INPUT[username_login]);
								#echo "  4 parameters.p Username=$Username MD5_password = $MD5_password<br> ";
if( $Username!='' &&  $MD5_password!='' ){															#echo "<br><br><b> Out User profile :</b> <br>\n";
$User_profile_hesh=User_profile( "$Username", "$MD5_password" );
								#foreach($User_profile_hesh as $name=>$value){ echo "User profile = $name ===>>> $value<br>\n"; }
}    																								#echo "  5 parameters.p <br> ";
#############################  определение допуска пользователя $User_permission и его названия $User_permission_head
$User_permission=$User_profile_hesh['permission'];
$User_address_id=$User_profile_hesh['address_id'];
$Select_to_db=$Obj_Field['permission']->select_to_db;
$Select=$Obj_Field['permission']->select;
	$Selects=preg_split("/\n/", $Select_to_db);
	$Selects_head=preg_split("/\n/", $Select);
foreach ($Selects as $key=>$string){  #echo  "$key ==> $string <br>";
	$string=trim($string);          
	if( $string==$User_permission){ $User_permission_head=trim( $Selects_head[$key] ); 	}	} 		#echo "  6 parameters.p <br> ";
#############################/  определение допуска пользователя и его названия
#$User_permission=1;
if( $User_permission>9 || $User_permission<1 || $User_permission==''){ require "./login.php"; exit(); }
else{
if( $User_permission<3 ){ $data_limit = time()+604800; }
else{ $data_limit = time()+3600; }

# CSRF: do NOT store the login / hash in a cookie — a cookie is auto-sent by the browser and would
# let a cross-site request authenticate itself. Only the language preference is kept in a cookie.
setcookie('lang', $Lang, $data_limit, "$dir_web");

}																									#echo "  7 parameters.p <br> ";

#############################################################################################
###### проверочный вывод
if($action!='del' && $User_permission==1){
#echo "<b>$SCRIPT Hesh \$INPUT :</b><br>\n";   foreach($INPUT as $input=>$value){ echo " $input ===>>> $value<br>\n"; }
#echo "<br> ID : $ID_field=$ID_field_numb<br><br>\n";
 }
######################################################################################################
##### проверка и подготовка данных для записи массив $INPUT_to_db
foreach($INPUT as $input=>$value){ 

	if( preg_match("/_add_new/", $input) ){  $input=str_replace('_add_new', '', $input); }
    #проверка и преобразование форматов для ввода в БД
$field_permission=$Obj_Field[$input]->fieldtbl_permission;
if( $User_permission <= $field_permission ){	$INPUT_to_db[$input]=test_data_for_DB( $input, $value ); }
#echo "From Post hesh \$INPUT = $input ===>>> $value >>> $Field_type_db<br>\n"; 
}

foreach($INPUT_to_db as $input=>$value){  #echo "0 Hesh \$INPUT_to_db $input >>> $value<br>\n";
	$table_db=$Obj_Field[$input]->table_db;
	$Field_type_db=$Obj_Field[$input]->type_db;
	if( $ID_field==$input ){ unset($INPUT_to_db[$input]); } #echo "0 unset $ID_field == $input <br>\n";
	if(  $table_db!=$open_tbl && !preg_match("/_id$/", $input) ){ unset($INPUT_to_db[$input]); } #echo "0 unset $table_db != $open_tbl <br>\n";
	if(  preg_match("/date/i", $Field_type_db) && ($value=='0000-00-00' || $value=='') ){ unset($INPUT_to_db[$input]); }
}

###### проверочный вывод INPUT_to_db
#if($action!='del' && $action!='xls' && $User_permission==1){
#echo "<b>$SCRIPT Hesh \$INPUT_to_db :</b><br>\n";
#foreach($INPUT_to_db as $input=>$value){ echo " $input ===>>> $value<br>\n"; }
#echo "<br>$ID_field=$ID_field_numb<br>\n";
#}
######/ проверочный вывод INPUT_to_db

######################### New_password
 if( isset( $INPUT['New_password'] ) && $open_tbl=='address' && $INPUT['New_password']!='' ){ 
	$INPUT_to_db['user_password']=$INPUT['New_password'];   $INPUT_to_db['MD5_password']=MD5( $INPUT['New_password'] );  }
 
######################## tables создание тегв селект
$options="<option disabled>Select table</option><option selected >$INPUT[tables]</option>\n ";
	foreach($tables_on_db as $key=>$value){ $options.="<option value=\"$value\">$value</option>\n"; }
	$option_list[tables]="$options\n";
######################## address_id
$options="<option disabled>Select name</option><option selected >$INPUT[address_id]</option>\n ";
if(  preg_match('/heb/', $Lang)){ $Fields=' address_id, fullname_heb '; $Order=' ORDER BY fullname_heb ';  }
else{ $Fields='address_id, fullname_eng'; $Order='ORDER BY fullname_eng';  }
$result=mysql_func("SELECT $Fields FROM address $Order ;");
while ($line = mysqli_fetch_array($result, MYSQLI_NUM)) { 
                #foreach ($line as $key=>$value) { echo " address = $key ====> $value <br>\n";  }
	$options.="<option value=\"$line[0]\">$line[1]</option>\n";
	}
$option_list[address_id]="$options\n";
######################## lang
$option_list[lang]="
<option value=\"eng\">Eng</option>\n
<option value=\"heb\">Heb</option>\n ";
	
$option_list[limit]="
<option value=\"10\">10</option>\n
<option value=\"50\">50</option>\n
<option value=\"100\">100</option>\n
<option value=\"500\">500</option>\n
<option value=\"1000\">1000</option>\n
<option value=\"5000\">5000</option>\n
<option value=\"all\">all</option>\n	";

$option_list[REVERS]="
<option value=\"ASC\">ASC</option>\n
<option value=\"DESC\">DESC</option>\n ";
##################################################
# сокрытие данных определённого поля для определённых пользователей
if( $User_permission>2 ){
			##################################################
		if($open_tbl=='main'){
				$out=disable_field( 'indata_name' );
				$out=disable_field( 'indata_source' );
				$out=disable_field( 'indata_origin' );
				$out=disable_field( 'address_id' );
		} ##################################################
		if($open_tbl=='address'){
				$out=disable_field( 'user_password' );
		} ##################################################


		

}##################################################
#################################################### 
#echo " ================================================== end 10 parameters.p <br>";

require "./action.p";


###
?>