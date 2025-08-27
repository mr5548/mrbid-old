<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/WEB-INF/jsp/common/layout/includeCommon.jsp" %>
<%@ page import="anselm.core.collection.ResultDataMap" %>
<%
	ResultDataMap adminName = (ResultDataMap)request.getAttribute("adminStaff");
	excelSetting(response,  adminName.getString("name").replace(" ","") + "_낙찰인센티브");

%>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
	<jsp:include page="/WEB-INF/jsp/common/layout/includeExcelHead.jsp" />
</head>

<body>
	<div style="margin-bottom:10px;" class="fb">
	부서 : ${adminStaff.adminPartName} 직원명 : ${adminStaff.name}
	</div>
	<table class="table01" width="100%">
		<colgroup>
			<col style="width:auto;"/>
			<col style="width:auto;"/>
			<col style="width:auto;"/>
			<col style="width:auto;"/>
			<col style="width:auto;"/>
			<col style="width:auto;"/>
		</colgroup>
		<thead>
			<tr>
				<th colspan="6">당월(${search.searchYearMonth}) 낙찰인센 자료</th>
			</tr>
			<tr>
				<th scope="col">업체</th>
				<th scope="col">낙찰금액</th>
				<th scope="col">수금일자</th>
				<th scope="col">수금액</th>
				<th scope="col">공급가액</th>
				<th scope="col">인센금액</th>
			</tr>
		</thead>
	
			<tbody>
			<c:set var="totalAccountAmt" value="0" />
			<c:set var="totalSupplyAmt" value="0" />
			<c:set var="totalIncentive" value="0" />
			<c:forEach items="${resultList}" var="row" varStatus="status">
				<tr>
					<td class="txt_pad txt_l">${row.mpCName }</td>
					<td class="txt_pad txt_r"><fmt:formatNumber value="${row.nakchalPrice}" /></td>
					<td class="txt_pad"><fmt:formatDate value="${row.accountDate }" type="date" pattern="yyyy-MM-dd"/></td>
					<td class="txt_pad txt_r"><fmt:formatNumber value="${row.accountAmt}" /></td>
					<td class="txt_pad txt_r"><fmt:formatNumber value="${row.supplyAmt}" /></td>
					<td class="txt_pad txt_r"><fmt:formatNumber value="${row.supplyAmt*row.bidAdminPayrate/100}" /></td>
					<c:set var="totalAccountAmt" value="${totalAccountAmt+ row.accountAmt}" />
					<c:set var="totalSupplyAmt" value="${totalSupplyAmt + row.supplyAmt}" />
					<c:set var="totalIncentive" value="${ totalIncentive + (row.supplyAmt*row.bidAdminPayrate/100)}" />
				</tr>
				<c:if test="${status.last}">
				<tr>
					<td colspan="3" class="txt_pad txt_c fb">총합계</td>
					<td class="txt_pad txt_r fb"><fmt:formatNumber value="${totalAccountAmt}" /></td>
					<td class="txt_pad txt_r fb"><fmt:formatNumber value="${totalSupplyAmt}" /></td>
					<td class="txt_pad txt_r fb"><fmt:formatNumber value="${totalIncentive}" /></td>
				</tr>
				</c:if>
			</c:forEach>
			<c:if test="${empty  resultList}">
				<tr><td colspan="6" class="txt_pad">해당 데이터가 없습니다.</td></tr>
			</c:if>
			</tbody>

		</table>

</body>
</html>
