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
			<jsp:param name="tabType" value="all" />
		</jsp:include>

		<!--[분석유형 목록]-->
		<div class="txt_pad4">
			<table width="100%" class="table05 tb_05">
				<caption>분석통합데이터</caption>

				<colgroup>
					<col style="width:auto;"/>
					<col style="width:auto;"/>
					<col style="width:auto;"/>
					<col style="width:auto;"/>
					<col style="width:auto;"/>
					<col style="width:auto;"/>
					<col style="width:auto;"/>
					<col style="width:auto;"/>
					<col style="width:auto;"/>
					<col style="width:auto;"/>
					<col style="width:auto;"/>
					<col style="width:auto;"/>
					<col style="width:auto;"/>
					<col style="width:auto;"/>
					<!--
					<col style="width:auto;"/>
					<col style="width:auto;"/>
					<col style="width:auto;"/>
					<col style="width:auto;"/>
					<col style="width:auto;"/>
					<col style="width:auto;"/>
					<col style="width:auto;"/>
					<col style="width:auto;"/>
					<col style="width:auto;"/>
					<col style="width:auto;"/>
					<col style="width:auto;"/>
					//-->
				</colgroup>

				<thead>
					<tr>
						<th scope="col">&nbsp;</th>
						<th scope="col">&nbsp;</th>
						<th colspan="2" scope="col">0.00</th>
						<th colspan="2" scope="col">0.01</th>
						<th colspan="2" scope="col">0.02</th>
						<th colspan="2" scope="col">0.03</th>
						<th colspan="2" scope="col">0.04</th>
						<th colspan="2" scope="col">0.05</th>
						<th colspan="2" scope="col">0.06</th>
						<th colspan="2" scope="col">0.07</th>
						<th colspan="2" scope="col">0.08</th>
						<th colspan="2" scope="col">0.09</th>
						<th scope="col">&nbsp;</th>
						<th colspan="2" scope="col">종합</th>
					</tr>
				</thead>

				<tfoot>
					<tr>
						<td class="bg04">&nbsp;</td>
						<td class="bg04">합계</td>
						<c:forEach var="total" items="${totalAnalysisInfo.totalList }" varStatus="totalStatus">
							<td class="bg04"><%-- <font color="red">${total.rotteryCount }</font> --%><span class="point">${total.rotteryCount }</span></td>
							<td class="bg04">${total.companyCount }</td>
						</c:forEach>
						<td class="bg02">-</td>
						<td class="bg03"><%-- <font color="red">${totalAnalysisInfo.minusRotteryCount + totalAnalysisInfo.plusRotteryCount}</font> --%><span class="point">${totalAnalysisInfo.minusRotteryCount + totalAnalysisInfo.plusRotteryCount}</span></td>
						<td class="bg03">${totalAnalysisInfo.minusCompanyCount+totalAnalysisInfo.plusCompanyCount  }</td>
					</tr>
					<tr>
						<td class="bg03">&nbsp;</td>
						<td class="bg02">예가율</td>
						<td class="bg03">예가</td>
						<td class="bg03">업체</td>
						<td class="bg03">예가</td>
						<td class="bg03">업체</td>
						<td class="bg03">예가</td>
						<td class="bg03">업체</td>
						<td class="bg03">예가</td>
						<td class="bg03">업체</td>
						<td class="bg03">예가</td>
						<td class="bg03">업체</td>
						<td class="bg03">예가</td>
						<td class="bg03">업체</td>
						<td class="bg03">예가</td>
						<td class="bg03">업체</td>
						<td class="bg03">예가</td>
						<td class="bg03">업체</td>
						<td class="bg03">예가</td>
						<td class="bg03">업체</td>
						<td class="bg03">예가</td>
						<td class="bg03">업체</td>
						<td class="bg02">예가율</td>
						<td class="bg03">예가</td>
						<td class="bg03">업체</td>
					</tr>
					<!-- <tr>
						<td>&nbsp;</td>
						<td class="txt_l">&nbsp;</td>
						<td class="txt_l" colspan="2">0.00</td>
						<td class="txt_l" colspan="2">0.01</td>
						<td class="txt_l" colspan="2">0.02</td>
						<td class="txt_l" colspan="2">0.03</td>
						<td class="txt_l" colspan="2">0.04</td>
						<td class="txt_l" colspan="2">0.05</td>
						<td class="txt_l" colspan="2">0.06</td>
						<td class="txt_l" colspan="2">0.07</td>
						<td class="txt_l" colspan="2">0.08</td>
						<td class="txt_l" colspan="2">0.09</td>
						<td class="txt_l">&nbsp;</td>
						<td colspan="2">종합</td>
					</tr> -->
					
					<tr>
						<!-- <td scope="col" style="background-color: rgb(236,246,255)">&nbsp;</td>
						<td scope="col" style="background-color: rgb(236,246,255)">&nbsp;</td>
						<td colspan="2" style="background-color: rgb(236,246,255)">0.00</td>
						<td colspan="2" scope="col" style="background-color: rgb(236,246,255)">0.01</td>
						<td colspan="2" scope="col" style="background-color: rgb(236,246,255)">0.02</td>
						<td colspan="2" scope="col" style="background-color: rgb(236,246,255)">0.03</td>
						<td colspan="2" scope="col" style="background-color: rgb(236,246,255)">0.04</td>
						<td colspan="2" scope="col" style="background-color: rgb(236,246,255)">0.05</td>
						<td colspan="2" scope="col" style="background-color: rgb(236,246,255)">0.06</td>
						<td colspan="2" scope="col" style="background-color: rgb(236,246,255)">0.07</td>
						<td colspan="2" scope="col" style="background-color: rgb(236,246,255)">0.08</td>
						<td colspan="2" scope="col" style="background-color: rgb(236,246,255)">0.09</td>
						<td scope="col" style="background-color: rgb(236,246,255)">&nbsp;</td>
						<td colspan="2" scope="col" style="background-color: rgb(236,246,255)">종합</td> -->
						
						<td scope="col" class="bottom_bg">&nbsp;</td>
						<td scope="col" class="bottom_bg">&nbsp;</td>
						<td colspan="2" class="bottom_bg">0.00</td>
						<td colspan="2" scope="col" class="bottom_bg">0.01</td>
						<td colspan="2" scope="col" class="bottom_bg">0.02</td>
						<td colspan="2" scope="col" class="bottom_bg">0.03</td>
						<td colspan="2" scope="col" class="bottom_bg">0.04</td>
						<td colspan="2" scope="col" class="bottom_bg">0.05</td>
						<td colspan="2" scope="col" class="bottom_bg">0.06</td>
						<td colspan="2" scope="col" class="bottom_bg">0.07</td>
						<td colspan="2" scope="col" class="bottom_bg">0.08</td>
						<td colspan="2" scope="col" class="bottom_bg">0.09</td>
						<td scope="col" class="bottom_bg">&nbsp;</td>
						<td colspan="2" scope="col" class="bottom_bg">종합</td>
					</tr>
				</tfoot>

				<tbody>
					<tr class="bg01">
						<td>&nbsp;</td>
						<td>예가율</td>
						<td>예가</td>
						<td>업체</td>
						<td>예가</td>
						<td>업체</td>
						<td>예가</td>
						<td>업체</td>
						<td>예가</td>
						<td>업체</td>
						<td>예가</td>
						<td>업체</td>
						<td>예가</td>
						<td>업체</td>
						<td>예가</td>
						<td>업체</td>
						<td>예가</td>
						<td>업체</td>
						<td>예가</td>
						<td>업체</td>
						<td>예가</td>
						<td>업체</td>
						<td>예가율</td>
						<td>예가</td>
						<td>업체</td>
					</tr>
					
					<%--minus 영역 첫번째 행 처리 --%>
					<tr>
						<c:set var="minus" value="${totalAnalysisInfo.minusList[0] }" />
						<td class="bg02" rowspan="${fn:length(totalAnalysisInfo.minusList) }">(-)</td>
						<td class="bg02">${minus.value }</td>
						<c:forEach var="detail" items="${minus.detailList }" varStatus="detailStatus">
							<td class="tooltip_show_detail2<c:if test="${minus.rotteryCount > 0 }"> bg05</c:if>">
								<c:choose>
									<c:when test="${detail.rotteryCount > 0 }"><font color="red">${detail.rotteryCount }</font>
									<c:if test="${!empty detail.prePriceRateList}">
										<table class="table05 detail_tooltip2">
											<tbody>
												<c:forEach var="preRate" items="${detail.prePriceRateList}" varStatus="companyStatus">
													<tr>
														<td>${preRate.prePriceRate}</td>
													</tr>
												</c:forEach>
											</tbody>
										</table>
									</c:if>
									</c:when>
								</c:choose>
							</td>
							<td class="tooltip_show_detail<c:if test="${minus.rotteryCount > 0 }"> bg05</c:if>">
								<c:choose>
									<c:when test="${detail.companyCount > 0 }">
										${detail.companyCount }
										<c:if test="${!empty detail.joinCompanyList }">
											<table class="table05 detail_tooltip">
												<tbody>
													<c:forEach var="company" items="${detail.joinCompanyList }" varStatus="companyStatus">
														<tr>
															<td>${company.noticeNumber }</td>
															<td><%-- ${company.companyRate } --%>${company.companyRateStr }</td>
															<td>${company.companyName }</td>
														</tr>
													</c:forEach>
												</tbody>
											</table>
										</c:if>
									</c:when>
								</c:choose>
							</td>
						</c:forEach>
						<td class="bg02">${minus.value }</td>
						<td class="tooltip_show_detail2<c:if test="${minus.rotteryCount > 0 }"> bg05</c:if>">
							<c:choose>
								<c:when test="${minus.rotteryCount > 0 }"><font color="red">${minus.rotteryCount }</font>
								<c:if test="${!empty detail.prePriceRateList}">
									<table class="table05 detail_tooltip2">
										<tbody>
											<c:forEach var="preRate" items="${detail.prePriceRateList}" varStatus="companyStatus">
												<tr>
													<td>${preRate.prePriceRate}</td>
												</tr>
											</c:forEach>
										</tbody>
									</table>
								</c:if>
								</c:when>
							</c:choose>
						</td>
						<td <c:if test="${minus.rotteryCount > 0 }">class="bg05"</c:if>>
							<c:choose>
								<c:when test="${minus.companyCount > 0 }">${minus.companyCount }</c:when>
							</c:choose>
						</td>
					</tr>
					
					<%--minus 영역 나머지 행 처리 --%>
					<c:forEach begin="1" end="${fn:length(totalAnalysisInfo.minusList) - 1 }" varStatus="minusStatus" >
						<c:set var="minus" value="${totalAnalysisInfo.minusList[minusStatus.index] }" />
						<tr>
							<td class="bg02">${minus.value }</td>
							<c:forEach var="detail" items="${minus.detailList }" varStatus="detailStatus">
								<td class="tooltip_show_detail2<c:if test="${minus.rotteryCount > 0 }"> bg05</c:if>">
									<c:choose>
										<c:when test="${detail.rotteryCount > 0 }"><font color="red">${detail.rotteryCount }</font>
										<c:if test="${!empty detail.prePriceRateList}">
										<table class="table05 detail_tooltip2">
											<tbody>
												<c:forEach var="preRate" items="${detail.prePriceRateList}" varStatus="companyStatus">
													<tr>
														<td>${preRate.prePriceRate}</td>
													</tr>
												</c:forEach>
											</tbody>
										</table>
									</c:if>
										</c:when>
									</c:choose>
								</td>
								<td class="tooltip_show_detail<c:if test="${minus.rotteryCount > 0 }"> bg05</c:if>">
									<c:choose>
										<c:when test="${detail.companyCount > 0 }">
											${detail.companyCount }
											<c:if test="${!empty detail.joinCompanyList }">
												<table class="table05 detail_tooltip">
													<tbody>
														<c:forEach var="company" items="${detail.joinCompanyList }" varStatus="companyStatus">
															<tr>
																<td>${company.noticeNumber }</td>
																<td><%-- ${company.companyRate } --%><c:out value="${company.companyRateStr }"/></td>
																<td>${company.companyName }</td>
															</tr>
														</c:forEach>
													</tbody>
												</table>
											</c:if>
										</c:when>
									</c:choose>
								</td>
							</c:forEach>
							<td class="bg02">${minus.value }</td>
							<td <c:if test="${minus.rotteryCount > 0 }">class="bg05"</c:if>>
								<c:choose>
									<c:when test="${minus.rotteryCount > 0 }"><font color="red">${minus.rotteryCount }</font></c:when>
								</c:choose>
							</td>
							<td <c:if test="${minus.rotteryCount > 0 }">class="bg05"</c:if>>
								<c:choose>
									<c:when test="${minus.companyCount > 0 }">${minus.companyCount }</c:when>
								</c:choose>
							</td>
						</tr>
					</c:forEach>
					
					<%--plus 영역 첫번째 행 처리 --%>
					<tr>
						<c:set var="plus" value="${totalAnalysisInfo.plusList[0] }" />
						<td class="bg03" rowspan="${fn:length(totalAnalysisInfo.plusList) }">(+)</td>
						<td class="bg03">${plus.value }</td>
						<c:forEach var="detail" items="${plus.detailList }" varStatus="detailStatus">
							<td class="tooltip_show_detail2<c:if test="${plus.rotteryCount > 0 }"> bg05</c:if>">
								<c:choose>
									<c:when test="${detail.rotteryCount > 0 }"><font color="red">${detail.rotteryCount }</font>
									<c:if test="${!empty detail.prePriceRateList}">
										<table class="table05 detail_tooltip2">
											<tbody>
												<c:forEach var="preRate" items="${detail.prePriceRateList}" varStatus="companyStatus">
													<tr>
														<td>${preRate.prePriceRate}</td>
													</tr>
												</c:forEach>
											</tbody>
										</table>
									</c:if>
									</c:when>
								</c:choose>
							</td>
							<td class="tooltip_show_detail<c:if test="${plus.rotteryCount > 0 }"> bg05</c:if>">
								<c:choose>
									<c:when test="${detail.companyCount > 0 }">
										${detail.companyCount }
										<c:if test="${!empty detail.joinCompanyList }">
											<table class="table05 detail_tooltip">
												<tbody>
													<c:forEach var="company" items="${detail.joinCompanyList }" varStatus="companyStatus">
														<tr>
															<td>${company.noticeNumber }</td>
															<td><c:out value="${company.companyRateStr }"/></td>
															<td>${company.companyName }</td>
														</tr>
													</c:forEach>
												</tbody>
											</table>
										</c:if>
									</c:when>
								</c:choose>
							</td>
						</c:forEach>
						<td class="bg03">${plus.value }</td>
						<td <c:if test="${plus.rotteryCount > 0 }">class="bg05"</c:if>>
							<c:choose>
								<c:when test="${plus.rotteryCount > 0 }"><font color="red">${plus.rotteryCount }</font></c:when>
							</c:choose>
						</td>
						<td <c:if test="${plus.rotteryCount > 0 }">class="bg05"</c:if>>
							<c:choose>
								<c:when test="${plus.companyCount > 0 }">${plus.companyCount }</c:when>
							</c:choose>
						</td>
					</tr>
					
					<%--plus 영역 나머지 행 처리 --%>
					<c:forEach begin="1" end="${fn:length(totalAnalysisInfo.plusList) - 1 }" varStatus="plusStatus" >
						<c:set var="plus" value="${totalAnalysisInfo.plusList[plusStatus.index] }" />
						<tr>
							<td class="bg03">${plus.value }</td>
							<c:forEach var="detail" items="${plus.detailList }" varStatus="detailStatus">
								<td class="tooltip_show_detail2<c:if test="${plus.rotteryCount > 0 }"> bg05</c:if>">
									<c:choose>
										<c:when test="${detail.rotteryCount > 0 }"><font color="red">${detail.rotteryCount }</font>
										<c:if test="${!empty detail.prePriceRateList}">
											<table class="table05 detail_tooltip2">
												<tbody>
													<c:forEach var="preRate" items="${detail.prePriceRateList}" varStatus="companyStatus">
														<tr>
															<td>${preRate.prePriceRate}</td>
														</tr>
													</c:forEach>
												</tbody>
											</table>
										</c:if>
										</c:when>
									</c:choose>
								</td>
								<td class="tooltip_show_detail<c:if test="${plus.rotteryCount > 0 }"> bg05</c:if>">
									<c:choose>
										<c:when test="${detail.companyCount > 0 }">
											${detail.companyCount }
											<c:if test="${!empty detail.joinCompanyList }">
												<table class="table05 detail_tooltip">
													<tbody>
														<c:forEach var="company" items="${detail.joinCompanyList }" varStatus="companyStatus">
															<tr>
																<td>${company.noticeNumber }</td>
																<td><c:out value="${company.companyRateStr }"/></td>
																<td>${company.companyName }</td>
															</tr>
														</c:forEach>
													</tbody>
												</table>
											</c:if>
										</c:when>
									</c:choose>
								</td>
							</c:forEach>
							<td class="bg03">${plus.value }</td>
							<td <c:if test="${plus.rotteryCount > 0 }">class="bg05"</c:if>>
								<c:choose>
									<c:when test="${plus.rotteryCount > 0 }"><font color="red">${plus.rotteryCount }</font></c:when>
								</c:choose>
							</td>
							<td <c:if test="${plus.rotteryCount > 0 }">class="bg05"</c:if>>
								<c:choose>
									<c:when test="${plus.companyCount > 0 }">${plus.companyCount }</c:when>
								</c:choose>
							</td>
						</tr>
					</c:forEach>
				</tbody>

			</table>
		</div>

		<div class="txt_pad4">
			<table width="100%" class="table05 tb_05">
				<tbody>
					<tr>
						<td class="bg04 txt_c" rowspan="2">평균</td>
						<td class="bg02 txt_c">-업체수</td>
						<td class="bg03 txt_c">+업체수</td>
						<td class="bg02 txt_c">-추첨예가</td>
						<td class="bg03 txt_c">+추첨예가</td>
					</tr>
					<tr>
						<td class="txt_c">${totalAnalysisInfo.minusCompanyCount }</td>
						<td class="txt_c">${totalAnalysisInfo.plusCompanyCount }</td>
						<td class="txt_c">${totalAnalysisInfo.minusRotteryCount }</td>
						<td class="txt_c">${totalAnalysisInfo.plusRotteryCount }</td>
					</tr>
				</tbody>
			</table>
		</div>
		<!--[분석유형 목록 end]-->

	</div>
	<!--[분석유형 end]-->

