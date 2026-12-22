<?php
####################################################  linked_files();
function linked_files( $number, $str ) {
	
 global $attach_web;
 $number = trim($number);
 $number=preg_replace("/(M$|F$|H$)/i", '', $number);				   #echo  "<br>$number <br><br>";
 
if( preg_match("/\w\w\w+/i", $number) ){ $ADD0=" number_list LIKE '%$number%' ";  }else{ $ADD0=''; }
if( preg_match("/\w\w\w+/i", $str) ){ $ADD1=" file_name_eng LIKE '%$str%' "; }  else{ $ADD1=''; }

	if( $ADD0!='' && $ADD1!='' ){ $WHERE="WHERE $ADD0 OR $ADD1"; }
elseif( $ADD0!='' && $ADD1=='' ){ $WHERE="WHERE $ADD0"; }
elseif( $ADD0=='' && $ADD1!='' ){ $WHERE="WHERE $ADD1"; }
else{ $WHERE=''; }
	
	if( $WHERE!='' ){
	$request="SELECT * FROM attach $WHERE ;";  							#echo  "<br>$request <br><br>";
	$result1=mysql_func("$request");
############# поиск файла и создание линка на него	
	while ($row_file = mysqli_fetch_assoc($result1)) 
	{
	$file_name_eng=$row_file['file_name_eng'];
	$file_url_eng=$row_file['file_url_eng'];
	$number_list=$row_file['number_list'];								#echo  "<br>number_list == $number_list<br>";
	$tmp=0;
###########################
if(	$str==$file_name_eng ){ $tmp=1;
}else{
	$links = explode ("\n",$number_list);							
    foreach ($links as $key=>$value) {	
		$value = trim($value);
		#$pos = strpos($value, $number);
		if(  preg_match("/^$number$/i", $value) ){  $tmp=2; } 
#echo  "\n $file_name_eng search file: $number ??== $key $value tmp = $tmp \n<br>\n";
		}	}
###########################
if( $tmp>0){ $link_to_attach.="<a href=\"$attach_web/$file_url_eng\" target=_blank > Download: $file_name_eng </a><br> "; }

	}
############# поиск файла и создание линка на него	
}

return $link_to_attach ;
}
####################################################  linked_files();
?>

