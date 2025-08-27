<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/WEB-INF/jsp/common/layout/includeCommon.jsp" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
	<jsp:include page="/WEB-INF/jsp/common/layout/includeFrontHead.jsp" />
</head>
<body>

<div id="index" class="Layout02">

	<div id="wrap">

	<!--[Top]-->
	<jsp:include page="/WEB-INF/jsp/common/layout/includeFrontTopNew.jsp" />
	<!--[Top End]-->

	<!--[Content]-->
	<div id="content" class="Middle">
	
		<div class="sub_visual">
        	<div>
                <p class="tit">낙찰정보</p>
        	</div>
            <p class="left_bg"></p>
        	<p class="right_bg"></p>
        </div> <!-- //sub_visual -->

		<div class="navi">
        	<div class="navi_box">
            	<p>Home&nbsp;&nbsp;>&nbsp;&nbsp;낙찰정보</p>
            </div>

		</div> <!-- //navi -->

		<div class="content_box">
			<table width="100%">

				<tbody>
					<tr>
						<td class="Sub_body012" valign="top">

							<!--[목록]-->
							<div class="txt_pad4 div_margin7">
								<table width="100%" class="table09 tb_09">

									<tbody>
										<tr>
											<th width="10%">공고번호</th>
											<td class="txt_c" colspan="3" >
												${noticeBase.noticeNumber }<c:if test="${!empty noticeBase.noticeChasu }">-${noticeBase.noticeChasu }</c:if>
												<a href="#" class="btn_go_bidding_detail" asm-data="number=${noticeBase.number }"><img src="${resourcePrefix}/images/common/mr_btn_gonggomun.gif" align="absmiddle" alt="공고문보기" /></a>
											</td>
											<!-- <td class="tbg txt_c fb"  width="10%">입찰일시</td> -->
											<th width="10%">입찰일시</th>
											<td class="txt_c"  width="30%">
												<mr:formatDate type="long" value="${noticeBase.openBidTime }" default="-"/>
