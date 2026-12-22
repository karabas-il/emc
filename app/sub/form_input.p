<?php
####################################################  form_input();
function form_input($field, $field_head, $tage_input) {

global $Lang;
global $Obj_Field;

if( $Lang=='heb'){ $title=$Obj_Field[$field]->title_heb; }
else{ $title=$Obj_Field[$field]->title_eng; }
if( $title!=''){ $Title="data-hint=\"$title\""; }else{ $Title='';}

if( $tage_input=='' ){ $field_head=$Title=$tage_input=''; }
#########################

$fieldset_input="
<table class=\"form_input_field\">
<tr><td class=\"form_input_field\"> $field_head </td></tr>
<tr><td class=\"form_input_field\" $Title >$tage_input </td></tr>
</table>";
#############

#############################################
return $fieldset_input; 
}

####################################################  form_input();
?>
