<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/WEB-INF/jsp/common/layout/includeCommon.jsp" %>
<%
	excelSetting(response, "맞춤낙찰정보목록");
%>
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

	<colgroup>
		<col style="width:5%;"/>
		<col style="width:25%;"/>
		<col style="width:auto;"/>
		<col style="width:auto;"/>
		<col style="width:auto;"/>
		<col style="width:auto;"/>
		<col style="width:auto;"/>
		<col style="width:auto;"/>
		<col style="width:auto;"/>
		<col style="width:7%;"/>
		<col style="width:7%;"/>
		<col style="width:auto;"/>
	</colgroup>

	<thead>
		<tr>
			<th class="bod_l" scope="col">번호</th>
			<th scope="col">건명</th>
			<th scope="col">발주(수요)</th>
			<th scope="col">기초금액</th>
			<th scope="col">예정가격</th>
			<th scope="col">투찰금액</th>
			<th scope="col">기초대비</th>
			<th scope="col">1순위업체</th>
			<th scope="col">예가/기초</th>
			<th scope="col">투찰마감</th>
			<th scope="col">입찰일</th>
			<th scope="col">업종</th>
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
						<td class="txt_l">
							<a href="/successbid/detail.do?number=${successBid.number }">${successBid.noticeName }</a>
							<br />
							<span>[${successBid.noticeNumber }<c:if test="${!empty successBid.noticeChasu }">-${successBid.noticeChasu }</c:if>]</span>
							<!-- 공고 아이콘 -->
							<mr:noticeIcon contractMethod="${successBid.contractMethod }"
											noticeType="${successBid.noticeType }"
											bidType="${successBid.bidType }"
											explainLimit="${successBid.explainLimit }"
											coWorkAccept="${successBid.coWorkAccept }"
											coWorkAcceptClose="${successBid.coWorkAcceptClose }"/>
						</td>
						<td class="txt_c">${successBid.organReal }</td>
						<td class="txt_r"><fmt:formatNumber value="${successBid.basePrice }" pattern="#,###" /></td>
						<td class="txt_c"><fmt:formatNumber value="${successBid.prePrice }" pattern="#,###" /></td>
						<td class="txt_c"><fmt:formatNumber value="${successBid.resultPrice }" pattern="#,###" /></td>
						<td class="txt_c">100.2845 %</td>
						<td class="txt_c">(주)대왕종합건설</td>
						<td class="txt_c">1.0028 %</td>
						<td class="txt_c">06/02 10:00</td>
						<td class="txt_c">06/02 10:00</td>
						<td class="txt_c">토목 | 토건 | 철콘</td>
					</tr>
				</c:forEach>
			</c:when>
			<c:otherwise>
				<td colspan="12">낙찰정보가 없습니다.</td>
			</c:otherwise>
		</c:choose>
	</tbody>

</table>

</body>
</html>