
<?php  
###################################################
#### загрузка продпрограмм (функций)
if ($handle = opendir('../sub')) {
    while (false !== ($entry = readdir($handle))) {        #echo "$entry\n";
			if( preg_match('/\.p$/', $entry) ){ require_once "../sub/$entry"; }	} 	}
##################################################################

require_once "../variables.p";
####################################################
#echo "0 key ===>>> value\n";
foreach( $_GET as $key=>$value){
  
$key = preg_replace("/[^a-zA-Z0-9_]/i", '', $key);
$key = mb_strtolower($key);
#$value = mb_strtolower($value);
$value = trim($value);
$value = addslashes($value);
$$key = $value;                      # echo "$key ===>>> $value\n";
}
# field=$field 
# table=$table 
# Lang=$Lang 
# username_login=$username_login 
# MD5_password_login = $MD5_password_login
# $q
# --- access control: this endpoint was wide open and dumped any column (incl. passwords) to anyone. ---
# The autocomplete JS already sends the caller's credentials, so require a valid login here, same as the main app.
if( $username_login=='' || $md5_password_login=='' ){ header("HTTP/1.1 403 Forbidden"); exit(); }
$auth_profile = User_profile( $username_login, $md5_password_login );
if( !is_array($auth_profile) ){ header("HTTP/1.1 403 Forbidden"); exit(); }
# --- end access control ---
$Lang=$lang;
$field_in=$field;
$table_in=$table;

## уточнение для таблицы medical
if( stristr($field, '_add_new') ){ $field_in=str_replace('_add_new', '', $field);  }else{$field_in=$field;}

# --- access control (level): caller must be cleared for the requested field, else no data. ---
# Lower permission number = higher privilege; access requires caller's permission <= the field's permission,
# the same rule the app uses to hide fields in forms. This stops a logged-in low-level user from pulling
# high-clearance columns (e.g. passwords) through autocomplete.
$caller_permission = $auth_profile['permission'];
if( !isset($Obj_Field[$field_in]) || $caller_permission > $Obj_Field[$field_in]->fieldtbl_permission ){ header("HTTP/1.1 403 Forbidden"); exit(); }
# --- end access control (level) ---

# определение языка и его производных
##############################################################################################
require "../lang.p";			
#блок замены столбцов на их синонимы из других таблиц	
require "../synonims_fields.p";	
#################################
####### подготовка массивов настроек полей таблиц
$query="SELECT * FROM fieldtbl LEFT JOIN tbls  ON (fieldtbl.tbls_id=tbls.tbls_id)  WHERE fieldtbl_name LIKE '$field_in' ;" ;
# echo "1 $query \n\n";
$result=mysql_func("$query");
while ($line = mysqli_fetch_array($result, MYSQLI_ASSOC)) { 
		$field=$line['fieldtbl_name'];					
		$table=$line['name_tbls'];   					#echo "<br><br> = $table =<br>\n";
		$type=$line['fieldtbl_type']; 
}
##########
# проверка и подстановка значений для запроса
$Synon=$Synonims_id[$field];
if( $Synon!=''){$field=$Synon;}else{ $field=$field_in; }
$table=$Obj_Field[$field]->table_name;
$field_type=$Obj_Field[$field]->fieldtbl_type;
#########
if( $field_type=='select' ){
############ Select
$Select_to_db=$Obj_Field[$field]->select_to_db;
$Select=$Obj_Field[$field]->select;
# поиск значения
	$Selects=preg_split("/\n/", $Select_to_db);    //echo  " $Select_to_db<br>";
	$Selects_head=preg_split("/\n/", $Select);		//echo  " $Select<br>"; 
$x=0;				
foreach ($Selects_head as $key=>$string){  //echo  "$key ==> $string <br>";

	$string=trim($string);                   	#echo  "$string=====$field_data<br>";
	if( stristr($string, $q) ){ $qq=$Selects[$x];  $QQ[]=trim( $Selects[$x]); }
	$qq=trim($qq);
	$x++;	
	}
	
$WHERE='';	
foreach ($QQ as $key=>$qq){ if( $WHERE==''){ $WHERE=" $field LIKE '%$qq%' ";}else{ $WHERE.=" OR $field LIKE '%$qq%' ";}    }

############/ Select	
}
else{ $WHERE=" $field LIKE '%$q%' ";  }

//echo "<br>\n";
#########
$query="SELECT $field FROM $table WHERE $WHERE ;" ;  
// echo "2 $query\n<br>\n";
$result=mysql_func( $query );
		while ($line = mysqli_fetch_array($result, MYSQLI_NUM)) {
			$value=$value_out=$line[0];
			if( $type=='date' ){ $value_out=Date_DB_to_Date("$value"); }
			if( $field_type=='select' ){ $x=0; 
											foreach ($Selects as $key=>$string){ 	//echo  "$value ===== $key ==> $string  $Selects_head[$x]<br>";
												$value=trim($value);
												$string=trim($string);
												if( $value === $string ){ $value_out=$Selects_head[$x];   }
												$x++;
											}  
										}
			echo "$value_out\n";
			
			}

####################################################
?>