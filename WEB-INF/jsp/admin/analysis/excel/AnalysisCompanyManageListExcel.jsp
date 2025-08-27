	<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/WEB-INF/jsp/common/layout/includeCommon.jsp" %>
<%@ page import="org.apache.commons.lang.StringUtils" %>
<%
	String mediaType = StringUtils.defaultString(request.getParameter("mediaType"), "");

	if (StringUtils.equals(mediaType, "excel")) {
	 	excelSetting(response, "분석업체관리_목록");
	} else if (StringUtils.equals(mediaType, "word")) {
	 	wordSetting(response, "분석업체관리_목록");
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

<table class="table01" width="100%">
	<thead>
		<tr>
			<th scope="col">번호</th>
			<th scope="col">업체명</th>
			<th scope="col">서류함</th>
			<th scope="col">면허(한도금액)</th>
			<th scope="col">지역</th>
			<th scope="col">관내</th>
			<th scope="col">업태</th>
			<th scope="col">특이사항</th>
			<th scope="col">분석담당자</th>
			<th scope="col">영업담당자</th>
			<th scope="col">낙찰</th>
			<th scope="col">종료일</th>
			<th scope="col">마지막<br/>로그인</th>
			<th scope="col" class="bg">로그인<br/>회수</th>
		</tr>
	</thead>

	<tbody>
		<c:choose>
			<c:when test="${!empty manageCompanyList }">
				<c:forEach var="manageCompany" items="${manageCompanyList }" varStatus="status">
					<tr>
						<td class="txt_pad"><asm.egov:pageItemNumber paginationInfo="${paginationInfo }" index="${status.index }" /></a></td>
						<td class="txt_pad blue bod_lk">${manageCompany.mpCName}</td>
						<td class="txt_pad">
							<c:if test="${!empty manageCompany.totalMyboxCnt}">
								${manageCompany.totalMyboxCnt}/${manageCompany.priceChkCnt}:${manageCompany.memoChkCnt}
							</c:if>
						</td>
						<td class="txt_pad">${manageCompany.licenseInfo}</td>
						<td class="txt_pad">${manageCompany.sido}</td>
						<td class="txt_pad">${manageCompany.gugun}</td>
						<td class="txt_pad">${manageCompany.mpCKindType}</td>
						<td class="txt_pad">${manageCompany.isWomen }</td>
						<td class="txt_pad">
							${manageCompany.analysisManagerName }
						</td>
						<td class="txt_pad">${manageCompany.salesManagerName }</td>
						<td class="txt_pad">
							<c:if test="${!empty manageCompany.bidCnt && manageCompany.bidCnt gt 0}">
								${manageCompany.bidCnt}회
							</c:if>
						</td>
						<td class="txt_pad">
							<c:if test="${!empty manageCompany.endDay }">
								${manageCompany.endDay}일
							</c:if>
						</td>
						<td class="txt_pad">
							<mr:formatDate type="integer" value="${manageCompany.mpLLogin }" view="simple" default="-"/>
						</td>
						<td class="txt_pad">${manageCompany.mpLoginNum}</td>
					</tr>
				</c:forEach>
			</c:when>
			<c:otherwise>
				<tr>
					<td class="txt_pad" colspan="14">데이터가 없습니다.</td>
				</tr>
			</c:otherwise>
		</c:choose>
	</tbody>

</table>

</body>
</html>