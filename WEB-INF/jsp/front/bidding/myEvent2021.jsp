<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/WEB-INF/jsp/common/layout/includeCommon.jsp" %>
<%--
/**
 * 이벤트(가입회원사 주식룰렛)
 * @since 2021.10.18
 * @version 1.0
 * @see
 * <pre>
 *  == 개정이력(Modification Information) ==
 *   수정일      		수정자           수정내용
 *  -------    		--------    ---------------------------
 *  2021.09.16 
 
 * </pre>
 */
--%>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
	<jsp:include page="/WEB-INF/jsp/common/layout/includeFrontHead.jsp" />
	
	<!-- <link rel="stylesheet" href="http://maxcdn.bootstrapcdn.com/bootstrap/3.3.5/css/bootstrap.min.css"/> -->
	<script src="http://maxcdn.bootstrapcdn.com/bootstrap/3.3.5/js/bootstrap.min.js"></script>
	<script src="/resources/js/Winwheel.js"></script>
    <script src="http://cdnjs.cloudflare.com/ajax/libs/gsap/latest/TweenMax.min.js"></script>
   
</head>

<body>
<div id="index" class="Layout01">
	<!--[Top]-->
	<jsp:include page="/WEB-INF/jsp/common/layout/includeFrontTopNew.jsp" />
	<!--[Top End]-->

	<!--[Content]-->
	<div id="content" class="Middle print_target">
    
    	<div class="sub_visual">
        	<div>
                <p class="tit">주식 룰렛 돌리기</p>
        	</div>
            <p class="left_bg"></p>
        	<p class="right_bg"></p>
        </div> <!-- //sub_visual -->

		<div class="navi">
        	<div class="navi_box">
            	<p>Home&nbsp;&nbsp;>&nbsp;&nbsp;포인트&nbsp;&nbsp;>&nbsp;&nbsp;주식 룰렛 돌리기</p>
            </div>
		</div> <!-- //navi -->

		<div class="content_box_2">
        	<jsp:include page="/WEB-INF/jsp/common/layout/includePointLnb.jsp">
        	<jsp:param name="tabType" value="event" />
        	</jsp:include>
        
            <div class="cont_point_01">
                <form name="frm" id="frm" method="post" action="">
                <input type="hidden" id="lid" name="lid" value="${frontUser.mpId}" />
                <input type="hidden" id="img_idx" name="img_idx" value="3" />
                <input type="hidden" id="tpl_type2" name="tpl_type2" value="2" />
                <input type="hidden" id="ing_chk" name="ing_chk" value="" />
                <input type="hidden" id="event_value" name="event_idx" value=""/>
                <input type="hidden" id="coupon_cnt" value="${eventMap.coupon}"/>
                <input type="hidden" id="user_event_idx" name="user_event_idx" value=""/>
                <input type="hidden" id="useCouponCnt" value="${useCouponCnt}"/>
                
                <%-- <input type="hidden" id="temp_data" name="temp_data" value="5594:5,4454:6,2517:6,5819:6,548:6,6029:6,6158:6,5298:6,328:6,1934:6,3702:6,4629:6"/>--%> 
        
                <div class="roulette_visual">
                    <p><img class="pointer" src="/resources/front/images/point/niddle.png" /></p>
                    <!-- <p><img class="roulettet" src="/resources/front/images/point/roulette_point.png" /></p> -->
                    <p style="padding-left:167px; padding-top:22px">
                    <canvas id="canvas" width="434" height="434" onClick="fnStart()" style="cursor: pointer;">
                        <!-- <p style="{color: white}" align="center">Sorry, your browser doesn't support canvas. Please try another.</p> -->
                    </canvas>
                    </p>
                </div><!-- //roulette_visual-->
                
                <div class="roulette_box">
                    <c:if test="${!empty eventWinList}">
                    <div class="roulette_cont">
                    	<p class="tit_box"><span class="tit">당첨정보</span></p>
                        <ul>
                          <li><b>조건 :</b>&nbsp;<font style="color:blue">토스증권</font> 계좌 개설 필요</li>
						  <li><b>당첨일 :</b> ${eventWinList[0].winDt} / <b>종목명 :</b> ${eventWinList[0].giveaway} 
						 <%-- <c:if test="${!empty eventWinList[0].recordName}"> / <b>배송정보 :</b> [${eventWinList[0].recordName} / ${eventWinList[0].recordHp1}-${row.recordHp2}-${row.recordHp3} <c:if test="${!empty row.recordZip}">/ (${row.recordZip}) ${row.recordAddress1}&nbsp;${row.recordAddress2}</c:if>]</c:if>
 						   <c:if test="${empty row.recordName and (row.giveaway ne '1000P' and row.giveaway ne '5000P')}"><a href="#" onclick="javascript:address_view('${row.idx}','${row.giveaway}');"> <strong style="padding: 2px 3px; color:#fff;background-color:#d94e8f">배송정보 입력</strong></a></c:if> --%></li>
                        </ul>
                        <div class="txt_box">
                        	<ul>
	                        	<li class="left">신청자명 : <input type="text" id="record_name" name="record_name" value="${eventWinList[0].recordName}" maxlength="50"/></li>
			                	<li class="right">연락처 : <input type="text" id="record_hp1" name="record_hp1" value="${eventWinList[0].recordHp1}" maxlength="3"/> - <input type="text" id="record_hp2" name="record_hp2" value="${eventWinList[0].recordHp2}" maxlength="4"/> - <input type="text" id="record_hp3" name="record_hp3" value="${eventWinList[0].recordHp3}" maxlength="4"/></li>
			                </ul>
			                <c:if test="${empty eventWinList[0].recordName}"><a href="javascript:address_write('${eventWinList[0].idx}');"><img src="/resources/front/images/point/btn_apply_02.gif" alt="신청하기" /></a></c:if>
                        </div>
                    </div> <!-- //roulette_cont -->
                    </c:if>
                    
                	<div class="roulette_cont">
                    	<p class="tit_box"><span class="tit">안내사항</span></p>
                        <ul>
                            <li>문의 : 031)484-8848, 8878<br />&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;(주)미래입찰연구소 관리부<br />&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;담당자 이하연 대리</li>
                        </ul>
                    </div> <!-- //roulette_cont -->
                </div> <!-- //roulette_box -->
                </form>
            
            </div> <!-- // cont_point_01 -->
            
		</div><!-- //content_box -->


	</div>
	<!--[Content End]-->
	<!--[Copyright]-->
	<jsp:include page="/WEB-INF/jsp/common/layout/includeFrontFooterNew.jsp" />
	<!--[Copyright end]-->
