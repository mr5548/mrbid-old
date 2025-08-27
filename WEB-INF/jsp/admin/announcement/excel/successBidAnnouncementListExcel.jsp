	<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/WEB-INF/jsp/common/layout/includeCommon.jsp" %>
<%@ page import="org.apache.commons.lang.StringUtils" %>
<%
	String mediaType = StringUtils.defaultString(request.getParameter("mediaType"), "");

	if (StringUtils.equals(mediaType, "excel")) {
	 	excelSetting(response, "개찰공고관리_목록");
	} else if (StringUtils.equals(mediaType, "word")) {
	 	wordSetting(response, "개찰공고관리_목록");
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

<table width="100%" class="table04">
	<caption>
		목록
	</caption>

	<thead>
		<tr>
			<th class="bod_l" scope="col">번호</th>
			<th scope="col">공고명</th>
			<th scope="col">공고번호</th>
			<th scope="col">기초금액</th>
			<th scope="col">추정금액</th>
			<th scope="col">업종</th>
			<th scope="col">제한지역</th>
			<th scope="col">발주처</th>
			<th scope="col">실수요기관</th>
			<th scope="col">현장설명일시</th>
			<th scope="col">등록마감일</th>
			<th scope="col">협정마감일</th>
			<th scope="col">투찰마감일</th>
			<th scope="col">입찰일</th>
			<th scope="col">입력일</th>
		</tr>
	</thead>

	<tbody>
		<c:choose>
			<c:when test="${!empty successBidList }">
				<c:forEach var="successBid" items="${successBidList }" varStatus="successBidStatus">
					<tr>
						<td class="bod_l txt_c">
							<asm.egov:pageItemNumber paginationInfo="${paginationInfo }" index="${successBidStatus.index }" />
						</td>
						<td class="txt_l">${successBid.noticeName }</td>
						<td class="txt_c">${successBid.noticeNumber }<c:if test="${!empty successBid.noticeChasu }">-${successBid.noticeChasu }</c:if></td>
						<td class="txt_c"><fmt:formatNumber value="${successBid.basePrice }" pattern="#,###" /></td>
						<td class="txt_c"><fmt:formatNumber value="${successBid.assumPrice }" pattern="#,###" /></td>
						<td class="txt_c">${successBid.licenseName }</td>
						<td class="txt_c">${successBid.localName }</td>
						<td class="txt_c">${successBid.organOrder }</td>
						<td class="txt_c">${successBid.organReal }</td>
						<td class="txt_c"><mr:formatDate type="long" value="${successBid.explainTime }" view="simple" /></td>
						<td class="txt_c">
							<mr:formatDate var="bidJoinFinishTime" type="long" value="${successBid.bidJoinFinishTime }" />
							<c:choose>
								<c:when test="${bidJoinFinishTime eq toDayStr }">
									<font color="red">${bidJoinFinishTime }</font>
								</c:when>
								<c:otherwise>
									${bidJoinFinishTime }
								</c:otherwise>
							</c:choose>
						</td>
						<td class="txt_c"><mr:formatDate type="long" value="${successBid.coWorkAcceptClose }" /></td>
						<td class="txt_c">
							<mr:formatDate var="closeBidTime" type="long" value="${successBid.closeBidTime }" />
							<c:choose>
								<c:when test="${closeBidTime eq toDayStr }">
									<font color="red">${closeBidTime }</font>
								</c:when>
								<c:otherwise>
									${closeBidTime }
								</c:otherwise>
							</c:choose>
						</td>
						<td class="txt_c"><mr:formatDate type="long" value="${successBid.openBidTime }" /></td>
						<td class="txt_c"><mr:formatDate type="long" value="${successBid.inputTime }" /></td>
					</tr>
				</c:forEach>
			</c:when>
			<c:otherwise>
				<tr>
					<td colspan="11">종목.지역을 설정하셔야 입찰정보가 검색됩니다.</td>
				</tr>
			</c:otherwise>
		</c:choose>
	</tbody>
</table>

</body>
</html>