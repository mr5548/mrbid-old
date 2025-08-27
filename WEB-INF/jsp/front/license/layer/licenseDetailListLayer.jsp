<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/WEB-INF/jsp/common/layout/includeCommon.jsp" %>

<!--[설정변경: 지역]-->
<div class="search_div_box" style="background-color:#eee;">
	<div class="search_div_box2">
		<table width="100%">
			<thead>
				<tr>
					<td><input name="licenseDetailCode" type="radio" id="reset_Code" class="licenseDetailCode" value="" />
						<label for="reset_Code">선택</label> 해제
					</td>
				</tr>
			</thead>
			<tbody>
				<%
					String[] tempCode = {"6","12","15","18","20","25","51"};
					request.setAttribute("tempCode", tempCode);
				%>
				<c:choose>
					<c:when test="${!empty licenseDetailList }">
							
						<c:set var="checked" value="N" />
						<c:forEach var="licenseDetail" items="${licenseDetailList }" varStatus="licenseDetailStatus">
							<c:forEach var="code" items="${codeList }" varStatus="localStatus">
								<c:if test="${checked ne 'Y' && licenseDetail.code eq code }">
									<c:set var="checked" value="Y" />
								</c:if>
							</c:forEach>
							
							<c:set var="disable" value="${licenseDetail.webView}"/>
							
							<c:forEach var="codeList" items="${tempCode}">
								<c:if test="${codeList eq licenseDetail.code}">
								<c:set var="disable" value="Y" />
								</c:if>
							</c:forEach>
						
							<%--TR 생성 --%>
							<c:if test="${licenseDetailStatus.index == 0 || licenseDetailStatus.index % 5 == 0 }">
								<c:if test="${licenseDetailStatus.index != 0 }">
									</tr>
								</c:if>
								<tr>
								
								<%-- td 개수 초기화 --%>
								<c:set var="tdCount" value="0" />
							</c:if>
							
							<td style="padding:5px;">
								<input name="licenseDetailCode" type="radio" id="licenseDetailCode_${licenseDetail.number }" class="licenseDetailCode" value="${licenseDetail.code }" <c:if test="${checked eq 'Y' }">checked</c:if> 
								<c:if test="${disable eq 'Y'}">disabled</c:if>>
								<label for="licenseDetailCode_${licenseDetail.number }" <c:if test="${licenseDetail.number >= 20627  and licenseDetail.number <= 20641}">style="color:red"</c:if>>${licenseDetail.licenseName }(${licenseDetail.code })</label>
							</td>
							<c:set var="checked" value="N" />
							
							<%-- td 개수 증가 --%>
							<c:set var="tdCount" value="${tdCount + 1 }" />
							
							<%-- TR 닫기 --%>
							<c:if test="${fn:length(licenseDetailList) eq licenseDetailStatus.count }">
								<%--TD 개수 부족한 만큼 생성 --%>
								<c:forEach begin="1" end="${5 - tdCount }">
									<td></td>
								</c:forEach>
								</tr>
							</c:if>
							
						</c:forEach>
					</c:when>
				</c:choose>
			</tbody>

		</table>

	</div>
	<a href="#" class="b-close" ></a>
</div>

<script type="text/javascript">
$(document).ready(function() {
	// 선택 바인딩
	$('.licenseDetailCode').bind('click', function() {
		
		var code = $(this).val();
		var name = $(this).next().text();
		
		setLicenseDetailCode(code, name);
		
		$('.b-close:eq(0)').click();
	});
});
</script>