</div>

<div id="dialog" style="background:url(/resources/front/images/event/cm20000214.jpg) no-repeat;background-size: cover;background-position:0 -100px;">
<div style="height:250px;text-align:center;">
<p style="position: relative;top:180px;font:bold 35px tahoma;color:#6fcab6;" id="gift_txt">★  당첨상품 ★</p>
<p style="display:none;position: relative;top:185px;font:bold 12px tahoma;" id="gift_txt2">(화면 하단에서 연락처를 입력해주세요)</p>
</div>  
</div>

<div id="dialog2" title="아쉽네요!" style="text-align:center;padding-top:30px">
<p>다음 기회에 도전 하세요</p>
</div>

<!-- Script Defined -->
<jsp:include page="/WEB-INF/jsp/common/layout/includeScript.jsp" />
<script src="http://dmaps.daum.net/map_js_init/postcode.v2.js"></script>
<!-- <script src="http://beneposto.pl/jqueryrotate/js/jQueryRotateCompressed.js"></script>
<script src="https://raw.githubusercontent.com/wilq32-pwitkowski/jqueryrotate/master/jQueryRotateCompressed.js"></script> -->
<script type="text/javascript">
$(document).ready(function() {
	$( "#dialog" ).dialog({
		modal: true,
		minWidth: 400,
	      autoOpen: false,
	      show: {
	        effect: "pulsate",
	        duration: 1000
	      },
	      hide: {
	        effect: "fade",
	        duration: 1000	        
	      },
	      close: function () {
	    	  ASM.reload();
          }
	    });
	
	$( "#dialog2" ).dialog({
		 modal: true,
	      autoOpen: false,
	      show: {
	        effect: "blind",
	        duration: 1000
	      },
	      hide: {
	    	  effect: "fade",
	        duration: 1000
	      },
	      close: function () {
	    	  ASM.reload();
          }
	    });
	
	//우편물수령지 주소 찾기 버튼 바인딩
	$('.btn_open_per_zip_code').bind('click', function(e) {
		e.preventDefault();
		
		ASM.comp.addressPopup({
			oncomplete : function(data) {
				var fullAddr = ''; // 최종 주소 변수
	            var extraAddr = ''; // 조합형 주소 변수

	            // 사용자가 선택한 주소 타입에 따라 해당 주소 값을 가져온다.
	            if (data.userSelectedType === 'R') { // 사용자가 도로명 주소를 선택했을 경우
	                fullAddr = data.roadAddress;

	            } else { // 사용자가 지번 주소를 선택했을 경우(J)
	                fullAddr = data.jibunAddress;
	            }

	            // 사용자가 선택한 주소가 도로명 타입일때 조합한다.
	            if(data.userSelectedType === 'R'){
	                //법정동명이 있을 경우 추가한다.
	                if(data.bname !== ''){
	                    extraAddr += data.bname;
	                }
	                // 건물명이 있을 경우 추가한다.
	                if(data.buildingName !== ''){
	                    extraAddr += (extraAddr !== '' ? ', ' + data.buildingName : data.buildingName);
	                }
	                // 조합형주소의 유무에 따라 양쪽에 괄호를 추가하여 최종 주소를 만든다.
	                //fullAddr += (extraAddr !== '' ? ' ('+ extraAddr +')' : '');
	            }
	            
				$("#record_zip").val(data.zonecode);
				$("#record_address1").val(fullAddr);
				$("#record_address2").val(extraAddr);
			}
		});
	});
});

