<?php
####################################################  


if( empty($Lang)){ $Lang=$COOKIE['lang']; }
if( empty($Lang)){ $Lang='eng'; }		#echo " lang = $Lang<br>\n"; 

			foreach($Obj_Field as $field=>$obj){
if( $Lang=='heb'){ 
	$Obj_Field[$field]->select=$Obj_Field[$field]->select_heb;
	$Obj_Field[$field]->fieldtbl_head=$Obj_Field[$field]->fieldtbl_heb;
	$tbls_title_head=$tbls_title_heb;
}
else{ 

	$Obj_Field[$field]->select=$Obj_Field[$field]->select_eng;
	$Obj_Field[$field]->fieldtbl_head=$Obj_Field[$field]->fieldtbl_eng;
	$tbls_title_head=$tbls_title_eng;
}
	#echo "syn: $field $Synonims_id[$field]  $Synonims_id_eng[$field]<br>\n";
			}


####################################################  
?>