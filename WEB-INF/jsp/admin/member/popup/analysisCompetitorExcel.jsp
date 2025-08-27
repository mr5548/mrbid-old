<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/WEB-INF/jsp/common/layout/includeCommon.jsp" %>
<%@ page import="org.apache.commons.lang.StringUtils" %>
<%
	String mediaType = StringUtils.defaultString(request.getParameter("mediaType"), "");

	if (StringUtils.equals(mediaType, "excel")) {
	 	excelSetting(response, "경쟁사_목록");
	} else if (StringUtils.equals(mediaType, "word")) {
	 	wordSetting(response, "경쟁사_목록");
	}
%>
<jsp:useBean id="toDay" class="java.util.Date" />
<fmt:formatDate var="toDayStr" value="${toDay}" pattern="yyyy-MM-dd" />

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
	<jsp:include page="/WEB-INF/jsp/common/layout/includeExcelHead.jsp" />
</head>

<body>

<div class="ad_common_popup">

	<div class="ad_common_popupcont">

		<!--[타이틀]-->
		<div class="ad_popuptitle">
			<span>${companyInfo.mpCName}</span>
		</div>
		<!--[타이틀 end]-->

		<!--[내용]-->
		<div class="ad_popcont_div">
			<!--[List]-->
			<div class="ad_div_listbox">

				<div class="clear">
					<table width="100%" class="table04">
						<colgroup>
							<col style="width:5%;"/>
							<col style="width:40%;"/>
							<col style="width:auto;"/>
							<col style="width:auto;"/>
							<col style="width:10%;"/>
							<col style="width:auto;"/>
							<c:if test="${paramMap.tabType eq 'btn_all_search'}">
							<col style="width:auto;"/>
							<col style="width:6%;"/>
							</c:if>
						</colgroup>

						<thead>
							<c:choose>
								<c:when test="${empty paramMap.tabType or paramMap.tabType eq 'notice'}">
									<tr>
										<th rowspan="2" scope="col">번호</th>
										<th scope="col">공고명</th>
										<th scope="col">입찰일자</th>
										<th scope="col">카테고리</th>
										<th scope="col">투찰마감일자</th>
										<th scope="col">사정율</th>
									</tr>
									<tr>
										<th scope="col" class="th">발주처(실수요기관)</th>
										<th scope="col" class="th">지역</th>
										<th scope="col" class="th">기초금액</th>
										<th scope="col" class="th">예정가격</th>
										<th scope="col" class="th">하한율</th>
									</tr>
								</c:when>
								<c:otherwise>
									<tr>
										<th rowspan="2" scope="col">번호</th>
										<th scope="col">공고명</th>
										<th scope="col">입찰일자</th>
										<th scope="col">카테고리</th>
										<th scope="col">사정율</th>
										<th scope="col">투찰지점</th>
										<th scope="col">사정편차</th>
										<th rowspan="2" scope="col">순위</th>
									</tr>
									<tr>
										<th scope="col" class="th">발주처(실수요기관)</th>
										<th scope="col" class="th">지역</th>
										<th scope="col" class="th">기초금액</th>
										<th scope="col" class="th">예정가격</th>
										<th scope="col" class="th">투찰가격</th>
										<th scope="col" class="th">기초대비율</th>
									</tr>
								</c:otherwise>
							</c:choose>
						</thead>

						<tbody>
						<c:if test="${not empty resultList}">
						<c:forEach items="${resultList}" var="row" varStatus="status">
							<tr>
								<td rowspan="2"><span>${fn:length(resultList)-status.index}<%-- <asm.egov:pageItemNumber paginationInfo="${paginationInfo }" index="${successBidStatus.index }" /> --%></span></td>
								<td class="txt_l">${row.noticeName}</td>
								<td><mr:formatDate type="long" value="${row.openBidTime }" pattern="yyyy-MM-dd" default="-"/></td>
								<td>${row.category }</td>
								<c:choose>
									<c:when test="${empty paramMap.tabType or paramMap.tabType eq 'notice'}">
										<td class="txt_r"><mr:formatDate type="long" value="${row.closeBidTime }" pattern="yyyy-MM-dd" default="-"/></td>
										<td class="txt_r">${row.perLowLimit }~${row.perHighLimit}</td>
									</c:when>
									<c:otherwise>
										<td class="txt_r">${row.confirmRateStr}</td>
										<td class="txt_r">${row.soldRateStr}</td>
										<td class="txt_r">${row.bidDiffStr}</td>
										<td rowspan="2">
										<c:if test="${!empty row.joinCompanyCnt }">
											<c:choose>
												<c:when test="${not empty row.position }">
													<c:choose>
														<c:when test="${not empty row.etc }">
															<span class="blue2 bod_r">낙미<br/>(${row.position - 1 - row.joinCompanyCnt})</span>
														</c:when>
														<c:otherwise>
															${row.position}
														</c:otherwise>
													</c:choose>
												</c:when>
												<c:otherwise>-</c:otherwise>
											</c:choose>
										</c:if>
										</td>
									</c:otherwise>
								</c:choose>
							</tr>
							<tr>
								<td class="txt_l">${row.organOrder }</td>
								<td>${row.local }</td>
								<td class="txt_r"><fmt:formatNumber value="${row.basePrice}" pattern="#,###" /></td>
								<td class="txt_r"><fmt:formatNumber value="${row.prePrice}" pattern="#,###" /></td>
								<c:choose>
									<c:when test="${empty paramMap.tabType or paramMap.tabType eq 'notice'}">
										<td class="txt_r">${row.noticeLowLimit }</td>
									</c:when>
									<c:otherwise>
										<td class="txt_r"><fmt:formatNumber value="${row.writePrice}" pattern="#,###" /></td>
										<td class="txt_r">${row.basicRateStr}</td>
									</c:otherwise>
								</c:choose>
							</tr>
						</c:forEach>
						</c:if>
						<c:if test="${empty resultList}">
							<tr>
								<td class="txt_c" colspan="${paramMap.tabType eq 'notice' ? '6':'8'}">검색된 내용이 없습니다.</td>
							</tr>
						</c:if>
						</tbody>

					</table>
				</div>

			</div>
			<!--[List end]-->

		</div>
		<!--[내용 end]-->

	</div>

</div>

</body>
</html>
