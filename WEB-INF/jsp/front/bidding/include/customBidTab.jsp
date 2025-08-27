<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/WEB-INF/jsp/common/layout/includeCommon.jsp" %>
<!--[Tab]-->
<div class="tabs03 new_tab tab_03 div_margin11">
	<ul>
		<li<c:if test="${param.tabType eq 'bidding' }"> class="current"</c:if>><a href="/custom/bidding.do"><span>입찰정보</span></a></li>
		<li<c:if test="${param.tabType eq 'successBid' }"> class="current"</c:if>><a class="center" href="/custom/successbid.do"><span>낙찰정보</span></a></li>
		<%-- 관리자로 로그인 한 상태에서만 해당 탭 메뉴가 노출됨 --%>
		<c:if test="${isAdminLogin }">
			<li<c:if test="${param.tabType eq 'config' }"> class="current"</c:if>><a href="/custom/config.do"><span>환경설정</span></a></li>
		</c:if>
	</ul>
</div>
<div class="clear"></div>
<!--[Tab end]-->

