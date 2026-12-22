

<?php  

require_once "./variables.p";



require_once "./head_form.p";


echo  "<br><br><br><br><center>
<form name=\"partners_list\" action=\"$dir_web/main_list.php\" method=\"post\">
<input name=\"lang\" type=\"hidden\" value=\"$Lang\">
<input name=\"action\" type=\"hidden\" value=\"list\">
<input name=\"table\" type=\"hidden\" value=\"$open_tbl\">
<input name=\"username\" type=\"hidden\" value=\"$INPUT[username]\">
<input name=\"MD5_password\" type=\"hidden\" value=\"$MD5_password\">
<table><tr>
<td>username:</td>
<td><input name=\"username_login\" type=\"text\" value=\"$INPUT[username]\"></td>
<td>:username</td>
<tr></tr>
<td>password:</td>
<td><input name=\"password_login\" type=\"password\" value=\"$password\"></td>
<td>:password</td>
<tr></tr>
<td>lang:</td>
<td><select name=\"lang\">
<option value=''></option>
<option value='heb'>Hebrew</option>
<option value='eng'>English</option>
</select></td>
<td>:lang</td>
<tr></tr>
<td></td>
<td><BUTTON name=\"submit\" value=\"submit\" type=\"submit\"> send </BUTTON><br>\n</td>
<td></td>
</tr></table>
</center>\n";
 ?>
 
<br><br>
</body>
</html>