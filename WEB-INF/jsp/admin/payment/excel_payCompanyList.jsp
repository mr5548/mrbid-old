<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/WEB-INF/jsp/common/layout/includeCommon.jsp" %>
<%
	excelSetting(response, "결제회원목록");
%>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
	<jsp:include page="/WEB-INF/jsp/common/layout/includeExcelHead.jsp" />
</head>
<body>
						<table class="table01" width="100%">
							<thead>
								<tr>
									<th scope="col">계약번호</th>
									<th scope="col">계약일</th>
									<th scope="col">영업자</th>
									<th scope="col">업체명</th>
									<th scope="col">면허</th>
									<th scope="col">전화번호</th>
									<th scope="col">FAX</th>
									<th scope="col">사업자등록번호</th>
									<th scope="col">사업장주소</th>
									<th scope="col">업태</th>
									<th scope="col">종목</th>
									<th scope="col">계산서발송이메일</th>
									<th scope="col">담당자</th>
									<th scope="col">휴대폰</th>
									<th scope="col">요율</th>
									<th scope="col" class="bg">특이사항</th>
								</tr>
							</thead>

							<tbody>
							<c:forEach items="${resultList}" var="result" varStatus="status">
								<tr>
									<td class="txt_pad">${result.contractNumber }</td>
									<td class="txt_pad txt_l">${result.regDate }</td>
									<td class="txt_pad txt_l">${result.salesManager }</td>
									<td class="txt_pad fb">${result.mpCName }</td>
									<td class="txt_pad">${result.license }</td>
									<td class="txt_pad">${result.mpManagerTel }</td>
									<td class="txt_pad">${result.mpManagerFax }</td>
									<td class="txt_pad">${result.mpBusyNum}</td>
									<td class="txt_pad">${result.mpBusAddr1 }${result.mpBusAddr2 }</td>
									<td class="txt_pad">${result.mpCKindType }</td>
									<td class="txt_pad">${result.mpCKind }</td>
									<td class="txt_pad">${result.mpManagerEmail}</td>
									<td class="txt_pad">${result.mpManagerName }</td>
									<td class="txt_pad">${result.mpManagerHp }</td>
									<td class="txt_pad">${result.bidper }</td>
									<td class="txt_pad"><c:if test="${ not empty result.contractMemo}">${result.contractMemo }</c:if></td>
								</tr>
							</c:forEach>
							<c:if test="${empty  resultList}">
								<tr><td colspan="16" class="txt_pad">해당 데이터가 없습니다.</td></tr>
							</c:if>
							</tbody>

						</table>


</body>
</html>
