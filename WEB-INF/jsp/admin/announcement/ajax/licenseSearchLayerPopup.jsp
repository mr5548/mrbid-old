<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/WEB-INF/jsp/common/layout/includeCommon.jsp" %>

<div id="layer_facilities_license" class="layer_open" style="width:648px;">

	<div class="open_div">
		<div class="fl open_title">
			면허선택
		</div>

		<div class="fr open_btn">
			<a href="#" class="bClose"><img src="${resourcePrefix}/images/common/btn_close_s2.gif" alt="닫기" /></a>
		</div>
		<div class="clear"></div>
	</div>

	<div class="open_div">
		검색
		<input name="searchLicense" id="searchLicense" type="text">
	</div>

	<div class="fl open_box1" style="width:360px;">
		<ul id="limit_license_category_list">
		</ul>
	</div>

	<div class="fr open_box2" style="width:214px;">
		<div class="open_title">
			선택하세요
			<a href="#" class="btn_all_limit_license"><img src="${resourcePrefix}/images/common/an_btn_all.gif" alt="모두선택" align="absmiddle" /></a>
		</div>

		<div class="open_cha">
			<input name="" type="radio" value="" checked> 시설
<!-- 			<input name="" type="radio" value=""> 용역 -->
<!-- 			<input name="" type="radio" value=""> 구매 -->
		</div>

		<div class="open_box3">
			<ul id="limit_license_detail_list">
			</ul>
		</div>

		<div class="open_cha2">
			<a href="#" class="btn_remove_limit_license"><img src="${resourcePrefix}/images/common/an_btn_delete.gif" alt="지우기" align="absmiddle" /></a>
			<a href="#" class="btn_input_limit_license"><img src="${resourcePrefix}/images/common/an_btn_input.gif" alt="입력" align="absmiddle" /></a>
<%-- 			<a href="#" class="btn_complete_limit_license"><img src="${resourcePrefix}/images/common/an_btn_inputok.gif" alt="입력완료" align="absmiddle" /></a> --%>
		</div>
	</div>
	<div class="clear"></div>

</div>

<script type="text/javascript">
$(document).ready(function() {
	
	// 지우기 버튼 바인딩
	$('.btn_remove_limit_license').bind('click', function(e) {
		e.preventDefault();
		
		$('#limit_license_detail_list').empty();
	});
	
	// 모두 선택 버튼 바인딩
	$('.btn_all_limit_license').bind('click', function(e) {
		e.preventDefault();
		
		$('#limit_license_detail_list .licenseCode').prop('checked', true);
		
		$('#limit_license_detail_list .searchLicenseCode').prop('checked', true);
		
	});
	
	// 검색 키워드 바인딩
	$('input[name=searchLicense]').bind('keydown', function(e) {
		if (e.keyCode == 13) {
			$('#limit_license_detail_list').find('.searchLicenseCode').remove();
			var lname = $('#searchLicense').val()
			ASM.ajax.get('/common/code/license/search.json', {
				enableMessage : false,
				data : {
					part : '0',
					lname : lname
				},
				success : function(data) {

					var sList = data.searchLicenseList;

					// 하위 면허 목록 설정
					$.each(sList, function(idx, license) {
						
						var licenseId = 'limit_license_detail_list_' + license.code;
						
						var $li = $('<li />');
						var $checkbox = $('<input />');
						
						$checkbox.attr({
							type : 'checkbox',
							id : licenseId
						});
						
						$checkbox.addClass('searchLicenseCode');
						$checkbox.val(license.code);
						
						var $label = $('<label />');
						
						$label.attr({
							'for' : licenseId
						});
						$label.text(license.licenseName);

						$li.append($checkbox);
						$li.append($label);

						$('#limit_license_detail_list').append($li);
					})
				}
			});
			
		}
	});
	
	// 입력버튼 바인딩
	$('.btn_input_limit_license').bind('click', function(e) {
		e.preventDefault();
		
		if(!$('#searchLicense').val()==""){
			var licenseArr2 = new Array();
			
			$('#limit_license_detail_list .searchLicenseCode:checked').each(function() {
				licenseArr2.push({
					code : $(this).val(),
					name : $(this).next().text()
				});
			});
			
			if (licenseArr2.length > 0) {
				setLimitFacilitiesLicense(licenseArr2);
				
				$('#layer_facilities_license .bClose:eq(0)').click();
				return true;
			} else {
				alert('면허를 선택해주세요.');
				return false;
			}
		}
		
		var licenseArr = new Array();
		
		$('#limit_license_detail_list .licenseCode:checked').each(function() {
			licenseArr.push({
				code : $(this).val(),
				name : $(this).next().text()
			});
		});
		
		if (licenseArr.length > 0) {
			setLimitFacilitiesLicense(licenseArr);
			
			$('#layer_facilities_license .bClose:eq(0)').click();
			return true;
		} else {
			alert('면허를 선택해주세요.');
			return false;
		}
		
	});
	
	// 초기 면허 코드 조회
	ASM.ajax.get('/common/code/license/category.json', {
		enableMessage : false,
		data : {
			part : '0'
		},
		success : function(data) {
			
			var licenseCategoryList = data.licenseCategoryList;
			
			$.each(licenseCategoryList, function(idx, category) {
				
				var categoryId = 'limit_license_category_list_' + category.grpno;
				
				var $li = $('<li />');
				var $checkbox = $('<input />');
				
				$checkbox.attr({
					type : 'checkbox',
					id : categoryId
				});
				
				$checkbox.val(category.grpno);
				
				// 면허 코드 체크 박스 클릭 이벤트 바인딩
				$checkbox.bind('click', function() {
					
					var grpno = $(this).val();
					var grpName = $(this).next().text();
					
					// 기존 하위 라이센스 코드 삭제
					$('#limit_license_detail_list').find('.licenseCode_grpno_' + grpno).remove();
					
					if ($(this).is(':checked')) {
						
						ASM.ajax.get('/common/code/license/detail.json', {
							enableMessage : false,
							data : {
								part : '0',
								grpno : grpno
							},
							success : function(data) {

								var licenseList = data.licenseList;

								// 그룹 타이틀 설정
								var $grpli = $('<li />');
								$grpli.css({
									'font-weight' : 'bold'
								});
								$grpli.text(grpName)
								$grpli.addClass('licenseCode_grpno_' + grpno);
								$('#limit_license_detail_list').append($grpli);
								
								// 하위 면허 목록 설정
								$.each(licenseList, function(idx, license) {
									
									var licenseId = 'limit_license_detail_list_' + license.code;
									
									var $li = $('<li />');
									var $checkbox = $('<input />');
									
									$checkbox.attr({
										type : 'checkbox',
										id : licenseId
									});
									
									$checkbox.addClass('licenseCode');
									$checkbox.val(license.code); 
									
									var $label = $('<label />');
									
									$label.attr({
										'for' : licenseId
									});
									$label.text(license.licenseName);

									$li.append($checkbox);
									$li.append($label);
									$li.addClass('licenseCode_grpno_' + grpno);

									$('#limit_license_detail_list').append($li);
								})
							}
						});
						
					}
					
				});
				
				var $label = $('<label />');
				
				if((4999>=category.grpno && category.grpno>=4989) || (6203>=category.grpno && category.grpno>=6201)){
					$label.attr({
						'for' : categoryId,
						'style' : 'color:red'
						
					});
				}else{
					$label.attr({
						'for' : categoryId
					});
				}
					
				$label.text(category.category+'('+category.grpno+')');

				$li.append($checkbox);
				$li.append($label);
				
				$('#limit_license_category_list').append($li);
				
			});
		}
	});
	
});
</script>