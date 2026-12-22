<?php  


###################################### main
if( $open_tbl=='main' ){
	if( $INPUT_to_db['weight_total']>0 && $INPUT_to_db['seeds_inventory']>0 ){
		$INPUT_to_db['weight1000average']=$INPUT_to_db['weight_total'] / $INPUT_to_db['seeds_inventory'] * 1000;
		}		
}
######################################/ main
###################################### manipulation growth growth_number
if( $open_tbl=='manipulation' ){
######################################################################## sync growth_numbers growth_number
$x=sync_multi_to_area( 'growth_number', 'growth_numbers' );
########################################################################/ sync growth_numbers growth_number
}
###################################### / manipulation growth    location
if( $open_tbl=='location' ){ 
		$W1=0;
		################################## weight_sample seed_qty weight1000seeds 
		if( $INPUT_to_db['seed_qty']>0 && $INPUT_to_db['weight_sample']>0 && $INPUT_to_db['weight1000seeds']==0 ){ 
				$INPUT_to_db['weight1000seeds']=$INPUT_to_db['weight_sample']/$INPUT_to_db['seed_qty']*1000;
		}else{
				if( $INPUT_to_db['weight50seeds1'] > 0){  $summa+=$INPUT_to_db['weight50seeds1']; $MN++;}
				if( $INPUT_to_db['weight50seeds2'] > 0){  $summa+=$INPUT_to_db['weight50seeds2']; $MN++;}
				if( $INPUT_to_db['weight50seeds3'] > 0){  $summa+=$INPUT_to_db['weight50seeds3']; $MN++;}
				if( $INPUT_to_db['weight50seeds4'] > 0){  $summa+=$INPUT_to_db['weight50seeds4']; $MN++;}
				if( $INPUT_to_db['weight50seeds5'] > 0){  $summa+=$INPUT_to_db['weight50seeds5']; $MN++;}
				if( $MN>0 ){ $W1=$summa/$MN/50;  $INPUT_to_db['weight1000seeds']=$W1*1000;  }
				if( $INPUT_to_db['weight_sample']>0 && $W1>0){ $INPUT_to_db['seed_qty']=$INPUT_to_db['weight_sample']/$W1; }
		}
	######################### update weight_total seeds_inventory on main table
	$location_id=$ID_field_numb;
	$location_eng=$INPUT_to_db['location_eng'];
	if( preg_match("/^\d+R(G|I)$/", $location_eng ) && $INPUT_to_db['weight_sample']>0 && $INPUT_to_db['seed_qty']>0 ){ 
		
		#### получение предыдущих значений   # $ID_field, $ID_field_numb
		$query01="SELECT location_eng, weight_sample, seed_qty FROM location WHERE location_id='$location_id' LIMIT 1; ";
																				if($User_permission==1){  echo "<br>query01 $query01<br>\n";  } 
		$result0=mysql_func("$query01");
		$line0 = mysqli_fetch_array($result0, MYSQLI_ASSOC); 
		$weight_sample0=$line0['weight_sample'];
		$seed_qty0=$line0['seed_qty'];
		$location_eng0=$line0['location_eng'];

		 ################################################################ восстановление старого значения в таблице main
		$query02="SELECT main_id, weight_total, seeds_inventory FROM main WHERE number LIKE '$location_eng0' LIMIT 1; ";
																				if($User_permission==1){  echo "query02 $query02<br>\n";   }
		$result0=mysql_func("$query02");
		$line0 = mysqli_fetch_array($result0, MYSQLI_ASSOC); 
		$main_id0=$line0['main_id'];
		$weight_total0=$line0['weight_total'];
		$seeds_inventory0=$line0['seeds_inventory']; 

		if( $main_id0>0 ){  		
		##### calculation
		$weight_total0=$weight_total0-$weight_sample0;
		$seeds_inventory0=$seeds_inventory0-$seed_qty0;
		$UPD1="UPDATE main SET weight_total='$weight_total0', seeds_inventory='$seeds_inventory0' WHERE main_id='$main_id0'; ";
																				if($User_permission==1){ echo "UPD1 $UPD1<br>\n";  } 
		$result0=mysql_func("$UPD1");		
		 }
		 ################################################################ восстановление старого значения в таблице main
		#### запись нового значения в таблицу main
		$query03="SELECT main_id, weight_total, seeds_inventory FROM main WHERE number LIKE '$location_eng' LIMIT 1; "; 
																				if($User_permission==1){  echo "query03 $query03<br>\n";   }
		$result0=mysql_func("$query03");
		$line0 = mysqli_fetch_array($result0, MYSQLI_ASSOC); 
		$main_id=$line0['main_id'];
		$weight_total=$line0['weight_total']; 
		$seeds_inventory=$line0['seeds_inventory'];
		
		if( $main_id>0  ){
		$weight_total=$weight_total+$INPUT_to_db['weight_sample'];
		$seeds_inventory=$seeds_inventory+$INPUT_to_db['seed_qty'];
		$UPD1="UPDATE main SET weight_total='$weight_total', seeds_inventory='$seeds_inventory' WHERE main_id='$main_id'; "; 
																				if($User_permission==1){  echo "UPD1 $UPD1<br>\n"; }
		$result0=mysql_func("$UPD1");
		 }else{
			$weight_total=$INPUT_to_db['weight_sample'];
			$seeds_inventory=$INPUT_to_db['seed_qty'];
			$INS1="INSERT INTO main (number, weight_total, seeds_inventory ) VALUES ('$location_eng', '$weight_total', '$seeds_inventory') ; "; 
																				if($User_permission==1){  echo "INS1 $INS1<br>\n"; }
			$result0=mysql_func("$INS1");
		} 
		#### запись нового значения в таблицу main
		#####/ calculation	
	}
	##################################/ weight_sample seed_qty weight1000seeds
######################################################################## sync
	$x=sync_multi_to_area( 'location_number', 'location_numbers' );
########################################################################/ sync
	}
