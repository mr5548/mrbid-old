// JavaScript Document

function play(){ 
	var imgNum = 3;//배너이미지갯수, 변경시 위 btn1~ 위치 수정으로 적용 가능
	var currentCName = $("#rollingBanner ul li dl dt").has(".iconOn").attr("class");

	if(currentCName!=null){ 
		var cImg = $("."+currentCName).attr("class").slice(3,4);
		var fImg = 1+Number(cImg);
	}

	if(cImg<imgNum){
		$("#rollingBanner ul li dl dd#banner0"+cImg).fadeOut(1000);
		$("#rollingBanner ul li dl dd#banner0"+fImg).fadeIn(1000);
		$("#rollingBanner ul li dl dt.btn"+cImg+" a").removeAttr("class"); 
		$("#rollingBanner ul li dl dt.btn"+fImg+" a").attr("class","iconOn");
	}

	if(cImg==imgNum){
	$("#rollingBanner ul li dl dd#banner0"+cImg).fadeOut(1000);
	$("#rollingBanner ul li dl dd#banner01").fadeIn(1000);
	$("#rollingBanner ul li dl dt.btn"+cImg+" a").removeAttr("class"); 
	$("#rollingBanner ul li dl dt.btn1 a").attr("class","iconOn");
	}
}  

$(document).ready(function(){  

	$("a").each(function(){ this.hideFocus=true; });

	$("#rollingBanner ul li dl dd").hide();
	$("#rollingBanner ul li dl dd").css({position:"absolute",left:"0",top:"0"});
	$("#rollingBanner ul li dl dd#banner01 ").show();
	$("#rollingBanner ul li dl dt.btn1 a").attr("class","iconOn");  
	playImg = setInterval(play, 3000);

	// 클릭 이벤트
	$("#rollingBanner ul li dl dt a").click(function(){
		if($(this).attr("class") != "iconOn"){
			var fRollBanner = $(this).parent().attr("class").slice(3,4);
			$("#rollingBanner ul li dl dd").fadeOut(1000);
			$("#rollingBanner ul li dl dd#banner0"+fRollBanner).fadeIn(1000);
			$("#rollingBanner ul li dl dt a").removeAttr("class");
			$("#rollingBanner ul li dl dt.btn"+fRollBanner+" a").attr("class","iconOn");
			return false;
		}
	});

	// 마우스 이벤트
	$("#rollingBanner ul li dl dt a").hover(function(){ 
		clearInterval(playImg);
		},function(){ 
		playImg = setInterval(play, 2000);
	});
});