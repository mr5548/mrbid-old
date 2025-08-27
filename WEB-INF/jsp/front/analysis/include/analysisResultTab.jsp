<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/WEB-INF/jsp/common/layout/includeCommon.jsp" %>

<!--[Tab]-->
<!-- <div class="tabs02 tab_analysis_result_type"> -->
<div class="tab_analysis_result_type tabs_box">
	<ul class="tab_s tab_s02">
		<li<c:if test="${param.tabType eq 'basic' }"> class="current first"</c:if>><a href="/analysis/result/basic.do"><span>기본분석</span></a></li>
		<li<c:if test="${param.tabType eq 'preprice' }"> class="current"</c:if>><a href="/analysis/result/preprice.do"><span>15예가보기</span></a></li>
		<li<c:if test="${param.tabType eq 'graph' }"> class="current"</c:if>><a href="/analysis/result/graph.do"><span>그래프분석(진행중인공사건)</span></a></li>
		<li<c:if test="${param.tabType eq 'all' }"> class="current last"</c:if>><a href="/analysis/result/all.do"><span>분석통합데이터</span></a></li>
	</ul>
</div>
<!--[Tab end]-->

<div class="clear"></div>

<script type="text/javascript">
$(document).ready(function() {
	
	// 결과 타입 탭 선택 바인딩
	$('.tab_analysis_result_type a').bind('click', function(e) {
		e.preventDefault();
		
		// 호출한 페이지의 processAnalysis 함수 참조
		// - /front/analysis/analysis.jsp
		processAnalysis(this.href);
		
	});
});
</script>