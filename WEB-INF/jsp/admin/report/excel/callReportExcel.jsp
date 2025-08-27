<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/WEB-INF/jsp/common/layout/includeCommon.jsp" %>
<%@ page import="anselm.core.collection.ResultDataMap" %>
<%--
/**
 * 영업부 Call 목록 excel
 * @author PHJ
 * @since 2022. 3. 15.
 * @version 1.0
 * @see
 */
--%>

<%
	ResultDataMap adminName = (ResultDataMap)request.getAttribute("adminStaff");
	excelSetting(response,  adminName.getString("name") + "_영업부콜현황");
%>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
<jsp:include page="/WEB-INF/jsp/common/layout/includeExcelHead.jsp" />
</head>
<body>
<table class="table01" width="100%">
<tr><th colspan="7" style='border-right:1.0pt solid black;height:54.75pt;width:658pt;font-size:24.0pt;font-weight:400;background-color: #f1f1c1;'>영업부 콜 통계</td></th>
								
<c:forEach items="${resultList}" var="result" varStatus="status">
<c:choose>
	<c:when test="${status.index eq 0}">
	<c:set var="table_Ui" value="S"/>
	</c:when>
	<c:when test="${status.last eq true}">
	<c:set var="table_Ui" value="E"/>
	</c:when>
	<c:when test="${resultList[status.index].reportDt ne resultList[status.count].reportDt}">
	<c:set var="table_Ui" value="R"/>
	</c:when>
	<c:otherwise>
	<c:set var="table_Ui" value=""/>
	</c:otherwise>
</c:choose>
<c:if test="${table_Ui eq 'S'}">
<c:set var="sumCnt1" value="0"/>
<c:set var="sumCnt2" value="0"/>
<c:set var="sumCnt3" value="0"/>
<c:set var="sumCnt4" value="0"/>
<c:set var="sumCnt5" value="0"/>
<!-- <div class="fb fl" style="margin:10px;"> -->
<tr>
<td colspan="7" style="height:40pt;">
 ${result.reportDt}
 <fmt:parseDate var="toDay_D" value="${result.reportDt}" pattern="yyyy-MM-dd" />
 <fmt:formatDate value="${toDay_D}" pattern="E"/>요일
<!-- </div> -->
</td></tr>
<!-- <table class="table01" width="100%">
	<thead> -->
		<tr>
			<th style="width:120px;background-color:#ecf6ff;" rowspan="2">영업자</th>
			<th scope="col" style="background-color:#ecf6ff;" colspan="6">발신</th>
		</tr>
		<tr>
			<th style="width:120px;border-top:0px;background-color:#ecf6ff;">전화번호</th>
			<th style="width:120px;border-top:0px;background-color:#ecf6ff;">총건수</th>
			<th style="width:120px;border-top:0px;background-color:#ecf6ff;">통화성공</th>
			<th style="width:120px;border-top:0px;background-color:#ecf6ff;">부재중</th>
			<th style="width:120px;border-top:0px;background-color:#ecf6ff;">통화중</th>
			<th style="width:120px;border-top:0px;background-color:#ecf6ff;">기타</th>
		</tr>
	</thead>
	</c:if>
	
	<c:set var="sumCnt1" value="${sumCnt1+result.count1}"/>
	<c:set var="sumCnt2" value="${sumCnt2+result.count2}"/>
	<c:set var="sumCnt3" value="${sumCnt3+result.count3}"/>
	<c:set var="sumCnt4" value="${sumCnt4+result.count4}"/>
	<c:set var="sumCnt5" value="${sumCnt5+result.count5}"/>	

	<tbody>
	<tr align="center">
		<td class="txt_pad fb">${result.name}</td>
		<td class="txt_pad">${result.tel}</td>
		<td class="txt_pad"><fmt:formatNumber value="${result.count1}" pattern="#,##0" type="number"/></td>
		<td class="txt_pad"><fmt:formatNumber value="${result.count2}" pattern="#,##0" type="number"/></td>
		<td class="txt_pad"><fmt:formatNumber value="${result.count3}" pattern="#,##0" type="number"/></td>
		<td class="txt_pad"><fmt:formatNumber value="${result.count4}" pattern="#,##0" type="number"/></td>
		<td class="txt_pad"><fmt:formatNumber value="${result.count5}" pattern="#,##0" type="number"/></td>
	</tr>
	
	<c:if test="${table_Ui eq 'E' or table_Ui eq 'R'}">
	<tr><td class="txt_pad" colspan="7">&nbsp;</td></tr>
	<!-- 합계 -->
	<tr align="center">
		<td class="txt_pad fb" colspan="2" style="background-color: #f1f1c1;">총합계:</td>
		<td class="txt_pad" style="background-color: #f1f1c1;"><fmt:formatNumber value="${sumCnt1}" pattern="#,##0" type="number"/></td>
		<td class="txt_pad" style="background-color: #f1f1c1;"><fmt:formatNumber value="${sumCnt2}" pattern="#,##0" type="number"/></td>
		<td class="txt_pad" style="background-color: #f1f1c1;"><fmt:formatNumber value="${sumCnt3}" pattern="#,##0" type="number"/></td>
		<td class="txt_pad" style="background-color: #f1f1c1;"><fmt:formatNumber value="${sumCnt4}" pattern="#,##0" type="number"/></td>
		<td class="txt_pad" style="background-color: #f1f1c1;"><fmt:formatNumber value="${sumCnt5}" pattern="#,##0" type="number"/></td>
	</tr>
	</tbody>

<!-- </table> -->
</c:if>

<c:if test="${table_Ui eq 'R'}">
<!-- <div class="fb fl" style="margin:15px;"> -->
<tr><td colspan="7" style="height:40pt;">
               ${resultList[status.count].reportDt}
               <fmt:parseDate var="toDay_D" value="${resultList[status.count].reportDt}" pattern="yyyy-MM-dd" />
               <fmt:formatDate value="${toDay_D}" pattern="E"/>요일
</td></tr>
<!-- </div>  -->
<c:set var="sumCnt1" value="0"/>
<c:set var="sumCnt2" value="0"/>
<c:set var="sumCnt3" value="0"/>
<c:set var="sumCnt4" value="0"/>
<c:set var="sumCnt5" value="0"/>
<!-- <table class="table01" width="100%">	
	<thead> -->
		<tr>
			<th style="width:120px;background-color:#ecf6ff;" rowspan="2">영업자</th>
			<th scope="col" style="background-color:#ecf6ff;" colspan="6">발신</th>
		</tr>
		<tr>
			<th style="width:120px;border-top:0px;background-color:#ecf6ff;">전화번호</th>
			<th style="width:120px;border-top:0px;background-color:#ecf6ff;">총건수</th>
			<th style="width:120px;border-top:0px;background-color:#ecf6ff;">통화성공</th>
			<th style="width:120px;border-top:0px;background-color:#ecf6ff;">부재중</th>
			<th style="width:120px;border-top:0px;background-color:#ecf6ff;">통화중</th>
			<th style="width:120px;border-top:0px;background-color:#ecf6ff;">기타</th>
		</tr>
	<!-- </thead> -->
</c:if>
</c:forEach>

</table>
</body>
</html>
