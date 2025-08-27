<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/WEB-INF/jsp/common/layout/includeCommon.jsp" %>
<div id="localSigunguComponent_${paramMap.sidoCode }" class="search_div_box localSigunguComponent" style="border:none;">
	<!-- <div class="search_div_box2"> -->
	<div>

		<!-- <table width="100%" style="border:#d7d7d7 solid 1px;"> -->
		<table width="100%" class="table09 tb_09 tb_in">
			<colgroup>
				<col width="10%" />
				<col width="18%" />
				<col width="18%" />
				<col width="18%" />
				<col width="18%" />
				<col width="18%" />
			</colgroup>
			<tbody>
				<tr>
					<c:choose>
						<c:when test="${!empty localSigunguList && fn:length(localSigunguList) > 4 }">
							<c:set var="titleRowSpan" value="${((fn:length(localSigunguList) - 4) / 5) + 1 }" />
							<c:if test="${(fn:length(localSigunguList) - 4) % 5 != 0 }">
								<c:set var="titleRowSpan" value="${titleRowSpan + 1 }" />
							</c:if>
						</c:when>
						<c:otherwise>
							<c:set var="titleRowSpan" value="1" />
						</c:otherwise>
					</c:choose>
					<%-- <td class="txt_c fb" style="padding:5px; border-right:#d7d7d7 solid 1px;" rowspan="${titleRowSpan }" bgcolor="#f6f6f6">
						<c:out value="${paramMap.sidoName }" default="관내" />
						<br/><br/>
						<c:set var="checked" value="N" />
						<c:forEach var="sidoAddList" items="${myInfo.sidoAddList}" varStatus="sidoAddStatus">
							<c:if test="${checked ne 'Y' && paramMap.sidoCode eq sidoAddList }">
								<c:set var="checked" value="Y" />
							</c:if>
						</c:forEach>
						<input name="sidoAdd" type="checkbox" value="${paramMap.sidoCode}" <c:if test="${checked eq 'Y' }">checked</c:if>>도내포함
					</td> --%>
					<th class="txt_c fb" rowspan="${titleRowSpan }">
						<c:out value="${paramMap.sidoName }" default="관내" />
						<br/><br/>
						<c:set var="checked" value="N" />
						<c:forEach var="sidoAddList" items="${myInfo.sidoAddList}" varStatus="sidoAddStatus">
							<c:if test="${checked ne 'Y' && paramMap.sidoCode eq sidoAddList }">
								<c:set var="checked" value="Y" />
							</c:if>
						</c:forEach>
						<input name="sidoAdd" type="checkbox" value="${paramMap.sidoCode}" <c:if test="${checked eq 'Y' }">checked</c:if>>도내포함
					</th>
					<td style="padding:5px;">
						<input id="sugungu_all_check_${paramMap.sidoCode }" class="sugungu_all_check" type="checkbox" value="">
						<label for="sugungu_all_check_${paramMap.sidoCode }">관내전체선택</label>
					</td>
					<c:set var="checked" value="N" />
					<c:forEach begin="1" end="4" var="count">
						<c:choose>
							<c:when test="${!empty localSigunguList && fn:length(localSigunguList) >= count }">
								<c:set var="localSigungu" value="${localSigunguList[count - 1] }" />
								<c:forEach var="local" items="${myInfo.localList }" varStatus="localStatus">
									<c:if test="${checked ne 'Y' && localSigungu.code eq local }">
										<c:set var="checked" value="Y" />
									</c:if>
								</c:forEach>
								
								<td style="padding:5px;">
									<input name="localCode" type="checkbox" value="${localSigungu.code }" id="sigunguCode_${localSigungu.code }" <c:if test="${checked eq 'Y' }">checked</c:if>>
									<label for="sigunguCode_${localSigungu.code }">${localSigungu.name }</label>
								</td>
								
								<c:set var="checked" value="N" />
							
							</c:when>
							<c:otherwise>
								<td style="padding:5px;">&nbsp;</td>
							</c:otherwise>
						</c:choose>
					</c:forEach>
				</tr>
				<c:choose>
					<c:when test="${!empty localSigunguList && fn:length(localSigunguList) > 4 }">
							
						<c:set var="checked" value="N" />
						<c:forEach begin="5" end="${fn:length(localSigunguList) }" var="count">
							<c:set var="index" value="${count - 1 }" />
							<c:set var="checkIndex" value="${count - 5 }" />
							<c:set var="localSigungu" value="${localSigunguList[index] }" />
					
							<c:forEach var="local" items="${myInfo.localList }" varStatus="localStatus">
								<c:if test="${checked ne 'Y' && localSigungu.code eq local }">
									<c:set var="checked" value="Y" />
								</c:if>
							</c:forEach>
						
							<%--TR 생성 --%>
							<c:if test="${checkIndex == 0 || checkIndex % 5 == 0 }">
								<c:if test="${checkIndex != 0 }">
									</tr>
								</c:if>
								<tr>
								
								<%-- td 개수 초기화 --%>
								<c:set var="tdCount" value="0" />
							</c:if>
							
							<td style="padding:5px;">
								<input name="localCode" type="checkbox" value="${localSigungu.code }" id="sigunguCode_${localSigungu.code }" <c:if test="${checked eq 'Y' }">checked</c:if>>
								<label for="sigunguCode_${localSigungu.code }">${localSigungu.name }</label>
							</td>
							
							<c:set var="checked" value="N" />
							
							<%-- td 개수 증가 --%>
							<c:set var="tdCount" value="${tdCount + 1 }" />
							
							<%-- TR 닫기 --%>
							<c:if test="${fn:length(localSigunguList) eq count }">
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
</div>
<!--[설정변경: 지역 end]-->

<script type="text/javascript">
$(document).ready(function() {
	
	// 시군구 전체 선택 바인딩
	$('.sugungu_all_check').bind('click', function() {
		
		var $container = $(this).parents('.localSigunguComponent');
		console.log( $container );
		if ($(this).is(':checked')) {
			$container.find('input[name=localCode]').prop('checked', true);
		} else {
			$container.find('input[name=localCode]').prop('checked', false);
		}
		
	});
})
</script>