</div>
<!--[검색결과 및 분석유형 end]-->
<input id="number" type="hidden" value="${paramMap.analysisNumber}"/>
<style>
.detail_tooltip { background-color:#fff; display:none;}
.detail_tooltip2 { background-color:#fff; display:none;}
</style>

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
	
	// 사정율 영역 노출
	$('#bidPercent').show();
	
	// 업체정보 툴팁 바인딩
	$('.tooltip_show_detail').tooltipster({
		theme: 'tooltipster-noir',
		contentAsHTML: true,
		position : 'bottom',
	    functionBefore: function(origin, continueTooltip) {

			var data = origin.find('.detail_tooltip').clone().show().wrapAll("<div/>").parent().html();
			
			console.log('--------');
			console.log(data);
			
			origin.tooltipster('content', data);
	        continueTooltip();
	    }
	});
	
	// 예가율 툴팁 바인딩
	$('.tooltip_show_detail2').tooltipster({
		theme: 'tooltipster-noir',
		contentAsHTML: true,
		position : 'bottom',
	    functionBefore: function(origin, continueTooltip) {

			var data = origin.find('.detail_tooltip2').clone().show().wrapAll("<div/>").parent().html();
			
			console.log('--------');
			console.log(data);
			
			origin.tooltipster('content', data);
	        continueTooltip();
	    }
	});
});
</script>