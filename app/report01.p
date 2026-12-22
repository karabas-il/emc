<?php 
################################################################ Report1
echo  "<b>General Statistics</b><br><br>" ; 
#echo  " action=$action , tofes=$tofes <br><br>" ; 
################################################################################### cann_lines
$query="SELECT cann_lines_id  FROM cann_lines WHERE cann_lines_eng LIKE '10%' ; ";  				#echo "<br>query: $query<br>\n";
$result=mysql_func("$query");
	while ($line = mysqli_fetch_array($result, MYSQLI_ASSOC)) {
			$lines++;
	}
echo  "Total cannabis lines in storages : <b> $lines </b><br>" ;
################################################################################### /cann_lines

################################################################################### main
$query="SELECT main_id, seeds_inventory, number FROM main WHERE number LIKE '10%' ; ";  					#echo "<br>query: $query<br>\n";
$result=mysql_func("$query");
	while ($line = mysqli_fetch_array($result, MYSQLI_ASSOC)) {
			$sample_numbers++;
  		$seeds_inventory=$line['seeds_inventory'];
		$seeds_inventory_total_in_bank+=$seeds_inventory;
		
		$number=$line['number'];
		if( preg_match("/^\d+RI/i",  $number ) ){ $Imported_samples++; }
		if( preg_match("/^\d+RG/i",  $number ) ){ $Regeneration_samples++; }
		
	}
	
echo  "Inventory in the bank : <b> $seeds_inventory_total_in_bank </b> seeds in <b> $sample_numbers </b> sample.<br>
From them : <b> $Imported_samples </b> Imported samples and <b> $Regeneration_samples </b> Regeneration samples.<br>" ;
################################################################################### /main

################################################################################### growth
$query="SELECT growth_id, cancellation_plant FROM growth WHERE growth_eng LIKE '10%' ; ";  			#echo "<br>query: $query<br>\n";
$result=mysql_func("$query");
	while ($line = mysqli_fetch_array($result, MYSQLI_ASSOC)) {
			$pots_number++;
  		$cancellation_plant=$line['cancellation_plant'];
		if( preg_match("/(died|not sprout)/",  $cancellation_plant ) ){ $cancel++; }
		else{ $living++; }
	}
echo  "Alive plants : <b> $living </b> and <b> $cancel </b> canceled plants.<br><br>" ;
################################################################################### /growth



$query1="SELECT main_id, number, seeds_inventory, weight_total FROM main WHERE number LIKE '%' ORDER BY number  ; ";
$result1=mysql_func("$query1");
while ($line1 = mysqli_fetch_array($result1, MYSQLI_ASSOC)) { 	
$number=$line1['number'];
$numbers[] = $number;
$living2[$number]=0;
$cancel2[$number]=0;
$weight_total1[$number]=$weight_total=$line1['weight_total'];
$seeds_inventory1[$number]=$seeds_inventory=$line1['seeds_inventory']; 		#echo  "1: $number = $seeds_inventory = $weight_total <br>" ;
}

$query2="SELECT growth_id, growth_eng, cancellation_plant FROM growth WHERE growth_eng LIKE '%'; ";
$result2=mysql_func("$query2");
while ($line2 = mysqli_fetch_array($result2, MYSQLI_ASSOC)) { 	
$growth_eng=$line2['growth_eng'];
$number=substr($growth_eng, 0, 7);
$number2[$number]++;
$cancellation_plant=$line2['cancellation_plant'];
if( preg_match("/(died|not sprout)/",  $cancellation_plant ) ){ $cancel2[$number]++; }
else{ $living2[$number]++; }


}

$query3="SELECT location_id, location_eng, weight_sample, seed_qty FROM location  WHERE location_eng LIKE '%' ; ";
$result3=mysql_func("$query3");
while ($line3 = mysqli_fetch_array($result3, MYSQLI_ASSOC)) { 	
$number=$line3['location_eng'];
$weight_sample3[$number]+=$line3['weight_sample'];
$seed_qty3[$number]+=$line3['seed_qty'];
}


echo  "<table width=\"900\" style=\"text-align:center;\"> ";
echo  " <tr style=\"background-color:#c9f3c6;\">
<td width=\"10\"></td>
<td width=\"20%\" style=\"text-align:left;\" ><br> Sample code : plants</td>
<td width=\"25%\"> Plants <br> Died / Alive </td>
<td width=\"25%\"> Seeds <br> main / location </td>
<td width=\"25%\"> Weight <br> main / location </td>
</tr>" ;

foreach ( $numbers as $number){ 
$i++;
$number1=(int) $number2[$number];
$seeds_inventory=(int) $seeds_inventory1[$number];
$seed_qty=(int) $seed_qty3[$number];
if( $seed_qty!=$seeds_inventory){ $seed_error='<font color=red size=3> ? </font> '; }else{ $seed_error='';}
$weight_sample=(int) $weight_sample3[$number];
$weight_total=(int) $weight_total1[$number];
if( $weight_sample!=$weight_total){ $weight_error='<font color=red size=3> ? </font> '; }else{ $weight_error='';}
$living=$living2[$number];
$cancel=$cancel2[$number];
if( $number1!=$living+$cancel ){ $plants_error='<font color=red size=3> ? </font> '; }else{ $plants_error='';}


echo  " <tr style=\"background-color:#e1f7df;\" 
 onMouseOver=\"this.style.background='#c9f3c6';\" onMouseOut=\"this.style.background='#e1f7df';\" >
<td> $i</td>
<td style=\"text-align:left;\" > $number : $number1   </td>
<td> $cancel / $living $plants_error</td>
<td> $seeds_inventory /  $seed_qty $seed_error </td>
<td> $weight_total / $weight_sample $weight_error</td>

</tr>" ; 

}

echo  "</table>" ;

echo  "<br><br><br><br><br><br>" ;

echo  "<br><br><br><br><br><br>" ; 

################################################################/ Report1
?>


