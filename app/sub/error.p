<?php
####################################################  error();
function error( $out_text ) {

echo '
<!DOCTYPE html>
<html>
<head>
<title> Main Table </title>
<meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
</head><body>
';


echo '';
echo " <center><br><br><br><br><font color=red size=4><b> Error ! </b></font><br>";
echo "<br><font color=red size=3> $out_text </font><br>";
echo " <br>";
echo " <br>";
echo " <br>";
echo " <br>";
echo " <br>";
echo " <br>";
echo " <br>";
echo " <br>";
echo " <center> <br>";

echo '';
echo '</body></html>';




exit;

}
####################################################  error();
?>

