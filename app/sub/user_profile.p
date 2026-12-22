<?php
################################################################# User_profile($user_name, $MD5_password)
function User_profile($user_name, $MD5_password) {
	# Protected_MySQL_php: values go through '?' placeholders, escaped centrally — login can't be injected.
	$query="SELECT * FROM address WHERE address_username = ? AND MD5_password = ? ;";
	$result=Protected_MySQL_php( $query, array($user_name, $MD5_password) );  #echo "<br><br><b> $query </b> <br>\n";
	while ($line = mysqli_fetch_array($result, MYSQLI_ASSOC)) {
		foreach ($line as $key=>$value) {  $User_profile_hesh[$key]=$value;		}
		if( $User_profile_hesh[permission]>0 && $User_profile_hesh[permission]<9 )
		{ $Out=$User_profile_hesh; } else{ $Out=''; }
	}
return $Out;
}
################################################
?>