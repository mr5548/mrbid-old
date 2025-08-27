<%@page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@include file="/WEB-INF/jsp/common/layout/includeCommon.jsp" %>
<%@ page import="anselm.core.collection.ResultDataMap" %>
<%
	 ResultDataMap adminName = (ResultDataMap)request.getAttribute("adminStaff");

     excelSetting(response,  "결재목록"); 
%>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
	<jsp:include page="/WEB-INF/jsp/common/layout/includeExcelHead.jsp" />
</head>
<body>
<table class="table01" width="100%">

                    <colgroup>
                    <col style="width:5%;"/>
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
                        <th scope="col">신청자</th>
                        <th scope="col">작성일</th>
                        <th scope="col">신청희망일</th>
                        <th scope="col">사용일수</th>
                        <th scope="col">구분</th>
                        <th scope="col" colspan="4">승인</th>
                        <th scope="col" class="bg">처리현황</th>
                    </tr>
                    </thead>

                    <tbody>
                    <c:forEach var="result" items="${resultList}" varStatus="status">
                    <tr>
                        <td class="txt_pad" align="center"><asm.egov:pageItemNumber paginationInfo="${paginationInfo }" index="${status.index }" />
                        </td>
                        <td class="txt_pad" align="center">${result.adminName}</td>
                        <td class="txt_pad" align="center"><fmt:formatDate value="${result.regdate}" pattern="yyyy-MM-dd"/></td>
                        <td class="txt_pad" align="center">${result.appDate}<c:if test="${result.appCodeSub eq '0' and result.appDate3>1}"><br/>~${result.appDate2}</c:if></td>
                        <td class="txt_pad" align="center">${result.appDate3}</td>
                        <td class="txt_pad txt_l fb" align="center">${result.subject}
	                        	<c:choose>
	                             	<c:when test="${result.appCodeSub eq '0'}">[연차]</c:when>
	                             	<c:when test="${result.appCodeSub eq '1'}">[오전반차]</c:when>
	                             	<c:when test="${result.appCodeSub eq '6'}">[오후반차]</c:when>
	                             	<c:when test="${result.appCodeSub eq '2'}">[경조휴가]</c:when>
	                             	<c:when test="${result.appCodeSub eq '3'}">[병가]</c:when>
	                             	<c:when test="${result.appCodeSub eq '4'}">[예비군]</c:when>
	                             	<c:when test="${result.appCodeSub eq '5'}">[기타]</c:when>
	                            </c:choose>
	                    </td>
                        <td class="txt_pad" align="center">${result.confirm0}
                        <c:choose>
                        	<c:when test="${empty result.confirm0}"><br/>-</c:when>
                        	<c:when test="${empty result.confirm0Date and adminStaff.name eq result.confirm0 and result.confirmYn eq '0'}">
                        	<br/>미승인
                        	</c:when>
                        	<c:otherwise>
                        	<br/><fmt:formatDate value="${result.confirm0Date}" pattern="yyyy-MM-dd hh:mm"/>
                        	</c:otherwise>
                        </c:choose>
                        <td class="txt_pad" align="center">${result.confirm1}
                        <c:choose>
                            <c:when test="${empty result.confirm1}"><br/>-</c:when>
                        	<c:when test="${empty result.confirm1Date}">
                        	<br/>미승인
                        	</c:when>
                        	<c:otherwise>
                        	<c:if test="${result.returnKey eq '1'}"><br/>반려완료 </c:if>
                        	<br/><fmt:formatDate value="${result.confirm1Date}" pattern="yyyy-MM-dd HH:mm"/>
                        	</c:otherwise>
                        </c:choose>
                        </td>                
                        <td class="txt_pad" align="center">${result.confirm2}
                        <c:choose>
                        	<c:when test="${empty result.confirm2}"><br/>-</c:when>
                        	
                        	<c:when test="${empty result.confirm2Date}">
                        	<br/>미승인
                        	</c:when>
                        	<c:otherwise>
                        	<c:if test="${result.returnKey eq '2'}"><br/>반려완료 </c:if>
                        	<br/><fmt:formatDate value="${result.confirm2Date}" pattern="yyyy-MM-dd HH:mm"/>
                        	</c:otherwise>
                        </c:choose>
                        </p></td>
                        <td class="txt_pad" align="center">${result.confirm3}
                        <c:choose>
                        	<c:when test="${empty result.confirm3}"><br/>-</c:when>
                        	
                        	<c:when test="${empty result.confirm3Date}">
                        	<br/>미승인
                        	</c:when>
                        	<c:otherwise>
                        	<c:if test="${result.returnKey eq '3'}"><br/>반려완료</c:if>
                        	<br/><fmt:formatDate value="${result.confirm3Date}" pattern="yyyy-MM-dd HH:mm"/>
                        	</c:otherwise>
                        </c:choose>
						</p></td>
                        <td class="bg" ${result.confirmYn ne 'Y' ? "style='color:red'":""} align="center">
                        <c:choose>
                        	<c:when test="${result.confirmYn eq 'Y'}">처리완료</c:when>
                        	<c:when test="${result.confirmYn eq 'R'}">반려</c:when>
                        	<c:when test="${result.confirmYn eq 'C'}">취소</c:when>
                        	<c:otherwise>미완료</c:otherwise>
                        </c:choose>                        
                        </td>
                    </tr>
                    </c:forEach>
                    <c:if test="${empty resultList}">
                    <tr><td class="txt_pad" colspan="10" align="center">해당 데이터가 없습니다.</td></tr>
                    </c:if>
                    </tbody>
                    </table>

</body>
</html>
