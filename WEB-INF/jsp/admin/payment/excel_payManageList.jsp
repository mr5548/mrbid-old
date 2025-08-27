<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/WEB-INF/jsp/common/layout/includeCommon.jsp" %>
<%
	excelSetting(response, "결제목록");
%>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
	<jsp:include page="/WEB-INF/jsp/common/layout/includeExcelHead.jsp" />
</head>
<body>
	<table class="table01" style="width:100%;" id="result_list">
		<thead>
	
			<tr>
				<th colspan="3">업체업무담당자</th>
				<th colspan="3">공고현황 및 낙찰결과</th>
				<th colspan="2">성공보수<br/>(VAT포함)</th>
				<th colspan="2">결제관리</th>
				<th colspan="3">공문발송 및 계산서발송</th>
				<th rowspan="2">미수금</th>
				<th rowspan="2">수금<br/>담당자</th>
				<th rowspan="2">완료여부</th>
			</tr>
		  
			<tr>
				<th>업체명</th>
				<th>영업자</th>
				<th>분석자</th>
				
				<th>접수일자<br/>(낙찰일)</th>
				<th>공고번호</th>
				<th>낙찰금액</th>
				
				<th>요율</th>
				<th>금액</th>
				
				<th>수금일</th>
				<th>수금액</th>
				<th>낙찰공문</th>
				<th>성공보수</th>
				<th>계산서발송</th>
			</tr>
		</thead>

		<tbody>
		<c:forEach items="${resultList}" var="result" varStatus="status">
			<tr style="cursor: pointer;">
				<td class="txt_pad txt_l">${result.companyName }</td>
				<td class="txt_pad txt_l">${result.mpBidinManager}</td>
				<td class="txt_pad">${result.bidManager }</td>
				
				<td class="txt_pad"><fmt:formatDate pattern="yy/MM/dd"  value="${result.nakchalDate}" /></td>
				<td class="txt_pad">${result.noticeNumber}</td>
				<td class="txt_pad txt_r"><fmt:formatNumber value="${result.nakchalPrice}" type="number"/></td>
				
				<td class="txt_pad">${result.bidper}%<c:if test="${!empty result.pstatus}"><br/>(${result.pstatus})</c:if></td>
				<td class="txt_pad txt_r"><fmt:formatNumber value="${result.successBidAmt+result.successBidAmtVat}" pattern="#,##0" type="number"/></td>
				<td class="txt_pad">
					<c:forTokens items="${result.accountDateStr}" delims="|" var="dateStr">
						<p>${dateStr}</p>									
					</c:forTokens>
				</td>
				<td class="txt_pad">
					<c:forTokens items="${result.accountAmtStr}" delims="|" var="amtStr">
						<p><fmt:formatNumber value="${amtStr}" type="number"/></p>									
					</c:forTokens>
				</td>
				<td class="txt_pad"><fmt:formatDate pattern="yy/MM/dd"  value="${result.noticeDate}" /></td>
				<td class="txt_pad"><fmt:formatDate pattern="yy/MM/dd"  value="${result.payDate}" /></td>
				<td class="txt_pad"><fmt:formatDate pattern="yy/MM/dd"  value="${result.billDate}" /></td>
				<td class="txt_pad"><fmt:formatNumber value="${empty result.receiveAmt ? result.successBidAmt+result.successBidAmtVat:result.receiveAmt}" type="number"/></td>
				<td class="txt_pad">
					<c:forTokens items="${result.receiveAdminStr}" delims="|" var="adminStr">
						<p>${adminStr}</p>									
					</c:forTokens>
				</td>
				<td class="txt_pad">
					<c:choose>
						<c:when test="${result.status eq '0'}">미완료</c:when>
						<c:when test="${result.status eq '1'}">입금완료</c:when>
						<c:when test="${result.status eq '2'}">법)입금완료</c:when>
						<c:when test="${result.status eq '3'}">법조치</c:when>
						<c:when test="${result.status eq '4'}">공사포기</c:when>
						<c:when test="${result.status eq '5'}">수금불가</c:when>
					</c:choose>
				</td>
			</tr>
		</c:forEach>
		<c:if test="${empty resultList}">
			<tr><td colspan="18" class="txt_pad">해당 데이터가 없습니다.</td></tr>
		</c:if>
		</tbody>

	</table>
</body>
</html>