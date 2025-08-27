<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/WEB-INF/jsp/common/layout/includeCommon.jsp"%>
<%
	excelSetting(response, "내입찰결과목록");
%>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
	<jsp:include page="/WEB-INF/jsp/common/layout/includeExcelHead.jsp" />
</head>
<body>
<!--[검색목록]-->
							<!--[검색목록]-->
							<table width="100%" class="table010">
								<caption>
									목록
								</caption>

								<colgroup>
									<col style="width:5%;"/>
									<col style="width:25%;"/>
									<col style="width:auto;"/>
									<col style="width:auto;"/>
									<col style="width:auto;"/>
									<col style="width:auto;"/>
									<col style="width:auto;"/>
									<col style="width:15%;"/>
									<col style="width:auto;"/>
								</colgroup>

								<thead>
									<tr>
										<th rowspan="2" scope="col" class="bod_l">번호</th>
										<th scope="col">공고명</th>
										<th scope="col">입찰일자</th>
										<th scope="col">업종</th>
										<th scope="col">예가 사정율</th>
										<th scope="col">내투찰율</th>
										<th scope="col">1순위투찰율</th>
										<th rowspan="2" scope="col">1순위업체명</th>
										<th rowspan="2" scope="col" class="bod_r">내순위 (전체순위)</th>
									</tr>
									<tr>
										<th scope="col" class="th_bg">발주기관</th>
										<th scope="col" class="th_bg">공고번호</th>
										<th scope="col" class="th_bg">기초금액</th>
										<th scope="col" class="th_bg">예정가격</th>
										<th scope="col" class="th_bg">내투찰금액</th>
										<th scope="col" class="th_bg">1순위투찰금액</th>
									</tr>
								</thead>

								<tbody>
									<c:choose>
										<c:when test="${!empty successBidList }">
											<c:forEach var="successBid" items="${successBidList }" varStatus="successBidStatus">
												<tr>
													<td rowspan="2" class="bod_l">
														<asm.egov:pageItemNumber paginationInfo="${paginationInfo }" index="${successBidStatus.index }" />
													</td>
													<td class="txt_l">${successBid.noticeName }</td>
													<td><mr:formatDate type="long" value="${successBid.openBidTime }" view="simple" default="-"/></td>
													<td>${successBid.licenseName }</td>
													<td>${successBid.confirmRateStr }</td>
													<td>${successBid.mySoldRateStr }</td>
													<td>${successBid.soldRateStr }</td>
													<td rowspan="2">${successBid.rank1CompanyName }</td>
													<td rowspan="2" class="bod_r">
														<c:if test="${!empty successBid.joinCompanyCnt }">
															<span class="blue2">
																<c:choose>
																	<c:when test="${!empty successBid.myBidGrade }">
																		<c:choose>
																			<c:when test="${successBid.myBidGrade eq 1 }">낙찰</c:when>
																			<c:when test="${(successBid.noticeOrgan eq '1' or successBid.noticeOrgan eq '2' or successBid.noticeOrgan eq '9' or successBid.noticeOrgan eq '5' or successBid.noticeOrgan eq '15' or successBid.noticeOrgan eq '16' or successBid.noticeOrgan eq '17' or successBid.noticeOrgan eq '18' or successBid.noticeOrgan eq '19' or successBid.noticeOrgan eq '23' or successBid.noticeOrgan eq '24' or successBid.noticeOrgan eq '56') and successBid.soldRate gt successBid.mySoldRate }">
																				${successBid.myBidGrade -1 - successBid.joinCompanyCnt }
																			</c:when>
																			<c:when test="${(successBid.noticeOrgan eq '4' or successBid.noticeOrgan eq '3' or successBid.noticeOrgan eq '6' or successBid.noticeOrgan eq '7' or successBid.noticeOrgan eq '10' or successBid.noticeOrgan eq '11' or successBid.noticeOrgan eq '12' or successBid.noticeOrgan eq '13') and successBid.soldRate gt successBid.mySoldRate }">
																				${successBid.myBidGrade -1}
																			</c:when>
																			<c:otherwise>
																				<c:out value="${successBid.myBidGrade}" escapeXml="false"/>
																			</c:otherwise>
																		</c:choose>
																	</c:when>
																	<c:otherwise>-</c:otherwise>
																</c:choose>
															</span>
															<!-- <span>/</span> -->
															<span>(${successBid.joinCompanyCnt })</span>
														</c:if>
			                                        </td>
												</tr>
												<tr class="td_robg">
													<td class="txt_l">${successBid.organReal }</td>
													<td>${successBid.noticeNumber }<c:if test="${!empty successBid.noticeChasu }">-${successBid.noticeChasu }</c:if></td>
													<td><fmt:formatNumber value="${successBid.basePrice }" pattern="#,###" /></td>
													<td><fmt:formatNumber value="${successBid.prePrice }" pattern="#,###" /></td>
													<td><fmt:formatNumber value="${successBid.myBidPrice }" pattern="#,###" /></td>
													<td><fmt:formatNumber value="${successBid.resultPrice }" pattern="#,###" /></td>
												</tr>
											</c:forEach>
										</c:when>
										<c:otherwise>
											<td colspan="9">내입찰결과가 없습니다.</td>
										</c:otherwise>
									</c:choose>
								</tbody>

							</table>
							<!--[검색목록 end]-->
<!--[검색목록 end]-->

</body>
</html>