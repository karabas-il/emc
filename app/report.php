
<?php 

require_once "./variables.p";
require_once "./parameters.p";
require_once "./head_form.p";
################################################################ Report
#echo  "<br><br> action=$action , tofes=$tofes <br><br>" ; 

	if( preg_match("/report_01/", $tofes) ){ require "./report01.p"; }
elseif( preg_match("/report_02/", $tofes) ){ require "./report02.p"; }
elseif( preg_match("/report_03/", $tofes) ){ require "./report03.p"; }
elseif( preg_match("/report_04/", $tofes) ){ require "./report04.p"; }
elseif( preg_match("/report_05/", $tofes) ){ require "./report05.p"; }
elseif( preg_match("/report_06/", $tofes) ){ require "./report06.p"; }
elseif( preg_match("/report_07/", $tofes) ){ require "./report07.p"; }
elseif( preg_match("/report_08/", $tofes) ){ require "./report08.p"; }
elseif( preg_match("/report_09/", $tofes) ){ require "./report09.p"; }
elseif( preg_match("/report_10/", $tofes) ){ require "./report10.p"; } 
else{ require "./exit.p"; }


echo  "" ; 
echo  "<br><br>" ; 










echo  "<br><br><br><br><br><br>" ;

echo  "<br><br><br><br><br><br>" ; 

################################################################ Report
	echo  " </center> </body>" ; 
	require_once "./adds/calendar-js.p";    
	require_once "./adds/autocomplete.p";

?>
</html>

