<?php
####################################################  mysql_insert();
function mysql_insert( $INPUT_to_db, $open_tbl ) {

global $action ;
global $User_address_id ;
global $Now_date_db ;
global $User_permission;
$fields=$vars=''; $params=array();
$fieldtbl_eng=$INPUT_to_db['fieldtbl_eng'];


####################################################
if( $open_tbl=='address' && $action=='new' ){ $INPUT_to_db['address_username']='temporary_user'; }

if( $open_tbl=='main' && $action=='new' ){	
	if( isset($INPUT_to_db['creator_name'])){}else{ $INPUT_to_db['creator_name']=$User_address_id; }
	if( isset($INPUT_to_db['acquisition_date_main'])){}else{ $INPUT_to_db['acquisition_date_main']=$Now_date_db; }
		}
if( $open_tbl=='growth' && $action=='new' ){  
	if( isset($INPUT_to_db['germination_name'])){}else{ $INPUT_to_db['germination_name']=$User_address_id; }
	if( isset($INPUT_to_db['germination_date'])){}else{ $INPUT_to_db['germination_date']=$Now_date_db; }
		}		
####################################################	
	if( !preg_match("/_id$/i",  $fieldtbl_eng) ){ 
			if($open_tbl == 'fieldtbl' && $fieldtbl_eng!=''){
					$INPUT_to_db['fieldtbl_heb']=$fieldtbl_eng;
					$INPUT_to_db['fieldtbl_name']=$fieldtbl_eng;    
					}

foreach($INPUT_to_db as $field=>$value){ 
	#echo "Hesh \$INPUT_to_db write: $field ===>>> $value<br>\n"; 
	if( preg_match("/_id$/",  $field) && $value=='' ){ $value=0;}
	$fields.="$field, ";
	$vars.="?, ";
	$params[]=$value;
	}
$fields=substr($fields, 0, -2);        # удаление  разделителя ", " после последнего значения
$vars=substr($vars, 0, -2);

$query=" INSERT INTO $open_tbl ($fields) VALUES ($vars) ;";					#echo " $query <br>\n";
$last_id=Protected_MySQL_php($query, $params);													#echo " rows=$rows <br>\n";
#$last_id=mysqli_insert_id();												#echo " last_id=$last_id <br>\n";

	} else { $last_id=0; }

return $last_id;
}
####################################################  mysql_insert();
?>