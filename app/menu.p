

<center><table class=\"menu\"><tr>

<?php 
#####################################################################################################################
if( $open_tbl=='growth' &&  preg_match("/\w\w\w+/i", $row['growth_eng'])   ){ 
$growth_eng_new=$source_plant=$growth_eng=$row['growth_eng'];	
 # ихур от этого растения   10038RI0S000P032  ===>>> 10038RI1S032P001  ==>>>  10038RI2S032P001
list($head1, $tmp1 )=explode("S", $growth_eng_new);
$tmp1=preg_replace("/[a-zA-Z]$/iu", '', $tmp1);
list($mama1, $mama2 ) = explode("P", $tmp1);				#echo  " $mama1 ===== $mama2 <br>" ;

$head = substr($head1, 0, -1);								#echo  " head=$head<br>" ;
$last=substr($head1, -1);									#echo  " last=$last<br>" ;
$last++;													#echo  " last=$last<br>" ;
$head.=$last;

if($mama1=='000'){ $growth_eng_new=$head.'S'.$mama2.'P'; }else{ $growth_eng_new=$head.'S'.$mama1.'P'; } 
												#echo  " growth_eng_new = $growth_eng_new<br>" ;

$MENU_OUT.="<td><form  name=\"forma\" action=\"$dir_web/form.php\" method=\"post\" target=\"_blank\">
<input name=\"lang\" type=\"hidden\" value=\"$Lang\">
<input name=\"action\" type=\"hidden\"  value=\"new\">
<input name=\"tofes\" type=\"hidden\" value=\"$tofes\">
<input name=\"table\" type=\"hidden\" value=\"$open_tbl\">
<input name=\"username_login\" type=\"hidden\" value=\"$Username\">
<input name=\"MD5_password_login\" type=\"hidden\" value=\"$MD5_password\">
<input name=\"growth_eng_add_new\" type=\"hidden\" value=\"$growth_eng_new\">
<input name=\"source_plant\" type=\"hidden\" value=\"$source_plant\">
<button name=\"submit\" value=\"submit\" type=\"submit\">
<IMG src=\"$dir_web/img/growth1.png\" width=32 height=32 border=0 title=\"Create New cutting.\">
</button></form></td>";

# stem
}
#####################################################################################################################

foreach ($menu_numb as $tbl=>$num) {  $Manu_array[$num]=$tbl; }
ksort($Manu_array);
foreach ($Manu_array as $key=>$tbl) {     #echo " name_tbls $key => $tbl <br>";
# $tbls_id[] 
# $name_tbls[]  
# $tbls_timestamp[]  
# $field_id_tbls[]  
# $field_timestamp_tbls[]
# $tbls_img[]
# $tbls_title[]
# $tbls_permission[]

$tbls_permiss=$tbls_permission[$tbl];   #  $User_permission<=$tbls_permission
$ICO_tbls_img=$tbls_img[$tbl];
$Title=$tbls_title[$tbl];                 #echo " $User_permission <= $tbls_permiss $tbls_permiss <br>";

	if(  preg_match("/\w+/",  $tbl) &&  $User_permission<=$tbls_permiss && $tbls_permiss>1    ){
	
$MENU_OUT.=" 
<td>
	<form name=\"main_list\" action=\"$dir_web/main_list.php\" method=\"post\">
	<input name=\"lang\" type=\"hidden\" value=\"$Lang\">
	<input name=\"action\" type=\"hidden\" value=\"view\">
	<input name=\"table\" type=\"hidden\" value=\"$tbl\">
	<input name=\"username_login\" type=\"hidden\" value=\"$Username\">
	<input name=\"MD5_password_login\" type=\"hidden\" value=\"$MD5_password\">
	<BUTTON name=\"submit\" value=\"submit\" type=\"submit\">
	<IMG src=\"$dir_web/img/$ICO_tbls_img\" width=32 height=32  title=\"List of  '$tbl' table \">
	<br>$Title</BUTTON>
	</form>
</td>
";
	}
	
	
}
#####################################################################################################################
echo $MENU_OUT ; # вывод меню



 ?>

 <td>
<div  id="SubmenuButton0" data-hint="Open Sub Menu 
( Reports and Tools )"   style="display:'';">
<BUTTON onClick="SubmenuButton1.style.display=Submenu.style.display=''; SubmenuButton0.style.display='none';">
<IMG src="<?php echo $dir_web; ?>/img/submenu0.png" width=32 height=32></BUTTON></div>
<div  id="SubmenuButton1" data-hint="Close Sub Menu"   style="display:none;" >
<BUTTON onClick="SubmenuButton1.style.display=Submenu.style.display='none'; SubmenuButton0.style.display='';">
<IMG src="<?php echo $dir_web; ?>/img/submenu1.png" width=32 height=32  data-hint="Close Sub Menu"></BUTTON></div>
</td>
<td>
	<form name="main_list" action="<?php echo $dir_web; ?>/exit.php" method="post">
	<BUTTON name="submit" value="submit" type="submit">
	<IMG src="<?php echo $dir_web; ?>/img/exit.png" width=32 height=32  title="Exit from system."></BUTTON>
	</form>
</td>


</tr></table></center>

 

<center><table id="Submenu" style="display:none;" ><tr>

