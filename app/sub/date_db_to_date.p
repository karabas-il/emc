<?php
####################################################  Date_DB_to_Date();
function Date_DB_to_Date( $date_db ) {

if( preg_match('/^\d\d\d\d-\d\d-\d\d$/', $date_db) ){  

	list($y, $m, $d)=preg_split("/-/", $date_db); 
	$date="$d/$m/$y";   # 24/01/1968
	}

return $date; 
}

####################################################  Date_DB_to_Date();
?>