<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/WEB-INF/jsp/common/layout/includeCommon.jsp" %>
<%--
/**
 * 이벤트
 * @since 2015.12.28
 * @version 1.0
 * @see
 * <pre>
 *  == 개정이력(Modification Information) ==
 *   수정일      		수정자           수정내용
 *  -------    		--------    ---------------------------
 * </pre>
 */
--%>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
	<jsp:include page="/WEB-INF/jsp/common/layout/includeFrontHead.jsp" />
	
	<link rel="stylesheet" href="http://maxcdn.bootstrapcdn.com/bootstrap/3.3.5/css/bootstrap.min.css"/>
	<script src="http://maxcdn.bootstrapcdn.com/bootstrap/3.3.5/js/bootstrap.min.js"></script>
</head>

<body>
<div class="Layout02">

	<!--[Top]-->
	<jsp:include page="/WEB-INF/jsp/common/layout/includeFrontTop.jsp" />
	<!--[Top End]-->

	<!--[Content]-->
	<div class="Middle print_target">

		<div style="margin-bottom:10px;">
			<table width="100%">

				<tbody>
					<tr>
						<td width="180"><img src="${resourcePrefix}/images/04mybidroom/mr_title_mybidroom01.gif" alt="나의입찰실" /></td>
						<td class="Sub_body013" align="right">

							<div class="Sub_body015 fr">나의입찰실</div>
							<div class="clear"></div>
						</td>
						<td class="Sub_body014"></td>
					</tr>
				</tbody>
			</table>
		</div>

		<div>
			<form name="frm" id="frm" method="post" action="">
                <input type="hidden" id="lid" name="lid" value="${pointInfo.tmi_id}" />
                <input type="hidden" id="tpl_type2" name="tpl_type2" value="" />
                <input type="hidden" id="ing_chk" name="ing_chk" value="" />
                <input type="hidden" id="event_value" name="event_idx" value=""/>
                <input type="hidden" id="coupon_cnt" value="${eventMap.coupon}"/>
                <%--<input type="hidden" id="temp_data" name="temp_data" value="3712:3"/>--%>
			<table width="100%">

				<tbody>
					<tr>
						<td class="Sub_body04"></td>
						<td class="Sub_body06"></td>
						<td class="Sub_body05"></td>
					</tr>
					<tr>
						<td class="Sub_body010"></td>
						<td class="Sub_body012" valign="top">
							<!-- 탭영역 -->
							<jsp:include page="./include/myBidTab.jsp" >
								<jsp:param name="tabType" value="event" />
							</jsp:include>
							
							<div class="clear"/>
							
							<div style="width:100%;height:800px;">
								<!--[왼쪽영역, width 변경금지]-->
								<div style="float:left;width:55%;padding-left:70px;">
									<div style="border:#dcdcdc solid 1px;margin-left:0;height:760px;background-color:#EBF4D7;">
										<!-- 이벤트 title 이미지 -->
										<div style="height:250px;background-color:#EBF4D7;">
											<div style="height:100%;border-bottom: 1px solid #7DB200;">
												<div style="position:relative;width:100%;height:100%;">
													<p style="position:relative;left:100px;top:170px;font-weight:700;">*응모권 지급: 2016.1.11(월) ~ 2.12(금) * 룰렛실행 : 2016.1.11(월) ~ 2.19(금)</p>
													<p style="z-index:20;position:relative;left:100px;top:180px;font-weight:700;background-color:#EBF4D7;width:70%;height:22px">입찰공고 제시금액 100% 이행시 개찰마감일로 부터 3일까지 응모권 1개 지급</p>
													<img style="position:absolute;top:0;left:0" src="/resources/front/images/event/sub_title2.png" width="100%" height="100%"></img>
												</div>
											</div>
										</div>
										<!--// 이벤트 title 이미지 -->
										<!-- 룰렛 rgba(243, 243, 243, 1)-->
										<div style="padding-left:90px">
										<div style="padding-top:10px;width:78%;">
											<div style="position:absolute;text-align:center;">
												<p style="z-index:20;position:absolute;top:0;left:50;width:464px"><img src="${resourcePrefix}/images/event/niddle.png" width="50px" id="n_id"/></p>
												<img style="position:absolute;top:0;left:0;" src="${resourcePrefix}/images/event/roulette.png" usemap="#map1" border="0" id="image" width="464px" height="464px"/>
												<map name="map1">
													<area shape="circle" coords="236,236,56" href="javascript:fnStart()" title="룰렛실행" onfocus="this.blur();"/>
												</map>
											</div>
										</div>
										</div>
										<!--// 룰렛 -->
									</div>
								</div>
								<!--//[왼쪽영역]-->
								<!-- 이벤트 안내글 -->
								<div style="float:left;border:#dcdcdc solid 1px;width:40%;height:760px">
										<div style="background-color:#7DB200;height:12px;"></div>
										<div style="background-color: rgba(243, 243, 243, 1);padding-top:10px;padding-left:15px;height:150px">
											<p class="hed_tit" style="background:url(/resources/front/images/event/btn_hand.png) left top no-repeat;background-size: 10px;padding-top:3px;padding-left:30px; border-bottom: 1px solid #7DB200;">
											나의응모권
											</p>
											<div style="padding-top:5px; padding-left:30px;">
											 <dl>
											    <dt><span style="color: #090308;">총 응모권: <c:out value="${eventMap.coupon+eventMap.useCoupon}" default="0"/> </span><span style="color: #ef1ac4;margin-left:30px">사용가능 응모권: </span><span style="color: #ab121c;"><c:out value="${eventMap.coupon}" default="0"/></span></dt>
											    <c:if test="${!empty eventWinList}">
											    <dt style="padding-top:15px">당첨정보</dt>
											    <c:forEach var="row" items="${eventWinList}" varStatus="status">
											    <dd style="float:left">- ${row.winDt} / ${row.giveaway}</dd>
											    </c:forEach>
											    </c:if>
											 </dl>
											</div>
										</div>
										
										<div style="background-color: #FFFFFF;padding-top:10px;padding-left:15px;">
											<p class="hed_tit" style="background:url(/resources/front/images/event/btn_hand.png) left top no-repeat;background-size: 10px;padding-left:30px; border-bottom: 1px solid #7DB200; ">
											응모방법
											</p>
											
											<div style="height:140px;padding-top:5px;padding-left:30px">
												<img src="/resources/front/images/event/btn_info.png" height="120px"></img>
											</div>
										</div>
										
										<div style="background-color: rgba(243, 243, 243, 1);padding-top:10px;padding-left:15px">
											<p class="hed_tit" style="background:url(/resources/front/images/event/btn_hand.png) left top no-repeat;background-size: 10px;padding-top:3px;padding-left:30px; border-bottom: 1px solid #7DB200; ">
											경품안내
											</p>
											
											<div style="height:140px;margin-top:5px;padding-left:30px">
												<img src="/resources/front/images/event/btn_gift.png" height="140px"></img>
											</div>
										</div>
										
										<div style="background-color: #FFFFFF;padding-top:10px;padding-left:15px">
											<p class="hed_tit" style="background:url(/resources/front/images/event/btn_title.png) left top no-repeat;background-size: 25px;padding-top:3px;padding-left:30px;border-bottom: 1px solid #7DB200;">
											주의사항
											</p>
											
											<div style="margin-top:5px;padding-left:30px">
											  <dl>
											    <dt>경품 당첨자 발표</dt>
											    <dd>- 실시간</dd>
											    <dt style="margin-top:15px">경품배송</dt>
											    <dd>- 2016.3.2(수) 부터 담당자 통화후 순차적 배송할 예정입니다</dd>
											    <dt style="margin-top:15px">이벤트문의</dt>
											    <dd>- 담당자: 임유정대리 (031)418-5717 , 박소희주임(031)484-8878</dd>
											    <dt style="margin-top:15px">* 제세공과금 22% 별도(본인부담)</dt>
											  </dl> 
											</div>
										</div>
									</div>
								</div>
								
								<!--// 이벤트 안내글 -->
							</div>
							
							<div class="clear"></div>

						</td>
						<td class="Sub_body011"></td>
					</tr>
					<tr>
						<td class="Sub_body07"></td>
						<td class="Sub_body09"></td>
						<td class="Sub_body08"></td>
					</tr>
				</tbody>

			</table>
			</form>
		</div>


	</div>
	<!--[Content End]-->

	<!--[Copyright]-->
	<jsp:include page="/WEB-INF/jsp/common/layout/includeFrontFooter.jsp" />
	<!--[Copyright end]-->
