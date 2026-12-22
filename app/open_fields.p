<?php 
### open_fields.p
#echo "1 open_fields.p:  $open_tbl <br> Fields: $Fields<br>";
#$action=$INPUT['action'];

if(  preg_match('/tbls/', $open_tbl)  and  $field1=='' and  $field2==''){  #echo " $action $open_tbl ====>>>> fields manualy <br>";
	$field1='menu_numb';
	$field2='name_tbls';
	$field3='tbls_title_eng';
	$field4='tbls_title_heb';
	$field5='field_id_tbls';
	$field6='tbls_img';
	$field7='tbls_permission';
}

if(  preg_match('/fieldtbl/', $open_tbl)  and  $field1=='' and  $field2==''){  #echo " $action $open_tbl ====>>>> fields manualy <br>";
	$field1='fieldtbl_name';
	$field2='fieldtbl_eng';
	$field3='name_tbls';
	$field4='select_eng';
	$field5='select_heb';
	$field6='fieldtbl_type';
	$field7='fieldtbl_permission';
}
if(  preg_match('/main/', $open_tbl)  and  $field1=='' and  $field2==''){  #echo " $action $open_tbl ====>>>> fields manualy <br>";
	$field1='number';
	$field2='type_main';
	$field3='manufactured';
	$field4='model_name_main';
	$field5='model_main';
	$field6='number';
	$field7='creator_name';
}
if(  preg_match('/address/', $open_tbl)  and  $field1=='' and  $field2==''){  #echo " $action $open_tbl ====>>>> fields manualy <br>";
	$field1='fullname_eng';
	$field2='permission';
	$field3='address_username';
	$field4='email';
	$field5='profile';
	$field6='country_residence';
	$field7='mobile';
}

if(  preg_match('/attach/', $open_tbl)  and  $field1=='' and  $field2==''){  #echo " $action $open_tbl ====>>>> fields manualy <br>";
	$field1='file_name_eng';
	$field2='file_name_heb';
	$field3='file_url_eng';
	$field4='attach_timestamp';
	$field5='number_list';
	$field6='not_delete';
	$field7='address_id';
}




###
 ?>