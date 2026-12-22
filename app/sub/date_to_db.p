<?php
####################################################  Date_to_DB();
function Date_to_DB( $date ) {


#########################
    if( preg_match('/^\d\d\d\d-\d\d-\d\d$/', $date) ){  $date_db=$date; }
if( preg_match('/^\d\d\/\d\d\/\d\d\d\d$/', $date) ){ # 24/01/1968
			list($d, $m, $y)=preg_split("/\//", $date);
			$date_db="$y-$m-$d";
			}
else{ $date_db='0000-00-00';}
#############

#############################################
return $date_db; 
}

####################################################  Date_to_DateDB();
?>
