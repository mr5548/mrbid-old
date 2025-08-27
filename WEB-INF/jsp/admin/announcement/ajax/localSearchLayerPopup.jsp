<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/WEB-INF/jsp/common/layout/includeCommon.jsp" %>

<div id="limit_area" class="layer_open" style="width:648px;">

	<div class="open_div">
		<div class="fl open_title">
			지역선택
		</div>

		<div class="fr open_btn">
			<a href="#" class="bClose"><img src="${resourcePrefix}/images/common/btn_close_s2.gif" alt="닫기" /></a>
		</div>
		<div class="clear"></div>
	</div>

	<div class="open_div">
		검색
		<input name="searchKeyword" id="searchKeyword" type="text" value ="${paramMap.searchKeyword }">
	</div>

	<div class="fl open_box1" style="width:360px;">
		<ul id="limit_sido_list">
		</ul>
	</div>

	<div class="fr open_box2" style="width:214px;">
		<div class="open_title">
			<a href="#" class="btn_all_limit_local"><img src="${resourcePrefix}/images/common/an_btn_all.gif" alt="모두선택" align="absmiddle" /></a>
			<input type="radio" name="allCheckType" id="allCheckType_sido" value="sido" checked/>
			<label for="allCheckType_sido">시도</label>
			<input type="radio" name="allCheckType" id="allCheckType_sigungu" value="sigungu" />
			<label for="allCheckType_sigungu">시군구</label>
		</div>

<!-- 		<div class="open_cha"> -->
<!-- 			<input name="" type="radio" value=""> 시설 -->
<!-- 			<input name="" type="radio" value=""> 용역 -->
<!-- 			<input name="" type="radio" value=""> 구매 -->
<!-- 		</div> -->

		<div class="open_box3">
			<ul id="limit_sigungu_list">
			</ul>
		</div>

		<div class="open_cha2">
			<a href="#" class="btn_remove_limit_local"><img src="${resourcePrefix}/images/common/an_btn_delete.gif" alt="지우기" align="absmiddle" /></a>
			<a href="#" class="btn_input_limit_local"><img src="${resourcePrefix}/images/common/an_btn_input.gif" alt="입력" align="absmiddle" /></a>
		</div>
	</div>
	<div class="clear"></div>

</div>

<script type="text/javascript">
$(document).ready(function() {
	initSido();
	// 지우기 버튼 바인딩
	$('.btn_remove_limit_local').bind('click', function(e) {
		e.preventDefault();
		
		$('#limit_sigungu_list').empty();
	});
	
	// 모두 선택 버튼 바인딩
	$('.btn_all_limit_local').bind('click', function(e) {
		e.preventDefault();
		
		if ($('input[name=allCheckType]:checked').val() == 'sido') {
			$('#limit_sigungu_list .sidoDetailCode').prop('checked', true);
			$('#limit_sigungu_list .sigunguCode').prop('checked', false);
		} else {
			$('#limit_sigungu_list .sidoDetailCode').prop('checked', false);
			$('#limit_sigungu_list .sigunguCode').prop('checked', true);
			$('#limit_sigungu_list .localCode').prop('checked', true);
			
		}
	});
	
	// 검색 키워드 바인딩
	$('input[name=searchKeyword]').bind('keydown', function(e) {
		if (e.keyCode == 13) {
			$('#limit_sigungu_list').find('.localCode').remove();
			var local1 = $('#searchKeyword').val();
			ASM.ajax.get('/common/code/local/searchByBidding.json', {
				enableMessage : false,
				data : {
					local : local1
				},
				success : function(data) {
					
					// 검색 지역 목록 설정
					var localList = data.localList;
					
					$.each(localList, function(idx, local) {
						var localId = 'limit_sigungu_list_' + ASM.util.leftPad(local.code,4,'0');
						
						var $li = $('<li />');
						var $checkbox = $('<input />');
						
						$checkbox.attr({
							type : 'checkbox',
							id : localId
						});
						
						$checkbox.addClass('localCode');
						$checkbox.val(ASM.util.leftPad(local.code,4,'0'));
						
						
						var $label = $('<label />');
						
						$label.attr({
							'for' : localId
						});
						$label.text(local.name);

						$li.append($checkbox);
						$li.append($label);
						$li.addClass('localCode');

						$('#limit_sigungu_list').append($li);
					})
				}
			});
		}
	});
	
	// 입력버튼 바인딩
	$('.btn_input_limit_local').bind('click', function(e) {
		e.preventDefault();
		
		if(!$('#searchKeyword').val()==""){
			var localArr2 = new Array();
			
			$('#limit_sigungu_list .localCode:checked').each(function() {
				localArr2.push({
					code : $(this).val(),
					name : $(this).next().text()
				});
			});
			
			if (localArr2.length > 0) {
				setLimitArea(localArr2);
				
				$('#limit_area .bClose:eq(0)').click();
				return true;
			} else {
				alert('지역을 선택해주세요.');
				return false;
			}
		}
		
		
		var localArr = new Array();
		
		$('#limit_sigungu_list .sidoDetailCode:checked, #limit_sigungu_list .sigunguCode:checked').each(function() {
			localArr.push({
				code : $(this).val(),
				name : $(this).next().text()
			});
		});
		
		
		if (localArr.length > 0) {
			setLimitArea(localArr);
			
			$('#limit_area .bClose:eq(0)').click();
			return true;
		} else {
			alert('지역을 선택해주세요.');
			return false;
		}
		
		
	});
	
	
	
	
});

