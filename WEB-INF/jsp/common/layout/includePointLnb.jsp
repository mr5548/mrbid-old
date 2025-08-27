<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/WEB-INF/jsp/common/layout/includeCommon.jsp" %>
<div class="left_menu">
	<p class="tit">포인트</p>
	<ul>
    	<li class="b_n"><p><a <c:if test="${param.tabType eq 'pointMng' }">class="on"</c:if> href="/myPointMng.do">포인트조회</a></p>
        	<ul class="left_sub">
            	<li><a href="/myPointMng.do?searchTplType=1">적립 자세히보기</a></li>
            	<li><a href="/myPointMng.do?searchTplType=2">사용 자세히보기</a></li>
            </ul>
        </li>
    	<li><a <c:if test="${param.tabType eq 'pointDay'}">class="on"</c:if> href="/myPointDay.do">출석체크</a></li>
    	<li><a <c:if test="${param.tabType eq 'pointEvent'}">class="on"</c:if> href="/mybox/eventPoint.do">룰렛돌리기</a></li>
    	<c:if test="${stockInfo.endYn eq 'N'}"><li><a <c:if test="${param.tabType eq 'event'}">class="on"</c:if> href="/mybox/event.do">주식룰렛</a></li></c:if>
    	<li class="b_n"><a <c:if test="${param.tabType eq 'pointUse' }">class="on"</c:if> href="/mySendList.do">포인트사용</a>
        	<c:if test="${pointYn eq 'Y'}">
        	<ul class="left_sub">
            	<li><a href="/mySendList.do?sendSub=1">수수료할인 바로가기</a></li>
            	<li><a href="/mySendList.do?sendSub=2">상품권교환 바로가기</a></li>
            	<li><a href="/mySendList.do?sendSub=3">기프티콘교환 바로가기</a></li>
            	<!-- <li><a href="/myMallMain.do">쇼핑몰 바로가기</a></li> -->
            </ul>
            </c:if>
        </li>
    	<li><a href="javascript:alert('준비중입니다')">포인트충전</a></li>
    	<li><a <c:if test="${param.tabType eq 'pointInfo'}">class="on"</c:if> href="/myPointInfo.do">포인트 적립안내</a></li>
    </ul>   
    <c:if test="${kakaInfo eq 0}">
    <p style="margin:15px 0;font-weight:bold;"><img src="/resources/front/images/point/icon_point03.gif"/> 쿠폰번호 </p>
    <p style="text-align:center" >    
    <input type="text" name="kakaoNum" id="kakaoNum" value="" maxlength="20" size="13"/>
    <a href="javascript:pointKakao();"><img src="/resources/front/images/point/btn_point_02.gif"/></a>
    </p>
    </c:if>
    <p class="banner"><img src="/resources/front/images/point/banner.gif"/></p>
</div>

<script type="text/javascript">
function pointKakao(){
	ASM.ajax.post('/kakaoPoint.json', {
		data : {
			kakaoNum : $("#kakaoNum").val()
		},
		/* enableMessage : true, // 메시지 노출 여부
		process : false,
		blockui : false, */
		success : function(data,processResult) {
			location.href="/myPointMng.do";
		},
		fail : function(data) {
			alert("포인트지급이 실패하였습니다.");
		}
	});
}
</script>