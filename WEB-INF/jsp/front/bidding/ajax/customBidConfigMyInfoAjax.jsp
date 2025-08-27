<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/WEB-INF/jsp/common/layout/includeCommon.jsp" %>

<!--[설정변경: 공사]-->
<div class="search_div_box">
	<div class="search_div_box2">
		<div>

			<div class="fl" style="width:48%; padding-right:10px; border-right:#eeeeee solid 1px;">

				<c:set var="licenseList" value="${myInfo.licenseList }" />
				<c:set var="licenseMinPriceList" value="${myInfo.licenseMinPriceList }" />
				<c:set var="licenseMaxPriceList" value="${myInfo.licenseMaxPriceList }" />
				<table width="100%">
					<colgroup>
						<col width="40%" />
						<col width="60%" />
					</colgroup>

					<tbody>
						<c:forEach begin="1" end="4" var="count" >
							<c:set var="index" value="${count - 1 }" />
							<tr>
								<td style="padding:5px 5px 5px 0;">
									<div class="fl fb div_margin">
										<span>⊙ 업종선택</span>
									</div>
	
									<div class="fl txt_hit">
										<input type="hidden" name="licenseCode" value="${licenseList[index] }" />
										<a href="#" class="btn_open_license_popup" asm-data="code=${licenseList[index] }">
											<c:choose>
												<c:when test="${!empty licenseList[index] }">
													<asm.core:combo items="${licenseDetailList }" nameKey="licenseName" valueKey="code" type="print" name="licenseCode" selected="${licenseList[index] }" />
													
												</c:when>
												<c:otherwise>선택</c:otherwise>
											</c:choose>
											(${licenseList[index] })
										</a>
									</div>
									<div class="clear"></div>
								</td>
								<td>
									최저금액: <input name="licenseMinPrice" type="text" size="9" value="${licenseMinPriceList[index] }" class="input_price"/> 
									~최고금액: <input name="licenseMaxPrice" type="text" size="9" value="${licenseMaxPriceList[index] }" class="input_price"/>
								</td>
							</tr>
						</c:forEach>
					</tbody>

				</table>

			</div>

			<div class="fl" style="width:49%; padding:0 10px;">

				<table width="100%">
					<colgroup>
						<col width="40%" />
						<col width="60%" />
					</colgroup>

					<tbody>
						<c:forEach begin="1" end="3" var="count">
							<c:set var="index" value="${count + 3 }" />
							<tr>
								<td style="padding:5px 5px 5px 0;">
									<div class="fl fb div_margin">
										<span>⊙ 업종선택</span>
									</div>
	
									<div class="fl txt_hit">
										<input type="hidden" name="licenseCode" value="${licenseList[index] }" />
										<a href="#" class="btn_open_license_popup" asm-data="code=${licenseList[index] }">
											<c:choose>
												<c:when test="${!empty licenseList[index] }">
													<asm.core:combo items="${licenseDetailList }" nameKey="licenseName" valueKey="code" type="print" name="licenseCode" selected="${licenseList[index] }" />
												</c:when>
												<c:otherwise>선택</c:otherwise>
											</c:choose>
											(${licenseList[index] })
										</a>
									</div>
									<div class="clear"></div>
								</td>
								<td>
									최저금액: <input name="licenseMinPrice" type="text" size="9" value="${licenseMinPriceList[index] }" class="input_price"/>
									~최고금액: <input name="licenseMaxPrice" type="text" size="9" value="${licenseMaxPriceList[index] }" class="input_price"/>
								</td>
							</tr>
						</c:forEach>
						<tr>
							<td style="padding:5px 5px 5px 0;">
								<strong>⊙ 자동공고이관 :</strong> <input name="autoMove" type="checkbox" <c:if test="${myInfo.autoMove eq 'Y'}">checked="checked"</c:if> value="Y">
							</td>
							<td>
								<c:set var="favoriteWordStr" value="" />
								<c:forEach var="favoriteWord" items="${myInfo.favoriteWordList }" varStatus="favoriteWordStatus">
									<c:if test="${favoriteWordStatus.index > 0 }">
										<c:set var="favoriteWordStr" value="${favoriteWordStr }/" />
									</c:if>
									<c:set var="favoriteWordStr" value="${favoriteWordStr }${favoriteWord }" />
								</c:forEach>
								<strong>⊙ 검색어 :</strong> <input name="favoriteWord" type="text" value="${favoriteWordStr }" style="width:230px;">
							</td>
						</tr>
					</tbody>

				</table>

			</div>
			<div class="clear"></div>

		</div>

	</div>
</div>
<!--[설정변경: 공사 end]-->

<br /><br />


<div class="content_ico_div5">
	지역
</div>

