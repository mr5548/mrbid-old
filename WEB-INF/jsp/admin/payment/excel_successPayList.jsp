<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/WEB-INF/jsp/common/layout/includeCommon.jsp" %>
<%@ page import="anselm.core.collection.ParamMap" %>
<%
	ParamMap search = (ParamMap)request.getAttribute("search");
	excelSetting(response,  search.getString("searchYearMonth") + "_낙찰인센자료");
%>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
	<jsp:include page="/WEB-INF/jsp/common/layout/includeExcelHead.jsp" />
</head>

<body>
	<table class="table01" width="100%">
		<colgroup>
			<col style="width:auto;"/>
			<col style="width:auto;"/>
			<col style="width:auto;"/>
			<col style="width:auto;"/>
			<col style="width:auto;"/>
			<col style="width:auto;"/>
			<col style="width:auto;"/>
			<col style="width:auto;"/>
			<col style="width:auto;"/>
			<col style="width:auto;"/>
			<col style="width:auto;"/>
		</colgroup>
		<thead>
			<tr>
				<th colspan="12">당월(${search.searchYearMonth}) 낙찰인센 자료</th>
			</tr>
			<tr>
				<th scope="col">업체</th>
				<th scope="col">낙찰금액</th>
				<th scope="col">입금일자</th>
				<th scope="col">대표자</th>
				<th scope="col">영업</th>
				<th scope="col">분석</th>
				<th scope="col">금액</th>
				<th scope="col">공급가액</th>
				<th scope="col">초기비용</th>
				<th scope="col">분석</th>
				<th scope="col">영업</th>
				<th scope="col">낙찰일</th>
			</tr>
		</thead>

		<tbody>
		<c:forEach items="${resultList}" var="row" varStatus="status">
			<tr>
				<td class="txt_pad txt_l">${row.mpCName }</td>
				<td class="txt_pad txt_r"><fmt:formatNumber value="${row.nakchalPrice}" /></td>
				<td class="txt_pad"><fmt:formatDate value="${row.accountDate }" type="date" pattern="yyyy-MM-dd"/></td>
				<td class="txt_pad">${row.mpPresident }</td>
				<td class="txt_pad">${row.salesAdminName }</td>
				<td class="txt_pad">${row.bidAdminName }</td>
				<td class="txt_pad txt_r"><fmt:formatNumber value="${row.accountAmt}" /></td>
				<td class="txt_pad txt_r"><fmt:formatNumber value="${row.supplyAmt}" /></td>
				<td class="txt_pad">${fn:replace(row.item,"초기비용 ","") }</td>
				<td class="txt_pad txt_r"><fmt:formatNumber value="${row.supplyAmt*row.bidAdminPayrate/100}" /></td>
				<td class="txt_pad txt_r"><fmt:formatNumber value="${row.supplyAmt*row.salesAdminPayrate/100}" /></td>
				<td class="txt_pad">${row.nakchalDate }</td>
			</tr>
		</c:forEach>
		<c:if test="${empty  resultList}">
			<tr><td colspan="12" class="txt_pad">해당 데이터가 없습니다.</td></tr>
		</c:if>
		</tbody>

	</table>

</body>
</html>
