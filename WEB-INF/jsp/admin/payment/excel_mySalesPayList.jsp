<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/WEB-INF/jsp/common/layout/includeCommon.jsp" %>
<%@ page import="anselm.core.collection.ResultDataMap" %>
<%
	ResultDataMap adminName = (ResultDataMap)request.getAttribute("adminStaff");
	excelSetting(response,  adminName.getString("name") + "_영업인센티브");
%>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
	<jsp:include page="/WEB-INF/jsp/common/layout/includeExcelHead.jsp" />
</head>

<body>
	<div style="margin-bottom:10px;">
	부서 : ${adminStaff.adminPartName} 직원명 : ${adminStaff.name}
	</div>
	<table class="table01" width="100%">
		<colgroup>
			<col style="width:150px;"/>
			<col style="width:70px;"/>
			<col style="width:80px;"/>
			<col style="width:auto;"/>
			
			<col style="width:50px;"/>
			<col style="width:50px;"/>
			<col style="width:50px;"/>
			<col style="width:50px;"/>
			
			<col style="width:50px;"/>
			<col style="width:50px;"/>
			<col style="width:30px;;"/>
			<col style="width:auto;"/>
			<col style="width:50px;"/>
		</colgroup>
		<thead>
			<tr>
				<th colspan="13"><div class="txt_c fl" style="width:90%">${adminStaff.name} 전월미지급 회원</div><div class="txt_r">단위:만원</div></th>
			</tr>
			<tr>
				<th scope="col">업체</th>
				<th scope="col">영업자</th>
				<th scope="col">분석요청일</th>
				<th scope="col">면허</th>
				<th scope="col">공고수</th>
				<th scope="col">투찰</th>
				<th scope="col">미투찰</th>
				<th scope="col">제시가불투찰</th>
				<th scope="col">낙찰업체</th>
				<th scope="col">종합업체</th>
				<th scope="col">지급</th>
				<th scope="col">인센금액</th>
				<th scope="col">투찰율(70%)</th>
			</tr>
		</thead>

		<tbody>
		<c:forEach items="${preResultList}" var="result" varStatus="status">
			<tr>
				<td class="txt_pad txt_l">${result.mpCName }</td>
				<td class="txt_pad txt_l">${result.salesAdminName}</td>
				<td class="txt_pad txt_l">${result.bidStartDate}</td>
				<td class="txt_pad txt_l">${result.license}</td>
				<c:if test="${result.mpState eq 'Prog'}">
				<td class="txt_pad">${result.totalNoticeCnt }</td>
				<td class="txt_pad">${result.bidCnt }</td>
				<td class="txt_pad">${result.notBidCnt }</td>
				<td class="txt_pad">${result.notBidPriceCnt }</td>
				<td class="txt_pad">${result.successBidCheck }</td>
				<td class="txt_pad">
					<c:choose>
						<c:when test="${result.companyType == 1 }">전문</c:when>
						<c:when test="${result.companyType == 2 }">종합</c:when>
					</c:choose>
				</td>
				<td class="txt_pad">${result.payCheck }</td>
				<td class="txt_pad">${result.payAmt }</td>
				<td class="bg">${result.bidRate }</td>
				</c:if>
				<c:if test="${result.mpState ne 'Prog'}">
				<td class="txt_pad txt_l">정지</td>
				<td class="txt_pad"></td>
				<td class="txt_pad"></td>
				<td class="txt_pad"></td>
				<td class="txt_pad"></td>
				<td class="txt_pad"></td>
				<td class="txt_pad"></td>
				<td class="txt_pad"></td>
				<td class="txt_pad"></td>
				</c:if>
			</tr>
		</c:forEach>
		<c:if test="${empty  preResultList}">
			<tr><td colspan="13" class="txt_pad">해당 데이터가 없습니다.</td></tr>
		</c:if>
		</tbody>

	</table>
	
	<br/><br/>
	<table class="table01" width="100%">
		<colgroup>
			<col style="width:150px;"/>
			<col style="width:70px;"/>
			<col style="width:80px;"/>
			<col style="width:auto;"/>
			
			<col style="width:50px;"/>
			<col style="width:50px;"/>
			<col style="width:50px;"/>
			<col style="width:50px;"/>
			
			<col style="width:50px;"/>
			<col style="width:50px;"/>
			<col style="width:30px;;"/>
			<col style="width:auto;"/>
			<col style="width:50px;"/>
		</colgroup>
		<thead>
			<tr>
				<th colspan="13"><div class="txt_c fl" style="width:90%">${adminStaff.name} ${search.searchYearMonth}월(당월)계약회원</div><div class="txt_r">단위:만원</div></th>
			</tr>
			<tr>
				<th scope="col">업체</th>
				<th scope="col">영업자</th>
				<th scope="col">분석요청일</th>
				<th scope="col">면허</th>
				<th scope="col">공고수</th>
				<th scope="col">투찰</th>
				<th scope="col">미투찰</th>
				<th scope="col">제시가<br/>불투찰</th>
				<th scope="col">낙찰<br/>업체</th>
				<th scope="col">종합<br/>업체</th>
				<th scope="col">지급</th>
				<th scope="col">인센금액</th>
				<th scope="col">투찰율<br/>(70%)</th>
			</tr>
		</thead>

		<tbody>
		<c:forEach items="${resultList}" var="result" varStatus="status">
			<tr>
				<td class="txt_pad txt_l">${result.mpCName }</td>
				<td class="txt_pad txt_l">${result.salesAdminName}</td>
				<td class="txt_pad txt_l">${result.bidStartDate}</td>
				<td class="txt_pad txt_l">${result.license}</td>
				<c:if test="${result.mpState eq 'Prog'}">
				<td class="txt_pad">${result.totalNoticeCnt }</td>
				<td class="txt_pad">${result.bidCnt }</td>
				<td class="txt_pad">${result.notBidCnt }</td>
				<td class="txt_pad">${result.notBidPriceCnt }</td>
				<td class="txt_pad">${result.successBidCheck }</td>
				<td class="txt_pad">
					<c:choose>
						<c:when test="${result.companyType == 1 }">전문</c:when>
						<c:when test="${result.companyType == 2 }">종합</c:when>
					</c:choose>
				</td>
				<td class="txt_pad">${result.payCheck }</td>
				<td class="txt_pad">${result.payAmt }</td>
				<td class="bg">${result.bidRate }</td>
				</c:if>
				<c:if test="${result.mpState ne 'Prog'}">
				<td class="txt_pad txt_l">정지</td>
				<td class="txt_pad"></td>
				<td class="txt_pad"></td>
				<td class="txt_pad"></td>
				<td class="txt_pad"></td>
				<td class="txt_pad"></td>
				<td class="txt_pad"></td>
				<td class="txt_pad"></td>
				<td class="txt_pad"></td>
				</c:if>
				
			</tr>
		</c:forEach>
		<c:if test="${empty  resultList}">
			<tr><td colspan="13" class="txt_pad">해당 데이터가 없습니다.</td></tr>
		</c:if>
		</tbody>
	</table>
	<br/><br/>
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
				<th scope="col">수금일</th>
				<th scope="col">수금액</th>
				<th scope="col">공급가액</th>
				<th scope="col">인센금액</th>
			</tr>
		</thead>

		<tbody>
		<c:set var="totalAccountAmt" value="0" />
		<c:set var="totalSupplyAmt" value="0" />
		<c:set var="totalIncentive" value="0" />
		<c:forEach items="${successBidResultList}" var="row" varStatus="status">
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
				<td colspan="3" class="txt_pad txt_c">총합계</td>
				<td class="txt_pad txt_r"><fmt:formatNumber value="${totalAccountAmt}" /></td>
				<td class="txt_pad txt_r"><fmt:formatNumber value="${totalSupplyAmt}" /></td>
				<td class="txt_pad txt_r"><fmt:formatNumber value="${totalIncentive}" /></td>
			</tr>
			</c:if>
		</c:forEach>
		<c:if test="${empty  successBidResultList}">
			<tr><td colspan="6" class="txt_pad">해당 데이터가 없습니다.</td></tr>
		</c:if>
		</tbody>

	</table>

</body>
</html>
