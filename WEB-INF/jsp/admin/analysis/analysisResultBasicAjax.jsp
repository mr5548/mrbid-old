<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/WEB-INF/jsp/common/layout/includeCommon.jsp" %>

<!--[검색결과 및 분석유형]-->
<!-- <div class="contentbox_div"> -->
<div class="option_box">
	<!--[검색결과]-->
	<!-- <div class="div_margin6"> -->
	<div>
		<table width="100%" class="table03 tb_03">
			<caption>검색결과</caption>

			<%-- <tbody>
				<tr>
					<td class="tds" width="10%">검색결과</td>
					<td class="bod_r">

						<div class="div_margin6">
							<span class="div_margin2"><strong>발주처:</strong> <span id="result_organ"></span></span>
							<span class="div_margin2"><strong>종목:</strong> <span id="result_license"></span></span>
						</div>

						<div class="div_margin2">
							<span class="div_margin2"><strong>출력갯수:</strong>
								<c:choose>
									<c:when test="${totalCount lt paramMap.recordCountPerPage }">
										<fmt:formatNumber value="${totalCount }" pattern="#,###" />건
									</c:when>
									<c:otherwise>
										<fmt:formatNumber value="${paramMap.recordCountPerPage }" pattern="#,###" />건
									</c:otherwise>
								</c:choose>
							</span>
							<span class="div_margin2"><strong>금액:</strong> <span id="result_basic_price">0</span></span>
						</div>

					</td>
				</tr>
			</tbody> --%>

		</table>
	</div>
	<!--[검색결과 end]-->


	<!--[분석유형]-->
	<!-- <div class="contentbox_div03"> -->
	<div class="option_box_3">

		<!--[분석유형 목록]-->
		<div class="txt_pad4" style="overflow-y:auto;height:250px">
			<table width="100%"  class="table04 tb_04">
				<caption>기본분석</caption>

				<colgroup>
					<col width="4%">
                    <col width="6%">
                    <col width="10%">
                    <col width="10%">
                    <col width="10%">
                    <col width="10%">
                    <col width="10%">
                    <col width="10%">
                    <col width="10%">
                    <col width="10%">
                    <col width="10%">
				</colgroup>

				<thead>
					<tr>
						<th class="bod_l" scope="col">번호</th>
						<th scope="col">입찰일시</th>
						<th scope="col">공고번호</th>
						<th scope="col">종목</th>
						<th scope="col">지역제한</th>
						<th scope="col">기초금액</th>
						<th scope="col">낙찰업체</th>
						<th scope="col">낙찰금액</th>
						<th scope="col">예가/기초</th>
						<th scope="col">낙찰율</th>
						<th class="bod_r" scope="col">업체수</th>
					</tr>
				</thead>

				<tbody>
					<c:choose>
						<c:when test="${!empty basicAnalysisList }">
							<c:forEach var="analysis" items="${basicAnalysisList }" varStatus="analysisStatus" >
								<tr>
									<td class="bod_l">
										${analysisStatus.count }
										<input name="number" type="checkbox" value="${analysis.number}" <c:if test="${fn:indexOf(paramMap.analysisNumber,analysis.number)>-1}">checked</c:if>>
									</td>
									<td><mr:formatDate type="long" value="${analysis.openBidTime }" view="simple" default="-"/></td>
									<td class="txt_l">
										<%-- <a href="/successbid/detail.do?number=${analysis.number }">${analysis.noticeName }</a>
										<br /> --%>
										<span>${analysis.noticeNumber }<c:if test="${!empty analysis.noticeChasu }">-${analysis.noticeChasu }</c:if></span>
										<!-- 공고 아이콘 -->
										<mr:noticeIcon contractMethod="${analysis.contractMethod }"
														noticeType="${analysis.noticeType }"
														bidType="${analysis.bidType }"
														explainLimit="${analysis.explainLimit }"
														coWorkAccept="${analysis.coWorkAccept }"
														coWorkAcceptClose="${analysis.coWorkAcceptClose }"/>
									</td>
									<td>${analysis.licenseName }</td>
									<td>${analysis.localName }</td>
									<td><fmt:formatNumber value="${analysis.basePrice }" pattern="#,###" /></td>
									<td>${analysis.rank1CompanyName }</td>
									<td><fmt:formatNumber value="${analysis.resultPrice }" pattern="#,###" /></td>
									<td><fmt:formatNumber value="${analysis.confirmRateStr }" pattern=".0000" />%
									</td>
									<td><fmt:formatNumber value="${analysis.soldRateStr }" pattern=".0000" />%</td>
									<td class="bod_r">${analysis.totalJoinCompanyCount }</td>
								</tr>
							</c:forEach>
						</c:when>
						<c:otherwise>
							<td class="bod_l" colspan="11">조회된 데이터가 없습니다.</td>
						</c:otherwise>
					</c:choose>
				</tbody>

			</table>
		</div>
		<!--[분석유형 목록 end]-->
		
		<!-- 탭영역 -->
		<jsp:include page="../include/analysisResultTab.jsp" >
			<jsp:param name="tabType" value="basic" />
		</jsp:include>

	</div>
	<!--[분석유형 end]-->

</div>
<!--[검색결과 및 분석유형 end]-->

<script type="text/javascript">
$(document).ready(function() {

	// 검색결과 세팅 (검색옵션이 유지되는 상태에서 또 노출하기 때문에.. 그리고 공통 코드가 없기때문에 기존에 사용된 폼에서 조회...)
	$('#result_organ').text($('#analysisForm input[name=organOrder]').val());
	$('#result_license').text($('#analysisForm select[name=license] option:selected').text());
	
	var basicPrice = '';
	basicPrice += $('#analysisForm input[name=minBasePrice]').val();
	basicPrice += ' ~ '
	basicPrice += $('#analysisForm input[name=maxBasePrice]').val();
	
	$('#result_basic_price').text(basicPrice);
	
	// 사정율 영역 숨김
	$('#bidPercent').hide();
});
</script>