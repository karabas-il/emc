<?php
####################################################  test_data_for_DB();
function test_data_for_DB( $field, $value ) {

$out='';
global $User_profile_hesh;
global $Obj_Field;
$Field_type_db=$Obj_Field[$field]->type_db; 

		# Removed: a second copy of the quote/semicolon/backslash stripping that corrupted real data.
		# Values are escaped in queries via Protected_MySQL_php / db_esc, so they stay intact and safe.


    if( preg_match("/(int|decimal)/i",  $Field_type_db) ){ if($value>0||$value<0){$out=$value;}else{$out=0;} } # сделать проверку числа
elseif( preg_match("/date/i", $Field_type_db) ){ $out=Date_to_DB($value); } # сделать конвертацию формата даты
elseif( preg_match("/text/i", $Field_type_db) ){ $out=Date_to_DB($value); } # сделать конвертацию формата даты
else{ $out=$value; }



#echo " $field ===>>> $value ----- $Field_type_db <br>\n";
#echo " out =  $out <br>\n";

return $out;
}
####################################################  test_data_for_DB();
?>