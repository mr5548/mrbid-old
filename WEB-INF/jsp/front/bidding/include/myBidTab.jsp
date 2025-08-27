<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/WEB-INF/jsp/common/layout/includeCommon.jsp" %>

<!--[Tab]-->
<div class="tabs03 new_tab ${frontUser.nakchalYn eq 'Y' ? 'tab_03_1':'tab_03'} div_margin11">
	<ul>
		<li<c:if test="${param.tabType eq 'room' }"> class="current"</c:if>><a href="/mybox/bidroom.do"><span>투찰실</span></a></li>
		<li<c:if test="${param.tabType eq 'result' }"> class="current"</c:if>><a class="m_left" href="/mybox/result.do"><span>내입찰결과</span></a></li>
		<li<c:if test="${param.tabType eq 'manage' }"> class="current"</c:if>><a class="m_left" href="/myboxManage.do"><span>이행율현황</span></a></li>
		<c:if test="${frontUser.nakchalYn eq 'Y'}">
		<li<c:if test="${param.tabType eq 'nakchal' }"> class="current"</c:if>><a class="m_left" href="/mybox/myboxNakchal.do"><span>낙찰현황</span></a></li>
		</c:if>
		<%-- <c:if test="${param.tabType eq 'room' }">
			<li><a href="/mybox/browser.do" class="btn_open_browser_popup m_left"><span>투찰오류시 해결방법</span></a></li>
		</c:if> 
		
		<li<c:if test="${param.tabType eq 'event' }"> class="current"</c:if>><a href="/mybox/event.do"><span>이벤트</span></a></li>
		 
		<li<c:if test="${param.tabType eq 'eventPoint' }"> class="current"</c:if>><a href="/mybox/eventPoint.do"><span>이벤트(포인트)</span></a></li>
		--%>
	</ul>
</div>
<div class="clear"></div>
<!--[Tab end]-->

<script type="text/javascript">
$(document).ready(function() {
	
	// 투찰오류시 해결방법 버튼 바인딩
	$('.btn_open_browser_popup').bind('click', function(e) {
		e.preventDefault();
		
		ASM.open(this.href, {
			width : 1200,
			height : 800,
			scrollbars : 'yes'
		});
		
	});
	
});
</script>