<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/WEB-INF/jsp/common/layout/includeCommon.jsp" %>
<%
	excelSetting(response,  "영업인센티브");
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
			<col style="width:70px;"/>
			<col style="width:70px;"/>
			<col style="width:auto;"/>
			<col style="width:50px;"/>
			<col style="width:50px;"/>
			<col style="width:50px;"/>
			<col style="width:50px;"/>
			<col style="width:50px;"/>
			<col style="width:50px;"/>
			<col style="width:50px;"/>
			<col style="width:50px;"/>
			<col style="width:70px;"/>
			<col style="width:50px;"/>
		</colgroup>
		<thead>
			<tr>
				<th colspan="14">전월미지급 회원</th>
			</tr>
			<tr>
				<th scope="col">업체</th>
				<th scope="col">영업자</th>
				<th scope="col">분석<br/>요청일</th>
				<th scope="col">면허</th>
				<th scope="col">공고수</th>
				<th scope="col">투찰</th>
				<th scope="col">미투찰</th>
				<th scope="col">제시가<br/>불투찰</th>
				<th scope="col">투찰율<br/>(70%)</th>
				<th scope="col">낙찰<br/>업체</th>
				<th scope="col">종합<br/>업체</th>
				<th scope="col">지급<br/>현황</th>
				<th scope="col">요율</th>
				<th scope="col">인센<br/>금액</th>
			</tr>
		</thead>

		<tbody>
		<c:forEach items="${preResultList}" var="result" varStatus="status">
			<tr>
				<td>${result.mpCName }</td>
				<td>${result.salesAdminName}</td>
				<td>${result.bidStartDate}</td>
				<td>${result.license}</td>
				<c:if test="${result.mpState eq 'Prog'}">
				<td>${result.totalNoticeCnt }</td>
				<td>${result.bidCnt }</td>
				<td>${result.notBidCnt }</td>
				<td>${result.notBidPriceCnt }</td>
				<td class="">${result.bidRate }</td>
				<td><c:if test="${result.successBidCheck eq 'Y' }">Y</c:if></td>
				<td>
				<%-- 
					<select name="companyType" onchange="javascript:fnChangeCompanyType(this,${result.mpNum},'${result.companyType}');">
						<option value="" >없음</option>
						<option value="1" <c:if test="${result.companyType == 1 }">selected="selected"</c:if>>전문</option>
						<option value="2" <c:if test="${result.companyType == 2 }">selected="selected"</c:if>>종합</option>
					</select>
				--%>
					<c:if test="${result.companyType == 2 }">Y</c:if>
				</td>
				<td><c:if test="${result.payCheck eq 'Y' }">Y</c:if></td>
				<td>${result.bidper} ${result.pstatus}</td>
				<td>${result.payAmt }</td>
				</c:if>
				<c:if test="${result.mpState ne 'Prog'}">
				<td>정지</td>
				<td></td>
				<td></td>
				<td></td>
				<td></td>
				<td></td>
				<td></td>
				<td></td>
				<td></td>
				<td></td>
				</c:if>
			</tr>
		</c:forEach>
		<c:if test="${empty  preResultList}">
			<tr><td colspan="14">해당 데이터가 없습니다.</td></tr>
		</c:if>
		</tbody>

	</table>
	
	<br/><br/>
	<table class="table01" width="100%">
		<colgroup>
			<col style="width:auto;"/>
			<col style="width:70px;"/>
			<col style="width:70px;"/>
			<col style="width:auto;"/>
			<col style="width:50px;"/>
			<col style="width:50px;"/>
			<col style="width:50px;"/>
			<col style="width:50px;"/>
			<col style="width:50px;"/>
			<col style="width:50px;"/>
			<col style="width:50px;"/>
			<col style="width:50px;"/>
			<col style="width:70px;"/>
			<col style="width:50px;"/>
		</colgroup>
		<thead>
			<tr>
				<th colspan="14">${search.searchYearMonth}월(당월)계약회원</th>
			</tr>
			<tr>
				<th scope="col">업체</th>
				<th scope="col">영업자</th>
				<th scope="col">분석<br/>요청일</th>
				<th scope="col">면허</th>
				<th scope="col">공고수</th>
				<th scope="col">투찰</th>
				<th scope="col">미투찰</th>
				<th scope="col">제시가<br/>불투찰</th>
				<th scope="col">투찰율<br/>(70%)</th>
				<th scope="col">낙찰<br/>업체</th>
				<th scope="col">종합<br/>업체</th>
				<th scope="col">지급<br/>현황</th>
				<th scope="col">요율</th>
				<th scope="col">인센<br/>금액</th>
			</tr>
		</thead>

		<tbody>
		<c:forEach items="${resultList}" var="result" varStatus="status">
			<tr>
				<td>${result.mpCName }</td>
				<td>${result.salesAdminName}</td>
				<td>${result.bidStartDate}</td>
				<td>${result.license}</td>
				<c:if test="${result.mpState eq 'Prog'}">
				<td>${result.totalNoticeCnt }</td>
				<td>${result.bidCnt }</td>
				<td>${result.notBidCnt }</td>
				<td>${result.notBidPriceCnt }</td>
				<td>${result.bidRate }</td>
				<td><c:if test="${result.successBidCheck eq 'Y' }">Y</c:if></td>
				<td>
				<%-- 
					<select name="companyType" onchange="javascript:fnChangeCompanyType(this,${result.mpNum},'${result.companyType}');">
						<option value="" >없음</option>
						<option value="1" <c:if test="${result.companyType == 1 }">selected="selected"</c:if>>전문</option>
						<option value="2" <c:if test="${result.companyType == 2 }">selected="selected"</c:if>>종합</option>
					</select>
				--%>
					<c:if test="${result.companyType == 2 }">Y</c:if>
				</td>
				<td><c:if test="${result.payCheck eq 'Y' }">Y</c:if></td>
				<td>${result.bidper} ${result.pstatus}</td>
				<td>${result.payAmt }</td>
				</c:if>
				<c:if test="${result.mpState ne 'Prog'}">
				<td>정지</td>
				<td></td>
				<td></td>
				<td></td>
				<td></td>
				<td></td>
				<td></td>
				<td></td>
				<td></td>
				<td></td>
				</c:if>
			</tr>
		</c:forEach>
		<c:if test="${empty  resultList}">
			<tr><td colspan="14">해당 데이터가 없습니다.</td></tr>
		</c:if>
		</tbody>
	</table>

</body>
</html>