<!-- 											2014/06/02-11:00 -->
											</td>
										</tr>
										<tr>
											<!-- <td class="tbg txt_c fb">업종</td> -->
											<th>업종</th>
											<td class="txt_c" colspan="3">
												${noticeBase.licenseName }
											</td>
											<td colspan="2" rowspan="9" valign="top">
												<ul id="preprice_graph_container">
													<c:forEach var="prePrice" items="${prePriceInfo.prePriceList }" varStatus="prePriceStatus">
														<li>
															<input type="hidden" class="number" value="${prePrice.number }" />
															<input type="hidden" class="rottery" value="${prePrice.rottery }" />
															<fmt:formatNumber value="${prePrice.declination }" pattern="0.000" var="declination" />
															<input type="hidden" class="declination" value="${declination }" />
														</li>
													</c:forEach>
												</ul>
												<div id="chartContainer"></div>
											</td>
										</tr>
										<tr>
											<!-- <td class="tbg txt_c fb">공사명</td> -->
											<th>공사명</th>
											<td class="txt_c" colspan="3">${noticeBase.noticeName }</td>
										</tr>
										<tr>
											<!-- <td class="tbg txt_c fb">지역제한</td> -->
											<th>지역제한</th>
											<td class="txt_c">${noticeBase.localName }</td>
											<!-- <td class="tbg txt_c fb" width="10%">발주처</td> -->
											<th width="10%">발주처</th>
											<td class="txt_c">${noticeBase.organOrder }</td>
										</tr>
										<tr>
											<!-- <td class="tbg txt_c fb">기초금액</td> -->
											<th>기초금액</th>
											<td class="txt_c"><fmt:formatNumber value="${noticeBase.basePrice }" pattern="#,###" /> 원</td>
											<!-- <td class="tbg txt_c fb">예정가격</td> -->
											<th>예정가격</th>
											<td class="txt_c"><fmt:formatNumber value="${noticeBase.prePrice }" pattern="#,###" /> 원</td>
										</tr>
										<tr>
											<th>A값</th>
											<td class="txt_c"><fmt:formatNumber value="${noticeBase.aPrice }" pattern="#,###" /> 원</td>
											<th>순공사원가</th>
											<td class="txt_c"><fmt:formatNumber value="${noticeBase.costPrice}" pattern="#,###" /> 원</td>
										</tr>
										<tr>
											<!-- <td class="tbg txt_c fb">낙찰하한가</td> -->
											<th>낙찰하한가</th>
											<td class="txt_c"><fmt:formatNumber value="${noticeBase.bidPriceLimit }" pattern="#,###" /> 원</td>
											<!-- <td class="tbg txt_c fb">투찰율</td> -->
											<th>투찰율</th>
											<td class="txt_c">${noticeBase.noticeLowLimit } %</td>
										</tr>
										<tr>
											<!-- <td class="tbg txt_c fb">사정율</td> -->
											<th>사정율</th>
											<td class="txt_c">
												<fmt:formatNumber value="${noticeBase.confirmRateString }" type="pattern" pattern="0.0000" /> %
											</td>
											<!-- <td class="tbg txt_c fb">참여업체수</td> -->
											<th>참여업체수</th>
											<td class="txt_c">
												<c:choose>
													<c:when test="${!empty joinCompanyList }">
														<fmt:formatNumber value="${fn:length(joinCompanyList) }" pattern="#,###" />
													</c:when>
													<c:otherwise>-</c:otherwise>
												</c:choose>
												<fmt:formatNumber value="${paginationInfo.totalRecordCount }" pattern="#,###" />
											</td>
										</tr>
										<tr>
											<!-- <td class="tbg txt_c fb">추첨복수예가</td> -->
											<th>추첨복수예가</th>
											<td class="txt_c">
												<c:forEach var="prePrice" items="${prePriceInfo.prePriceList }" varStatus="prePriceStatus">
													<c:if test="${prePrice.rottery }">
														${prePrice.number }
													</c:if>
												</c:forEach>
											</td>
											<!-- <td class="tbg txt_c fb">복수예가합</td> -->
											<th>복수예가합</th>
											<td class="txt_c">
												<fmt:formatNumber value="${prePriceInfo.totalDeclination }" type="pattern" pattern="0.00" />
											</td>
										</tr>
										<tr>
											<!-- <td class="tbg txt_c fb">나의투찰금액</td> -->
											<th>나의투찰금액</th>
											<td class="txt_c">
												<c:if test="${!empty myBidInfo }">
													<fmt:formatNumber value="${paginationInfo.totalRecordCount }" pattern="#,###" />
													${myBidInfo.bidPrice }
												</c:if>
											</td>
											<!-- <td class="tbg txt_c fb">나의사정율/순위</td> -->
											<th>나의사정율/순위</th>
											<td class="txt_c">
												<c:if test="${!empty myBidInfo }">${myBidInfo.rotRateByBase }</c:if>
												/
												<c:if test="${!empty myBidInfo }">
												<c:choose>
													<c:when test="${(noticeBase.noticeOrgan eq '1' or noticeBase.noticeOrgan eq '2' or noticeBase.noticeOrgan eq '9' or noticeBase.noticeOrgan eq '5' or noticeBase.noticeOrgan eq '15' or noticeBase.noticeOrgan eq '16' or noticeBase.noticeOrgan eq '17' or noticeBase.noticeOrgan eq '18' or noticeBase.noticeOrgan eq '19' or noticeBase.noticeOrgan eq '23' or noticeBase.noticeOrgan eq '24' or noticeBase.noticeOrgan eq '56') and noticeBase.soldRate gt noticeBase.mySoldRate }">
														<c:if test="${limitRate eq 0}"><c:set var="limitRate" value="${noticeBase.bidGrade}"/></c:if>
														${myBidInfo.bidGrade -1 - fn:length(joinCompanyList)+paramMap.miCompanySize }
													</c:when>
													<c:when test="${(noticeBase.noticeOrgan eq '4' or noticeBase.noticeOrgan eq '3' or noticeBase.noticeOrgan eq '6' or noticeBase.noticeOrgan eq '7' or noticeBase.noticeOrgan eq '10' or noticeBase.noticeOrgan eq '11' or noticeBase.noticeOrgan eq '12' or noticeBase.noticeOrgan eq '13') and noticeBase.soldRate gt noticeBase.mySoldRate }">
														<c:if test="${limitRate eq 0}"><c:set var="limitRate" value="${noticeBase.bidGrade}"/></c:if>
														${myBidInfo.bidGrade -1}
													</c:when>
													<c:otherwise>
														${myBidInfo.bidGrade}
													</c:otherwise>
												</c:choose>
												</c:if>
											</td>
										</tr>
									</tbody>

								</table>
							</div>
							<!--[목록 end]-->

							<!--[목록]-->
							<div class="txt_pad4 div_margin7">

								<div class="content_ico_div5 search_bullet">복수예가</div>
								<!--[복수예가]-->
								<div class="div_margin11">
									<table width="100%">

										<tbody>
											<tr>
												<td>

													<table width="100%" class="table04 tb_04">
														<caption>목록</caption>

														<thead>
															<tr>
																<th scope="col">번호</th>
																<th scope="col">복수예가</th>
																<th scope="col">사정율</th>
																<th scope="col">추첨</th>
																<th scope="col">편차</th>
															</tr>
														</thead>
														
														<tbody>
															<c:forEach var="prePrice" items="${prePriceInfo.prePriceList }" varStatus="prePriceStatus">
																<c:if test="${prePriceStatus.count <= 5 }">
																	<tr>
																		<td>
																			<c:choose>
																				<c:when test="${prePrice.rottery }">
																					<font color="red">${prePrice.number }</font>
																				</c:when>
																				<c:otherwise>${prePrice.number }</c:otherwise>
																			</c:choose>
																		</td>
																		<td>
																			<c:choose>
																				<c:when test="${prePrice.rottery }">
																					<font color="red">
																						<fmt:formatNumber value="${prePrice.price }" pattern="#,###" />
																					</font>
																				</c:when>
																				<c:otherwise>
																					<fmt:formatNumber value="${prePrice.price }" pattern="#,###" />
																				</c:otherwise>
																			</c:choose>
																		</td>
																		<td>${prePrice.percentage }%</td>
																		<td>${prePrice.count}</td>
																		<td>
																			<fmt:formatNumber value="${prePrice.declination }" type="pattern" pattern="0.000" />%
																		</td>
																	</tr>
																</c:if>
															</c:forEach>
														</tbody>

													</table>

												</td>
												<td>

													<table width="100%" class="table04 tb_04">
														<caption>목록</caption>

														<colgroup>
															<col style="width:15%;"/>
															<col style="width:30%;"/>
															<col style="width:20%;"/>
															<col style="width:15%;"/>
															<col style="width:auto;"/>
														</colgroup>

														<thead>
															<tr>
																<th scope="col">번호</th>
																<th scope="col">복수예가</th>
																<th scope="col">사정율</th>
																<th scope="col">추첨</th>
																<th scope="col">편차</th>
															</tr>
														</thead>

														
														<tbody>
															<c:forEach var="prePrice" items="${prePriceInfo.prePriceList }" varStatus="prePriceStatus">
																<c:if test="${prePriceStatus.count > 5 && prePriceStatus.count <= 10 }">
																	<tr>
																		<td>
																			<c:choose>
																				<c:when test="${prePrice.rottery }">
																					<font color="red">${prePrice.number }</font>
																				</c:when>
																				<c:otherwise>${prePrice.number }</c:otherwise>
																			</c:choose>
																		</td>
																		<td>
																			<c:choose>
																				<c:when test="${prePrice.rottery }">
																					<font color="red">
																						<fmt:formatNumber value="${prePrice.price }" pattern="#,###" />
																					</font>
																				</c:when>
																				<c:otherwise>
																					<fmt:formatNumber value="${prePrice.price }" pattern="#,###" />
																				</c:otherwise>
																			</c:choose>
																		</td>
																		<td>${prePrice.percentage }%</td>
																		<td>${prePrice.count}</td>
																		<td>
																			<fmt:formatNumber value="${prePrice.declination }" type="pattern" pattern="0.000" />%
																		</td>
																	</tr>
																</c:if>
															</c:forEach>
														</tbody>

													</table>

												</td>
												<td>

													<table width="100%" class="table04 tb_04">
														<caption>목록</caption>

														<colgroup>
															<col style="width:15%;"/>
															<col style="width:30%;"/>
															<col style="width:20%;"/>
															<col style="width:15%;"/>
															<col style="width:auto;"/>
														</colgroup>

														<thead>
															<tr>
																<th scope="col">번호</th>
																<th scope="col">복수예가</th>
																<th scope="col">사정율</th>
																<th scope="col">추첨</th>
																<th scope="col">편차</th>
															</tr>
														</thead>

														<tbody>
															<c:forEach var="prePrice" items="${prePriceInfo.prePriceList }" varStatus="prePriceStatus">
																<c:if test="${prePriceStatus.count > 10 }">
																	<tr>
																		<td>
																			<c:choose>
																				<c:when test="${prePrice.rottery }">
																					<font color="red">${prePrice.number }</font>
																				</c:when>
																				<c:otherwise>${prePrice.number }</c:otherwise>
																			</c:choose>
																		</td>
																		<td>
																			<c:choose>
																				<c:when test="${prePrice.rottery }">
																					<font color="red">
																						<fmt:formatNumber value="${prePrice.price }" pattern="#,###" />
																					</font>
																				</c:when>
																				<c:otherwise>
																					<fmt:formatNumber value="${prePrice.price }" pattern="#,###" />
																				</c:otherwise>
																			</c:choose>
																		</td>
																		<td>${prePrice.percentage }%</td>
																		<td>${prePrice.count}</td>
																		<td>
																			<fmt:formatNumber value="${prePrice.declination }" type="pattern" pattern="0.000" />%
																		</td>
																	</tr>
																</c:if>
															</c:forEach>
														</tbody>

													</table>

												</td>
											</tr>
										</tbody>

									</table>
								</div>
								<!--[복수예가 end]-->

							</div>
							<!--[목록 end]-->

							<!--[목록]-->
							<div class="txt_pad4 div_margin7">

								<div class="content_ico_div5 search_bullet">투찰참여업체</div><br>
								
								<!-- <div class="div_margin11"> -->
								<div>
									<!-- <span class="div_margin13 fb div_margin2">참여업체 : -->
									<span class="fb div_margin2 tb_left">참여업체 :
										<c:choose>
											<c:when test="${!empty joinCompanyList }">
												<fmt:formatNumber value="${fn:length(joinCompanyList) }" pattern="#,###" />개사
											</c:when>
											<c:otherwise>-</c:otherwise>
										</c:choose>
									</span>
								
									<select id="searchType">
										<option value="companyName">업체명</option>
										<option value="companyCeo">대표자성명</option>
										<option value="bizNumber">사업자등록번호</option>
									</select>
								
									<input id="searchKeyword" type="text" />
									<a href="#" class="btn_search_join_company"><img src="${resourcePrefix}/images/common/mr_btn_search6.gif" align="absmiddle" alt="검색" /></a>
								</div>
								
								<div class="div_margin11">
								
									<c:if test="${!empty myBidInfo }">
									
										<span class="fb">&lt;내업체정보&gt;</span>
									
										<br /><br />
									
										<!--[사용자 순위]-->
										<table width="100%" class="table06 tb_06">
									
											<tbody>
												<tr class="bggreen">
													<td class="blue2 fb" style="width:5%;">
													<c:set var="limitRate" value="0"/>
													<c:choose>
														<c:when test="${myBidInfo.bidGrade eq 1 }">낙찰</c:when>
														<c:when test="${(noticeBase.noticeOrgan eq '1' or noticeBase.noticeOrgan eq '2' or noticeBase.noticeOrgan eq '9' or noticeBase.noticeOrgan eq '5' or noticeBase.noticeOrgan eq '15' or noticeBase.noticeOrgan eq '16' or noticeBase.noticeOrgan eq '17' or noticeBase.noticeOrgan eq '18' or noticeBase.noticeOrgan eq '19' or noticeBase.noticeOrgan eq '23' or noticeBase.noticeOrgan eq '24' or noticeBase.noticeOrgan eq '56') and noticeBase.soldRate gt noticeBase.mySoldRate }">
															<c:if test="${limitRate eq 0}"><c:set var="limitRate" value="${noticeBase.bidGrade}"/></c:if>
															<c:if test="${myBidInfo.bidGrade<0}">${myBidInfo.bidGrade}</c:if>
															<c:if test="${myBidInfo.bidGrade>0}">${myBidInfo.bidGrade -1 - fn:length(joinCompanyList)+paramMap.miCompanySize }</c:if>
														</c:when>
														<c:when test="${(noticeBase.noticeOrgan eq '4' or noticeBase.noticeOrgan eq '3' or noticeBase.noticeOrgan eq '6' or noticeBase.noticeOrgan eq '7' or noticeBase.noticeOrgan eq '10' or noticeBase.noticeOrgan eq '11' or noticeBase.noticeOrgan eq '12' or noticeBase.noticeOrgan eq '13') and noticeBase.soldRate gt noticeBase.mySoldRate }">
															<c:if test="${limitRate eq 0}"><c:set var="limitRate" value="${noticeBase.bidGrade}"/></c:if>
															<c:if test="${myBidInfo.bidGrade<0}">${myBidInfo.bidGrade}</c:if>
															<c:if test="${myBidInfo.bidGrade>0}">${myBidInfo.bidGrade -1}</c:if>
														</c:when>
														<c:otherwise>
															${myBidInfo.bidGrade}
														</c:otherwise>
													</c:choose>
													<%-- ${limitRate} --%>
													</td>
													<td class="fb" style="width:auto;">${myBidInfo.bizNumber }</td>
													<td class="fb" style="width:auto;">${myBidInfo.companyName }</td>
													<td class="fb" style="width:8%;">${myBidInfo.companyCeo }</td>
													<td class="fb" style="width:auto;"><fmt:formatNumber value="${myBidInfo.bidPrice }" pattern="#,###" /></td>
													<td class="fb" style="width:auto;">${myBidInfo.trateByYega }</td>
													<td class="red fb" style="width:auto;">${myBidInfo.trateByBase }</td>
													<td class="blue2 fb" style="width:auto;">${myBidInfo.rotRateByBase }</td>
													<td class="fb" style="width:8%;">${myBidInfo.rotNumber }</td>
													<td class="fb" style="width:auto;">${myBidInfo.bigo }</td>
												</tr>
											</tbody>
									
										</table>
										<!--[사용자 순위 end]-->
							
										<br />
									</c:if>
									
									<div id="joinCompanyContainer">
									</div>
								</div>
							</div>
							<!--[목록 end]-->

							<div class="txt_c">
								<a href="#" class="btn_go_list"><img src="${resourcePrefix}/images/common/mr_btn_list3.gif" align="absmiddle" alt="목록" /></a>
							</div>

						</td>
						<!-- <td class="Sub_body011"></td> -->
					</tr>
					<!-- <tr>
						<td class="Sub_body07"></td>
						<td class="Sub_body09"></td>
						<td class="Sub_body08"></td>
					</tr> -->
				</tbody>

			</table>
		</div>

	</div>
	<!--[Content End]-->

	<!--[Copyright]-->
	<jsp:include page="/WEB-INF/jsp/common/layout/includeFrontFooterNew.jsp" />
	<!--[Copyright end]-->
	
	</div> <!-- //warp -->

