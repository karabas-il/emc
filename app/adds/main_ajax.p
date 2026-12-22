<!--  main_ajax.p  --> 

 
<script type="text/javascript">
<!--
// Скрипт для отправки запросов на сервер без обновления страницы методом POST.
// Author: PHP-DIRECTOR <black.ru>
// getInputValue and encodeForm by Sardar <sardar.ru>
// Протестировано в IE 6.0, FireFox 1.0, Opera 8.01
function createRequestObject() {
  if (window.XMLHttpRequest) return new XMLHttpRequest();
  try {
    return new ActiveXObject('Msxml2.XMLHTTP');
  } catch(e) {
    return new ActiveXObject('Microsoft.XMLHTTP');
  }
}

function callServer(form_id) { 
//   alert("id =" + form_id);
ReLoad("<?php echo $ajax_script; ?>", encodeForm(document.getElementById(form_id)));
   };
   
function Del_Accnumb(del_id) { 
//   alert("id =" + del_id);
ReLoad("<?php echo $ajax_script; ?>", encodeForm(document.getElementById(del_id)));
   };

function ReLoad(url ,data) {
 var Req = createRequestObject();
 Req.onreadystatechange = function(){if(Req.readyState==4&&Req.status==200) { out_server(Req.responseText); }};
 Req.open('POST',url,true);
 Req.setRequestHeader("Content-Type","application/x-www-form-urlencoded; charset=UTF-8\"");
 Req.send(data);
}

function out_server(d) { 
document.getElementById('result1').innerHTML=d;   //   где показывать ответ сервера=result1
document.getElementById('result2').innerHTML=d;   //   где показывать ответ сервера=result1
setTimeout( function() { clean_out() }, 1000);    //  запуск очистки ответа
}  
function clean_out() { document.getElementById('result1').innerHTML='';   } //   очистка ответа

function encodeForm(form) {
  if(!form||!form.elements) throw "encodeForm: error, argument is not a FORM";
  var ret=[], el;
  for(var i=0; i<form.elements.length; i++) {     ret[ret.length]=getInputValue(form.elements[i]);  }
  return ret.join("&");
}

function getInputValue(inp)
 {
  if(inp.type=="select-multiple" || inp.type=="select-one")          //collection of select
   { var ret=[];
     var y=0;
    for(var i=0; i<inp.options.length; i++){
      if(inp.options[i].selected) { y++;
       ret[ret.length]=(inp.options[i].value? encodeURIComponent(inp.name)+"=":"")+encodeURIComponent(inp.options[i].value);
           }    }
    if(y==0){ ret[ret.length]=inp.options[0].value? encodeURIComponent(inp.name)+"=":"";
            }
    return ret.join("&");
  } 
  else if(inp.type== "checkbox")  //collection of checkbox
         { if(inp.checked) { return (inp.name? encodeURIComponent(inp.name)+"=":"")+encodeURIComponent(inp.value); }
          else{ return (inp.name? encodeURIComponent(inp.name)+"=":"");  }
          }
  else { 
        return (inp.name? encodeURIComponent(inp.name)+"=":"")+encodeURIComponent(inp.value);
         }
}
//-->
</script>  