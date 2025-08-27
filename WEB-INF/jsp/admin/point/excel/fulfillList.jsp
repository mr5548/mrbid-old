<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/WEB-INF/jsp/common/layout/includeCommon.jsp" %>
<%@ page import="anselm.core.collection.ResultDataMap" %>
<%--
/**
 * 이행율현황 excel다운로드
 * @since 2015.11.02.
 * @version 1.0
 * @see
 * <pre>
 *  == 개정이력(Modification Information) ==
 *   수정일      		수정자           수정내용
 *  -------    		--------    ---------------------------
 * </pre>
 */
--%>
<%
	ResultDataMap adminName = (ResultDataMap)request.getAttribute("adminStaff");
	excelSetting(response,  "이행율현황");
%>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
<jsp:include page="/WEB-INF/jsp/common/layout/includeExcelHead.jsp" />
</head>

<body>
<table class="table01" width="100%">
	<colgroup>
		<col style="width:50px;"/>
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
			<th scope="col">번호</th>
			<th scope="col">업체명</th>
			<th scope="col">이행월</th>
			<th scope="col">총공고수</th>
			<th scope="col">미투찰</th>
			<th scope="col">제시가불투찰</th>
			<th scope="col">이행(투찰)</th>
			<th scope="col" class="bg">이행율</th>
		</tr>
	</thead>

	<tbody>
	<c:forEach items="${resultList}" var="result" varStatus="status">
		<c:set var="sum_fillchk" value="${(result.fillChk0+result.fillChk1+result.fillChk2)}"/>
		<tr>
			<td class="txt_pad">${fn:length(resultList) - status.index}</td>
			<td class="txt_pad">${result.tmiName}</td>
			<td class="txt_pad">${result.tflGonmonth}</td>
			<td class="txt_pad">${sum_fillchk}</td>
			<td class="txt_pad">${result.fillChk0}</td>
			<td class="txt_pad">${result.fillChk2}</td>
			<td class="txt_pad">${result.fillChk2}</td>
			<td class="bg">${result.tRate}%</td>
		</tr>
	</c:forEach>
	<c:if test="${empty resultList}">
		<tr><td colspan="8" class="txt_pad">해당 데이터가 없습니다.</td></tr>
	</c:if>
	</tbody>

</table>
</body>
</html>