</div>

<form name="listForm" id="listForm" method="get" action="/successbid.do">
</form>

<!-- Script Defined -->
<jsp:include page="/WEB-INF/jsp/common/layout/includeScript.jsp" />
<script type="text/javascript" src="/resources/js/lib/fusioncharts/fusioncharts.js"></script>
<script type="text/javascript" src="/resources/js/lib/fusioncharts/themes/fusioncharts.theme.zune.js"></script>

<script type="text/javascript">
$(document).ready(function() {
	
	// 그래프 설정
	var data = new Array();

	// 그래프 데이터 설정
	$('#preprice_graph_container li').each(function(idx) {
		
		var number = $(this).find('.number').val();
		var rottery = $(this).find('.rottery').val();
		var declination = $(this).find('.declination').val();
		
		var prePrice = {
			label : number,
			value : declination
		};
		
		if (rottery) {
			prePrice.color = '#ff0000';
		}
		
		data.push(prePrice);
	});
	
	FusionCharts.ready(function(){
		var revenueChart = new FusionCharts({
		   type: "Column2D",
		   renderAt: "chartContainer",
		   width: '100%',
		   height: "300",
		   dataFormat: "json",
		   dataSource: {
		      chart: {
		         caption: "복수예가 편차 그래프",
		         xAxisName: "예가번호",
		         rotateYAxisName: "0",
		         yAxisName: "편차",
		         lineThickness: "1",
		         paletteColors: "#0075c2",
		         baseFontColor: "#333333",
		         baseFont: "Helvetica Neue,Arial",
		         baseFontSize: '12',
		         captionFontSize: "14",
		         subcaptionFontSize: "12",
		         subcaptionFontBold: "0",
		         yAxisNameFontSize: "12",
		         xAxisNameFontSize: "12",
		         valueFontSize: "12",
		         showBorder: "0",
		         bgColor: "#ffffff",
		         showShadow: "0",
		         toolTipSepChar: ' - ',
		         canvasBgColor: "#ffffff",
		         canvasBorderAlpha: "0",
		         divlineAlpha: "100",
		         divlineColor: "#999999",
		         divlineThickness: "1",
		         divLineIsDashed: "1",
		         divLineDashLen: "1",
		         divLineGapLen: "1",
		         showXAxisLine: "1",
		         xAxisLineColor: "#999999",
		         showAlternateHGridColor: "0"
		      },
		      data: data
		   }
		});
		revenueChart.render("chartContainer");
	});
	
	// 공고문보기 버튼 바인딩
	$('.btn_go_bidding_detail').bind('click', function(e) {
		e.preventDefault();

		var data = $(this).attr('asm-data');
		var number = ASM.getParameter('number', data);
		
		ASM.send('/bidding/detail.do?number=' + number, 'get', '_blank');
	});
	
	// 목록 버튼 바인딩
	$('.btn_go_list').bind('click', function(e) {
		e.preventDefault();
		$('#listForm').submit();
	});
	
	// 투찰 업체 검색 버튼 바인딩
	$('.btn_search_join_company').bind('click', function(e) {
		e.preventDefault();
		
		getJoinCompanyList();
	});
	
	// 투찰 업체 검색 필드 엔터 이벤트 바인딩
	$('#searchKeyword').bind('keydown', function(e) {
		if (e.keyCode == 13) {
			getJoinCompanyList();
		}
	});

	// 투찰참여업체 조회
	getJoinCompanyList();
});

function getJoinCompanyList() {
	ASM.ajax.html('/successbid/detail/joincompany.do', '#joinCompanyContainer', {
		number : '${noticeBase.number}',
		noticeNumber : '${noticeBase.noticeNumber}',
		companyCnt : '${fn:length(joinCompanyList)}',
		miCompanySize : '${paramMap.miCompanySize}',
		mySoldRate : '${noticeBase.mySoldRate}',
		searchType : $('#searchType').val(),
		searchKeyword : $('#searchKeyword').val()
	});
}
</script>

</body>
</html>