<?php
####################################################  test_create_name();
# Validate a user-supplied SQL identifier (a NEW table or column name).
# An identifier can't be escaped like data, so it must match a strict format instead.
# Returns a safe, standards-valid name, or '' when the input can't be a valid identifier.
function test_create_name( $str ) {
	$str = strtolower( trim($str) );
	$str = str_replace(' ', '_', $str);
	$str = preg_replace("/[^a-z0-9_]/", '', $str);          # keep only safe characters
	# must start with a letter and be 1..63 chars (valid even unquoted, and not a bare number)
	if( !preg_match('/^[a-z][a-z0-9_]{0,62}$/', $str) ){ return ''; }
	# reject reserved words: this engine uses field names unquoted (SET $field=?, ORDER BY ...),
	# so a reserved word would break those queries even though CREATE would accept it.
	$reserved = array('select','insert','update','delete','from','where','table','tables','order',
		'group','by','index','key','keys','column','columns','drop','alter','create','join','inner',
		'left','right','outer','union','and','or','not','null','default','primary','unique','int',
		'integer','varchar','char','date','datetime','timestamp','text','decimal','add','set','values',
		'into','as','on','desc','asc','like','limit','distinct','having','count','sum','min','max');
	if( in_array($str, $reserved, true) ){ return ''; }
	return $str;
}
####################################################  test_create_name();
?>
