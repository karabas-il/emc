<?php
####################################################  new_growth();
function new_growth( $growth_eng  ) {

global $INPUT_to_db;   													#echo " new_growth( $growth_eng  ) <br>\n";
global $open_tbl;
		$CLONE=0;
		$MAX_numb=0;		

	if( preg_match("/^\d+\w\w\dS\d\d\dP\d\d\d\w?$/",  $growth_eng ) ){ 	
	$CLONE=1;
	}else{
		if( !preg_match("/^\d+\w\w\dS\d\d\d/",  $growth_eng ) ){  $growth_eng=$INPUT_to_db['growth_eng']='99999RI9S000P991'; }
		else{ $head=$growth_eng; $head = preg_replace("/P/", "", $head);   $head=substr($head, 0, 12);  }
	$CLONE=0;
	}
#######################################################	CLONING pr NOT CLONING	
#######################################################	Search NEW 	growth_eng			
list($search_numb, $tmp ) = explode("P", $growth_eng);
$search_numb.='%';			
$query="SELECT growth_eng FROM growth WHERE growth_eng LIKE '$search_numb' ; ";  					#echo "<br>query $query<br>\n";
$result=mysql_func("$query");
	while ($line = mysqli_fetch_array($result, MYSQLI_ASSOC)) { 
  		$growth_eng0=$line['growth_eng'];	
		$growth_eng0 = preg_replace("/[a-zA-Z]$/iu", "", $growth_eng0);	 #print "<b>fieldtbl_eng === $growth_eng0 </b><br>";
		list($head, $numb ) = explode("P", $growth_eng0);
		if( $MAX_numb<$numb ){ $MAX_numb=$numb; }
		#foreach ($line as $key=>$value) {  ${$key}[$tabl]=$value;	} 
	}
	
$NEW_numb=$MAX_numb+1;  $NEW_numb='000'.$NEW_numb;  $NEW_numb = substr($NEW_numb, -3);
if($MAX_numb>0){ $NEW_numb=$head.'P'.$NEW_numb; }
else{   $NEW_numb=$head.'P'.$NEW_numb; }
					
if(  !preg_match("/^\d+\w\w\dS\d\d\d$/", $head )){ $NEW_numb='99999RI9S000P991'; }  #print "<b> NEW_numb = $NEW_numb </b><br>";
#######################################################	Search NEW 	growth_eng
$last_id=0;
if($CLONE==1){ 
############# CLONE        TEMPORARY
$query="DROP TABLE IF EXISTS temp_table  ;";  #echo "<br>query $query<br>\n";
	$result=mysql_func("$query");

$query="SELECT growth_id FROM growth ORDER BY growth_id DESC LIMIT 1; ";  								#echo "<br>query $query<br>\n";
	$result=mysql_func("$query");
	while ($line = mysqli_fetch_array($result, MYSQLI_ASSOC)) { $MAX_id=$line['growth_id']; }
	$MAX_id++;
$query="CREATE TABLE temp_table AS 
SELECT * FROM growth WHERE growth_eng LIKE '$growth_eng' ; ";  											#echo "<br>query $query<br>\n";
	$result=mysql_func("$query");
$query="UPDATE temp_table SET growth_eng='$NEW_numb', growth_heb='$NEW_numb', growth_id='$MAX_id' ;";  	#echo "<br>query $query<br>\n";
	$result=mysql_func("$query");
$query="INSERT INTO growth SELECT * FROM temp_table ;";  												#echo "<br>query $query<br>\n";
	$result=mysql_func("$query");
$query="DROP TABLE IF EXISTS temp_table ;";  															#echo "<br>query $query<br>\n";
	$result=mysql_func("$query");
$query="SELECT growth_id FROM growth WHERE growth_eng LIKE '$NEW_numb' ; ";  							#echo "<br>query $query<br>\n";
	$result=mysql_func("$query");
	while ($line = mysqli_fetch_array($result, MYSQLI_ASSOC)) { $last_id=$line['growth_id']; }
	#$last_id=1000363; 
############# CLONE
}
else{
############# insert NEW		
$INPUT_to_db['growth_eng']=$NEW_numb;
$INPUT_to_db['growth_heb']=$NEW_numb;												#print "<b>NEW_numb ============ $NEW_numb </b><br>";
$last_id=mysql_insert($INPUT_to_db, $open_tbl);	
############# insert NEW		
}

############################################################################ -1 seed from main
$main_id0=0;
if( $last_id>0 ){
	$numb=substr($NEW_numb, 0, 7);	
		$UPD2="UPDATE main SET weight_total=weight_total-( weight1000average/1000 ), seeds_inventory=seeds_inventory-1 WHERE number LIKE '$numb' ; ";
		if($User_permission==1){  echo " UPD2 $UPD2<br>\n"; }
		$result2=mysql_func("$UPD2");
}
############################################################################/ -1 seed from main


return $last_id ;

}
####################################################  mysql_func();
?>