<?php
####################################################  mysql_func(); 
function mysql_func( $query ) {
																#echo "mysql_func(); $query<br>\n";
global $link_DB;
///////////////////////////////////////////////////////////////////////////////////////////////////////////////
//if( !$link_DB ){ 
//	global $mysql;
//	$host=$mysql[host];
//	$user=$mysql[user];
//	$password=$mysql[password];
//	$database=$mysql[database];								#echo " 1 $host, $user, $password, $database<br>";
//	// Соединяемся, выбираем базу данных
//	$link_DB=mysqli_connect( $host, $user, $password, $database ) or die( mysqli_connect_error() );  	#echo "mysql_func(); Connect! <br>\n"; 
//	if (mysqli_connect_errno()) { printf("Connect failed: %s\n", mysqli_connect_error()); exit();}
//	mysqli_query("set character_set_client=utf8"); 
//	mysqli_query("set character_set_database=utf8"); 
//	mysqli_query("set character_set_connection=utf8"); 
//	mysqli_query("set character_set_results=utf8"); 
//	mysqli_query("set collation_connection=utf8_general_ci");	
//}						
///////////////////////////////////////////////////////////////////////////////////////////////////////////////
if(!preg_match("/(^select|^show)/i",  $query)){ to_log( $query ); } 
// Выполняем SQL-запрос
$result_from_DB=mysqli_query( $link_DB, "$query" ) or die( mysqli_error());
// выбор нужного ответа сервера
if( preg_match("/insert/i",  $query))	{  $out_after_request=mysqli_insert_id($link_DB); }
#elseif( preg_match("/(update|delete)/i",  $query) )	{  $out_after_request=mysqli_affected_rows($link_DB); }
else{ $out_after_request=$result_from_DB; }													

return $out_after_request;
/////////////////////////////////////////////////////////////////////////////////////////////////////////////////


}
####################################################  mysql_func();


####################################################  Protected_MySQL_php( $query, $params )
# Central protected query (PHP analogue of the Perl Protected_MySQL).
# '?' placeholders in $query are replaced, in order, by the escaped values from $params.
# Only VALUES go through placeholders; table/column names must be validated against the schema separately.
function Protected_MySQL_php( $query, $params = array() ) {
	global $link_DB;
	if( empty($params) ){ return mysql_func( $query ); }
	$parts = explode('?', $query);
	$out = $parts[0];
	$n = count($params);
	for( $i=0; $i<$n; $i++ ){
		$out .= "'".mysqli_real_escape_string( $link_DB, $params[$i] )."'";
		if( isset($parts[$i+1]) ){ $out .= $parts[$i+1]; }
	}
	return mysql_func( $out );
}
####################################################  Protected_MySQL_php();
?>