//초기 면허 코드 조회
function initSido(){
	ASM.ajax.get('/common/code/local/sido.json', {
		enableMessage : false,
		success : function(data) {
			
			var sidoList = data.sidoList;
			
			$.each(sidoList, function(idx, sido) {
				
				var sidoId = 'limit_sido_list_' + sido.code;
				
				var $li = $('<li />');
				var $checkbox = $('<input />');
				
				$checkbox.attr({
					type : 'checkbox',
					id : sidoId
				});
				
				$checkbox.val(sido.code);
				
				// 시도 코드 체크 박스 클릭 이벤트 바인딩
				$checkbox.bind('click', function() {
					
					// 기존 하위 라이센스 코드 삭제
					$('#limit_sigungu_list').find('.sidoCode_' + sido.code).remove();
					
					if ($(this).is(':checked')) {
						
						ASM.ajax.get('/common/code/local/sigungu.json', {
							enableMessage : false,
							data : {
								sido : sido.code.substring(0, 2)
							},
							success : function(data) {
								
								// 시도 세팅
								var sidoDetailId = 'limit_sido_detail_' + sido.code;

								var $li = $('<li />');
								var $checkbox = $('<input />');
								
								$checkbox.attr({
									type : 'checkbox',
									id : sidoDetailId
								});

								$checkbox.addClass('sidoDetailCode');
								$checkbox.val(sido.code);
								
								// 전체 선택 클릭시 이벤트 바인딩
								$checkbox.bind('click', function() {
									if ($(this).is(':checked')) {
										$('#limit_sigungu_list').find('.sidoCode_' + sido.code).each(function() {
											if ($(this).find('.sigunguCode').length > 0) {
												$(this).find('.sigunguCode').prop('checked', false);
											}
										});
									}
								});
								
								var $label = $('<label />');
								
								$label.attr({
									'for' : sidoDetailId
								});
								$label.css({
									'font-weight' : 'bold'
								});
								$label.text(sido.name + ' - 전체');

								$li.append($checkbox);
								$li.append($label);
								$li.addClass('sidoCode_' + sido.code);
								
								$('#limit_sigungu_list').append($li);

								// 시군구 목록 설정
								var sigunguList = data.sigunguList;
								
								$.each(sigunguList, function(idx, sigungu) {
									
									var sigunguId = 'limit_sigungu_list_' + sigungu.code;
									
									var $li = $('<li />');
									var $checkbox = $('<input />');
									
									$checkbox.attr({
										type : 'checkbox',
										id : sigunguId
									});
									
									$checkbox.addClass('sigunguCode');
									$checkbox.val(sigungu.code);
									
									// 관내 선택 클릭시 이벤트 바인딩
									$checkbox.bind('click', function() {
										if ($(this).is(':checked')) {
											$('#limit_sigungu_list').find('.sidoCode_' + sido.code).each(function() {
												$(this).find('.sidoDetailCode').prop('checked', false);
											});
										}
									});
									
									var $label = $('<label />');
									
									$label.attr({
										'for' : sigunguId
									});
									$label.text(sido.name + ' - ' + sigungu.name);

									$li.append($checkbox);
									$li.append($label);
									$li.addClass('sidoCode_' + sido.code);

									$('#limit_sigungu_list').append($li);
								})
							}
						});
						
					}
					
				});
				
				var $label = $('<label />');
				
				$label.attr({
					'for' : sidoId
				});
				$label.text(sido.name);

				$li.append($checkbox);
				$li.append($label);
				
				$('#limit_sido_list').append($li);
				
			});
		}
	});
}


</script>