###################################### /location  
###################################### growth  growth_number
if( $open_tbl=='growth' ){
	$growth_eng=$INPUT_to_db['growth_eng'];	### $ID_field, $ID_field_numb
	##################### получение начальных  значений
	if( preg_match("/^\d+\w\w\dS\d\d\dP\d\d\d\w?$/",  $growth_eng ) ){ 
		$head=substr($growth_eng, 0, 7);
		$query01="SELECT growth_eng FROM growth WHERE growth_id='$ID_field_numb'; "; 
		if($User_permission==1){  echo "query01 $query01<br>\n";   }
		$result0=mysql_func("$query01");
		$line0 = mysqli_fetch_array($result0, MYSQLI_ASSOC); 
		$growth_eng0=$line0['growth_eng'];
	##################### /получение начальных  значений
		$head0=substr($growth_eng0, 0, 7);
		##################### возврат значений при смене growth_eng
		if( $head!=$head0 ){
		$UPD1="UPDATE main SET weight_total=weight_total+( weight1000average/1000 ), seeds_inventory=seeds_inventory+1 WHERE number='$head0'; ";
		$UPD2="UPDATE main SET weight_total=weight_total-( weight1000average/1000 ), seeds_inventory=seeds_inventory-1 WHERE number='$head'; ";
		if($User_permission==1){  echo "UPD1 $UPD1<br>\n UPD1 $UPD2<br>\n"; }
		$result1=mysql_func("$UPD1");
		$result2=mysql_func("$UPD2");
		}
		##################### /возврат значений при смене growth_eng
	}

	
}
###################################### /growth  growth_number
if( $open_tbl=='address' ){
	
	#if( $INPUT_to_db['email_validation_date']=='' || $INPUT_to_db['email_validation_date']=='0000-00-00' ){  $INPUT_to_db['email_validation_date']=$Now_date_db;  };
	#if( $INPUT_to_db['user_validation_date']=='' || $INPUT_to_db['user_validation_date']=='0000-00-00' ){  $INPUT_to_db['user_validation_date']=$Now_date_db;  };
}







#################################################################################################################################

 ?>