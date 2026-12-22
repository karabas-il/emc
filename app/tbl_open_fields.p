<?php 
###
$SCRIPT=basename(__FILE__);
$ADD_LEFT_JOIN='';
$select_tbls[]=$open_tbl;
$Fields='';

################# определение связаных таблиц по _id  и добавление их в запрос
$open_tbl_tmp=${$open_tbl};
foreach($tables_on_db as $key=>$tabl){

	#if($tabl!=$open_tbl && $tabl!='fieldtbl' && $tabl!='tbls'){
	if($tabl!=$open_tbl && $open_tbl!='tbls'){   
		foreach( ${$tabl} as $field11=>$table11){ #echo "$field11==$table11 >>>>> ";
		foreach( $open_tbl_tmp as $field22=>$table22){  #echo "$field22==$table22 <br>";
		
	######### проверка
	### по всем таблицам
	#if(  $field11==$field22 && preg_match("/_id$/", $field22 ) && ( $field_id_tbls[$open_tbl]==$field22 || $field_id_tbls[$table11]==$field11)    )
	### по всем таблицам вверх по иерархии
	if(  $field11==$field22 && preg_match("/_id$/", $field22 ) &&  $field_id_tbls[$open_tbl]!=$field22 && $field_id_tbls[$table11]==$field11    )
		{
				#echo "<b> $field11==$field22 _________id= $field22  $table11 </b><br>";
				# Ограничение доступа к связям между таблицами
				#if( $field11=='address_id' && $User_profile_hesh[permission]>2 ){  }else{
				#$select_tbls[]=$table11; #unset($open_tbl_tmp[$field22]);
				$ADD_LEFT_JOIN.=" LEFT JOIN $table11  ON ($open_tbl.$field22=$table11.$field11) \n";
				#}
			}
	######### проверка
			
		}
	}
	}
}                 #echo "<b> $ADD_LEFT_JOIN  </b><br>";
#################/ определение связаных таблиц по _id  и добавление их в запрос

################# создание общей части тега селект $Option 
foreach ($select_tbls as $key=>$tabl){ #echo "<b> === $tabl ===</b><br>";

$tbl_head=$tbls_title_head[$tabl];
$Option.="<optgroup label=\"$tbl_head\">\n";

	foreach( ${$tabl} as $field=>$table){ #echo "<b> === $field => $table ===</b><br>";
	$T1=0;
		#foreach($Synonims_id_eng as $field0=>$field_syn){ if($field==$field_syn){ $T1=1;} }
		#foreach($Synonims_id_heb as $field0=>$field_syn){ if($field==$field_syn){ $T1=1;} }

		# формирование общей чести тега select
			if( $T1==0 && !preg_match("/_id$/", $field) ){
		$X=$Obj_Field[$field]->name_db;  #echo "X <b> $X </b><br>";
		$field_head=$Obj_Field[$X]->fieldtbl_head; #echo "$field ====>>>> $field_head <br>";
		$Option.="<option value=\"$X\">$field_head</option>\n";
			}
	}
}
#################/ создание общей части тега селект $Option 
#echo "2-0 open_tbl:  $open_tbl <br> Fields: $Fields<br>";
require "./open_fields.p";
#echo "2-1 open_tbl:  $open_tbl <br> Fields: $Fields<br>";
$action=$INPUT['action']; 			#   list|view
################# создание строки запрашиваемых столбцов с именами таблиц $Fields 
if( preg_match('/list|view/', $action) and ( $field1 != '' || $field2 != '' || $field3 != '' 
	|| $field4 != '' || $field5 != '' || $field6 != '' || $field7 != '' ) ){
	
if( $field1 != '' ){ $Fields.=$Obj_Field[$field1]->table_name .".$field1, "; }
if( $field2 != '' ){ $Fields.=$Obj_Field[$field2]->table_name .".$field2, "; }
if( $field3 != '' ){ $Fields.=$Obj_Field[$field3]->table_name .".$field3, "; }
if( $field4 != '' ){ $Fields.=$Obj_Field[$field4]->table_name .".$field4, "; }
if( $field5 != '' ){ $Fields.=$Obj_Field[$field5]->table_name .".$field5, "; }
if( $field6 != '' ){ $Fields.=$Obj_Field[$field6]->table_name .".$field6, "; }
if( $field7 != '' ){ $Fields.=$Obj_Field[$field7]->table_name .".$field7, "; }
$Fields=substr($Fields, 0, -2);
}
else{
######################## или динамическое определение начальных колонок
#echo "1-2 open_tbl:  $open_tbl <br>1 Fields: $Fields<br>";

	if($open_tbl!=''){ 
		$i=0; $Fields='';
		foreach( ${$open_tbl} as $field=>$table){ 
		
		$tbl_tmp_f=$Obj_Field[$field]->table_name;

				if( $i<7 && $field!='' && $field!=$ID_field && ( !preg_match('/_id$/', $field) ||  $tbl_tmp_f!=$open_tbl ) ){ $Fields.="$open_tbl.$field, "; $i++;}
				#echo "2 open_tbl:  $open_tbl <br>2 Fields: $Fields<br>";
		}
		$Fields=substr($Fields, 0, -2);
	}

}
#################/ создание строки запрашиваемых столбцов с именами таблиц $Fields


###
 ?>
 







