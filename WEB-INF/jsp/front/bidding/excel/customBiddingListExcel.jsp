<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/WEB-INF/jsp/common/layout/includeCommon.jsp" %>
<%
	excelSetting(response, "맞춤입찰정보목록");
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
		<col style="width:30%;"/>
		<col style="width:auto;"/>
		<col style="width:auto;"/>
		<col style="width:auto;"/>
		<col style="width:auto;"/>
		<col style="width:auto;"/>
		<col style="width:5%;"/>
		<col style="width:5%;"/>
		<col style="width:auto;"/>
	</colgroup>

	<thead>
		<tr>
			<th class="bod_l" scope="col">번호</th>
			<th scope="col">건명</th>
			<th scope="col">발주(수요)</th>
			<th scope="col">기초금액</th>
			<th scope="col">입찰일</th>
			<th scope="col">등록마감</th>
			<th scope="col">투찰마감</th>
			<th scope="col">입력일</th>
			<th scope="col">업종</th>
			<th scope="col">지역</th>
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
							<a href="/bidding/detail.do?number=${bidding.number }">${bidding.noticeName }</a>
							<br />
							<span>[${bidding.noticeNumber }<c:if test="${!empty bidding.noticeChasu }">-${bidding.noticeChasu }</c:if>]</span>
							<!-- 공고 아이콘 -->
							<mr:noticeIcon contractMethod="${bidding.contractMethod }"
											noticeType="${bidding.noticeType }"
											bidType="${bidding.bidType }"
											explainLimit="${bidding.explainLimit }"
											coWorkAccept="${bidding.coWorkAccept }"
											coWorkAcceptClose="${bidding.coWorkAcceptClose }"
											lastNumber="${bidding.lastNumber }"
											noticeOrgan="${bidding.noticeOrgan }"/>
						</td>
						<td class="txt_c">${bidding.organReal }</td>
						<td class="txt_r">
							<c:choose>
								<c:when test="${!empty bidding.basePrice && bidding.basePrice > 0}">
									<font color="#fc0000"><fmt:formatNumber value="${bidding.basePrice }" pattern="#,###" /></font>
								</c:when>
								<c:otherwise>
									<font color="#2744F4"><fmt:formatNumber value="${bidding.assumPrice }" pattern="#,###" /></font>
								</c:otherwise>
							</c:choose>
						</td>
						<td class="txt_c"><mr:formatDate type="long" value="${bidding.openBidTime }" view="simple" default="-"/></td>
						<td class="txt_c">
							<c:choose>
								<c:when test="${bidding.noticeOrgan eq '3' || bidding.noticeOrgan eq '4' }">
									<font color="#fc0000"><mr:formatDate type="long" value="${bidding.bidJoinFinishTime }" view="simple" default="-"/></font>
								</c:when>
								<c:otherwise>
									<mr:formatDate type="long" value="${bidding.bidJoinFinishTime }" view="simple" default="-"/>
								</c:otherwise>
							</c:choose>
						</td>
						<td class="txt_c"><mr:formatDate type="long" value="${bidding.closeBidTime }" view="simple" default="-"/></td>
						<td class="txt_c"><mr:formatDate type="long" value="${bidding.inputTime }" view="simple" default="-"/></td>
						<td class="txt_c">${bidding.categoryName }</td>
						<td class="txt_c bod_r">${bidding.localName }</td>
					</tr>
				</c:forEach>
			</c:when>
			<c:otherwise>
				<tr>
					<td colspan="10" class="txt_c bod_r">종목.지역을 설정하셔야 입찰정보가 검색됩니다.</td>
				</tr>
			</c:otherwise>
		</c:choose>
	</tbody>
</table>

</body>
</html>