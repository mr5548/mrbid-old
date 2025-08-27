<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/WEB-INF/jsp/common/layout/includeCommon.jsp" %>
<%--
/**
 * 포인트 쇼밍몰
 * @author PHJ
 * @since 2021.11.03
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

	<!--[Content 2021.09.17]-->
	<div id="content" class="Middle print_target">
    
    	<div class="sub_visual">
        	<div>
                <p class="tit">미래 쇼핑몰</p>
        	</div>
            <p class="left_bg"></p>
        	<p class="right_bg"></p>
        </div> <!-- //sub_visual -->

		<div class="navi">
        	<div class="navi_box">
            	<p>Home&nbsp;&nbsp;>&nbsp;&nbsp;포인트&nbsp;&nbsp;>&nbsp;&nbsp;<a href="/myMallMain.do">미래 쇼핑몰</a></p>
            </div>
		</div> <!-- //navi -->

		<div class="content_box_2">
		    <div class="mall_box">
                
                <div class="mall_view">
                    <form name="frm" id="frm" method="post" action="">
		            <input type="hidden" name="tpl_ea" value="${resultMap.giveaway}" />
		            <input type="hidden" id="lid" name="lid" value="${pointInfo.tmi_id}" />
		            <input type="hidden" id="tpl_type2" name="tpl_type2" value="4" /><!-- 사용구분 -->
                	<div class="view_img"><img src="${resultMap.img_url}" width="90%"/></div>
                    <div class="view_txt">
                    	<p class="txt_tit">${resultMap.giveaway}</p>
                        <p class="txt_point"><fmt:formatNumber value="${resultMap.give_amt}" pattern="#,###" />P</p>
                        <div class="view_option">
                        	<ul>
                            	<c:if test="${!empty resultMap.option1 or !empty resultMap.option2}">
                            	<li>옵션 :
                                <select name="color_option">
                                    <option value="${resultMap.option1}">${resultMap.option1}</option>
                                    <option value="${resultMap.option2}">${resultMap.option2}</option>
                                    <option value="${resultMap.option3}">${resultMap.option3}</option>
                                </select></li>
                                </c:if>
                            	<li>수량 : <input type="text" id="tpl_point_send2" name="tpl_point_send2" value="" maxlength="10" style="text-align:right;"/></li>
                            </ul>
                        </div>
                        <ul class="view_information">
                            <li>주문금액 : <input type="text" id="tpl_point_send1" name="tpl_point_send1" value="" maxlength="50" readonly/></li>
                        	<li>신청자명 : <input type="text" id="tpl_record_name" name="tpl_record_name" value="" maxlength="45"/></li>
                        	<li class="tel">연락처 : <input type="text" id="tpl_record_hp1" name="tpl_record_hp1" value="" maxlength="3"/> - <input type="text" id="tpl_record_hp2" name="tpl_record_hp2" value="" maxlength="4"/> - <input type="text" id="tpl_record_hp3" name="tpl_record_hp3" value="" maxlength="4"/></li>
                        	<li>주소 : <input type="text" id="tpl_record_zip" name="tpl_record_zip" value="" maxlength="10" readonly/>
	                            <a href="#" class="btn_open_per_zip_code"><img src="${resourcePrefix }/images/common/mr_btn_postsearch.gif" align="middle" alt="우편번호검색" /></a>
	                            <p class="add_txt"><input type="text" id="tpl_record_address1" name="tpl_record_address1" value="" maxlength="150" align="middle" readonly=""></p>
	                            <p class="add_txt"><input type="text" id="tpl_record_address2" name="tpl_record_address2" value="" maxlength="150" align="middle"></p></li>
                        </ul>
                        <a class="btn_apply" href="javascript:point_write();"><img src="${resourcePrefix }/images/point/btn_apply_03.gif" /></a>
                    </div>
                    </form>
                </div> <!-- //mall_view -->
                
                <div class="view_area">
                	<img src="${resultMap.detail_url}" />
                	<img src="${resultMap.detail_url1}" />
                	<img src="${resultMap.detail_url2}" />
                	<!-- <img src="http://ai.esmplus.com/cobykorea/um2/cable/UMCA4in160W_Floor.jpg" /> -->
                </div> <!-- //view_area -->
            
			</div> <!-- //mall_box -->
		<%-- <div>
    <iframe width="100%" height="100%" id="ContentUrl" name="ContentUrl" src="${resultMap.detail_url}" scrolling="auto" frameborder="0" onload="setFrameHeight()" style="border:0px; min-height: 1200px;"></iframe>
</div> --%>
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
	$("#tpl_point_send2").bind('keyup', function(e) {
		if (!ASM.ajax.valid('#frm',{
				rules : {
					tpl_point_send2 : { digits: true }
				}
		})){
			$("#tpl_point_send2").val(0);
		} 
			
		let give_amt =  "${resultMap.give_amt}";
        $("#tpl_point_send1").val(give_amt*$("#tpl_point_send2").val());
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
});

function setFrameHeight(){
	/* alert(ContentUrl.document.body.scrollHeight);
    if (ContentUrl.document != null) {
        document.all.ContentUrl.style.height = ContentUrl.document.body.scrollHeight + 30 + "px";
       
    } */
}

function point_write(){
    //이행률 Y인 경우만 신청가능하도록 함. (사용가능조건- 투찰율 70%, 가입일 30일 이상 업체)
	if("${pointYn}"=="Y"){
				
	    var total_point = "${pointInfo.tmi_point}";
	    var send_point = $("#tpl_point_send1").val();
	    
	    if (total_point >= 10000) {
	    	if(total_point<parseInt(send_point)){
	    		alert('포인트가 부족합니다.');
	    		return false;
	    	}
	    	
         	if($("#tpl_point_send2").val().length == 0 || $("#tpl_point_send2").val() == "" || $("#tpl_point_send2").val() == 0){    
             	alert('수량을 입력 해주시기 바랍니다.');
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
				
				location.href="/myMallMain.do";
				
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
</script>
</body>
</html>