<?php
####################################################  Date_to_DateDB();
function Date_to_DateDB( $field, $date ) {


#########################
    if( preg_match('/^\d\d\d\d-\d\d-\d\d$/', $date) ){  $date_db=$date; }
	elseif( preg_match('/^\d\d\/\d\d\/\d\d\d\d$/', $date) ){ # 04/01/1968
			list($d, $m, $y)=preg_split("/\//", $date);
			$date_db="$y-$m-$d";
			$date_format="date_format($field, \"%Y-%m-%d\")";
			}
	elseif( preg_match('/^\d\/\d\d\/\d\d\d\d$/', $date) ){ # 4/01/1968
			list($d, $m, $y)=preg_split("/\//", $date);
			$date_db="$y-$m-0$d";
			$date_format="date_format($field, \"%Y-%m-%d\")";
			}
	elseif( preg_match('/^\/\d\d\/\d\d\d\d$/', $date) ){  # /01/1968
			list($d, $m, $y)=preg_split("/\//", $date);
			$date_db="$y-$m";
			$date_format="date_format($field, \"%Y-%m\")";
			}
	elseif( preg_match('/^\d\d\/\d\d\d\d$/', $date) ){  # 01/1968
			list( $m, $y)=preg_split("/\//", $date);
			$date_db="$y-$m";
			$date_format="date_format($field, \"%Y-%m\")";
			}
	elseif( preg_match('/^\/\d\d\d\d$/', $date) ){  # /1968
			list( $m, $y)=preg_split("/\//", $date);
			$date_db=$y; 
			$date_format="date_format($field, \"%Y\")";
			}
	elseif( preg_match('/^\d\d\d\d$/', $date) ){  # 1968
			$y=$date;
			$date_db=$y; 
			$date_format="date_format($field, \"%Y\")";
			}
	elseif( preg_match('/^\/\d\d\/$/', $date) ){  # /01/			
			list($d, $m, $y)=preg_split("/\//", $date);
			$date_db="$m";
			$date_format="date_format($field, \"%m\")";
			}
	elseif( preg_match('/^\/\d\d$/', $date) ){  # /01		
			list($d, $m)=preg_split("/\//", $date);
			$date_db="$m";
			$date_format="date_format($field, \"%m\")";
			}
	elseif( preg_match('/^\d\d\/\d\d\/$/', $date) ){  # 24/01/
			list($d, $m, $y)=preg_split("/\//", $date);
			$date_db="$m-$d";
			$date_format="date_format($field, \"%m-%d\")";
			}
	elseif( preg_match('/^\d\d\/\d\d$/', $date) ){  # 24/01
			list($d, $m)=preg_split("/\//", $date);
			$date_db="$m-$d";
			$date_format="date_format($field, \"%m-%d\")";
			}
	elseif( preg_match('/^\d\d\/*$/', $date) ){  # 24/
			list($d, $m)=preg_split("/\//", $date);
			$date_db="$d";
			$date_format="date_format($field, \"%d\")";
			}
	elseif( preg_match('/^\d\d$/', $date) ){  # 24
			$d=$date;
			$date_db="$d";
			$date_format="date_format($field, \"%d\")";
			}
	
	else{ $date_db=$date_format='';}
#############

#############################################
return array ($date_db, $date_format ); 
}

####################################################  Date_to_DateDB();
?>