</div>

<div id="dialog" style="background:url(/resources/front/images/event/cm20000214.jpg) no-repeat;background-size: cover;background-position:0 -100px;">
<div style="height:250px;text-align:center;"><p style="position: relative;top:180px;font:bold 35px tahoma;color:#6fcab6;" id="gift_txt">★  당첨상품 ★</p></div>  
</div>

<!-- Script Defined -->
<jsp:include page="/WEB-INF/jsp/common/layout/includeScript.jsp" />
<script src="http://beneposto.pl/jqueryrotate/js/jQueryRotateCompressed.js"></script>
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
});

function fnStart(){	
	if("<c:out value='${isAdminLogin}'/>"=="true" && '${adminStaff.idNum}'!="0927"){
		alert("관리자는 실행권한이 없습니다.");
		return;
	}else{
		if($("#ing_chk").val()==""){
			if($("#coupon_cnt").val()>0){
				runEvent();
				$("#ing_chk").val("Y");
			}else{
				alert("입찰공고 제시금액 100% 이행시 응모권을 드립니다!");
			}
		}
	}
}

function rotation(setArray){
    $("#image").rotate({
      angle:0, 
      animateTo:360* 5 + setArray,
      center: ["50%", "50%"],
     // easing: $.easing.easeInOutElastic,
      callback: function(){ 
           var n = $(this).getRotateAngle();
           endAnimate(n);
      },
      duration:8000
   });
}

function Fisher(A){
	var i=A.length; 
	var temp='';
	
	while(1<=--i){
		var j=Math.floor(Math.random()*(i+1));
		temp=A[j]; A[j]=A[i]; A[i]=temp;
	}
	
	return temp;
}

function endAnimate($n){
    var n = $n;
    var real_angle = n-1800;
    
    //결과등록
    $("#event_value").val(real_angle);
    winInsert();
}

function randomize($min, $max){
    return Math.floor(Math.random() * ($max - $min + 1)) + $min;
}

//이벤트실행
function runEvent(){
	ASM.ajax.post('/mybox/runEvent.json', {
		enableMessage : false, // 메시지 노출 여부
		formSelector : '#frm',
		process : true,
		success : function(data, processResult) {
			rotation(data.setArray);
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
			$("#gift_txt").text("★ "+data.giveaway+" ★");
			$( "#dialog" ).dialog( "open" );
			//ASM.reload();
		},
		fail : function(data, processResult) {
			alert(processResult.message);
			return;
		}
	});
}

function test(){
	$( "#dialog" ).dialog( "open" );
}
</script>

</body>
</html>