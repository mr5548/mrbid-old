<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/WEB-INF/jsp/common/layout/includeCommon.jsp" %>
<%
	excelSetting(response,  "낙찰통계");
%>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
	<jsp:include page="/WEB-INF/jsp/common/layout/includeExcelHead.jsp" />
</head>

<body>
			<div class="body">
						<div>
								<c:choose>
									<c:when test="${paramMap.report_cd eq 'D'}">
									<span>일간 : ${paramMap.startTimeInfo}~${paramMap.endTimeInfo}</span>
									</c:when>
									<c:when test="${paramMap.report_cd eq 'M'}">
									<span>월간 : ${paramMap.searchMonth}</span>
									</c:when>
									<c:when test="${paramMap.report_cd eq 'Y'}">
									<span>연간 : ${paramMap.searchYear}</span>
									</c:when>
								</c:choose>
		                </div>
					
					<!--[Content area]-->
					<div class="cont_box">
	
						<!--[Table content area]-->
						<div class="table_box">
							<div class="fb fl" style="margin:10px 0; padding-left:10px;">
							분석관별 낙찰 현황
							</div>
							
							<div class="fr" style="margin-bottom:10px; padding-right:10px;">
	
							</div>
							<div class="clear"></div>
							
							<table class="table01" width="100%">
	
								<colgroup>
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
								</colgroup>
	
								<thead>
									<tr>
									    <th scope="col">분석관</th>
										<th scope="col">낙찰건수</th>
										<th scope="col">낙찰(%)</th>
										<th scope="col">낙찰금액</th>
										<th scope="col">낙찰금액(%)</th>
										<th scope="col">낙찰평균금액</th>
										<th scope="col">업체공고수</th>
										<th scope="col">업체공고<br/>낙찰(%)</th>
										<th scope="col">50억 이상<br/>공고수</th>
										<th scope="col">50억 이상<br/>공고(%)</th>
										<th scope="col">10억 이상<br/>공고수</th>
										<th scope="col" class="bg">10억 이상<br/>공고(%)</th>
									</tr>
								</thead>
	
								<tbody>
									<c:set var="subTotal" value="0" />
									<c:choose>
										<c:when test="${!empty nakChalList }">
											<c:forEach var="successBidStatus" items="${nakChalList}" varStatus="status">
												<tr>
													<td class="txt_pad">${successBidStatus.manager}</td>
													<td class="txt_pad">${successBidStatus.cnt}</td>
													<td class="txt_pad">
													<fmt:formatNumber value="${successBidStatus.cntRate}" pattern="#.##" /></td>
													<td class="txt_pad txt_r" style="word-break:normal;word-wrap:normal">
													<c:set var="subTotal" value="${subTotal+successBidStatus.sumPrice}" />
													<fmt:formatNumber value="${successBidStatus.sumPrice}" pattern="#,###" />
													</td>
													<td class="txt_pad">
													<fmt:formatNumber value="${successBidStatus.sumPriceRate}" pattern="#.##" /></td>
													<td class="txt_pad txt_r" style="word-break:normal;word-wrap:normal">
														<fmt:formatNumber value="${successBidStatus.avgPrice}" pattern="#,###" />
													</td>
													<td class="txt_pad">${successBidStatus.mpCnt}</td>
													<td class="txt_pad">
													<fmt:formatNumber value="${successBidStatus.mpCntRate}" pattern="#.##" /></td>
													<td class="txt_pad">${successBidStatus.cnt5}</td>
													<td class="txt_pad">
													<fmt:formatNumber value="${successBidStatus.cnt5Rate}" pattern="#.##" /></td>
													<td class="txt_pad">${successBidStatus.cnt1}</td>
													<td class="txt_pad">
													<fmt:formatNumber value="${successBidStatus.cnt1Rate}" pattern="#.##" /></td>
												</tr>
											</c:forEach>
										</c:when>
										<c:otherwise>
											<tr>
												<td class="txt_pad" colspan="12">데이터가 없습니다.</td>
											</tr>
										</c:otherwise>
									</c:choose>
								</tbody>
								<tfoot>
									<tr>
										<td class="txt_pad">총계</td>
										<td class="txt_pad" colspan="2"></td>
										<td class="txt_pad txt_r" style="word-break:normal;word-wrap:normal"><fmt:formatNumber value="${subTotal}" pattern="#,###" /></td>
										<td class="txt_pad" colspan="8"></td>
									</tr>
								</tfoot>
							</table>
							
							<div class="fb fl" style="margin-top:20px;margin-bottom:10px; padding-left:10px;">
							면허별 낙찰 현황
							</div>
							
							<table class="table01" width="100%">
	
								<colgroup>
									<col width="5%"/>
									<col width="10%"/>
									<col width="5%"/>
									<col width="5%"/>
									<col width="5%"/>
									<col width="5%"/>
									<col width="5%"/>
									<col width="5%"/>
									<col width="5%"/>
								</colgroup>
	
								<thead>
									<tr>
									    <th scope="col">분석관</th>
									    <th scope="col">면허</th>
										<th scope="col">낙찰건수</th>
										<th scope="col">낙찰금액</th>
										<th scope="col">총면허수(그룹)</th>
										<th scope="col">총낙찰금액(그룹)</th>
										<th scope="col">총면허(%)</th>
										<th scope="col">총낙찰금액(%)</th>
										<th scope="col" class="bg">총면허수 대비<br/>낙찰평균금액</th>
									</tr>
								</thead>
	
								<tbody>
									<c:set var="subTotal" value="0" />
									<c:choose>
										<c:when test="${!empty nakChalLIList }">
											<c:forEach var="successBidStatus" items="${nakChalLIList }" varStatus="status">
												<tr>
													<td class="txt_pad">${successBidStatus.manager}</td>
													<td class="txt_pad">${successBidStatus.license}</td>
													<td class="txt_pad">${successBidStatus.cnt}</td>
													<td class="txt_pad txt_r" style="word-break:normal;word-wrap:normal">
													<c:set var="subTotal" value="${subTotal+successBidStatus.sumPrice}" />
													<fmt:formatNumber value="${successBidStatus.sumPrice}" pattern="#,###" />
													</td>
													<td class="txt_pad">${successBidStatus.tCnt}</td>
													<td class="txt_pad txt_r" style="word-break:normal;word-wrap:normal">
														<fmt:formatNumber value="${successBidStatus.tSumPrice}" pattern="#,###" />
													</td>
													<td class="txt_pad">
													<fmt:formatNumber value="${successBidStatus.cntRate}" pattern="#.##" /></td>
													
													<td class="txt_pad">
													<fmt:formatNumber value="${successBidStatus.priceRate}" pattern="#.##" /></td>
													<td class="txt_pad txt_r" style="word-break:normal;word-wrap:normal">
														<fmt:formatNumber value="${successBidStatus.avgPrice}" pattern="#,###" />
													</td>
												</tr>
											</c:forEach>
										</c:when>
										<c:otherwise>
											<tr>
												<td class="txt_pad" colspan="9">데이터가 없습니다.</td>
											</tr>
										</c:otherwise>
									</c:choose>
								</tbody>
	
							</table>
							
							<div class="fb fl" style="margin-top:20px;margin-bottom:10px; padding-left:10px;">
							지역별 낙찰 현황
							</div>
							
							<table class="table01" width="100%">
	
								<colgroup>
									<col width="5%"/>
									<col width="10%"/>
									<col width="5%"/>
									<col width="5%"/>
									<col width="5%"/>
									<col width="5%"/>
									<col width="5%"/>
									<col width="5%"/>
									<col width="5%"/>
								</colgroup>
	
								<caption>
									목록
								</caption>
	
								<thead>
									<tr>
									    <th scope="col">분석관</th>
									    <th scope="col">지역</th>
										<th scope="col">낙찰건수</th>
										<th scope="col">낙찰금액</th>
										<th scope="col">총면허수(그룹)</th>
										<th scope="col">총낙찰금액(그룹)</th>
										<th scope="col">총면허(%)</th>
										<th scope="col">총낙찰금액(%)</th>
										<th scope="col" class="bg">총면허수 대비<br/>낙찰평균금액</th>
									</tr>
								</thead>
	
								<tbody>
									<c:set var="subTotal" value="0" />
									<c:choose>
										<c:when test="${!empty nakChalLOList}">
											<c:forEach var="successBidStatus" items="${nakChalLOList}" varStatus="status">
												<tr>
													<td class="txt_pad">${successBidStatus.manager}</td>
													<td class="txt_pad">${successBidStatus.local}</td>
													<td class="txt_pad">${successBidStatus.cnt}</td>
													<td class="txt_pad txt_r" style="word-break:normal;word-wrap:normal">
													<c:set var="subTotal" value="${subTotal+successBidStatus.sumPrice}" />
													<fmt:formatNumber value="${successBidStatus.sumPrice}" pattern="#,###" />
													</td>
													<td class="txt_pad">${successBidStatus.tCnt}</td>
													<td class="txt_pad txt_r" style="word-break:normal;word-wrap:normal">
														<fmt:formatNumber value="${successBidStatus.tSumPrice}" pattern="#,###" />
													</td>
													<td class="txt_pad">
													<fmt:formatNumber value="${successBidStatus.cntRate}" pattern="#.##" /></td>
													
													<td class="txt_pad">
													<fmt:formatNumber value="${successBidStatus.priceRate}" pattern="#.##" /></td>
													<td class="txt_pad txt_r" style="word-break:normal;word-wrap:normal">
														<fmt:formatNumber value="${successBidStatus.avgPrice}" pattern="#,###" />
													</td>
												</tr>
											</c:forEach>
										</c:when>
										<c:otherwise>
											<tr>
												<td class="txt_pad" colspan="9">데이터가 없습니다.</td>
											</tr>
										</c:otherwise>
									</c:choose>
								</tbody>
	
							</table>
							
	
						</div>
						<!--[Table content area end]-->
	
	
					</div>
					<!--[Content area end]-->
				
			</div>
			<!--[body End]-->
</body>
</html>