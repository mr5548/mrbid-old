<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/WEB-INF/jsp/common/layout/includeCommon.jsp" %>
<%@ page import="anselm.core.collection.ResultDataMap" %>
<%
	ResultDataMap adminName = (ResultDataMap)request.getAttribute("adminStaff");
	wordSetting(response,  "전자결재 현황");
%>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
<meta http-equiv='Content-Type' content='application/vnd.ms-excel; charset=utf-8'/>
<style>
  table {
    width: 100%;
    border-collapse: collapse;
  }
   th, td {
    border-bottom: 1px solid #444444;
    padding: 10px;
  }
  
  @media print{
  html, body {
    margin:0;
    padding:0;
    font-size:12px;
    page-break-after: auto ;
    page-break-before: auto 
  }
</style>
</head>
<body>
<div class="print_target">
<c:forEach var="result" items="${resultList}" varStatus="status">
<c:if test="${result.appCode eq '1'}">
<table style="width:100%;border: 0px;">
	<tbody>
		<tr>
			<td style="border: 0px; height:50px;" colspan="6" align="right"><img src="http://www.mrbid1.co.kr/resources/admin/images/common/an_ad_logo.gif" width="300"/></td>
		</tr>
		<tr>
			<td width="35%" rowspan="2" align="center" style="border: 0px"><b style="font-size: 24px;">연차/휴가 신청서</b></td>
			<td width="12%" align="center" style="border: 1px solid #444444;">담당</td>
			<td width="12%" align="center" style="border: 1px solid #444444;"><!-- 과&nbsp;&nbsp;장 -->
				                <c:if test="${!empty result.confirm1Date}">
                   <c:forEach var="rowList" items="${staffList}" varStatus="status">
					<c:if test="${result.confirm1 eq rowList.name}">${rowList.position}</c:if>
                   </c:forEach>
               </c:if>
			</td>
			<td width="12%" align="center" style="border: 1px solid #444444;">부장</td>
			<td width="12%" align="center" style="border: 1px solid #444444;">이사</td>
			<td width="12%" align="center" style="border: 1px solid #444444;">대표이사</td>
		</tr>
		<tr>
			<td align="center" style="border: 1px solid #444444;">
				<c:if test="${!empty result.confirm0Date}">
                   <c:forEach var="rowList" items="${staffList}" varStatus="status">
					<c:if test="${result.confirm0 eq rowList.name}"><img src="http://www.mrbid1.co.kr/resources/admin/images/appImg/${rowList.idx}.jpg" width="50" height="50"/></c:if>
                   </c:forEach>
               </c:if>
			</td>
			<td align="center" style="border: 1px solid #444444;">
				<c:if test="${!empty result.confirm1Date}">
                   <c:forEach var="rowList" items="${staffList}" varStatus="status">
					<c:if test="${result.confirm1 eq rowList.name}"><img src="http://www.mrbid1.co.kr/resources/admin/images/appImg/${rowList.idx}.jpg" width="50" height="50"/></c:if>
                   </c:forEach>
               </c:if>
    		</td>
			<td align="center" style="border: 1px solid #444444;">
				<c:if test="${!empty result.confirm2Date}">
                   <c:forEach var="rowList" items="${staffList}" varStatus="status">
					<c:if test="${result.confirm2 eq rowList.name}"><img src="http://www.mrbid1.co.kr/resources/admin/images/appImg/${rowList.idx}.jpg" width="50" height="50"/></c:if>
                   </c:forEach>
               </c:if>
			</td>
			<td align="center" style="border: 1px solid #444444;"><!-- 하드코딩이유: 워드 문서 계속 오류 표시. -->
			    <c:if test="${!empty result.confirm3Date}">
			    <img src="http://www.mrbid1.co.kr/resources/admin/images/appImg/4.jpg" width="50" height="50"/>
			    </c:if>
			</td>
			<td align="center" style="border: 1px solid #444444;">
			</td>
		</tr>
		<tr>
			<td colspan="6" style="border: 0px solid #ffffff;">
				<table border="0" style="width:100%">
					<tbody>
						<tr>
							<td style="border: 0px;width:200px">부서명</td>
							<td bgcolor="#FAF4C0">${result.partName}</td>
							<td style="border: 0px">직위</td>
							<td bgcolor="#FAF4C0" style="border-left: 0px">${result.position}</td>
							<td style="border: 0px">성명</td>
							<td bgcolor="#FAF4C0" style="border-left: 0px">${result.adminName}</td>
						</tr>
						<tr>
							<td style="border: 0px">휴가구분</td>
							<td colspan="5" style="border-bottom: 1px solid #444444;">
								${result.appCodeSub eq '0' ? '■':'□'}&nbsp;연차&nbsp;
								${result.appCodeSub eq '1' ? '■':'□'}&nbsp;오전반차&nbsp;
								${result.appCodeSub eq '6' ? '■':'□'}&nbsp;오후반차&nbsp;
								${result.appCodeSub eq '2' ? '■':'□'}&nbsp;경조휴가&nbsp;
								${result.appCodeSub eq '3' ? '■':'□'}&nbsp;병가&nbsp;
								${result.appCodeSub eq '4' ? '■':'□'}&nbsp;예비군&nbsp;
								${result.appCodeSub eq '5' ? '■':'□'}&nbsp;기타
							</td>
						</tr>
						<tr>
							<td style="border: 0px">휴가기간</td>
							<td colspan="3">
								${result.appDate} <c:if test="${!empty result.appDate2}">~ ${result.appDate2}</c:if>
							</td>
							<td style="border: 0px">사용일수</td>
							<td>
								${result.appDate3} 일
							</td>
						</tr>
						<tr>
							<td style="border: 0px">비상연락처</td>
							<td colspan="5">
								${result.memo1}
							</td>
						</tr>
						<tr>
							<td style="border: 0px">업무대체자</td>
							<td colspan="5">
								${result.nextAdmin}
							</td>
						</tr>
						<tr>
							<td colspan="6" style="padding-top:20px">■ 휴가사유</td>
						</tr>
						<tr>
							<td colspan="6" style="height:140px; vertical-align: top;">
							<c:choose>
								<c:when test="${result.appCodeSub eq '0'}"><c:set var="codeSubText" value="연차"/></c:when>
								<c:when test="${result.appCodeSub eq '1'}"><c:set var="codeSubText" value="오전반차"/></c:when>
								<c:when test="${result.appCodeSub eq '6'}"><c:set var="codeSubText" value="오후반차"/></c:when>
								<c:when test="${result.appCodeSub eq '2'}"><c:set var="codeSubText" value="경조휴가"/></c:when>
								<c:when test="${result.appCodeSub eq '3'}"><c:set var="codeSubText" value="병가"/></c:when>
								<c:when test="${result.appCodeSub eq '4'}"><c:set var="codeSubText" value="예비군"/></c:when>
								<c:when test="${result.appCodeSub eq '5'}"><c:set var="codeSubText" value="기타"/></c:when>
							</c:choose>
							<p>${result.content}(으)로 인해 ${codeSubText}를 신청합니다.</p>
							</td>
						</tr>
						<tr>
							<td colspan="6" align="center" style="border: 0;">
							<p>상기 본인은 위와 같이 연차휴가를 신청하오니 허가하여 주시기 바랍니다.</p>
							<p><fmt:formatDate value="${result.regdate}" pattern="yyyy년 MM월 dd일"/></p>
							</td>
						</tr>
						<tr>
							<td colspan="6" align="right" style="border: 0;">
							<p>신청인 : ${result.adminName}</p>
							</td>
						</tr>
						<tr>
							<td colspan="6" align="center" style="border: 0;"><b style="font-size: 24px;">주식회사 미래입찰연구소</b></td>
						</tr>
					</tbody>
				</table>
			</td>
		</tr>
	</tbody>
</table>
<p style="page-break-before: always;"></p>
</c:if>
<c:if test="${result.appCode eq '2'}">
<table style="width:95%;">
	<tbody>
		<tr>
			<td style="border: 0px" colspan="6" align="right"><img src="http://www.mrbid1.co.kr/resources/admin/images/common/an_ad_logo.gif" width="300"/></td>
		</tr>
		<tr>
			<td width="40%" rowspan="2" align="center" style="border: 0px"><h1 class="font-size: larger;">지각 사유서</h1></td>
			<td width="12%" align="center" style="border: 1px solid #444444;">담당</td>
			<td width="12%" align="center" style="border: 1px solid #444444;">
				                <c:if test="${!empty result.confirm1Date}">
                   <c:forEach var="rowList" items="${staffList}" varStatus="status">
					<c:if test="${result.confirm1 eq rowList.name}">${rowList.position}</c:if>
                   </c:forEach>
               </c:if>
			</td>
			<td width="12%" align="center" style="border: 1px solid #444444;">부장</td>
			<td width="12%" align="center" style="border: 1px solid #444444;">이사</td>
			<td width="12%" align="center" style="border: 1px solid #444444;">대표이사</td>
		</tr>
		<tr>
			<td align="center" style="border: 1px solid #444444;">
				<c:if test="${!empty result.confirm0Date}">
                   <c:forEach var="rowList" items="${staffList}" varStatus="status">
					<c:if test="${result.confirm0 eq rowList.name}"><img src="http://www.mrbid1.co.kr/resources/admin/images/appImg/${rowList.idx}.jpg" width="50" height="50"/></c:if>
                   </c:forEach>
               </c:if>
			</td>
			<td align="center" style="border: 1px solid #444444;">
				<c:if test="${!empty result.confirm1Date}">
                   <c:forEach var="rowList" items="${staffList}" varStatus="status">
					<c:if test="${result.confirm1 eq rowList.name}"><img src="http://www.mrbid1.co.kr/resources/admin/images/appImg/${rowList.idx}.jpg" width="50" height="50"/></c:if>
                   </c:forEach>
               </c:if>
    		</td>
			<td align="center" style="border: 1px solid #444444;">
				<c:if test="${!empty result.confirm2Date}">
                   <c:forEach var="rowList" items="${staffList}" varStatus="status">
					<c:if test="${result.confirm2 eq rowList.name}"><img src="http://www.mrbid1.co.kr/resources/admin/images/appImg/${rowList.idx}.jpg" width="50" height="50"/></c:if>
                   </c:forEach>
               </c:if>
			</td>
			<td align="center" style="border: 1px solid #444444;"><!-- 하드코딩이유: 워드 문서 계속 오류 표시. -->
			    <c:if test="${!empty result.confirm3Date}">
			    <img src="http://www.mrbid1.co.kr/resources/admin/images/appImg/4.jpg" width="50" height="50"/>
			    </c:if>
			</td>
			<td align="center" style="border: 1px solid #444444;">
			</td>
		</tr>
		<tr>
			<td colspan="6" style="border: 1px solid #ffffff;">
				<table style="border: 1px solid #444444;width:100%">
					<tbody>
						<tr>
							<td  width="20%" style="border: 1px solid #444444;">부서</td>
							<td  width="30%" style="border: 1px solid #444444;">${result.partName}</td>
							<td  width="20%" style="border: 1px solid #444444;">직급</td>
							<td  width="30%" style="border: 1px solid #444444;">${result.position}</td>
						</tr>
						<tr>
							<td style="border: 1px solid #444444;">성명</td>
							<td style="border: 1px solid #444444;">${result.adminName}</td>
							<td style="border: 1px solid #444444;"></td>
							<td style="border: 1px solid #444444;"></td>
						</tr>
						<tr>
							<td style="border: 1px solid #444444;">사전보고</td>
							<td>
								${result.appCodeSub eq 'Y' ? '■':'□'}&nbsp;보고&nbsp;
								${result.appCodeSub eq 'N' ? '■':'□'}&nbsp;미보고&nbsp;
							</td>
							<td style="border: 1px solid #444444;">사전보고<br/>확인자</td>
							<td style="border: 1px solid #444444;">${result.preName}</td>
						</tr>
						<tr>
							<td style="border: 1px solid #444444;">지각일자</td>
							<td>
								${result.appDate}
							</td>
							<td style="border: 1px solid #444444;">출근일자</td>
							<td style="border: 1px solid #444444;">${result.lateDate0}</td>
						</tr>
						<tr>
							<td style="border: 1px solid #444444;">지각사유</td>
							<td colspan="3" style="height:200px; border: 1px solid #444444; vertical-align: top;">
								${result.content}
							</td>
						</tr>
						<tr>
							<td colspan="6" style="border: none;">
							<p>상기 내용과 같이 사유를 보고 드립니다.</p>
							</td>
						</tr>
						<tr>
							<td colspan="6" align="center" style="border: none;">
							<p><fmt:formatDate value="${result.regdate}" pattern="yyyy년 MM월 dd일"/></p>
							</td>
						</tr>
						<tr>
							<td colspan="6" align="center" style="border: none;"><h1 class="font-size: larger;">주식회사 미래입찰연구소</h1></td>
						</tr>
					</tbody>
				</table>
			</td>
		</tr>
	</tbody>
</table>
<p style="page-break-before: always;"></p>
</c:if>
<c:if test="${result.appCode eq '3'}">
<table style="width:95%;">
	<tbody>
		<tr>
			<td style="border: 0px" colspan="6" align="right"><img src="http://www.mrbid1.co.kr/resources/admin/images/common/an_ad_logo.gif" width="300"/></td>
		</tr>
		<tr>
			<td width="40%" rowspan="2" align="center" style="border: 0px"><h1 class="font-size: larger;">출,퇴근 미체크 사유서</h1></td>
			<td width="12%" align="center" style="border: 1px solid #444444;">담당</td>
			<td width="12%" align="center" style="border: 1px solid #444444;">
				                <c:if test="${!empty result.confirm1Date}">
                   <c:forEach var="rowList" items="${staffList}" varStatus="status">
					<c:if test="${result.confirm1 eq rowList.name}">${rowList.position}</c:if>
                   </c:forEach>
               </c:if>
			</td>
			<td width="12%" align="center" style="border: 1px solid #444444;">부장</td>
			<td width="12%" align="center" style="border: 1px solid #444444;">이사</td>
			<td width="12%" align="center" style="border: 1px solid #444444;">대표이사</td>
		</tr>
		<tr>
			<td align="center" style="border: 1px solid #444444;">
				<c:if test="${!empty result.confirm0Date}">
                   <c:forEach var="rowList" items="${staffList}" varStatus="status">
					<c:if test="${result.confirm0 eq rowList.name}"><img src="http://www.mrbid1.co.kr/resources/admin/images/appImg/${rowList.idx}.jpg" width="50" height="50"/></c:if>
                   </c:forEach>
               </c:if>
			</td>
			<td align="center" style="border: 1px solid #444444;">
				<c:if test="${!empty result.confirm1Date}">
                   <c:forEach var="rowList" items="${staffList}" varStatus="status">
					<c:if test="${result.confirm1 eq rowList.name}"><img src="http://www.mrbid1.co.kr/resources/admin/images/appImg/${rowList.idx}.jpg" width="50" height="50"/></c:if>
                   </c:forEach>
               </c:if>
    		</td>
			<td align="center" style="border: 1px solid #444444;">
				<c:if test="${!empty result.confirm2Date}">
                   <c:forEach var="rowList" items="${staffList}" varStatus="status">
					<c:if test="${result.confirm2 eq rowList.name}"><img src="http://www.mrbid1.co.kr/resources/admin/images/appImg/${rowList.idx}.jpg" width="50" height="50"/></c:if>
                   </c:forEach>
               </c:if>
			</td>
			<td align="center" style="border: 1px solid #444444;"><!-- 하드코딩이유: 워드 문서 계속 오류 표시. -->
			    <c:if test="${!empty result.confirm3Date}">
			    <img src="http://www.mrbid1.co.kr/resources/admin/images/appImg/4.jpg" width="50" height="50"/>
			    </c:if>
			</td>
			<td align="center" style="border: 1px solid #444444;">
			</td>
		</tr>
		<tr>
			<td colspan="6" style="border: 1px solid #ffffff;">
				<table style="border: 1px solid #444444;width:100%">
					<tbody>
						<tr>
							<td  width="20%" style="border: 1px solid #444444;">부서</td>
							<td  width="30%">${result.partName}</td>
							<td  width="20%"style="border: 1px solid #444444;">직급</td>
							<td  width="30%">${result.position}</td>
						</tr>
						<tr>
							<td style="border: 1px solid #444444;">성명</td>
							<td>${result.adminName}</td>
							<td style="border: 1px solid #444444;"></td>
							<td></td>
						</tr>
						<tr>
							<td style="border: 1px solid #444444;">출근시간</td>
							<td colspan="3">${result.appDate}&nbsp;${fn:split(result.lateDate0, ":")[0]}시 ${fn:split(result.lateDate0, ":")[1]}분
							</td>
						</tr>
						<tr>
							<td style="border: 1px solid #444444;">퇴근시간</td>
							<td colspan="3">
								${result.appDate2}&nbsp;${fn:split(result.lateDate1, ":")[0]}시 ${fn:split(result.lateDate1, ":")[1]}분
							</td>
						</tr>
						<tr>
							<td style="border: 1px solid #444444;">미체크사유</td>
							<td colspan="4" style="height:200px; vertical-align: top;">
								${result.content}
							</td>
						</tr>
						<tr>
							<td style="border: 1px solid #444444;">비고</td>
							<td colspan="4" style="height:150px; vertical-align: top;">
								<p>-해당사유는 구체적으로 기입합니다.</p>
								<p>-출근 , 퇴근 , 조퇴시 꼭 체크바랍니다.</p>
								<p>-사유서 작성은 근태누락일로부터 2일이내 제출하지않는 경우  지각, 또는 조퇴로 처리합니다.</p>
							</td>
						</tr>
					</tbody>
				</table>
			</td>
		</tr>
		<tr>
			<td colspan="6" align="center" style="border: none;">
			<p><fmt:formatDate value="${result.regdate}" pattern="yyyy년 MM월 dd일"/></p>
			</td>
		</tr>
		<tr><br/><br/>
			<td colspan="6" align="center" style="border: none;"><h1 class="font-size: larger;">주식회사 미래입찰연구소</h1></td>
		</tr>
	</tbody>
</table>
<p style="page-break-before: always;"></p>
</c:if>
</c:forEach>
</div>
</body>
</html>