<!--[설정변경: 지역]-->
<div class="search_div_box">
	<div class="search_div_box2">
		<table width="100%">
			<tbody>
				<c:choose>
					<c:when test="${!empty localSidoList }">
							
						<c:set var="checked" value="N" />
						<c:forEach var="localSido" items="${localSidoList }" varStatus="localSidoStatus">
							<c:forEach var="local" items="${myInfo.localList }" varStatus="localStatus">
								<c:if test="${checked ne 'Y' && fn:substring(localSido.code,0,2) eq fn:substring(local,0,2) }">
									<c:set var="checked" value="Y" />
								</c:if>
							</c:forEach>
						
							<%--TR 생성 --%>
							<c:if test="${localSidoStatus.index == 0 || localSidoStatus.index % 5 == 0 }">
								<c:if test="${localSidoStatus.index != 0 }">
									</tr>
								</c:if>
								<tr>
								
								<%-- td 개수 초기화 --%>
								<c:set var="tdCount" value="0" />
							</c:if>
							
							<td style="padding:5px;">
								<input name="localCode" type="checkbox" id="sidoCode_${localSido.code }" class="sidoCode" value="${localSido.code }" <c:if test="${checked eq 'Y' }">checked</c:if>>
								<label for="sidoCode_${localSido.code }">${localSido.name }</label>
							</td>
							
							<c:set var="checked" value="N" />
							
							<%-- td 개수 증가 --%>
							<c:set var="tdCount" value="${tdCount + 1 }" />
							
							<%-- TR 닫기 --%>
							<c:if test="${fn:length(localSidoList) eq localSidoStatus.count }">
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

<div id="localSigunguContainer">

</div>

<br /><br />


<div class="content_ico_div5">
	발주처
</div>

<!--[설정변경: 발주처]-->
<div class="search_div_box">
	<div class="search_div_box2" style="height: 100%;">
		<div class="mar_b10">
			<input type="radio" name="organ_all" id="rdo_all" value="Y" /><label for="rdo_all">전체선택</label>
			<input type="radio" name="organ_all" id="rdo_all_c" value="N" checked="checked"/><label for="rdo_all_c">전체선택 해제</label>
		</div>
		<c:forEach items="${organList }" var="row">
			<c:forEach var="organ" items="${myInfo.organList }">
				<c:if test="${checked ne 'Y' && organ eq  row.organKey }">
					<c:set var="checked" value="Y" />
				</c:if>
			</c:forEach>
		<div class="fl wid18 mar_b10">
			<input type="checkbox" name="organCode" id="organCode_${row.organKey }" value="${row.organKey }" <c:if test="${checked eq 'Y' }">checked</c:if>/>
			<label for="organCode_${row.organKey }">${row.organName }</label>
		</div>
		<c:set var="checked" value="N" />
		</c:forEach>
	 <div class="clear"></div>
	</div>
</div>
<!--[설정변경: 발주처 end]-->

<script type="text/javascript">
$(document).ready(function() {
	
	// 업종 선택 이벤트 바인딩
	$('.btn_open_license_popup').bind('click', function(e) {
		e.preventDefault();

		$tempLicenseDetail = $(this);
		
		var data = $(this).attr('asm-data');
		var code = ASM.getParameter('code', data);
		
		ASM.ajax.layer({
			url : '/license/detail/layer.do',
			data : {
				code : code
			}
		});
	});
	
	// 지역 선택 이벤트 바인딩
	$('.sidoCode').bind('click', function() {
		
		var sidoCode = $(this).val().substring(0, 2);
		var sidoName = $(this).next().text();
		var configType = "<c:out value='${paramMap.configType}'/>";
		
		if ($(this).is(':checked')) {
			// 체크가 되면 시군구 정보 조회
			ASM.ajax.post('/custom/config/myinfo/sigungu.do', {
				data : {
					sidoCode : sidoCode,
					sidoName : sidoName,
					configType : configType
				},
				success : function(html) {
					if(sidoCode != '00'){
						$('#localSigunguContainer').append(html);
					}
				}
			});
		} else {
			// 체크를 해제하면 삭제
			$('#localSigunguContainer').find('#localSigunguComponent_' + sidoCode).remove();
		}
		
	});
	
	// 발주처 전체선택
	$('input[name="organ_all"]').bind('click', function() {
		if($('input[name="organ_all"]:checked').val() == 'Y'){
			$('input[name="organCode"]').prop("checked",true);
		}else{
			$('input[name="organCode"]').prop("checked",false);
		}
	});
	

	
	// 지역 선택 초기화
	$('.sidoCode:checked').each(function() {
		
		var sidoCode = $(this).val().substring(0, 2);
		var sidoName = $(this).next().text();
		var configType = "<c:out value='${paramMap.configType}'/>";
		// 체크가 되면 시군구 정보 조회
		ASM.ajax.post('/custom/config/myinfo/sigungu.do', {
			data : {
				sidoCode : sidoCode,
				sidoName : sidoName,
				configType : configType
			},
			success : function(html) {
				if(sidoCode != '00'){
					$('#localSigunguContainer').append(html);
				}
			}
		});
		
	});
	
	$('.input_price').formatter({
		type : 'number',
		after : function(e) {
			
		}
	});
	
	$('.input_price').each(function() {
		var value = ASM.util.replaceAll($(this).val(), ',', '');

		$(this).val(value.replace(/\B(?=(\d{3})+(?!\d))/g, ","));
	});
	
});

// 라이센스를 임시로 담고 있는 변수
// - 라이센스가 복수로 관리 되므로 레이어에서 식별이 불가함
var $tempLicenseDetail;

// 라이센스 상세 코드 설정 (레이어에서 호출)
function setLicenseDetailCode(code, name) {
	if ($tempLicenseDetail) {
		console.log('tempLicenseDetail='+$tempLicenseDetail);
		
		$tempLicenseDetail.parent().find('input[name=licenseCode]').val(code);
		$tempLicenseDetail.text(name);
	}
}
</script>