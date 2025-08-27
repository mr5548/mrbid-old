<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/WEB-INF/jsp/common/layout/includeCommon.jsp" %>
<%
	excelSetting(response, "이행율현황");
%>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
	<jsp:include page="/WEB-INF/jsp/common/layout/includeExcelHead.jsp" />
</head>
<body>
<table width="100%" class="table010">
<caption>목록</caption>
<colgroup>
	<col style="width:5%;"/>
	<col style="width:25%;"/>
	<col style="width:auto;"/>
	<col style="width:6%;"/>
	<col style="width:6%;"/>
	<col style="width:6%;" title="입찰일시"/>
	<col style="width:8%;"/>
	<col style="width:8%;"/>
	<col style="width:8%;" title="가격편차"/>
	<col style="width:5%;"/>
	<col style="width:6%;"/>
	<col style="width:4%;"/>
	<col style="width:auto;"/>
</colgroup>
<thead>
	<tr>
		<th scope="col" class="bod_l">번호</th>
		<th scope="col">공고명</th>
		<th scope="col">면허</th>
		<th scope="col">지역</th>
		<th scope="col">관내</th>
		<th scope="col">입찰일시</th>
		<th scope="col">제시가격</th>
		<th scope="col">투찰가격</th>
		<th scope="col">가격편차</th>
		<th scope="col">순위<br/>/업체수</th>
		<th scope="col">분석<br/>/영업</th>
		<th scope="col">투찰<br/>확인</th>
		<th scope="col" class="bod_r">투찰현황</th>
	</tr>
</thead>

<c:forEach var="biddingManage" items="${biddingManageList}" varStatus="status">
	<tr>
		<td class="bod_l">
			<asm.egov:pageItemNumber paginationInfo="${paginationInfo }" index="${status.index }" />
		</td>
		<td class="txt_l">${biddingManage.noticeName}<br/>
		${biddingManage.noticeNumber }<c:if test="${!empty biddingManage.noticeChasu }">-${biddingManage.noticeChasu }</c:if>
			<c:if test="${biddingManage.mbPrice gt 0 && biddingManage.resultPrice eq biddingManage.mbPrice }">
				<br/><font color='red'>(낙찰)</font>
			</c:if>
		</td>
		<td>${biddingManage.licenseName }</td>
		<td>${biddingManage.localName }</td>
		<td>${biddingManage.gugun }</td>
		<td><mr:formatDate type="long" value="${biddingManage.openBidTime }" view="simple" default="-"/></td>
		<td><fmt:formatNumber value="${biddingManage.mbPrice }" pattern="#,###" /></td>
		<td><fmt:formatNumber value="${biddingManage.bidPrice }" pattern="#,###" /></td>
		<td> 
			<c:choose>
				<c:when test="${!empty biddingManage.resultPrice && biddingManage.resultPrice gt 0
								&& !empty biddingManage.mbPrice && biddingManage.mbPrice gt 0 }">
					<fmt:formatNumber value="${biddingManage.resultPrice - biddingManage.mbPrice }" pattern="#,###" />
				</c:when>
				<c:otherwise>-</c:otherwise>
			</c:choose>
        </td>
        <td>${biddingManage.bidGrade }<br/>/${biddingManage.joinCompanyCnt }</td>
        <td>${biddingManage.analysisManagerName }<br/>${biddingManage.salesManagerName }</td>
        <td><c:if test="${biddingManage.mbResult eq '1' || biddingManage.mbResult eq '2' }">√</c:if></td>
        <td class="bod_r">
        <c:choose>
			<c:when test="${biddingManage.mbPrice eq 0 && (biddingManage.bidPrice eq 0 || empty biddingManage.bidPrice )}">
				<c:choose>
					<c:when test="${!empty biddingManage.mbMemo }">
						<font color="#800040">참가불가</font>
					</c:when>
					<c:otherwise>
						<font color="orange">미제시</font>
					</c:otherwise>
				</c:choose>
			</c:when>
			<c:when test="${!empty biddingManage.mbPrice && biddingManage.mbPrice ne 0 && !empty biddingManage.bidPrice }">
				<c:choose>
					<c:when test="${biddingManage.bidPrice - biddingManage.mbPrice >= 1000 }">
						<font color="red">제시가불투찰</font>
					</c:when>
					<c:when test="${biddingManage.bidPrice - biddingManage.mbPrice <= -1000 }">
						<font color="red">제시가불투찰</font>
					</c:when>
					<c:otherwise>
						<font color="blue">투찰</font>
					</c:otherwise>
				</c:choose>
			</c:when>
			<c:when test="${!empty biddingManage.mbPrice && biddingManage.mbPrice ne 0 && empty biddingManage.bidPrice }">
				<font color="red">미투찰</font>
			</c:when>
			<c:when test="${(empty biddingManage.mbPrice || biddingManage.mbPrice eq 0) && !empty biddingManage.bidPrice }">
				<font color="orange">임의투찰</font>
			</c:when>
			<c:otherwise>
				<c:if test="${not empty biddingManage.mbPrice && biddingManage.mbPrice ne 0}">|${biddingManage.mbPrice }</c:if>
				<c:if test="${not empty biddingManage.bidPrice && biddingManage.bidPrice ne 0}"><br/>|${biddingManage.bidPrice }</c:if>
				미제시
			</c:otherwise>
		</c:choose>
        </td>
	</tr>
</c:forEach>
<c:if test="${empty biddingManageList}">
	<tr><td colspan="13">내입찰결과가 없습니다.</td></tr>
</c:if>
</table>
</body>
</html>