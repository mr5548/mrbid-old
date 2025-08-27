<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<link rel="stylesheet" href="/resources/front/css/New_MR2.css" type="text/css" />
<%@ include file="/WEB-INF/jsp/common/layout/includeCommon.jsp" %>

<!--[검색결과 및 분석유형]-->
<!-- <div class="contentbox_div"> -->
<div class="option_box">
	<!--[검색결과]-->
	<!-- <div class="div_margin6"> -->
	<div>
		<table width="100%" class="table03 tb_03">
			<caption>검색결과</caption>
		</table>
	</div>
	<!--[검색결과 end]-->

	<!--[분석유형]-->
	<!-- <div class="contentbox_div03"> -->
	<div class="option_box_3">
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
					<tr align="center">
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
					<tr align="center">
						<td class="bg03">&nbsp;</td>
						<td class="bg02" scope="col">예가율</td>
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
					
					<tr align="center">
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
					<tr align="center">
						<td class="bg01">&nbsp;</td>
						<td class="bg01">예가율</td>
						<td class="bg01">예가</td>
						<td class="bg01">업체</td>
						<td class="bg01">예가</td>
						<td class="bg01">업체</td>
						<td class="bg01">예가</td>
						<td class="bg01">업체</td>
						<td class="bg01">예가</td>
						<td class="bg01">업체</td>
						<td class="bg01">예가</td>
						<td class="bg01">업체</td>
						<td class="bg01">예가</td>
						<td class="bg01">업체</td>
						<td class="bg01">예가</td>
						<td class="bg01">업체</td>
						<td class="bg01">예가</td>
						<td class="bg01">업체</td>
						<td class="bg01">예가</td>
						<td class="bg01">업체</td>
						<td class="bg01">예가</td>
						<td class="bg01">업체</td>
						<td class="bg01">예가율</td>
						<td class="bg01">예가</td>
						<td class="bg01">업체</td>
					</tr>
					
					<%--minus 영역 첫번째 행 처리 --%>
					<tr align="center">
						<c:set var="minus" value="${totalAnalysisInfo.minusList[0]}" />
						<c:set var="lineColor" value=""/>
						<fmt:formatNumber var="minusValue" value="${minus.value}" pattern="#.#" />
						<c:forEach var="minus2" items="${totalAnalysisInfo.sortMinusList}">
							<fmt:formatNumber var="sortValue" value="${minus2.value}" pattern="#.#" />
							<c:if test="${minusValue eq sortValue}"><c:set var="lineColor" value="bg05"/></c:if>
						</c:forEach>
						<td class="bg02" rowspan="${fn:length(totalAnalysisInfo.minusList)}">(-)</td>
						<td class="bg02">${minus.value }</td>
						<c:forEach var="detail" items="${minus.detailList}" varStatus="detailStatus">
							
							<td class="tooltip_show_detail2 ${lineColor}">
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
						<td class="${lineColor}">
							<c:choose>
								<c:when test="${minus.companyCount > 0 }">${minus.companyCount }</c:when>
							</c:choose>
						</td>
					</tr>
					<%--minus 영역 나머지 행 처리 --%>
					<c:forEach begin="1" end="${fn:length(totalAnalysisInfo.minusList) - 1 }" varStatus="minusStatus" >
						<c:set var="minus" value="${totalAnalysisInfo.minusList[minusStatus.index] }" />
						<c:set var="lineColor" value=""/>
						<fmt:formatNumber var="minusValue" value="${minus.value}" pattern="#.#" />
						<c:forEach var="minus2" items="${totalAnalysisInfo.sortMinusList}">
							<fmt:formatNumber var="sortValue" value="${minus2.value}" pattern="#.#" />
							<c:if test="${minusValue eq sortValue}"><c:set var="lineColor" value="bg05"/></c:if>
						</c:forEach>
						<tr align="center">
							<td class="bg02">${minusValue}</td>
							<c:forEach var="detail" items="${minus.detailList }" varStatus="detailStatus">
								<%-- <td class="tooltip_show_detail2<c:if test="${minus.rotteryCount > 0 }"> bg05</c:if>"> --%>
								<td class="tooltip_show_detail2 ${lineColor}">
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
								<%-- <td class="tooltip_show_detail<c:if test="${minus.rotteryCount > 0 }"> bg05</c:if>"> --%>
								<td class="tooltip_show_detail ${lineColor}">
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
							<%-- <td <c:if test="${minus.rotteryCount > 0 }">class="bg05"</c:if>>--%>
							<td class="${lineColor}">
								<c:choose>
									<c:when test="${minus.rotteryCount > 0 }"><font color="red">${minus.rotteryCount }</font></c:when>
								</c:choose>
							</td>
							<td class="${lineColor}">
								<c:choose>
									<c:when test="${minus.companyCount > 0 }">${minus.companyCount }</c:when>
								</c:choose>
							</td>
						</tr>
					</c:forEach>
					
					<%--plus 영역 첫번째 행 처리 --%>
					<tr align="center">
						<c:set var="plus" value="${totalAnalysisInfo.plusList[0] }" />
						<c:set var="lineColor" value=""/>
						<fmt:formatNumber var="plusValue" value="${plus.value}" pattern="#.#" />
						<c:forEach var="minus2" items="${totalAnalysisInfo.sortMinusList}">
							<fmt:formatNumber var="sortValue" value="${minus2.value}" pattern="#.#" />
							<c:if test="${plusValue eq sortValue}"><c:set var="lineColor" value="bg05"/></c:if>
						</c:forEach>
						<td class="bg03" rowspan="${fn:length(totalAnalysisInfo.plusList) }">(+)</td>
						<td class="bg03">${plus.value }</td>
						<c:forEach var="detail" items="${plus.detailList }" varStatus="detailStatus">
							<td class="tooltip_show_detail2 ${lineColor}">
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
							<td class="tooltip_show_detail ${lineColor}">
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
						<td class="${lineColor}">
							<c:choose>
								<c:when test="${plus.rotteryCount > 0 }"><font color="red">${plus.rotteryCount }</font></c:when>
							</c:choose>
						</td>
						<td class="${lineColor}">
							<c:choose>
								<c:when test="${plus.companyCount > 0 }">${plus.companyCount }</c:when>
							</c:choose>
						</td>
					</tr>
					
					<%--plus 영역 나머지 행 처리 --%>
					<c:forEach begin="1" end="${fn:length(totalAnalysisInfo.plusList) - 1 }" varStatus="plusStatus" >
						<c:set var="plus" value="${totalAnalysisInfo.plusList[plusStatus.index] }" />
						<c:set var="lineColor" value=""/>
						<fmt:formatNumber var="plusValue" value="${plus.value}" pattern="#.#" />
						<c:forEach var="minus2" items="${totalAnalysisInfo.sortMinusList}">
							<fmt:formatNumber var="sortValue" value="${minus2.value}" pattern="#.#" />
							<c:if test="${plusValue eq sortValue}"><c:set var="lineColor" value="bg05"/></c:if>
						</c:forEach>
						<tr align="center">
							<td class="bg03">${plus.value }</td>
							<c:forEach var="detail" items="${plus.detailList }" varStatus="detailStatus">
								<td class="tooltip_show_detail2 ${lineColor}">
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
								<td class="tooltip_show_detail ${lineColor}">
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
							<td class="${lineColor}">
								<c:choose>
									<c:when test="${plus.rotteryCount > 0 }"><font color="red">${plus.rotteryCount }</font></c:when>
								</c:choose>
							</td>
							<td class="${lineColor}">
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