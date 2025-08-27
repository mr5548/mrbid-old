<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/WEB-INF/jsp/common/layout/includeCommon.jsp" %>
<%
	excelSetting(response, "포인트조회");
%>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
	<jsp:include page="/WEB-INF/jsp/common/layout/includeExcelHead.jsp" />
</head>
<body>
<table width="100%" class="table04">
	<caption>목록</caption>
	<colgroup>
		<col width="3%;"/>
		<col width="10%"/>
		<col width="auto"/>
		<col width="10%"/>
		<col width="10%"/>
		<col width="15%;"/>
	</colgroup>

	<thead>
		<tr>
			<th class="bod_l" scope="col">번호</th>
			<th scope="col">구분</th>
			<th scope="col">${search.searchTplType eq '1' ? "적립":"사용"}내용</th>
			<th scope="col">${search.searchTplType eq '1' ? "적립":"사용"}포인트</th>
			<th scope="col">처리현황</th>
			<th class="bod_r" scope="col">처리일시</th>
		</tr>
	</thead>

	<tbody>
		<c:forEach items="${resultList}" var="result" varStatus="status">
			<tr>
				<td class="bod_l txt_c">
					<asm.egov:pageItemNumber paginationInfo="${paginationInfo }" index="${status.index }" />
				</td>
				<td class="txt_c">
				<c:choose>
				<c:when test="${fn:indexOf(result.tplCategory,'이행')>-1}">이행율</c:when>
				<c:otherwise>${result.tplCategory}</c:otherwise>
				</c:choose>
				</td>
				
				<!-- 적립/사용내용 -->
				<c:choose>
				<c:when test="${fn:indexOf(result.tplCategory,'이행')>-1}">
				<td class="txt_l">
				<c:if test="${!empty result.tplEtc}">
				${fn:substring(result.tplCategory,8,10)}월 이행율 <c:if test="${!empty result.tplEa}">(${result.tplEa}%)</c:if>
				<button type="button" class="button orange small" onclick="javascript:goMybox('${result.tplCategory}')">이행율 상세조회</button>
				<br/>(${result.tplEtc})
				</c:if>
				<c:if test="${empty result.tplEtc}">
				${fn:substring(result.tplCategory,8,10)}월 ${result.tplTxt}
				<button type="button" class="button orange small" onclick="javascript:goMybox('${result.tplCategory}')">이행율 상세조회</button>
				</c:if>
				</td>
				</c:when>
				<c:when test="${result.tplCategory eq '회원가입'}"><td class="txt_l" title="${result.inputDt} 가입을 감사합니다.">신규가입</td></c:when>
				<c:when test="${result.tplCategory eq '수수료납부'}">
				<c:if test="${!empty result.tplEtc}">
				<td class="txt_l" title='${result.openBidTime} "${result.noticeName}" 낙찰을 축하합니다'>
				<a href="/successbid/detail.do?number=${result.tplEa}">${result.inputDt} 수수료납부 <c:if test="${!empty result.tplEtc}">(${result.tplEtc})</c:if></a>
				</td>
				</c:if>
				<c:if test="${empty result.tplEtc}">
				<td class="txt_l" title='낙찰을 축하합니다'>${result.tplTxt}</td>
				</c:if>
				</c:when>
				<c:when test="${result.tplCategory eq '상품권'}">
				<td class="txt_l" <c:if test="${result.tplState eq '2'}">title="발송되었습니다"</c:if> <c:if test="${result.tplState eq '1'}">title="발송준비중입니다"</c:if>>
				<c:if test="${!empty result.tplEa}">${result.inputDt} 상품권 ${result.topEa}매</c:if>
				<c:if test="${empty result.tplEa}">${result.tplTxt}</c:if>
				<br/>신청자:${result.tplRecordName}, 휴대전화:${result.tplRecordHp}
				<br/>주소:(${result.tplRecordZip}) ${result.tplRecordAddress1} ${result.tplRecordAddress2}
				
				</td>
				</c:when>
				<c:when test="${result.tplContent ne ''}"><td class="txt_l"><br/>${result.tplContent}</td></c:when>
				<c:otherwise>
				<td class="txt_l">${result.tplTxt}</td>
				</c:otherwise>
				</c:choose>
				<!--// 적립/사용내용 -->
				
				<td class="txt_c"><fmt:formatNumber value="${result.tplPoint}" pattern="#,###" /></td>
				<td class="txt_c">
				<c:if test="${result.tplState eq '0'}"><span style="color:#8A2BE2;font-weight: bold;">신청완료</span></c:if>
				<c:if test="${result.tplState eq '1'}"><span style="color:#20B2AA;font-weight: bold;">처리중</span></c:if>
				<c:if test="${result.tplState eq '2'}"><span style="color:red;font-weight: bold;">처리완료</span></c:if>
				<c:if test="${result.tplState eq '3'}"><span style="color:#6495ED;font-weight: bold;">취소신청</span></c:if>
				</td>
				<td class="txt_c bod_r">${result.tplRegdateStr}</td>
			</tr>
		</c:forEach>
		<c:if test="${empty resultList}">
			<tr>
				<td colspan="6">검색된 내용이 없습니다.</td>
			</tr>
		</c:if>
	</tbody>
</table>
</body>
</html>