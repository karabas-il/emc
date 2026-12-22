<?php
#################################################### 

#####################

$HTML_OUT.= "

<table border=\"0\" style=\"width:99%;\" >
<tr>

<td width=25% style=\"vertical-align: top;\">
<b> $User_profile_hesh[fullname_eng] </b><br>
 $User_permission_head <br>
<br>
<br>
<font size=1 color=midnightblue >Feedback :</font><font size=1 color=red id=result2 ></font>
</td>

<td width=25% style=\"vertical-align: top;\">
<textarea class=\"list\" name=\"field8_data\" style=\" height: 300px ; \">$field8_data</textarea>
</td>

<td width=25% style=\"vertical-align: top;\">
<select class=\"list\" name=\"field8\">
<option selected value=\"$field8\">$field_head8</option>
$Option</select>
<br>
<br>
	<a href=\"$dir_web/xls_tmp/$xls_file_name\"><img src=\"img/excel.png\"  width=\"32\" height=\"32\" alt=\"Exel\"></a>
<br>
<IMG src=\"@@WEB@@/img/logo_150x150.png\" >
<br>
</td>

<td width=25% style=\"vertical-align: top;\">
<select class=\"list\" name=\"limit\">
<option selected value=\"$limit\">$limit</option>
$option_limit</select>
<br>
<select class=\"list\" name=\"REVERS\">
<option selected value=\"$REVERS\">$REVERS</option>
$option_REVERS</select>
<br>
<select class=\"list\" name=\"lang\">
<option value='$Lang'>Language</option>
<option value='heb'>Hebrew</option>
<option value='eng'>English</option>
</select>
<br>
<br>
<br>
<br>
<BUTTON class=\"list\"  type=\"submit\"> Search </BUTTON>
<br>
</td>

  </tr>
</table>
			
			
			
			
			
			";
####################################################
?>




<?php
####################################################







####################################################
?>