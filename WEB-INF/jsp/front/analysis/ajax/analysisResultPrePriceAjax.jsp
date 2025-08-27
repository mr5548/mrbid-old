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
		<!-- <div class="content_ico_div fb div_margin6"> --><div class="fb tit_icon">분석유형</div>

		<!-- 탭영역 -->
		<jsp:include page="../include/analysisResultTab.jsp" >
			<jsp:param name="tabType" value="preprice" />
		</jsp:include>

		<!--[분석유형 목록]-->
		<div class="txt_pad4">
			<table width="100%" class="table04 tb_04">
				<caption>15예가보기</caption>

				<colgroup>
					<col width="3%"/>
					<col width="8%"/>
					<col width="5%"/>
					<col width="5%"/>
					<col width="5%"/>
					<col width="5%"/>
					<col width="5%"/>
					<col width="5%"/>
					<col width="5%"/>
					<col width="5%"/>
					<col width="5%"/>
					<col width="5%"/>
					<col width="5%"/>
					<col width="5%"/>
					<col width="5%"/>
					<col width="5%"/>
					<col width="5%"/>
					<col width="7%"/>
					<col width="8%"/>
				</colgroup>

				<thead>
					<tr>
						<th class="bod_l" scope="col">번호</th>
						<th scope="col">입찰일시</th>
						<th scope="col">1번</th>
						<th scope="col">2번</th>
						<th scope="col">3번</th>
						<th scope="col">4번</th>
						<th scope="col">5번</th>
						<th scope="col">6번</th>
						<th scope="col">7번</th>
						<th scope="col">8번</th>
						<th scope="col">9번</th>
						<th scope="col">10번</th>
						<th scope="col">11번</th>
						<th scope="col">12번</th>
						<th scope="col">13번</th>
						<th scope="col">14번</th>
						<th scope="col">15번</th>
						<th scope="col">15개평균</th>
						<th class="bod_r" scope="col">낙찰율</th>
					</tr>
				</thead>

				<tbody>
					<tr>
						<td class="bod_l" colspan="2">추첨빈도</td>
						<c:set var="averageInfo" value="${prePriceAnalysisInfo.averageInfo }" />
						<c:forEach var="rotteryRate" items="${averageInfo.rotteryRateList }" varStatus="rotteryRateStatus" >
							<td><fmt:formatNumber value="${rotteryRate }" pattern="#.#" />%</td>
						</c:forEach>
						<td><fmt:formatNumber value="${averageInfo.average }" pattern="#.##" /></td>
						<td class="bod_r"><fmt:formatNumber value="${averageInfo.soldRate }" pattern="#.####" /></td>
					</tr>
					<c:choose>
						<c:when test="${!empty prePriceAnalysisInfo.prePriceAnalysisList }">
							<c:forEach var="prePriceAnalysis" items="${prePriceAnalysisInfo.prePriceAnalysisList }" varStatus="prePriceAnalysisListStatus" >
								<tr>
									<td class="bod_l">${prePriceAnalysisListStatus.count }</td>
									<td><mr:formatDate type="long" value="${prePriceAnalysis.openBidTime }" pattern="yy/MM/dd" default="-"/></td>
									<c:forEach var="prePrice" items="${prePriceAnalysis.prePriceList }" varStatus="prePriceStatus">
										<td><fmt:formatNumber value="${prePrice.percentage }" pattern="#.#" /></td>
									</c:forEach>
									<td><fmt:formatNumber value="${prePriceAnalysis.average }" pattern="#.##" /></td>
									<td class="bod_r"><fmt:formatNumber value="${prePriceAnalysis.soldRate }" pattern="#.####" />%</td>
								</tr>
							</c:forEach>
						</c:when>
						<c:otherwise>
						</c:otherwise>
					</c:choose>
				</tbody>

			</table>
		</div>
		<!--[분석유형 목록 end]-->

	</div>
	<!--[분석유형 end]-->

</div>
<!--[검색결과 및 분석유형 end]-->
<input id="number" type="hidden" value="${paramMap.analysisNumber}"/>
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