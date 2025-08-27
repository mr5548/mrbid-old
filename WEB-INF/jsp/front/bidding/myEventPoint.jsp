<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/WEB-INF/jsp/common/layout/includeCommon.jsp" %>
<%--
/**
 * 이벤트(포인트로 발급)
 * @since 2016.04.25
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
                <p class="tit">룰렛돌리기</p>
        	</div>
            <p class="left_bg"></p>
        	<p class="right_bg"></p>
        </div> <!-- //sub_visual -->

		<div class="navi">
        	<div class="navi_box">
            	<p>Home&nbsp;&nbsp;>&nbsp;&nbsp;포인트&nbsp;&nbsp;>&nbsp;&nbsp;룰렛돌리기</p>
            </div>
		</div> <!-- //navi -->

		<div class="content_box_2">
        	<jsp:include page="/WEB-INF/jsp/common/layout/includePointLnb.jsp">
        	<jsp:param name="tabType" value="pointEvent" />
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
                
                	<div class="roulette_cont">
                    	<p class="tit_box"><span class="tit">나의 응모권</span></p>
                        <div class="cont_01">
                        	<p>보유응모권 : <strong><c:out value="${eventMap.coupon}" default="0"/>장</strong></p>
                        </div>
                        <div class="cont_02">
                        	<p class="top">응모권 전환 가능 개수 : <fmt:formatNumber value="${userPointInfo.tmi_point/1000}" pattern="#,###" /> 장 (<fmt:formatNumber value="${empty userPointInfo.tmi_point ? '0':userPointInfo.tmi_point}" pattern="#,###" />P)</p>
                            <p>전환 : <input type="text" id="tpl_point_send3" name="tpl_point_send3" value="0"/> 장 <a href="#" onclick="javascript:point_write();"><img src="${resourcePrefix}/images/point/btn_01.gif" /></a></p>
                            <p class="ex">응모권 <strong>1장 구매 시</strong> 1,000P 즉시 차감됩니다.</p>
                            <p>응모권 사용은 <strong>1일 10장</strong>으로 제한됩니다.</p>
                        </div>
                        
                    </div> <!-- //roulette_cont -->

                	<div class="roulette_cont">
                    	<p class="tit_box"><span class="tit">룰렛돌리기 참여방법</span></p>
                        <img src="/resources/front/images/point/img_01.gif" />
                    </div> <!-- //roulette_cont -->

                	<div class="roulette_cont">
                    	<p class="tit_box"><span class="tit">경품안내</span></p>
                        <img src="/resources/front/images/point/img_02.gif" />
                    </div> <!-- //roulette_cont -->
                    
                	<div class="roulette_cont">
                    	<p class="tit_box"><span class="tit">안내사항</span></p>
                        <ul>
                        	<li>경품 당첨자 발표 : 룰렛 결과에 따라 실시간으로 반영됩니다.</li>
                            <li>경품 배송 : 담당자 확인 후 순차적으로 배송할 예정입니다.</li>
                            <li>문의 : 031)484-8848, 8878<br />&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;(주)미래입찰연구소 관리부<br />&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;담당자 이하연 대리</li>
                        </ul>
                    </div> <!-- //roulette_cont -->
                    
                    <div class="roulette_cont">
                    	<p class="tit_box"><span class="tit">당첨정보</span></p>
                        <ul>
                          <c:forEach var="row" items="${eventWinList}" varStatus="status">
						  <li><b>당첨일 :</b> ${row.winDt} / <b>상품명 :</b> ${row.giveaway} 
						  <c:if test="${!empty row.recordName}"> / <b>배송정보 :</b> [${row.recordName} / ${row.recordHp1}-${row.recordHp2}-${row.recordHp3} <c:if test="${!empty row.recordZip}">/ (${row.recordZip}) ${row.recordAddress1}&nbsp;${row.recordAddress2}</c:if>]</c:if>
						  <c:if test="${empty row.recordName and (row.giveaway ne '1000P' and row.giveaway ne '5000P')}"><a href="#" onclick="javascript:address_view('${row.idx}','${row.giveaway}');"> <strong style="padding: 2px 3px; color:#fff;background-color:#d94e8f">배송정보 입력</strong></a></c:if></li>
						  </c:forEach>
                        </ul>
                        
                        <div id="send_write_div" style="display:none">
								<table>
									<tr><td height="20px"></td></tr>
									<tr>
                                        <td width="89" height="33" valign="middle"><span class="point_te">신청자명 :</span></td>
                                        <td width="187">
                                            <input class="id" type="text" id="record_name" name="record_name" value="" maxlength="50" style="text-align:center;width: 185px; height: 29px;  border: 1px solid #c4c4c4" />
                                        </td>
                                        <td width="90px"><span class="point_te" style="margin-left:10px">연락처 :</span></td>
                                        <td width="300px">
                                            <input class="id" type="text" id="record_hp1" name="record_hp1" value="" maxlength="3" style="text-align:center;width: 70px; height: 29px;  border: 1px solid #c4c4c4;" />
                                            -<input class="id" type="text" id="record_hp2" name="record_hp2" value="" maxlength="4" style="text-align:center;width: 70px; height: 29px;  border: 1px solid #c4c4c4;" />
                                            -<input class="id" type="text" id="record_hp3" name="record_hp3" value="" maxlength="4" style="text-align:center;width: 70px; height: 29px;  border: 1px solid #c4c4c4;" />
                                        </td>
                                    </tr>
                                 </table>
                                 <table id="subView" style="display:none">
                                    <tr><td height="20px"></td></tr>
                                    <tr id="address_1">
                                         <td width="89" height="33" valign="middle"><span class="point_te">배송주소 :</span></td>
                                         <td width="187">
                                             <input class="id" type="text" id="record_zip" name="record_zip" value="" maxlength="10" align="middle"  style="text-align:center;width: 185px; height: 29px;  border: 1px solid #c4c4c4;" readonly />
                                         </td>
                                         <td width="50" align="left">
                                             <a href="#" class="btn_open_per_zip_code" style="margin-left:10px"><img src="${resourcePrefix }/images/common/mr_btn_postsearch.gif" align="absmiddle" alt="우편번호검색" /></a>
                                         </td>
                                         <td width="250">&nbsp;[<strong>상품권</strong>은 주소까지 입력해주세요.]</td>
                                     </tr>
                                     <tr><td height="10px"></td></tr>
                                     <tr id="address_2">
                                         <td width="">&nbsp;</td>
                                         <td colspan="3">
                                             <input class="id" type="text" id="record_address1" name="record_address1" value="" maxlength="150" align="middle"  style="text-align:center;width: 600px; height: 29px;  border: 1px solid #c4c4c4;" readonly />
                                         </td>
                                     </tr>
                                     <tr><td height="10px"></td></tr>
                                     <tr id="address_3">
                                         <td width="89">&nbsp;</td>
                                         <td colspan="3">
                                             <input class="id" type="text" id="record_address2" name="record_address2" value="" maxlength="150" align="middle"  style="text-align:center;width: 600px; height: 29px;  border: 1px solid #c4c4c4;" />
                                         </td>
                                     </tr>
                               </table>
                               <table>
                                     <tr><td height="30px"></td></tr>
                                     <tr>
                                         <td width="650px" align="center">
                                            <a href="#" onclick="javascript:address_write();"><img src="${resourcePrefix}/images/point/btn_01.gif" /></a>
                                         </td>
                                     </tr>
								</table>
							</div>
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
	
	<%-- <div class="Middle print_target">
		<div>
			<form name="frm" id="frm" method="post" action="">
                <input type="hidden" id="lid" name="lid" value="${frontUser.mpId}" />
                <input type="hidden" id="img_idx" name="img_idx" value="3" />
                <input type="hidden" id="tpl_type2" name="tpl_type2" value="2" />
                <input type="text" id="ing_chk" name="ing_chk" value="" />
                <input type="text" id="event_value" name="event_idx" value=""/>
                <input type="hidden" id="coupon_cnt" value="${eventMap.coupon}"/>
                setRate<input type="text" name="setRate" value="0"/>
                <input type="hidden" id="temp_data" name="temp_data" value="5594:5,4454:6,2517:6,5819:6,548:6,6029:6,6158:6,5298:6,328:6,1934:6,3702:6,4629:6"/>
                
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
													
							<div class="clear"/> --%>
							
							<%-- <div style="width:100%;height:800px;">
								<!--[왼쪽영역, width 변경금지]-->
								<div style="float:left;width:55%;padding-left:70px;">
									<div style="border:#dcdcdc solid 1px;margin-left:0;height:760px;background-color:#EBF4D7;">
										<!-- 이벤트 title 이미지 -->
										<div style="height:250px;background-color:#EBF4D7;">
											<div style="height:100%;border-bottom: 1px solid #7DB200;">
												<div style="position:relative;width:100%;height:100%;">
													<p style="z-index:20;position:relative;left:100px;top:168px;font-weight: bold;background-color:#B2DE7A;width:50%;height:15px">2016.05.02(월) ~ 2016.05.31(화)까지 - 총30일간</p>
													<p style="z-index:20;position:relative;left:100px;top:178px;font-weight:bold;background-color:#B2DE7A;width:240px;height:15px">1,000포인트 이상 적립 되어있는 회원사</p>
													<img style="position:absolute;top:0;left:0" src="/resources/front/images/event/sub_title2_point.png" width="100%" height="100%"></img>
												</div>
											</div>
										</div>
										<!--// 이벤트 title 이미지 -->
										<!-- 룰렛 rgba(243, 243, 243, 1)-->
										<div style="padding-left:90px">
										<div style="padding-top:10px;width:78%;background-image: url(/resources/front/images/event/wheel_back.png);background-position: center;">
											<div style="position:absolute;text-align:center;">
												<p style="z-index:20;position:absolute;top:0;left:50;width:464px"><img src="${resourcePrefix}/images/event/niddle.png" width="50px" id="n_id"/></p>
												<img style="position:absolute;top:0;left:0;" src="${resourcePrefix}/images/event/roulette_point.png" usemap="#map1" border="0" id="image" width="464px" height="464px"/>
												<map name="map1">
													<area shape="circle" coords="236,236,56" href="javascript:fnStart()" title="룰렛실행" onfocus="this.blur();"/>
												</map>
											</div> startSpin();
											<canvas id="canvas" width="434" height="434" onClick="fnStart()" style="cursor: pointer;"> 
					                            <p style="{color: white}" align="center">Sorry, your browser doesn't support canvas. Please try another.</p>
					                        </canvas>
										</div>
										<!--// 룰렛 -->
										<button onClick="resetWheel()">다시</button>
									</div>
								</div> --%>
								<!--//[왼쪽영역]-->
								<!-- 이벤트 안내글 -->
								<%-- <div style="float:left;border:#dcdcdc solid 1px;width:40%;height:760px">
										<div style="background-color:#7DB200;height:12px;"></div>
										<div style="background-color: rgba(243, 243, 243, 1);padding-top:10px;padding-left:15px;height:100px">
											<p class="hed_tit" style="background:url(/resources/front/images/event/btn_hand.png) left top no-repeat;background-size: 10px;padding-top:3px;padding-left:30px; border-bottom: 1px solid #7DB200;">
											나의응모권 (총 ${userPointInfo.tmi_point}P)
											</p>
											<div style="padding-top:5px; padding-left:30px;">
											 <dl>
											    <dt><span style="color: #090308;">총 응모권: <c:out value="${eventMap.coupon+eventMap.useCoupon}" default="0"/> </span><span style="color: #ef1ac4;margin-left:30px">사용가능 응모권: </span><span style="color: #ab121c;"><c:out value="${eventMap.coupon}" default="0"/></span></dt>
											 </dl>
											 <dl>
											 	<dt>응모권<input id="tpl_point_send3" name="tpl_point_send3" value="0" />장 <a href="#" onclick="javascript:point_write();">신청</a></dt>
											 </dl>
											</div>
										</div>
										
										<div style="background-color: #FFFFFF;padding-top:10px;padding-left:15px;height:150px">
											<p class="hed_tit" style="background:url(/resources/front/images/event/btn_hand.png) left top no-repeat;background-size: 10px;padding-top:3px;padding-left:30px; border-bottom: 1px solid #7DB200;">
											당첨정보
											</p>
											<div title="당첨정보" style="height: 100px;padding-left:30px;overflow-y: scroll;">
											<dl>
											<c:forEach var="row" items="${eventWinList}" varStatus="status">
											  <dt>${row.winDt} / ${row.giveaway}</dt>
											  </c:forEach>
											 </dl>
											</div>
										</div>
										
										<div style="background-color: rgba(243, 243, 243, 1);padding-top:10px;padding-left:15px;">
											<p class="hed_tit" style="background:url(/resources/front/images/event/btn_hand.png) left top no-repeat;background-size: 10px;padding-left:30px; border-bottom: 1px solid #7DB200; ">
											응모방법
											</p>
											
											<div style="height:140px;padding-top:5px;padding-left:30px">
												<img src="/resources/front/images/event/btn_info_point.png" height="120px"></img>
											</div>
										</div>
										
										<div style="background-color: #FFFFFF;padding-top:10px;padding-left:15px;">
											<p class="hed_tit" style="background:url(/resources/front/images/event/btn_hand.png) left top no-repeat;background-size: 10px;padding-top:3px;padding-left:30px; border-bottom: 1px solid #7DB200; ">
											경품안내
											</p>
											
											<div style="height:100px;margin-top:5px;padding-left:30px;padding-top:10px;">
												<img src="/resources/front/images/event/btn_gift_point.png" width="480px"></img>
											</div>
										</div>
										
										<div style="background-color: rgba(243, 243, 243, 1);padding-top:10px;padding-left:15px">
											<p class="hed_tit" style="background:url(/resources/front/images/event/btn_title.png) left top no-repeat;background-size: 25px;padding-top:3px;padding-left:30px;border-bottom: 1px solid #7DB200;">
											주의사항
											</p>
											
											<div style="margin-top:5px;padding-left:30px">
											  <dl>
											    <dt>경품 당첨자 발표</dt>
											    <dd>- 실시간</dd>
											    <dt style="margin-top:15px">경품배송</dt>
											    <dd>- 2016.06.01(수) 부터 담당자 통화후 순차적 배송할 예정입니다</dd>
											    <dt style="margin-top:15px">이벤트문의</dt>
											    <dd>- 담당자: 임유정대리 (031)418-5717 , 박소희주임(031)484-8878</dd>
											  </dl> 
											</div>
										</div>
									</div> --%>
								<!-- </div>
								
								// 이벤트 안내글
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

     
	</div> -->
	<!--[Content End]-->

</div>

<div id="dialog" style="background:url(/resources/front/images/event/cm20000214.jpg) no-repeat;background-size: cover;background-position:0 -100px;">
<div style="height:250px;text-align:center;">
<p style="position: relative;top:180px;font:bold 35px tahoma;color:#6fcab6;" id="gift_txt">★  당첨상품 ★</p>
<p style="display:none;position: relative;top:185px;font:bold 12px tahoma;" id="gift_txt2">(화면 하단에서 배송정보를 입력해주세요)</p>
</div>  
</div>

<div id="dialog2" title="아쉽네요!" style="text-align:center;padding-top:30px">
<p>다음 기회에 도전 하세요</p>
</div>



<!-- <div id="wrap">
  <div id="gameContainer">
    <div class="board_start join">시작버튼</div>
    <div class="board_on obj"></div>

  </div>
  <div id="popup_gift" class="popup">
    <div class="lottery_present"></div>
    <a href="javascript:;" class="close">닫기 </a>
  </div>
</div> -->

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
	if("<c:out value='${isAdminLogin}'/>"=="true" && '${adminStaff.idNum}'!="0927"){
		alert("관리자는 실행권한이 없습니다.");
		return;
	}else{
		if($("#ing_chk").val()==""){
			if($("#useCouponCnt").val()>=10){
				alert("1일 10장 응모권을 모두 사용하셨습니다. 내일 도전해 주세요!");
			}else if($("#coupon_cnt").val()>0){
				runEvent();
				$("#ing_chk").val("Y");
			}else{
				/* if(confirm("사용가능한 포인트로 응모권 구입후 사용해주세요!\n응모권 구입 화면으로 이동하시겠습니까?")){
					location.href="/mySendList.do";
				} */
				alert("사용가능한 포인트로 응모권 구입후 사용해주세요!");
			}
		}
	}
}

