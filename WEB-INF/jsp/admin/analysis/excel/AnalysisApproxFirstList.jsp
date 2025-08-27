<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/WEB-INF/jsp/common/layout/includeCommon.jsp" %>
<%@ page import="anselm.core.collection.ResultDataMap" %>
<%--/**
 * 
 * 1순위근사치
 * 
 * @author 
 * @since 2014. 11. 11.
 * @version 1.0
 * @see
 * <pre>
 *  == 개정이력(Modification Information) ==
 *   
 *   수정일      수정자           수정내용
 *  -------    --------    ---------------------------
 *    
 * </pre>
 */ --%>
<%
	ResultDataMap adminName = (ResultDataMap)request.getAttribute("adminStaff");
	excelSetting(response,  "알파비 테스트 결과확인");
%>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
	<jsp:include page="/WEB-INF/jsp/common/layout/includeExcelHead.jsp" />
</head>

<body>
							<table class="table01" width="100%">
	
								<colgroup>
									<col width="4%"/>
									<col width="8%"/>
									<col width="8%"/>
									<col width="5%"/>
									<col width="5%"/>
									<col width="5%"/>
									<col width="8%"/>
									<col width="8%"/>
									<col width="8%"/>
									<col width="8%"/>
									<col width="8%"/>
									<col width="7%"/>
									<col width="7%"/>
									<col width="7%"/>
									<col width="5%"/>
								</colgroup>
	
								<caption>
									알파비 테스트 결과
								</caption>
	
								<thead>
									<tr>
										<th scope="col">번호</th>
										<th scope="col">업체명</th>
										<th scope="col">낙찰업체명</th>
										<th scope="col">면허</th>
										<th scope="col">지역</th>
										<th scope="col">관내</th>
										<th scope="col">입찰일시</th>
										<th scope="col">공고번호</th>
										<th scope="col">낙찰하한가</th>
										<th scope="col">낙찰가</th>
										<c:choose>
										<c:when test="${paramMap.vipTest eq 'vipTest'}">
										<th scope="col">자동 제시가격<br/>/<br/>자동 차감전가격</th>
										<th scope="col">등록순서</th>
										<th scope="col">가격편차</th>
										<th scope="col">담당분석관</th>
										<th scope="col">(Real)<br/>분석금액<br/>실낙찰순위<br/>투찰금액</th>
										<th scope="col">제시가순위</th>
										<th scope="col">(차감전)제시가순위</th>
										</c:when>
										<c:otherwise>
										<th scope="col">제시가격</th>
										<th scope="col">가격편차</th>
										<th scope="col">담당분석관</th>
										<th scope="col">제시가순위</th>
										</c:otherwise>
										</c:choose>
									</tr>
								</thead>
								<tbody>
									<c:choose>
										<c:when test="${!empty firstApproxList }">
											<c:forEach var="firstApprox" items="${firstApproxList }" varStatus="status">
												<tr>
													<td class="txt_pad"><asm.egov:pageItemNumber paginationInfo="${paginationInfo }" index="${status.index }" /></td>
													<td class="txt_pad">
															<c:choose>
																<c:when test="${firstApprox.mpFlag eq 0}">
																	<span class="gray">${firstApprox.mpCName}</span>
																</c:when>
																<c:when test="${firstApprox.mpFlag eq 1}">
																	<span class="blue">${firstApprox.mpCName}</span>
																</c:when>
																<c:when test="${firstApprox.mpFlag eq 2}">
																	<span class="brown">${firstApprox.mpCName}</span>
																</c:when>
																<c:when test="${firstApprox.mpFlag eq 3}">
																	<span class="red">${firstApprox.mpCName}</span>
																</c:when>
																<c:when test="${firstApprox.mpFlag eq 4}">
																	<span class="green">${firstApprox.mpCName}</span>
																</c:when>
																<c:otherwise>
																${firstApprox.mpCName}
																</c:otherwise>
															</c:choose>
														<br/>${firstApprox.mpBusyNum }
													</td>
													<td class="txt_pad">
														${firstApprox.companyName }
														<br/>${firstApprox.companyNumber }
													</td>
													<td class="txt_pad">${firstApprox.licenseName }</td>
													<td class="txt_pad">${firstApprox.localName }</td>
													<td class="txt_pad">${firstApprox.sido }</td>
													<td class="txt_pad">
														<mr:formatDate type="long" value="${firstApprox.openBidTime }" view="simple" default="-"/>
													</td>
													<td class="txt_pad">
															${firstApprox.noticeNumber }<c:if test="${!empty firstApprox.noticeChasu }">-${firstApprox.noticeChasu }</c:if>
													</td>
													<td class="txt_pad"><fmt:formatNumber value="${firstApprox.limitPrice }" pattern="#,###" /></td>
													<td class="txt_pad"><fmt:formatNumber value="${firstApprox.resultPrice }" pattern="#,###" /></td>
													<td class="txt_pad">
													<c:choose>
													<c:when test="${paramMap.vipTest eq 'vipTest'}">
													<fmt:formatNumber value="${firstApprox.mbTprice }" pattern="#,###" />
													<br/>/<br/>
													<font color="blue"><fmt:formatNumber value="${firstApprox.mbOrgPrice}" pattern="#,###" /></font>
													<c:set var="totalPrice" value="${totalPrice+firstApprox.mbTprice}"/>
													</c:when>
													<c:otherwise>
													<fmt:formatNumber value="${firstApprox.mbPrice }" pattern="#,###" />
													</c:otherwise>
													</c:choose>
													</td>
													<c:if test="${paramMap.vipTest eq 'vipTest'}">
													<td class="txt_pad">${firstApprox.vipIdx+1}</td>
													</c:if>
													<td class="txt_pad">
														<c:choose>
														<c:when test="${paramMap.vipTest eq 'vipTest'}">
														<fmt:formatNumber var="priceInterval" value="${firstApprox.resultPrice - firstApprox.mbTprice }" pattern="#,###" />
														<c:choose>
															<c:when test="${firstApprox.mpBusyNum2 eq firstApprox.companyNumber || firstApprox.mpCName eq firstApprox.companyName }">
																<c:choose>
																	<c:when test="${firstApprox.mbTprice eq 0 }">
																		<font color="blue"><strong>${firstApprox.analysisManagerName }</strong></font>
																	</c:when>
																	<c:when test="${firstApprox.resultPrice eq firstApprox.mbTprice }">
																		<font color="red"><strong>낙찰</strong><br/>(${priceInterval })</font>
																	</c:when>
																	<c:otherwise>
																		<font color="green"><strong>낙찰</strong><br/>(${priceInterval })</font>
																	</c:otherwise>
																</c:choose>
															</c:when>
															<c:otherwise>
																<c:choose>
																	<c:when test="${firstApprox.resultPrice eq firstApprox.mbTprice}" >
																		<font color="red"><strong>동가</strong><br/>(${priceInterval })</font>
																	</c:when>
																	<c:otherwise>
																		${priceInterval }
																	</c:otherwise>
																</c:choose>
															</c:otherwise>
														</c:choose>
														</c:when>
														<c:otherwise>
														<fmt:formatNumber var="priceInterval" value="${firstApprox.resultPrice - firstApprox.mbPrice }" pattern="#,###" />
														<c:choose>
															<c:when test="${firstApprox.mpBusyNum2 eq firstApprox.companyNumber || firstApprox.mpCName eq firstApprox.companyName }">
																<c:choose>
																	<c:when test="${firstApprox.mbPrice eq 0 }">
																		<font color="blue"><strong>${firstApprox.analysisManagerName }</strong></font>
																	</c:when>
																	<c:when test="${firstApprox.resultPrice eq firstApprox.mbPrice }">
																		<font color="red"><strong>낙찰</strong><br/>(${priceInterval })</font>
																	</c:when>
																	<c:otherwise>
																		<font color="green"><strong>낙찰</strong><br/>(${priceInterval })</font>
																	</c:otherwise>
																</c:choose>
															</c:when>
															<c:otherwise>
																<c:choose>
																	<c:when test="${firstApprox.resultPrice eq firstApprox.mbPrice}" >
																		<font color="red"><strong>동가</strong><br/>(${priceInterval })</font>
																	</c:when>
																	<c:otherwise>
																		${priceInterval }
																	</c:otherwise>
																</c:choose>
															</c:otherwise>
														</c:choose>
														</c:otherwise>
														</c:choose>
													</td>
													<td class="txt_pad">${firstApprox.analysisManagerName }</td>
													
													<c:if test="${paramMap.vipTest eq 'vipTest'}">
													<td class="txt_pad">
													<c:if test="${firstApprox.caseCode eq 'A1'}">(알파원)<br/></c:if>
													<c:if test="${firstApprox.caseCode eq 'A2' or firstApprox.caseCode eq 'AL'}">(알파원신규)<br/></c:if>
													<c:if test="${firstApprox.caseCode eq 'A' or firstApprox.caseCode eq 'L2' or firstApprox.caseCode eq 'BP' or firstApprox.caseCode eq 'O' or firstApprox.caseCode eq 'L'}">(알파비)<br/></c:if>
													<br/>
													
													<fmt:formatNumber value="${firstApprox.mbPrice }" pattern="#,###" />
													<br/>${firstApprox.bidGradeReal}
													<br/><fmt:formatNumber value="${firstApprox.bidPriceReal}" pattern="#,###" />
													</td>
													</c:if>
													
													<c:choose>
													<c:when test="${paramMap.vipTest eq 'vipTest'}">
													<td class="txt_pad" style="cursor:pointer" title="vip등록기준:${firstApprox.stepDt}/${firstApprox.weekStr}/${firstApprox.stepIdx}/${firstApprox.confirmRate}/${firstApprox.caseCode}">
													</c:when>
													<c:otherwise>
													<td class="txt_pad">
													</c:otherwise>
													</c:choose>
													<c:choose>
														<c:when test="${firstApprox.myRank ne 0}">${firstApprox.myRank}</c:when>
														<c:otherwise>-</c:otherwise>
													</c:choose>
													</td>
													<c:if test="${paramMap.vipTest eq 'vipTest'}">
													<td class="txt_pad">
													<c:choose>
														<c:when test="${firstApprox.amyRank ne 0}"><font color="blue">${firstApprox.amyRank}</font></c:when>
														<c:otherwise>-</c:otherwise>
													</c:choose>
													</td>
													</c:if>
													
												</tr>
											</c:forEach>
										</c:when>
										<c:otherwise>
											<tr>
												<td class="txt_pad" colspan="${paramMap.vipTest eq 'vipTest' ? "17":"14"}">데이터가 없습니다.</td>
											</tr>
										</c:otherwise>
									</c:choose>
								</tbody>
								<c:if test="${paramMap.vipTest eq 'vipTest' or adminStaff.idNum eq '0927'}">
								<tfoot>
									<tr>
										<td colspan="10" class="txt_pad txt_r" style="font-weight: bold;">총 계 :</td>
										<td class="txt_pad txt_r" style="font-weight: bold;" <c:if test="${paramMap.vipTest eq 'vipTest'}">colspan="7"</c:if>>
											<fmt:formatNumber value="${totalPrice}" pattern="#,###" />
										</td>
									</tr>
								</tfoot>
								</c:if>
	
							</table>
</body>
</html>