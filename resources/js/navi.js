/*******************************************************************************
 Top Navi JS
*******************************************************************************/
// 태그 보이기
 function show(id){
	if(id == '1'){
		document.getElementById("menu_control_1").style.display ="";
		document.getElementById("menu_control_2").style.display ="none";
		document.getElementById("menu_control_3").style.display ="none";
		document.getElementById("menu_control_4").style.display ="none";
	}else if(id == '2'){
		document.getElementById("menu_control_1").style.display ="none";
		document.getElementById("menu_control_2").style.display ="";
		document.getElementById("menu_control_3").style.display ="none";
		document.getElementById("menu_control_4").style.display ="none";
	}else if(id == '3'){
		document.getElementById("menu_control_1").style.display ="none";
		document.getElementById("menu_control_2").style.display ="none";
		document.getElementById("menu_control_3").style.display ="";
		document.getElementById("menu_control_4").style.display ="none";
	}

 }


function hide(){
		document.getElementById("menu_control_1").style.display ="none";
		document.getElementById("menu_control_2").style.display ="none";
		document.getElementById("menu_control_3").style.display ="none";

}
