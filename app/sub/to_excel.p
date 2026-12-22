
<?php
####################################################  to_exel();
function to_exel( $for_exel ) {
global $xls_tmp;

#require 'php-export-data.class.php';
require "php-export-data/php-export-data.class.p"; # php-export-data\php-export-data.class.php
############### имя для нового файла Excel и удаление старых
list($usec, $sec) = explode(" ", microtime());
list($tmp, $u) = explode('.', $usec);
$file_xls_name=$sec.$u.'.xls' ;
$file_xls_name_full=$xls_tmp."/".$file_xls_name ;
$e=$sec-3600; $e=$e.$u;
############################################ удаление старых временных файлов Excel xls_tmp
$handle = opendir($xls_tmp);
while(false !== ($readdir = readdir($handle))){
	if($readdir != '.' && $readdir != '..'){
		list($f, $ext) = explode(".", $readdir );
		if( $f<$e){ unlink( "$xls_tmp/$readdir" ); 	}
	}			
}
closedir($handle);
############################################ /удаление старых временных файлов Excel


 $excel = new ExportDataExcel('file');
 $excel->filename = "$file_xls_name_full";	
 $excel->initialize();										#echo "==================file_xls_name = $file_xls_name = $file_xls_name_full<br>" ;
#$excel = new ExportDataExcel('file', '$file_xls_name_full');						

foreach ( $for_exel as $row ) {
	$excel->addRow($row);
	 #foreach ($row as $key=>$value){ echo "file_xls_name = $key=> $value<br>" ;	}
}
$excel->finalize();

return $file_xls_name ;

}
####################################################  to_exel();
?>

