<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/WEB-INF/jsp/common/layout/includeCommon.jsp" %>
<%@ page import="anselm.core.collection.ResultDataMap" %>
<%--
/**
 * 관리자 회원승인된 고객관리 목록 & 회원신청관리 목록 excel다운로드
 * 조회조건 mp_pay에 데이터 분기.
 * 종료일 구간별로 표현방법 다름 
 * /MR_Manager/Client_manage/client_list_analyze.php
 * @author yeomisuk
 * @since 2014. 8. 13.
 * @version 1.0
 * @see
 * <pre>
 *  == 개정이력(Modification Information) ==
 *   
 *   수정일      		수정자           수정내용
 *  -------    		--------    ---------------------------
 *   2014. 8. 13.  yeomisuk          최초 생성
 *   2014. 8. 18   yeomisuk		회원신청관리 목록 & 고객관리 목록 동일
 * </pre>
 */
--%>

<%
	ResultDataMap adminName = (ResultDataMap)request.getAttribute("adminStaff");
	excelSetting(response,  adminName.getString("name") + "_회원목록");
%>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
	<jsp:include page="/WEB-INF/jsp/common/layout/includeExcelHead.jsp" />
</head>

<body>
<c:if test="${not empty search.searchSoon}">
종료 ${search.searchSoon}일전
</c:if>
	<table class="table01" width="100%">
			<colgroup>
			<col style="width:50px;"/>
			<col style="width:auto;"/>
			<col style="width:auto;"/>
			<col style="width:auto;"/>
			<col style="width:auto;"/>
			<col style="width:auto;"/>
			<col style="width:auto;"/>
			<col style="width:95px;"/>
			<col style="width:auto;"/>
			<col style="width:85px;"/>
			<col style="width:85px;"/>
			<col style="width:85px;"/>
			<col style="width:85px;"/>
			<col style="width:85px;"/>
			<col style="width:50px;"/>
			<col style="width:40px;"/>
		</colgroup>
		<thead>
			<tr>
				<th scope="col">번호</th>
				<th scope="col">아이디<br/>/비밀번호</th>
				<th scope="col">업체명</th>
				<th scope="col">대표자명</th>
				<th scope="col">면허</th>
				<th scope="col">지역</th>
				<th scope="col">담당자<br/>(영/분)</th>
				<th scope="col">업태</th>
				<th scope="col">전화</th>
				<th scope="col">FAX</th>
				<th scope="col">대표자핸드폰</th>
				<th scope="col">담당자핸드폰</th>
				<th scope="col">가입일</th>
				<th scope="col">종료일</th>
				<th scope="col">마지막</th>
				<th scope="col">로그인</th>
				<th scope="col" class="bg">상태</th>
			</tr>
		</thead>
	
		<tbody>
		<c:forEach items="${resultList}" var="result" varStatus="status">
			<tr>
				<td class="txt_pad">${fn:length(resultList) - status.index}</td>
				<td class="txt_pad">${result.mpId} / (${result.mpPw})</td>
				<td class="txt_pad txt_l">${result.mpCName}</td>
				<td class="txt_pad txt_l">${result.mpPresident }</td>
				<td class="txt_pad txt_l">${result.licenseInfo}</td>
				<td class="txt_pad">${result.sido }</td>
				<td class="txt_pad">${result.salesManager } / ${result.bidinManager }</td>
				<td class="txt_pad">${result.mpCKindType }</td>
				<td class="txt_pad">${result.telephone }</td>
				<td class="txt_pad">${result.fax }</td>
				<td class="txt_pad">${result.mpPresidentHp }</td>
				<td class="txt_pad">${result.mpPHp }</td>
				<td class="txt_pad">${fn:split(result.fDate,' ')[0]}</td>
				<td class="txt_pad">
					<c:choose>
						<c:when test="${result.dday >= 0 }">
							<c:choose>
								<c:when test="${result.dday < 31 }"><span class="red">${result.dday}</span></c:when>
								<c:when test="${result.dday >365 }"><span class="green">${result.dday}</span></c:when>
								<c:when test="${result.dday > 30 }"><span class="blue">${result.dday}</span></c:when>
								<c:otherwise>${result.dday}</c:otherwise>
							</c:choose>
						</c:when>
						<c:otherwise>${result.mpEndTime }</c:otherwise>
					</c:choose>
				</td>
				<td class="txt_pad">${result.mpLLogin }</td>
				<td class="txt_pad">${result.mpLoginNum }</td>
				<td class="bg">
					<c:choose>
						<c:when test="${result.mpStat eq 'Prog' }">진행</c:when>
						<c:when test="${result.mpStat eq 'Stop' }">정지</c:when>
						<c:when test="${result.mpStat eq 'Fire' }">해지</c:when>
						<c:when test="${result.mpStat eq 'End' }">종료</c:when>
						<c:when test="${result.mpStat eq 'Out' }">탈퇴</c:when>
						<c:when test="${result.mpStat eq 'SP' }">특수회원</c:when>
						<c:otherwise></c:otherwise>
					</c:choose>
				</td>
			</tr>
		</c:forEach>
		<c:if test="${empty  resultList}">
			<tr><td colspan="15" class="txt_pad">해당 데이터가 없습니다.</td></tr>
		</c:if>
		</tbody>
	
	</table>
</body>
</html>
