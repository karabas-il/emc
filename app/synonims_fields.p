<?php 
############################################## synonims_fields.p

#################################### блок замены столбцов на их синонимы из других таблиц		
foreach($Obj_Field as $field=>$obj){
		$table=$Obj_Field[$field]->name_tbls;
####################################
	# замена столбцов _id на их синоним=второй столбец в таблице.
	if( preg_match("/_id$/", $field) && preg_match("/\w+/", $table) ){ 
	
	list($a, $b, $c, $field_id_synonim_eng, $field_id_synonim_heb)=create_select_tag_id_field( $field, $table );
				$Obj_Field[$field]->select_to_db=$a;
				$Obj_Field[$field]->select_eng=$b;
				$Obj_Field[$field]->select_heb=$c;
				#if( $field=='tbls_id'){ $Obj_Field[$field]->fieldtbl_type='select'; }else{$Obj_Field[$field]->fieldtbl_type='int';}
				$Obj_Field[$field]->fieldtbl_type='select';
				#$Obj_Field[$field]->type_db='varchar';
				$Obj_Field[$field]->type_db='int';
				## столбцы-синонимы для столбцов _id
				$Synonims_id_eng[$field]=$field_id_synonim_eng;
				$Synonims_id_heb[$field]=$field_id_synonim_heb;
				if( $Lang=='heb')
				{ $Obj_Field[$field]->fieldtbl_head=$Obj_Field[$field_id_synonim_heb]->fieldtbl_head; 
				  $Obj_Field[$field]->select=$Obj_Field[$field]->select_heb;
				  $Synonims_id[$field]=$field_id_synonim_heb; }
				else
				{ $Obj_Field[$field]->fieldtbl_head=$Obj_Field[$field_id_synonim_eng]->fieldtbl_head;
				  $Obj_Field[$field]->select=$Obj_Field[$field]->select_eng;
				  $Synonims_id[$field]=$field_id_synonim_eng; }
		
	}
######
 }
######################################################################
########################### принудительная связь столбцов.
		list ($Obj_Field, $Synonims_id) = synonim( 'confirm_user_main', 'address_id' ); # столбец confirm_user_main такой-же как address_id
		#list ($Obj_Field, $Synonims_id) = synonim( 'Multi_user', 'address_id' ); # Multi_user  такой-же как address_id
		list ($Obj_Field, $Synonims_id) = synonim( 'file_author', 'address_id' ); # file_author  такой-же как address_id
		#list ($Obj_Field, $Synonims_id) = synonim( 'depositor_name', 'address_id' ); # depositor_name  такой-же как address_id
		#list ($Obj_Field, $Synonims_id) = synonim( 'plant_taxon', 'taxon_id' ); # 
		#list ($Obj_Field, $Synonims_id) = synonim( 'line_code', 'cann_lines_id' );  # cann_lines_id
		list ($Obj_Field, $Synonims_id) = synonim( 'creator_name', 'address_id' ); # столбец creator_name такой-же как address_id	

		
		list ($Obj_Field, $Synonims_id) = synonim( 'input_user', 'address_id' ); #
		
		
		### или если это не столбцы _id
		# пример   list ($Obj_Field, $Synonims_id) = synonim( 'room_name4', 'room_name' );
	
		# или так...	
		$Obj_Field['tbls_permission']->select_to_db=$Obj_Field['permission']->select_to_db;
		if( $Lang=='heb'){ $Obj_Field['tbls_permission']->select=$Obj_Field['permission']->select_heb; }
		else{ $Obj_Field['tbls_permission']->select=$Obj_Field['permission']->select_eng; }
		$Obj_Field['tbls_permission']->type_db='select';
		
####  локальная функция по принудительному установлению синонимов столбцов
#####################################################     list ($Obj_Field, $Synonims_id) = synonim( $field_to, $field_from );
function synonim( $field_to, $field_from ) {

		global $Lang;
		global $Obj_Field;
		global $Synonims_id;
	$table=$Obj_Field[$field_from]->table_name; 
	
	if( preg_match("/_id$/", $field_from) && preg_match("/\w+/", $table) ){ ###
	
list($a, $b, $c, $field_id_synonim_eng, $field_id_synonim_heb)=create_select_tag_id_field( "$field_from", "$table" );
				$Obj_Field[$field_to]->select_to_db=$a;
				$Obj_Field[$field_to]->select_eng=$b;
				$Obj_Field[$field_to]->select_heb=$c;
				#$Obj_Field[$field_to]->fieldtbl_type='select';
				$Obj_Field[$field_to]->type_db='multi';
				## столбцы-синонимы для столбцов /confirm/ /user/
				$Synonims_id_eng[$field_to]=$field_id_synonim_eng;
				$Synonims_id_heb[$field_to]=$field_id_synonim_heb;  # echo "  $field_to ===== $field_id_synonim_eng  $field_id_synonim_heb <br>";
				if( $Lang=='heb')
				{ $Obj_Field[$field_to]->select=$Obj_Field[$field_to]->select_heb; 
				  $Synonims_id[$field_to]=$field_id_synonim_heb; }
				else
				{ $Obj_Field[$field_to]->select=$Obj_Field[$field_to]->select_eng; 
				  $Synonims_id[$field_to]=$field_id_synonim_eng; }
				  #echo "  $field_to ===== $Synonims_id[$field_to] <br>";			  
	}  ###
			else{
		$Obj_Field[$field_to]->select_to_db=$Obj_Field[$field_from]->select_to_db;
		$Obj_Field[$field_to]->select_eng=$Obj_Field[$field_from]->select_eng;
		$Obj_Field[$field_to]->select_heb=$Obj_Field[$field_from]->select_heb;
		$Obj_Field[$field_to]->title_eng=$Obj_Field[$field_from]->title_eng;
		$Obj_Field[$field_to]->title_heb=$Obj_Field[$field_from]->title_heb;
		if( $Lang=='heb')
			{
			$Obj_Field[$field_to]->select=$Obj_Field[$field_to]->select_heb;  
			}
			else
			{ 
			$Obj_Field[$field_to]->select=$Obj_Field[$field_to]->select_eng;  
			}
	}
	
return array ($Obj_Field, $Synonims_id) ;      #      list ($Obj_Field, $Synonims_id) = synonim( $field_to, $field_from );
}
##################################################### /    list ($Obj_Field, $Synonims_id) = synonim( $field_to, $field_from );

##############################################/ synonims_fields.p
?>