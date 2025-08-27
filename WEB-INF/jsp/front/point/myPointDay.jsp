<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/WEB-INF/jsp/common/layout/includeCommon.jsp" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
	<jsp:include page="/WEB-INF/jsp/common/layout/includeFrontHead.jsp" />
	<style>
	.selected {background-color:#eee;}
<%--input[type="button"].checkPrice {font-size:9pt; color:red; padding-top:3px; cursor:hand; width:92px;}--%>
	.checkPrice {font-size:9pt; color:red; padding:10px; cursor:pointer; width:92px; border: 1px solid #ececec; background-color: #bdc1d1;}
	</style>
</head>
<jsp:useBean id="now" class="java.util.Date" />
<body>
<div id="index" class="Layout02">
	
	<div id="wrap">

	<!--[Top]-->
	<jsp:include page="/WEB-INF/jsp/common/layout/includeFrontTopNew.jsp" />
	<!--[Top End]-->

	<!--[Content]-->
	<div id="content" class="Middle print_target">
    
    	<div class="sub_visual">
        	<div>
                <p class="tit">출석체크</p>
        	</div>
            <p class="left_bg"></p>
        	<p class="right_bg"></p>
        </div> <!-- //sub_visual -->

		<div class="navi">
        	<div class="navi_box">
            	<p>Home&nbsp;&nbsp;>&nbsp;&nbsp;포인트&nbsp;&nbsp;>&nbsp;&nbsp;출석체크</p>
            </div>
		</div> <!-- //navi -->

		<div class="content_box_2">
		    <!-- left_menu -->
		    <jsp:include page="/WEB-INF/jsp/common/layout/includePointLnb.jsp">
		    <jsp:param name="tabType" value="pointDay" />
		    </jsp:include>
        	<!-- //left_menu -->
        	
        	<div class="cont_point_01">
        	
        	<div class="point_visual">
            	<div class="point_visual_box">
                    <span style="cursor:pointer;" onmouseover="popup('on')" onmouseout="popup('off')" class="point_check">출석체크 안내</span>
                        <div class="Sub_in_div01_n">
                          <div id="view" class="Sub_mark_View">
                                <img src="resources/front/images/point/check.gif" alt="출석체크" />
                            </div>
                        </div>
                </div>
            </div><!-- //point_visual-->
            
            <div class="point_check_box">
            
                <div class="point_tit">
                	<p>${dailyInfo.month }월 나의 출석체크 횟수 <span><strong> ${dailyInfo.pointDaySum}</strong>일</span></p>
                </div> <!-- //point_tit -->
        
                <table width="100%" class="table04 tb_04">
                    
                    <caption>목록</caption>
    
                    <colgroup>
                        <col width="14%;"/>
                        <col width="14%;"/>
                        <col width="14%;"/>
                        <col width="14%"/>
                        <col width="14%"/>
                        <col width="14%"/>
                        <col width="14%"/>
                    </colgroup>
    
                    <thead>
                        <tr>
                            <th scope="col">일</th>
                            <th scope="col">월</th>
                            <th scope="col">화</th>
                            <th scope="col">수</th>
                            <th scope="col">목</th>
                            <th scope="col">금</th>
                            <th class="bod_r" scope="col">토</th>
                        </tr>
                    </thead>
    
                    <tbody>
                        <c:forEach var="daily" items="${dailyInfo.dailyList}" varStatus="dailyStatus">
                            <c:set var="setCss" value=''/>
                        	<c:if test="${daily.pointCheck eq 'Y'}"><c:set var="setCss" value='class="on"'/></c:if>
			                <c:if test="${dailyStatus.index eq 0}"><tr>
			                <c:choose>
			                <c:when test="${daily.dayOfWeek eq '일'}"><td ${setCss}>${daily.date}</td></c:when>
			                <c:when test="${daily.dayOfWeek eq '월'}"><td></td><td ${setCss}>${daily.date}</td></c:when>
			                <c:when test="${daily.dayOfWeek eq '화'}"><td></td><td></td><td ${setCss}>${daily.date}</td></c:when>
			                <c:when test="${daily.dayOfWeek eq '수'}"><td></td><td></td><td></td><td ${setCss}>${daily.date}</td></c:when>
			                <c:when test="${daily.dayOfWeek eq '목'}"><td></td><td></td><td></td><td></td><td ${setCss}>${daily.date}</td></c:when>
			                <c:when test="${daily.dayOfWeek eq '금'}"><td></td><td></td><td></td><td></td><td></td><td ${setCss}>${daily.date}</td></c:when>
			                </c:choose>
			                </c:if>
			                <c:if test="${dailyStatus.index ne 0}">
			                	<c:choose>
					                <c:when test="${daily.dayOfWeek eq '일'}"><tr><td ${setCss}>${daily.date}</td></c:when>
					                <c:when test="${daily.dayOfWeek ne '토'}"><td ${setCss}>${daily.date}</td></c:when>
			                	</c:choose>
			                </c:if>
			                <c:if test="${daily.dayOfWeek eq '토'}"><td class="bod_r">${daily.date}</td></tr></c:if>
						  </c:forEach>
                    </tbody>
    
                </table>
				<form name="searchForm" id="searchForm" method="post" action="/myPointDay.do">			
                <div class="btn_box">
                	<ul>
                    	<li class="first"><a href="/myPointDay.do?year=${dailyInfo.prevYear }&month=${dailyInfo.prevMonth }"><img src="resources/front/images/point/btn_pre.gif" alt="이전달로 가기" /></a></li>
                    	<li class="center">
                    		<c:choose>
                    			<c:when test="${dailyInfo.pointDayCnt eq 0}"><a href="javascript:pointDayCheck()"><img src="resources/front/images/point/btn_check.gif" alt="출석체크 하기" /></a></c:when>
                    			<c:otherwise><img src="resources/front/images/point/btn_check_off.gif"/>
                    			</c:otherwise>
                    		</c:choose>
                    	<li class="right"><a href="/myPointDay.do?year=${dailyInfo.nextYear }&month=${dailyInfo.nextMonth }"><img src="resources/front/images/point/btn_next.gif" alt="다음달로 가기" /></a></li>
                    </ul>
                </div> <!-- //btn_box -->
                </form>
                
                 
            </div> <!-- //point_check_box -->
            </div> <!-- // cont_point_01 -->
		</div><!-- //content_box -->


	</div>
	<!--[Content End]-->
	
	<div style="float:clear"/>
	
	<!-- <iframe width="100%" height="100%" src="https://dionyziz.com/graphics/canvas-tetris/"></iframe> -->
	

	<!--[Copyright]-->
	<jsp:include page="/WEB-INF/jsp/common/layout/includeFrontFooterNew.jsp" />
	<!--[Copyright end]-->
	
	</div> <!-- //warp -->

</div>

<!-- 프린트영역 -->
<div id="print_area"></div>


<!-- Script Defined -->
<jsp:include page="/WEB-INF/jsp/common/layout/includeScript.jsp" />

<script type="text/javascript">
function pointDayCheck(){
	$.blockUI({
		message: '<img src="resources/front/images/point/loding.gif" />',
		overlayCSS: { backgroundColor: '#fff', opacity:	1 },
		css: {border:		'none'}
	});
	
	ASM.ajax.post('/myPontDayinsert.json', {
		enableMessage : false, // 메시지 노출 여부
		process : false,
		blockui : false,
		success : function(data) {
			setTimeout(reSet, 500);
		},
		fail : function(data) {
			alert("포인트지급이 실패하였습니다.");
		}
	});
}

function reSet(){
	$.unblockUI();
	ASM.reload();
}

function popup(arg){
	if(arg=='on'){
		view.style.visibility = 'visible';
	}else{
		view.style.visibility = 'hidden';
	}		
}

//이벤트
function fnSetEvent(){
	if("<c:out value='${isAdminLogin}'/>"=="true" && '${adminStaff.idNum}'!="0927"){
		alert("관리자는 실행권한이 없습니다.");
		return;
	}else{
		$.blockUI({message: "processing..."});
		ASM.ajax.post('/mybox/mbEvent.json', {
			enableMessage : false, // 메시지 노출 여부
			process : true,
			success : function(data, processResult) {
				alert(processResult.message);
				$.unblockUI();
				/*if (typeof(callback) == 'function') {
					callback();
				} else {
					ASM.reload();
				}*/
				
			},
			fail : function(data, processResult) {
				alert(processResult.message);
				$.unblockUI();
			}
		});
	}
}

// mbResult 수정
function updateMbResult(mbNum, mbResult, delYn, callback) {
	
	ASM.ajax.post('/mybox/mbResult.json', {
		data : {
			mbNum : mbNum,
			mbResult : mbResult,
			delYn : delYn
		},
		enableMessage : false, // 메시지 노출 여부
		process : true,
		success : function(data, processResult) {
			/* if (typeof(callback) == 'function') {
				callback();
			} else {
				ASM.reload();
			} */
			
		},
		fail : function(data, processResult) {
			alert(processResult.message);
		}
	});
}
</script>

</body>
</html>