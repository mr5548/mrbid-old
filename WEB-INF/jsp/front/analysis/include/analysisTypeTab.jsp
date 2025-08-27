<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/WEB-INF/jsp/common/layout/includeCommon.jsp" %>


<!--[Tab]-->
<div class="tabs01">
	<ul>
		<li<c:if test="${param.tabType eq 'organ' }"> class="current"</c:if>><a href="/analysis/organ.do"><span>발주처 낙찰분석</span></a></li>
		<li<c:if test="${param.tabType eq 'competitor' }"> class="current"</c:if>><a href="/analysis/competitor.do"><span>경쟁사 투찰성향분석</span></a></li>
		<li<c:if test="${param.tabType eq 'ranking' }"> class="current"</c:if>><a href="/analysis/ranking.do"><span>1순위업체 투찰분석</span></a></li>
		<li<c:if test="${param.tabType eq 'myBidding' }"> class="current"</c:if>><a href="/analysis/myBidding.do"><span>나의 투찰분석</span></a></li>
	</ul>
</div>
<div class="clear"></div>
<!--[Tab end]-->