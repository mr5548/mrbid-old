<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/WEB-INF/jsp/common/layout/includeCommon.jsp" %>
<%
	excelSetting(response, "나의입찰실목록");
%>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
	<jsp:include page="/WEB-INF/jsp/common/layout/includeExcelHead.jsp" />
</head>
<body>
					
<!--[검색목록]-->
	<table class="table04">
		<colgroup>
			<col width="4%;"/>
			<col width="15%;"/>
			<col width="6%;"/>
			<col width="auto;"/>
			<!-- <col width="8%"/> 
			<col width="8%"/>-->
			<col width="8%"/>
			<col width="4%;"/>
			<!-- <col width="8%;"/> -->
			<col width="auto;"/>
			<col width="2%;"/>
			<col width="2%;"/>
			<!-- <col width="2%;"/>
			<col width="2%;"/> -->
		</colgroup>
	<thead>
		<tr>
			<th scope="col" class="bod_l">번호</th>
			<th scope="col">공고명</th>
			<th scope="col">발주기관</th>
			<th scope="col">기초금액</th>
			<!-- <th scope="col">추정가격</th> 
			<th scope="col">개찰일시</th>-->
			<th scope="col">등록마감일</th>
			<th scope="col" class="th_co">투찰마감</th>
			<!-- <th scope="col">갱신일자</th> -->
			<th scope="col">지역</th>
			<th scope="col">업종</th>
			<th scope="col">분석금액</th>
			<!-- <th scope="col">신청</th>
			<th scope="col">투찰</th> -->
		</tr>
	</thead>

								<tbody>
									<c:choose>
										<c:when test="${!empty biddingList }">
											<c:forEach var="bidding" items="${biddingList }" varStatus="biddingStatus">
												<tr>
													<td class="bod_l txt_c">
														<asm.egov:pageItemNumber paginationInfo="${paginationInfo }" index="${biddingStatus.index }" />
													</td>
													<td class="txt_l">
														${bidding.noticeName }<span>[${bidding.noticeNumber }<c:if test="${!empty bidding.noticeChasu }">-${bidding.noticeChasu }</c:if>]</span>
														<!-- 공고 아이콘 -->
														<font color="red">
														<c:if test="${bidding.contractMethod >= 22 && bidding.contractMethod <= 24
																			|| bidding.contractMethod == 59
																			|| bidding.contractMethod == 60
																			|| bidding.contractMethod == 62
																			|| bidding.contractMethod == 102
																			|| bidding.contractMethod == 104
																			|| bidding.contractMethod == 121 }">수의</c:if>
														<c:if test="${bidding.noticeType == '2' }">취소</c:if>
														<c:if test="${bidding.noticeType == '1' }">정정</c:if>
														<c:if test="${bidding.bidType == '2' }">방문(직찰)</c:if>
														<c:if test="${bidding.explainLimit == '1' }">현필</c:if>
														<c:if test="${bidding.coWorkAccept eq '분담' || bidding.coWorkAccept eq '이행' ||  bidding.coWorkAccept eq '가능'}">공동도급</c:if>
														</font>
												</td>
													<td class="txt_c">${bidding.organReal }</td>
													<td class="txt_c">
														<strong><fmt:formatNumber value="${bidding.basePrice }" pattern="#,###" /></strong>
													</td>
													<%-- <td class="txt_c">
														<strong><fmt:formatNumber value="${bidding.assumPrice }" pattern="#,###" /></strong>
													</td>
													<td class="txt_c">
														<mr:formatDate type="long" value="${bidding.openBidTime }" view="simple" default="-"/>
													</td> --%>
													<td class="txt_c">
														<mr:formatDate type="long" value="${bidding.bidJoinFinishTime }" view="simple" default="-"/>
													</td>
													<td class="txt_c fb tr_co">
													<mr:formatDate type="long" value="${bidding.closeBidTime }" view="simple" default="-"/>
													</td>
													<%-- <td class="txt_c">
													<mr:formatDate type="long" value="${bidding.inputTime }" view="simple" default="-"/>
													
													</td> --%>
													<td class="txt_c">${bidding.localName }</td>
													<td class="txt_c">${bidding.licenseName }</td>
													<td class="txt_c">
													<%-- <fmt:formatNumber value="${bidding.mbPrice }" pattern="#,###" /> --%>
														<c:set var="mbIntime"><mr:formatDate type="long" value="${bidding.mbIntime }" view="simple" default="-"/></c:set>
														<c:set var="mbFirstInput"><mr:formatDate type="long" value="${bidding.mbFirstInput }" view="simple" default="-"/></c:set>
														<c:set var="mbChkprice"><mr:formatDate type="long" value="${bidding.mbChkprice }" view="simple" default="-"/></c:set>
														
														<c:set var="toochal_layer_string">
														<fmt:formatNumber value="${bidding.mbPrice }" pattern="#,###" />;${mbIntime};${mbFirstInput};${mbChkprice}
														</c:set>
														<c:if test="${not empty bidding.mbMemo}">
															<c:if test="${not empty bidding.mbPrice && bidding.mbPrice ne '0'}">
																
																<c:set var="tuchalPrice"><font color='#ff0000'><fmt:formatNumber value="${bidding.mbPrice }" pattern="#,###" /></font></c:set>
																<c:set var="tuchalPrice2"><fmt:formatNumber value="${bidding.mbPrice }" pattern="#,###" /></c:set>
															
																<c:if test="${bidding.mbChkprice > 0}">
																	<c:set var="tuchalPrice3"><span>${tuchalPrice}</span></c:set>
																</c:if>
																<c:if test="${bidding.mbChkprice == 0}">
																	<c:set var="tuchalPrice3"><input type="button" value="분석금액"  class="checkPrice" /></c:set>
																</c:if>
															</c:if>
															
															<c:if test="${empty bidding.mbPrice || bidding.mbPrice eq '0'}">
																<c:set var="tuchalPrice"><font color='#008000'>${bidding.mbMemo}</font></c:set>
																<c:set var="tuchalPrice3"><span>${bidding.mbMemo}</span></c:set>
															</c:if>
														</c:if>
														
														<c:if test="${empty bidding.mbMemo}">
															<c:set var="tuchalPrice"><font color='#ff0000'><fmt:formatNumber value="${bidding.mbPrice }" pattern="#,###" /></font></c:set>
															<c:set var="tuchalPrice2"><fmt:formatNumber value="${bidding.mbPrice }" pattern="#,###" /></c:set>
															
															<c:if test="${not empty bidding.mbPrice && bidding.mbPrice ne '0'}">
															
																<c:if test="${bidding.mbChkprice > 0}">
																	<c:set var="tuchalPrice3"><span>${tuchalPrice}</span></c:set>
																</c:if>
																<c:if test="${bidding.mbChkprice == 0}">
																	<c:set var="tuchalPrice3"><input type="button" value="분석금액"  class="checkPrice"/></c:set>
																</c:if>
															</c:if>
															
															<c:if test="${empty bidding.mbPrice || bidding.mbPrice eq '0'}">
															
																<c:set var="tuchalPrice3"><font color="green" ><b>0</b></font></c:set>
															
															</c:if> 
														</c:if>
														
														${tuchalPrice3}
													
													</td>
													<%-- <td class="txt_c">
														신청 : 특이발주처만 보이게
														<c:set var="reqCheck">
															<c:if test="${bidding.mbResult == 2 || bidding.mbResult == 3 }">√</c:if>
														</c:set>
														<c:if test="${bidding.noticeOrgan ne '1' && bidding.noticeOrgan ne '2'}">
															<c:if test="${bidding.closeBidTime  > nowtime}">${reqCheck }</c:if>
															<c:if test="${bidding.closeBidTime  <= nowtime}">
																<c:if test="${bidding.mbResult >=2 }"><font color='green'>√</font></c:if>
															</c:if>
														</c:if>
													</td>
													<td class="txt_c">
														투찰
														<c:set var="tuchalCheck">
															<c:if test="${bidding.mbResult == 1 || bidding.mbResult == 3 }">√</c:if>
														</c:set>
														
														<c:if test="${bidding.closeBidTime  > nowtime}">${tuchalCheck }</c:if>
														<c:if test="${bidding.closeBidTime  <= nowtime}">
															<c:if test="${bidding.mbResult == 1 || bidding.mbResult == 3 }"><font color='red'>√</font></c:if>
														</c:if>
													</td> --%>
<!-- 													<td class="bod_r txt_c"><input name="mbResult" type="checkbox" value=""/></td> -->
												</tr>
											</c:forEach>
										</c:when>
										<c:otherwise>
											<tr>
												<td colspan="9">데이터가 없습니다.</td>
											</tr>
										</c:otherwise>
									</c:choose>
								</tbody>

</table>
<!--[검색목록 end]-->

</body>
</html>