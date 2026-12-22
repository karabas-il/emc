<?php
############################################################## sync_multi_to_area.p  
function sync_multi_to_area( $multi, $area ) {				# sync_multi_to_area( $multi, $area );
	
global $INPUT_to_db;
##############################  growth
######################################################################## sync growth code only
$field_area=$INPUT_to_db[$area];
$field_multi=$INPUT_to_db[$multi];
#echo "1 field_area: $field_area<br><br>\n";
#echo "1 field_multi: $field_multi<br><br>\n";
###
if( preg_match("/\d\d\d\w+/", $field_area) ){  
$field_multi='';
$field_area_list=preg_split("/\n/", $field_area); 
foreach ($field_area_list as $key=>$string){ 
$string=trim($string);
$string=preg_replace("/(M$|F$|H$)/i", '', $string);
$query00="SELECT growth_id FROM growth WHERE growth_eng LIKE '$string%' OR growth_heb LIKE '$string%' LIMIT 1; "; 
#echo "00 $query00<br>\n";   
$result0=mysql_func("$query00");
$line0 = mysqli_fetch_array($result0, MYSQLI_ASSOC); 
$growth_id=$line0['growth_id']; 								#echo "00 growth_id $growth_id  <br>\n";	
if( $field_multi==''){ $field_multi=$growth_id; }else{ $field_multi.=', '.$growth_id; }
}

}else{
$field_area='';	
$field_multi_list=preg_split("/, /", $field_multi);
foreach ($field_multi_list as $key=>$string){ $string=trim($string);
$query00="SELECT growth_eng, growth_heb FROM growth WHERE growth_id='$string' LIMIT 1; "; 
#echo "00 $query00<br>\n";   
$result0=mysql_func("$query00");
$line0 = mysqli_fetch_array($result0, MYSQLI_ASSOC); 
$growth_eng=$line0['growth_eng'];
$growth_heb=$line0['growth_heb'];
if( preg_match("/\d\d\d\w+/", $growth_eng) ){ $growth_eng=$growth_eng; }
else{ $growth_eng=$growth_heb;} 								#echo "00 growth_eng $growth_eng  <br>\n";	
if( $field_area==''){ $field_area=$growth_eng; }else{ $field_area.="\n".$growth_eng; } 	
}

}
###############
#echo "2 field_area: $field_area<br><br>\n";
#echo "2 field_multi: $field_multi<br><br>\n";
$INPUT_to_db[$area]=$field_area;
$INPUT_to_db[$multi]=$field_multi;
	
	
########################################################################/ sync
############################# 
return '1';
}
####################################################  create_input();
?>