function fnStart(){	
	if("<c:out value='${isAdminLogin}'/>"=="true" && '${adminStaff.idNum}'!="0854"){
		alert("관리자는 실행권한이 없습니다.");
		return;
	}else{
		if($("#ing_chk").val()==""){
			if("<c:out value='${stockInfo.useCoupon}'/>"=="1"){
				alert("응모권을 모두 사용하셨습니다.");
			}else if($("#coupon_cnt").val()>0){
				runEvent();
				$("#ing_chk").val("Y");
			}
		}
	}
}

//이벤트실행
function runEvent(){
	ASM.ajax.post('/mybox/runEvent.json', {
		enableMessage : false, // 메시지 노출 여부
		formSelector : '#frm',
		process : true,
		success : function(data, processResult) {
			//rotation(data.setArray);
			//결과등록
            $("#event_value").val(data.setArray);
			startSpin(data.setArray);
		},
		fail : function(data, processResult) {
			alert(processResult.message);
		}
	});
}

//응모권 결과 등록
function winInsert(){	
	ASM.ajax.post('/mybox/winEvent.json', {
		enableMessage : false,
		formSelector : '#frm',
		success : function(data, processResult) {
			if(data.giveaway=="꽝"){
				$( "#dialog2" ).dialog( "open" );
			}else{
				$("#gift_txt").text("★ "+data.giveaway+" ★");
				$("#gift_txt2").css("display","block");
				$( "#dialog" ).dialog( "open" );
			}
		},
		fail : function(data, processResult) {
			alert(processResult.message);
			return;
		}
	});
}

//응모권 교환
function point_write(){
	if($("#tpl_point_send3").val().length == 0 || $("#tpl_point_send3").val() == "0"){    
    	alert('응모권교환 갯수를 선택하여 주시기 바랍니다.');
        $("#tpl_point_send3").focus();
        return;
    }
	
	ASM.ajax.post('/point/pointWrite.json', {
		enableMessage : false,
		formSelector : '#frm',
		success : function(data, processResult) {
			alert(processResult.message);
			
			if($("#img_idx").val()=="3"){
				/* if(confirm("룰렛 이벤트 화면으로 이동하시겠습니까?")){
					location.href="/mybox/eventPoint.do";
				}else{
					location.href="/mySendList.do";
				} */
				location.href="/mybox/eventPoint.do";
			}else{
				location.href="/mySendList.do";
			}
			
		},
		fail : function(data, processResult) {
			alert(processResult.message);
			return;
		}
	});
}

function address_view(idx,gift_txt){	
	$("#send_write_div").css("display","block");
	$("#subView").css("display","block");
	$("#user_event_idx").val(idx);
	if(gift_txt=="기프티콘"){
		$("#subView").css("display","none");
	}else{
		$("#subView").css("display","block");
	}
	
	var offset = $("#send_write_div").offset();
	$('html, body').animate({scrollTop : offset.top}, 400);
}