<td> 
 <form name="users" action="<?php echo $dir_web; ?>/report.php" method="post" target=_blank> 
 <input name="lang" type="hidden" value="<?php echo $lang; ?>">
 <input name="tofes" type="hidden" value="report_01">
 <input name="action" type="hidden"  value="view">
 <input name="user_password" type="hidden"  value="<?php echo $user_password; ?>"> 
 <input name="user_name" type="hidden"  value="<?php echo $user_name; ?>">
<BUTTON data-hint="General Statistics"> Report 1 </BUTTON></form>
</td>
<td> 
 <form name="users" action="<?php echo $dir_web; ?>/report.php" method="post" target=_blank> 
 <input name="lang" type="hidden" value="<?php echo $lang; ?>">
 <input name="tofes" type="hidden" value="report_02">
 <input name="action" type="hidden"  value="view">
 <input name="user_password" type="hidden"  value="<?php echo $user_password; ?>"> 
 <input name="user_name" type="hidden"  value="<?php echo $user_name; ?>">
<BUTTON data-hint="Report 2"> Report 2 </BUTTON></form>
</td>
<td> 
 <form name="users" action="<?php echo $dir_web; ?>/report.php" method="post" target=_blank> 
 <input name="lang" type="hidden" value="<?php echo $lang; ?>">
 <input name="tofes" type="hidden" value="report_03">
 <input name="action" type="hidden"  value="view">
 <input name="user_password" type="hidden"  value="<?php echo $user_password; ?>"> 
 <input name="user_name" type="hidden"  value="<?php echo $user_name; ?>">
<BUTTON data-hint="Report 3"> Report 3 </BUTTON></form>
</td>
<td> 
 <form name="users" action="<?php echo $dir_web; ?>/report.php" method="post" target=_blank> 
 <input name="lang" type="hidden" value="<?php echo $lang; ?>">
 <input name="tofes" type="hidden" value="report_04">
 <input name="action" type="hidden"  value="view">
 <input name="user_password" type="hidden"  value="<?php echo $user_password; ?>"> 
 <input name="user_name" type="hidden"  value="<?php echo $user_name; ?>">
<BUTTON data-hint="Report 4"> Report 4 </BUTTON></form>
</td>
<td> 
 <form name="users" action="<?php echo $dir_web; ?>/report.php" method="post" target=_blank> 
 <input name="lang" type="hidden" value="<?php echo $lang; ?>">
 <input name="tofes" type="hidden" value="report_05">
 <input name="action" type="hidden"  value="view">
 <input name="user_password" type="hidden"  value="<?php echo $user_password; ?>"> 
 <input name="user_name" type="hidden"  value="<?php echo $user_name; ?>">
<BUTTON data-hint="Report 5"> Report 5 </BUTTON></form>
</td>
<td> 
 <form name="users" action="<?php echo $dir_web; ?>/report.php" method="post" target=_blank> 
 <input name="lang" type="hidden" value="<?php echo $lang; ?>">
 <input name="tofes" type="hidden" value="report_06">
 <input name="action" type="hidden"  value="view">
 <input name="user_password" type="hidden"  value="<?php echo $user_password; ?>"> 
 <input name="user_name" type="hidden"  value="<?php echo $user_name; ?>">
<BUTTON data-hint="Report 6"> Report 6 </BUTTON></form>
</td>
<td> 
 <form name="users" action="<?php echo $dir_web; ?>/report.php" method="post" target=_blank> 
 <input name="lang" type="hidden" value="<?php echo $lang; ?>">
 <input name="tofes" type="hidden" value="report_07">
 <input name="action" type="hidden"  value="view">
 <input name="user_password" type="hidden"  value="<?php echo $user_password; ?>"> 
 <input name="user_name" type="hidden"  value="<?php echo $user_name; ?>">
<BUTTON data-hint="Report 7"> Report 7 </BUTTON></form>
</td>
<td> 
 <form name="users" action="<?php echo $dir_web; ?>/report.php" method="post" target=_blank> 
 <input name="lang" type="hidden" value="<?php echo $lang; ?>">
 <input name="tofes" type="hidden" value="report_08">
 <input name="action" type="hidden"  value="view">
 <input name="user_password" type="hidden"  value="<?php echo $user_password; ?>"> 
 <input name="user_name" type="hidden"  value="<?php echo $user_name; ?>">
<BUTTON data-hint="Report 8"> Report 8 </BUTTON></form>
</td>
<td> 
 <form name="users" action="<?php echo $dir_web; ?>/report.php" method="post" target=_blank> 
 <input name="lang" type="hidden" value="<?php echo $lang; ?>">
 <input name="tofes" type="hidden" value="report_09">
 <input name="action" type="hidden"  value="view">
 <input name="user_password" type="hidden"  value="<?php echo $user_password; ?>"> 
 <input name="user_name" type="hidden"  value="<?php echo $user_name; ?>">
<BUTTON data-hint="Report 9"> Report 9 </BUTTON></form>
</td>
<td> 
 <form name="users" action="<?php echo $dir_web; ?>/report.php" method="post" target=_blank> 
 <input name="lang" type="hidden" value="<?php echo $lang; ?>">
 <input name="tofes" type="hidden" value="report_10">
 <input name="action" type="hidden"  value="view">
 <input name="user_password" type="hidden"  value="<?php echo $user_password; ?>"> 
 <input name="user_name" type="hidden"  value="<?php echo $user_name; ?>">
<BUTTON data-hint="Report 10"> Report 10 </BUTTON></form>
</td>




</tr>
</table></center>




