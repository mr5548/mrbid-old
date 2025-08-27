<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/WEB-INF/jsp/common/layout/includeCommon.jsp" %>
<%--
/**
 * 사용자 포인트사용
 * @since 2015.11.09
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
</head>

<body>
<div class="">

	<!--[Top]-->
	<jsp:include page="/WEB-INF/jsp/common/layout/includeFrontTopNew.jsp" />
	<!--[Top End]-->

	<!--[Content]-->
	<div id="content" class="Middle print_target">
	
		<div class="sub_visual">
        	<div>
                <p class="tit">포인트사용</p>
        	</div>
            <p class="left_bg"></p>
        	<p class="right_bg"></p>
        </div> <!-- //sub_visual -->
		<div class="navi">
        	<div class="navi_box">
            	<p>Home&nbsp;&nbsp;>&nbsp;&nbsp;포인트사용</p>
            </div>
        </div>

		<div class="content_box_2">
        	<!-- left_menu -->
		    <jsp:include page="/WEB-INF/jsp/common/layout/includePointLnb.jsp">
		    <jsp:param name="tabType" value="pointUse" />
		    </jsp:include>
        	<!-- //left_menu -->
        	
        	<form name="frm" id="frm" method="post" action="">
            <input type="hidden" id="lid" name="lid" value="${pointInfo.tmi_id}" />
            <input type="hidden" id="img_idx" name="img_idx" value="" />
            <input type="hidden" id="tpl_type2" name="tpl_type2" value="${search.sendSub}" /><!-- 사용구분 -->
            <input type="hidden" id="ing_chk" name="ing_chk" value="" />
            <input type="hidden" name="gift_check1_price" value="4700" />
            <input type="hidden" name="gift_check2_price" value="25500" />
            <input type="hidden" name="gift_check3_price" value="27180" />
            <input type="hidden" name="gift_check4_price" value="18500" />
            <input type="hidden" name="gift_check5_price" value="11400" />
            <input type="hidden" name="gift_check6_price" value="30000" />
            <input type="hidden" name="gift_check7_price" value="30000" />
            <input type="hidden" name="gift_check8_price" value="30000" />
            <input type="hidden" name="gift_check9_price" value="30000" />
        
            <div class="cont_point_01">
	           <c:choose>
	           	<c:when test="${empty search.sendSub}">
	           		<!-- main -->
	           		<div class="check_box">
		            	<ul>
		                	<li class="tit">[<strong>${frontUser.mpCName}(${frontUser.mpId})</strong>]</li>
		                	<li class="icon_01">총 포인트 : <fmt:formatNumber value="${pointInfo.tmi_tpoint}" pattern="#,###"/>P</li>
		                	<li class="icon_02 f_color">사용가능 포인트 : <strong><fmt:formatNumber value="${pointInfo.tmi_point > 0 ? pointInfo.tmi_point : '0'}" pattern="#,###"/>P</strong></li>
		                </ul>
		                <span><em>상품권교환</em>은 <em>11,000포인트</em> 이상부터 신청가능 합니다.(<span style="color: green;">1장당</span> 신청시,  <span style="color: green;">배송료</span> <span style="color: #ab121c;">1,000포인트</span>차감)</span>
		                <span><em>포인트사용</em>은 <em>투찰율 70%, 가입일 30일</em> 이후부터 신청가능합니다.</span>
		            </div> <!-- //check_box -->
		            
		            <div class="use_box">
		            	<p class="tit">포인트는 어디에 쓸 수 있나요?</p>
						<ul>
		                	<li class="lfet"><a href="javascript:goSubPage('1')"><img src="${resourcePrefix}/images/point/point_01.gif" alt="수수료할인"/></a><p>수수료  할인</p></li>
		                    <li class="right"><a href="javascript:goSubPage('2')"><img src="${resourcePrefix}/images/point/point_02.gif" alt="상품권교환"/></a><p>상품권 교환</p></li>
		                	<li class="lfet"><a href="javascript:goSubPage('3')"><img src="${resourcePrefix}/images/point/point_03.gif" alt="기프티콘 교환"/></a><p>기프티콘 교환</p></li>
		                    <%-- <li class="right"><a href="javascript:goSubPage('4')"><img src="${resourcePrefix}/images/point/point_04.gif" alt="미래 쇼핑몰"/></a><p>미래 쇼핑몰</p></li> --%>
		                </ul>
					</div> <!-- //use_box -->
	           	</c:when>
	           	<c:otherwise>
	           	    <div class="use_visual">
	           		<c:if test="${search.sendSub eq '1'}">
	                    <img src="/resources/front/images/point/visual_01.gif" alt="수수료할인" />
		            </c:if>
		            <c:if test="${search.sendSub eq '2'}">
	           			<img src="/resources/front/images/point/visual_02.gif" alt="상품권교환" />
		            </c:if>
		            <c:if test="${search.sendSub eq '3'}">
		            	<img src="/resources/front/images/point/visual_03.gif" alt="기프티콘" />
		            </c:if>
		            </div><!-- //use_visual-->
		            
		            <div class="use_01">
	                	<c:if test="${search.sendSub eq '1'}">
	                	<p class="txt">수수료 결제금액의 일부를 포인트로 대체할 수 있습니다.</p>
	                	</c:if>
	                	<c:if test="${search.sendSub eq '2'}">
	                	<p class="txt">상품권교환은 11,000포인트 이상부터 신청가능 합니다. (1장당,  배송료 1,000포인트차감)</p>
	                	</c:if>
	                	<c:if test="${search.sendSub eq '3'}">
	                	<p class="txt">관리자 확인 후 입력하신 휴대폰 번호로 문자 발송됩니다.<br />확인 시간이 발생되어, 문자 수신까지 다소 지연될 수 있습니다. 이에 양해 부탁드립니다.</p>
	                	<p class="txt">아래 상품은 사정에 따라 변경될 수 있습니다.</p>
	                		                	
	                	<div class="txt_box gifticon_box" >
	                    	<div class="gifticon_cont">
	                        	<ul>
	                            	<li class="cont_txt"><p class="txt_01">스타벅스<br />카페 아메리카노 Tall<br />4,700P</p></li>
	                            	<li class="txt_right"><input type="text" name="gift_check1" id="gift_check1" value="0"/> 장</li>
	                            </ul>
	                         	<ul>
	                            	<li class="cont_txt"><p class="txt_01">BBQ치킨<br />황금올리브치킨 + 콜라 1.25L<br />25,500P</p></li>
	                            	<li class="txt_right"><input type="text" name="gift_check2" id="gift_check2" value="0"/> 장</li>
	                            </ul>
	                        	<ul>
	                            	<li class="cont_txt"><p class="txt_01">도미노피자<br />슈퍼슈프림(L) + 콜라 1.25L<br />27,180P</p></li>
	                            	<li class="txt_right"><input type="text" name="gift_check3" id="gift_check3" value="0"/> 장</li>
	                            </ul>
	                       </div>
	                       <!-- 2022-5-30 : 상품 추가 요청 -->
	                       <div class="gifticon_cont" style="background:url(/resources/front/images/point/gifticon_bg2_1.gif) no-repeat left top; ">
	                        	<ul>
	                            	<li class="cont_txt"><p class="txt_01">베스킨라빈스<br />쿼터 아이스크림<br />18,500P</p></li>
	                            	<li class="txt_right"><input type="text" name="gift_check4" id="gift_check4" value="0"/> 장</li>
	                            </ul>
	                         	<ul>
	                            	<li class="cont_txt"><p class="txt_01">던킨<br />도너츠 6개팩<br />11,400P</p></li>
	                            	<li class="txt_right"><input type="text" name="gift_check5" id="gift_check5" value="0"/> 장</li>
	                            </ul>
	                        	<ul>
	                            	<li class="cont_txt"><p class="txt_01">배달의민족<br />모바일 금액권 3만원권<br />30,000P</p></li>
	                            	<li class="txt_right"><input type="text" name="gift_check6" id="gift_check6" value="0"/> 장</li>
	                            </ul>
	                       </div>
	                       <div class="gifticon_cont" style="background:url(/resources/front/images/point/gifticon_bg3_1.gif) no-repeat left top; ">
	                        	<ul>
	                            	<li class="cont_txt"><p class="txt_01">파리바게뜨<br />모바일 금액권 3만원권<br />30,000P</p></li>
	                            	<li class="txt_right"><input type="text" name="gift_check7" id="gift_check7" value="0"/> 장</li>
	                            </ul>
	                         	<ul>
	                            	<li class="cont_txt"><p class="txt_01">스타벅스<br />e카드 3만원 교환권<br />30,000P</p></li>
	                            	<li class="txt_right"><input type="text" name="gift_check8" id="gift_check8" value="0"/> 장</li>
	                            </ul>
	                        	<ul>
	                            	<li class="cont_txt"><p class="txt_01">올리브영<br />기프트카드 3만원권<br />30,000P</p></li>
	                            	<li class="txt_right"><input type="text" name="gift_check9" id="gift_check9" value="0"/> 장</li>
	                            </ul>
	                       </div>
	                    </div>
	                    	                 
	                    </c:if>
	            
	            		<div class="txt_box">
	                    	<c:if test="${search.sendSub eq '1'}">
	                    	<ul>
	                        	<li class="left">
		                        	<c:set var="totalReceiveAmt" value="0"/>
				                    <c:forEach items="${payList}" var="result" varStatus="status">
				                    <c:set var="receiveAmt" value="${empty result.receiveAmt ? result.successBidAmt+result.successBidAmtVat:result.receiveAmt}"/>
				                                        공고번호: ${result.noticeNumber} / 수수료: <fmt:formatNumber value="${receiveAmt}" type="number"/>원 &nbsp; &nbsp;
				                    <c:set var="totalReceiveAmt" value="${totalReceiveAmt+receiveAmt}"/>
				                    </c:forEach>
				                    <font color="blue">(총 낙찰수수료 : <fmt:formatNumber value="${totalReceiveAmt}" type="number"/>원)</font>
	                        	</li>
	                        </ul>
	                    	<ul>
	                        	<li class="left">사용금액 : <input type="text" id="tpl_point_send1" name="tpl_point_send1" value="" maxlength="50"/></li>
	                        </ul>
	                    	</c:if>
	                    	<c:if test="${search.sendSub eq '2'}">
	                    	<ul>
	                    		<li class="left">상품권 :&nbsp;&nbsp;&nbsp;&nbsp; <input type="text" id="tpl_point_send2" name="tpl_point_send2" value="0" maxlength="10" style="text-align:right;width:90px;"/>&nbsp;장(1만원권) </li>
	                    	</ul>
	                    	</c:if>
	                    	<ul>
	                        	<li class="left">신청자명 : <input type="text" id="tpl_record_name" name="tpl_record_name" value="" maxlength="45"/></li>
			                	<li class="right">연락처 : <input type="text" id="tpl_record_hp1" name="tpl_record_hp1" value="" maxlength="3"/> - <input type="text" id="tpl_record_hp2" name="tpl_record_hp2" value="" maxlength="4"/> - <input type="text" id="tpl_record_hp3" name="tpl_record_hp3" value="" maxlength="4"/></li>
			                </ul>
			                <c:if test="${search.sendSub eq '2'}">
	                        <ul class="add">
	                            <li>배송주소 : <input type="text" id="tpl_record_zip" name="tpl_record_zip" value="" maxlength="10" readonly/>
	                            <a href="#" class="btn_open_per_zip_code"><img src="${resourcePrefix }/images/common/mr_btn_postsearch.gif" align="middle" alt="우편번호검색" /></a>
	                            <p class="add_txt"><input type="text" id="tpl_record_address1" name="tpl_record_address1" value="" maxlength="150" align="middle" readonly /></p>
	                            <p class="add_txt"><input type="text" id="tpl_record_address2" name="tpl_record_address2" value="" maxlength="150" align="middle"/></p></li>
	                        </ul>
	                        </c:if>
	                        <ul>
	                            <li>메&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;모 : <input type="text" id="tpl_record_memo" name="tpl_record_memo" value="" maxlength="100" style="width: 700px;" /></li>
	                        </ul>
	                        <a href="javascript:point_write();"><img src="/resources/front/images/point/btn_apply_02.gif" alt="신청하기" /></a>
	                    </div>
	                    
	                </div> <!-- //use_box -->
	           	</c:otherwise>
	           </c:choose>
           </div> <!-- //cont_point_01 -->
           </form>
	</div>

	</div>
	<!--[Content End]-->

	<!--[Copyright]-->
	<jsp:include page="/WEB-INF/jsp/common/layout/includeFrontFooterNew.jsp" />
	<!--[Copyright end]-->

</div>

<!-- Script Defined -->
<jsp:include page="/WEB-INF/jsp/common/layout/includeScript.jsp" />
<script src="http://dmaps.daum.net/map_js_init/postcode.v2.js"></script>
<script type="text/javascript">
$(document).ready(function() {
	$( "#point_type1" ).hover(
	  function() {
		  if($("#tpl_type2").val()!="1"){
			  $("#point_type1").attr("src","${resourcePrefix}/images/common/btn_dopr_on.jpg");
		  }
	  }, function() {
		  if($("#tpl_type2").val()!="1"){
		  $("#point_type1").attr("src","${resourcePrefix}/images/common/btn_dopr.jpg");    
		  }
	  }
	);
	
	$( "#point_type2" ).hover(
	  function() {
		  if($("#tpl_type2").val()!="2"){
			  $("#point_type2").attr("src","${resourcePrefix}/images/common/btn_eet_on.jpg");
		  }
	  }, function() {
		  if($("#tpl_type2").val()!="2"){
		  $("#point_type2").attr("src","${resourcePrefix}/images/common/btn_eet.jpg");    
		  }
	  }
	);
	
	$( "#point_type3" ).hover(
	  function() {
		  if($("#img_idx").val()!="3"){
			  $("#point_type3").attr("src","${resourcePrefix}/images/point/btn_point_on.jpg");
		  }
	  }, function() {
		  if($("#img_idx").val()!="3"){
		  $("#point_type3").attr("src","${resourcePrefix}/images/point/btn_point.jpg");    
		  }
	  }
	);
	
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
            
			$("#tpl_record_zip").val(data.zonecode);
			$("#tpl_record_address1").val(fullAddr);
			$("#tpl_record_address2").val(extraAddr);
		}
	});
});

function point_write(){
    //이행률 Y인 경우만 신청가능하도록 함. 반영은 보류 9/23 (사용가능조건- 투찰율 70%, 가입일 30일 이상 업체)
	if("${pointYn}"=="Y"){
		let sendSub = $("#tpl_type2").val();
		
	    var total_point = "${pointInfo.tmi_point}";
	    if (total_point >= 10000) {
	    	
	         if(sendSub=="1"){
	             if($("#tpl_point_send1").val().length == 0 ){    
	             	alert('사용금액을 입력하여 주시기 바랍니다.');
	                 $("#tpl_point_send1").focus();
	                 return;
	             }
	         }else if(sendSub=="2"){
	        	 if (!ASM.ajax.valid('#frm',{
	 				rules : {
	 					tpl_point_send2 : { digits: true }
	 				}
	 			})) {
	 				return false;
	 			} 
	        	 
	         	if($("#tpl_point_send2").val().length == 0 || $("#tpl_point_send2").val() == "" || $("#tpl_point_send2").val() == 0){    
	             	alert('상품권교환 갯수를 선택하여 주시기 바랍니다.');
	                 $("#tpl_point_send2").focus();
	                 return;
	            }else{
	            	 if( $("#tpl_record_zip").val().length == 0){
	                   	 $("#tpl_record_zip").focus();
	                        alert('우편번호를 입력해주시기 바랍니다.');
	                        return;
	                    }
	                	if( $("#tpl_record_address1").val().length == 0){
	                   	 $("#tpl_record_address1").focus();
	                        alert('배송주소를 입력해주시기 바랍니다.');
	                        return;
	                    }
	                	if( $("#tpl_record_address2").val().length == 0){
	                   	 $("#tpl_record_address2").focus();
	                        alert('상세주소를 입력해주시기 바랍니다.');
	                        return;
	                    }
	             }
	         }else if(sendSub=="3"){
	         	//기프티콘         	
	        	let sum = 0;
	        	
	        	if (!ASM.ajax.valid('#frm',{
					rules : {
						gift_check1 : { digits: true }
						, gift_check2 : { digits: true }
						, gift_check3 : { digits: true }
						, gift_check4 : { digits: true }
						, gift_check5 : { digits: true }
						, gift_check6 : { digits: true }
						, gift_check7 : { digits: true }
						, gift_check8 : { digits: true }
						, gift_check9 : { digits: true }
					}
				})) {
					return false;
				}
	        	
	        	sum = $('#gift_check1').val()+$('#gift_check2').val()+$('#gift_check3').val()
	        	+$('#gift_check4').val()+$('#gift_check5').val()+$('#gift_check6').val()+$('#gift_check7').val()+$('#gift_check8').val()+$('#gift_check9').val();
	        	
	        	if(sum==0){
	        		alert("기프티콘을 선택해주시기 바랍니다.");
	        		return;
	        	}
	         }
	         
	         if($("#tpl_record_name").val().length == 0){    
	          	alert('신청자명을 입력해주시기 바랍니다.');
	              $("#tpl_record_name").focus();
	              return;
	         }else{
	         	if($("#tpl_record_hp1").val().length == 0){    
	              	alert('연락처를 입력해주시기 바랍니다.');
	                  $("#tpl_record_hp1").focus();
	                  return;
	             }else if($("#tpl_record_hp2").val().length == 0){    
	              	alert('연락처를 입력해주시기 바랍니다.');
	                 $("#tpl_record_hp2").focus();
	                 return;
	            }else if($("#tpl_record_hp3").val().length == 0){    
	              	alert('연락처를 입력해주시기 바랍니다.');
	                 $("#tpl_record_hp3").focus();
	                 return;
	            }
	         }
	    }else {
	        alert('포인트사용는 1만포인트 이상부터 신청가능합니다.');
	    } 
		
		ASM.ajax.post('/point/pointWrite.json', {
			enableMessage : false,
			formSelector : '#frm',
			success : function(data, processResult) {
				alert(processResult.message);
				
				if($("#img_idx").val()=="3"){
					if(confirm("룰렛 이벤트 화면으로 이동하시겠습니까?")){
						location.href="/mybox/eventPoint.do";
					}else{
						location.href="/mySendList.do";
					}
				}else{
					location.href="/mySendList.do";
				}
				
			},
			fail : function(data, processResult) {
				alert(processResult.message);
				return;
			},
			validate : {
				rules : {
					tpl_record_name : { required : true},
					tpl_record_hp1 : { required : true},
					tpl_record_hp2 : { required : true},
					tpl_record_hp3 : { required : true }
				}
			}
		}); 
	}else{
		alert('투찰율 70%, 가입일 30일 이후부터 신청가능합니다.');
	}
}

function goSubPage(idx){
	if("${pointYn}"=="Y"){
		if(idx=='4'){
			location.href="/myMallMain.do";
		}else{
			location.href="/mySendList.do?sendSub="+idx;
		}
	}else{
		alert('투찰율 70%, 가입일 30일 이후부터 신청가능합니다.');
	}
	
	
}
</script>

</body>
</html>