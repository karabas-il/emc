<?php 
############################################## action.p
#echo 'Text from action.p OK !!! <br>'; 
#### запись в таблицу из формы
#echo " action.p $open_tbl $action <br>\n";
 
 
#echo "0 $action from action.p<br>\n";

if( $action=='save'){
     require_once "./save_in_data.p";
	$rows=mysql_update($INPUT_to_db, $open_tbl, $ID_field, $ID_field_numb);  
	#echo " update $rows  rows.<br>\n";
	}
elseif( $action=='new'){ 
///////////////////////////////////////////////////////////////////////
		if( $open_tbl=='tbls' || $open_tbl=='fieldtbl'){
				######### создание новой таблицы || нового  столбца
				$last_id=$INPUT[$ID_field]=mysql_create( $open_tbl );		#echo "0 last_id $last_id  <br>\n";
				if($last_id<2){  $fieldtbl_eng=$INPUT['fieldtbl_eng']; 				
				$query00="SELECT fieldtbl_id FROM fieldtbl WHERE fieldtbl_eng LIKE '$fieldtbl_eng' ; ";    
																			#echo "<br>00 $query00<br>\n";
				$result0=mysql_func("$query00");
				$line0 = mysqli_fetch_array($result0, MYSQLI_ASSOC); 
				$last_id=$ID_field_numb=$line0['fieldtbl_id']; 								#echo "1 last_id $last_id  <br>\n";	
				}				
		}
		elseif( $open_tbl=='attach' ){
		########## приём файлов
		list($usec, $sec) = explode(" ", microtime());
		list($tmp, $u) = explode('.', $usec);
		$T=$sec.$u ;
		#print "<br><b> $usec, $sec, $tmp, $u ============ $T ================</b><br>";
		#list($tmp, $ext) = explode(".", $_FILES['userfile']['name'] );
		$name=$_FILES['userfile']['name'];
		$tmp_name=$_FILES['userfile']['tmp_name'];
		$path_info = pathinfo($name);
		$ext=$path_info['extension'];
		# --- allowed upload types: only extensions listed in the whitelist file may be uploaded. ---
		# The whitelist is a plain text file in the program's main directory ($dir), one extension per
		# line (lines starting with # are comments). Everything not listed (e.g. .php) is rejected.
		$ext = strtolower( trim($ext) );
		$allowed_types = array();
		$allowed_types_file = $dir.'/allowed_upload_types.txt';
		if( is_file($allowed_types_file) ){
			foreach( file($allowed_types_file) as $line ){
				$line = strtolower( trim($line) );
				if( $line!='' && substr($line,0,1)!='#' ){ $allowed_types[] = $line; }
			}
		}
		if( !in_array($ext, $allowed_types, true) ){ error( "Upload rejected: file type '$ext' is not allowed." ); }
		# --- end allowed upload types ---
		$file_name=$T.".".$ext;
		$new_name="$uploaddir/".$file_name;
		$INPUT_to_db['file_url_eng']=$INPUT_to_db['file_url_heb']=$file_name;
		#print " <b> $tmp_name : $file_name : $name </b><br>";
		$F_out=move_uploaded_file($tmp_name, $new_name);
		#print "<br><b>File upload === $F_out </b><br>";
		if($F_out==1){ $last_id=$ID_field_numb=mysql_insert($INPUT_to_db, $open_tbl); }
		##########/ приём файлов
		}
		else{ $last_id=mysql_insert($INPUT_to_db, $open_tbl); 	}
		/////////////////////////
		
	$action=='edit';
	$ID_field_numb=$INPUT[$ID_field]=$last_id;							#echo " Insert $ID_field_numb row.<br>\n";
	}
elseif( $action=='del'){ 
		$rows=mysql_del( $open_tbl, $ID_field_numb ); 
		}

##############################################/ action.p
?>