function address_write(idx){
	let subView = $("#subView").css("display");
	$("#user_event_idx").val(idx);
	if( $("#record_name").val().length == 0){
	  	alert('신청자명을 입력해주시기 바랍니다.');
   	 	$("#record_name").focus();
   		var offset = $("#record_name").offset();
    	$('html, body').animate({scrollTop : offset.top}, 400);
   }else if($("#record_hp1").val().length == 0 || $("#record_hp2").val().length == 0 || $("#record_hp3").val().length == 0){
   	 	$("#record_hp1").focus();
     	alert('연락처를 입력해주시기 바랍니다.');
     	var offset = $("#record_hp1").offset();
    	$('html, body').animate({scrollTop : offset.top}, 400);
	}else if(subView=="block" && $("#record_zip").val().length == 0){
      	 $("#record_zip").focus();
           alert('우편번호 검색해주세요');
           var offset = $("#record_zip").offset();
           $('html, body').animate({scrollTop : offset.top}, 400);
    }else if(subView=="block" && $("#record_address2").val().length == 0){
   	    $("#record_address2").focus();
        alert('배송주소를 입력해주시기 바랍니다.');
        var offset = $("#record_address2").offset();
        $('html, body').animate({scrollTop : offset.top}, 400);
    }else{
    	ASM.ajax.post('/mybox/updateEventTrx3.json', {
    		enableMessage : false,
    		formSelector : '#frm',
    		success : function(data, processResult) {
    			ASM.reload();
    		},
    		fail : function(data, processResult) {
    			alert(processResult.message);
    			return;
    		}
    	});
    }
}

//Create new wheel object specifying the parameters at creation time.
let theWheel = new Winwheel({
    'numSegments'   : 8,   // Specify number of segments.
    'outerRadius'   : 212,  // Set radius to so wheel fits the background.
    'innerRadius'   : 50,  // Set inner radius to make wheel hollow.
    'drawMode'      : 'image', 
    'textFontSize'  : 16,   // Set font size accordingly.
    'textMargin'    : 0,    // Take out default margin.
    'segments'      :       // Define segments including colour and text.
    [
       {'fillStyle' : '#eae56f', 'text' : 'SK바이오사이언스'},
       {'fillStyle' : '#89f26e', 'text' : '카카오'},
       {'fillStyle' : '#7de6ef', 'text' : 'SK하이닉스'},
       {'fillStyle' : '#e7706f', 'text' : '삼성전자'},
       {'fillStyle' : '#eae56f', 'text' : '신풍제약'},
       {'fillStyle' : '#89f26e', 'text' : 'SD바이오센서'},
       {'fillStyle' : '#7de6ef', 'text' : '초록뱀미디어'},
       {'fillStyle' : '#e7706f', 'text' : '진흥기업'}
    ],
    'animation' :           
    {
        'type'     : 'spinToStop',
        'duration' : 5,
        'spins'    : 8,
        'callbackFinished' : alertPrize
    }
});

let loadedImg = new Image();

loadedImg.onload = function()
{
    theWheel.wheelImage = loadedImg;    // Make wheelImage equal the loaded image object.
    theWheel.draw();                    // Also call draw function to render the wheel.
}

loadedImg.src = "/resources/front/images/point/roulette_point_02.png";

let wheelPower    = 0;
let wheelSpinning = false;
let wheelSetArray = 0;

function startSpin(setArray)
{
	wheelSetArray = setArray;
    if (wheelSpinning == false) {
        theWheel.animation.stopAngle = setArray;
        theWheel.startAnimation();
        wheelSpinning = true;
    }
}

function resetWheel()
{
    theWheel.stopAnimation(false);  // Stop the animation, false as param so does not call callback function.
    theWheel.rotationAngle = 0;     // Re-set the wheel angle to 0 degrees.
    theWheel.draw();                // Call draw to render changes to the wheel.

    wheelSpinning = false;          // Reset to false to power buttons and spin can be clicked again.
    $("#ing_chk").val("");
}

// -------------------------------------------------------
// Called when the spin animation has finished by the callback feature of the wheel because I specified callback in the parameters.
// note the indicated segment is passed in as a parmeter as 99% of the time you will want to know this to inform the user of their prize.
// -------------------------------------------------------
function alertPrize(indicatedSegment)
{
    // Do basic alert of the segment text. You would probably want to do something more interesting with this information.
    //alert("You have won " + indicatedSegment.text);
    //console.log("wheelSetArray:"+wheelSetArray);
    //console.log(indicatedSegment);
    resetWheel();
    
    //결과등록    
    winInsert();
}



</script>

</body>
</html>