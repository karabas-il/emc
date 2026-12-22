<?php
################################################################# Create_Where_field( $field, $field_data )
function Create_Where_field( $field, $field_data ) {
	global $Obj_Field;
	global $INPUT;
	# security: build a condition only for a real, registered field. $Obj_Field is loaded from the
	# database (fieldtbl + table columns); an unknown $field name is injected input, so skip it.
	if( !isset($Obj_Field[$field]) || !is_object($Obj_Field[$field]) ){ return ''; }
	$field_type=$Obj_Field[$field]->fieldtbl_type;
	$field_eng=$Obj_Field[$field]->fieldtbl_eng;
	$type_db=$Obj_Field[$field]->type_db;
	$table_db=$Obj_Field[$field]->table_name; 
	$table_field=$table_db.'.'.$field;
$znak='';                  #echo  "1:$field 2:$field_data $type_db $field_type<br>\n";
if(  preg_match('/(^>|^<|^!)/', $field_data)){   
$znak=$field_data[0];
$field_data=substr($field_data, 1);
}



	if( preg_match('/(int|decimal)/i', $field_type ) && preg_match('/(int|decimal)/i', $type_db) ){  #echo  " INT <br>\n";
		$Out="$table_field $znak='$field_data'"; 
		}
if(  preg_match('/box/i', $field_type ) && preg_match('/./', $field_data) ){  
		if( preg_match('/\!/i', $znak ) ){ $Out="$table_field NOT LIKE '_'"; }
		else{  $Out="$table_field LIKE '_%'";   }
		}		
elseif(  preg_match('/date/', $field_type) && preg_match('/date/', $type_db) ){  #echo  " DATE <br>\n";
		list($date_db, $date_format)=Date_to_DateDB( $table_field, $field_data ); 
		if( $date_db != '' && $date_format != ''){ $Out="$date_format $znak= '$date_db'"; }
		else{ $Out=''; } 
		}
elseif( preg_match('/multi/', $field_type) || preg_match('/select/', $field_type) ){  #echo  " DATE <br>\n";
############ Select 
		$Select_to_db=$Obj_Field[$field]->select_to_db;
		$Select=$Obj_Field[$field]->select;
		$Selects=preg_split("/\n/", $Select_to_db);
		$Selects_head=preg_split("/\n/", $Select);
		if( preg_match('/_id/', $field )){ $znak='='; }else{ $znak='LIKE';}
		#echo  " DATE <br>\n";
		
		$Out='';
		foreach ($Selects_head as $key=>$string){ 
		$string=trim($string);									#echo  " preg_match("/$field_data/", $string ) <br>\n";
		if( preg_match("/$field_data/", $string ) ){ 
		$head=trim($Selects[$key]);
		#############
		if( preg_match('/multi/', $field_type) ){
			if($Out==''){$Out.="$table_field $znak '%$head%'"; }else{$Out.=" OR $table_field $znak '%$head%'";}
		}else{
			if($Out==''){$Out.="$table_field $znak '$head'"; }else{$Out.=" OR $table_field $znak '$head'";}
		}
		#############
		}  		
		}
		
		if($Out==''){ $Out="$table_field $znak '%$field_data%'"; }else{ $Out="($Out)";}	
	}
else {  if( preg_match('/\!/i', $znak ) ){ $Out="$table_field NOT LIKE '$field_data%'"; }
		else{  $Out="$table_field LIKE '$field_data%'";   }
}  


return $Out;
}
#####################################################
?>