/* function rotation(setArray){
	
	alert(setArray);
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
} */

//이벤트실행
function runEvent(){
	ASM.ajax.post('/mybox/runEventPoint2.json', {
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
	ASM.ajax.post('/mybox/winEventPointR.json', {
		enableMessage : false,
		formSelector : '#frm',
		success : function(data, processResult) {
			if(data.giveaway=="꽝"){
				$( "#dialog2" ).dialog( "open" );
			}else{
				if(data.giveaway=="기프티콘"||data.giveaway=="5만상품권"||data.giveaway=="1만상품권"){
					$("#gift_txt").text("★ "+data.giveaway+" ★");
					$("#gift_txt2").css("display","block");
				}else{
					$("#gift_txt").text("★ "+data.giveaway+" ★");
				}
				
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

function address_write(){
	let subView = $("#subView").css("display");
	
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
    	ASM.ajax.post('/mybox/updateEventPointTrx3.json', {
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
       {'fillStyle' : '#eae56f', 'text' : '꽝'},
       {'fillStyle' : '#89f26e', 'text' : '1,000P'},
       {'fillStyle' : '#7de6ef', 'text' : '기프티콘'},
       {'fillStyle' : '#e7706f', 'text' : '꽝'},
       {'fillStyle' : '#eae56f', 'text' : '50,000상품권'},
       {'fillStyle' : '#89f26e', 'text' : '5,000P'},
       {'fillStyle' : '#7de6ef', 'text' : '꽝'},
       {'fillStyle' : '#e7706f', 'text' : '10,000상품권'}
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

loadedImg.src = "/resources/front/images/point/roulette_point.png";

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