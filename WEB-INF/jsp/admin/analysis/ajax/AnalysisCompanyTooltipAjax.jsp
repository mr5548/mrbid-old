<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/WEB-INF/jsp/common/layout/includeCommon.jsp" %>

<div id="layer_company_info_toolip_${member.mpNum}" class="layer_open" style="width:850px; padding:2px; border:#0f79aa 3px solid;">
	
	<div class="txt_l">[${member.mpCName}] / 투찰율 : <b>${t_rate} %</b></div>
	<table width="100%" class="table06">
		<caption>목록</caption>

		<colgroup>
			<col width="10%" />
			<col width="*" />

		</colgroup>

		<tbody>
			<tr>
				<td class="tbg">지역</td>
				<td class="thb txt_l" <c:if test="${localLimitYn eq 'Y' }">style="background-color:#fff4cb"</c:if>>
					${member.mpBusAddr1}
				</td>
			</tr>
			<%--
			<tr>
				<td class="tbg">시도</td>
				<td class="thb" colspan="3">${analysisService.sido}</td>
				<td class="tbg">관내</td>
				<td class="thb" colspan="3">${analysisService.gugun}</td>
			</tr>
			 --%>
			<tr>
				<td class="tbg">특이사항</td>
				<td class="thb txt_l">${member.mpAdminMemo}</td>
			</tr>
		</tbody>

	</table>
	
	<table width="100%" class="table01" style="margin-top:2px;">
		<caption>
			목록
		</caption>

		<tbody>
			<tr>
				<th class="tbg"  width="25px;">종목</th>
				<th class="tbg">면허</th>
				<th class="tbg">3년실적</th>
				<th class="tbg">5년실적</th>
				<th class="tbg">조달<br/>(신용평가)</th>
				<th class="tbg">지방<br/>(신인도)</th>
				<th class="tbg">시공능력<br/>(기타)</th>
				<th class="tbg"  style="width: 70px;">면허<br/>취득일</th>
				<th class="tbg"  style="width: 50px;">기준연도</th>
				<th class="tbg"  style="width: 70px;">마지막<br/>로그인</th>
			</tr>
			<c:choose>
				<c:when test="${!empty licenseInfoList }">
					<c:forEach var="licenseInfo" items="${licenseInfoList}" varStatus="status">
						<tr class="${member.mpNum}_bgc_${licenseInfo.standardYear }" <c:if test="${(4999>=licenseInfo.code and licenseInfo.code >= 4989) or (6203>=licenseInfo.code and licenseInfo.code >=6201)}">style="background-color:#FFEBFF;color:red" </c:if>
						<c:if test="${licenseInfo.webView eq 'Y'}">style="color:#0030DB" </c:if>>
							<td class="txt_pad txt_r">
							<c:choose>
							<c:when test="${(4999>=licenseInfo.code and licenseInfo.code >= 4989) or (6203>=licenseInfo.code and licenseInfo.code >=6201)}">대</c:when>
							<c:when test="${licenseInfo.webView eq 'Y'}">주력</c:when>
							<c:otherwise>시설</c:otherwise>
							</c:choose>
							</td>
							<td class="txt_pad"><%-- ${licenseInfo.licenseName } --%>${licenseInfo.shortName }</td>
							<td class="txt_pad txt_r"><fmt:formatNumber value="${licenseInfo.siljuk}" pattern="#,###" /></td>
							<td class="txt_pad txt_r"><fmt:formatNumber value="${licenseInfo.siljuk5}" pattern="#,###" /></td>
							<td class="txt_pad txt_r"><fmt:formatNumber value="${licenseInfo.jodal}" pattern="#,###" /></td>
							<td class="txt_pad txt_r"><fmt:formatNumber value="${licenseInfo.jibang}" pattern="#,###" /></td>
							<td class="txt_pad txt_r"><fmt:formatNumber value="${licenseInfo.sigongNungRuk}" pattern="#,###" /></td>
							<td class="txt_pad">${licenseInfo.licenseDate}</td>
							<td class="txt_pad">${licenseInfo.standardYear }</td>
							<td class="txt_pad"><mr:formatDate type="integer" value="${licenseInfo.mpLLogin }" view="simple" default="-"/></td>
						</tr>
					</c:forEach>
				</c:when>
				<c:otherwise>
					<tr>
						<td colspan="10">검색 결과가 없습니다.</td>
					</tr>
				</c:otherwise>
			</c:choose>
		</tbody>
	</table>
	
	<div class="clear"></div>

</div>
 

<script type="text/javascript">
$(document).ready(function() {
	$('#layer_company_info_toolip_${member.mpNum}').css({
		'z-index' : 99999
	});
	
	//2024.11.05 업체상세보기 기준연도별 시인성 향상 작업
	var mpNumber = "${member.mpNum}";
	var nowYear = (new Date()).getFullYear();
	
	var latestYear = 2015;
	
	for(var yearIdx = 2015 ; yearIdx <= nowYear ; yearIdx++){
		if($("tr").hasClass(mpNumber+"_bgc_"+yearIdx)){
			latestYear = yearIdx;							
		}//hasClass
		
	}//for
	
	for(var yearIdx = 2015 ; yearIdx < latestYear ; yearIdx++){
		
		if($("tr").hasClass(mpNumber+"_bgc_"+yearIdx)){
			$("."+mpNumber+"_bgc_"+yearIdx).css("background-color","#d7d8db ");							
		}//hasClass
	}//for
	
	
	

});
</script>