<?php  
###################################################
## <input name="data_field0" type="text" id="taxon" value="">

echo "
<script type=\"text/javascript\">
\$(document).ready(function(){
var  result ;
function liFormat (row, i, num) {
       if(row[1]==null){ result = row[0]; }
                   else{ result = row[0] + ' ' + row[1]; }
	return result;
}
";



##    $list_JS_id[]
foreach ($list_JS_id as $key=>$field_name){  


echo "
// autocomlete $key
\$(\"#$field_name\").autocomplete(
'$autocomlete_script' + 
'?field=$field_name' +
'&table=$open_tbl' +
'&Lang=$Lang' +
'&username_login=$Username' +
'&MD5_password_login=$MD5_password' +
'&', {
	delay:10,
	minChars:2,
	matchSubset:1,
	autoFill:true,
	matchContains:1,
	cacheLength:10,
	selectFirst:true,
	formatItem:liFormat,
	maxItemsToShow:20
}); 
// end autocomlete $key

";




}
##/    $list_JS_id[]
echo "
});
 </script> 
";


####################################################
?>