<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/WEB-INF/jsp/common/layout/includeCommon.jsp" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
	<jsp:include page="/WEB-INF/jsp/common/layout/includeFrontHead.jsp" />
	<script type="text/javascript" src="/resources/js/lib/anselm/jquery.plugin/jquery.formatter-1.0.0.js"></script>
	<link rel="stylesheet" href="/resources/front/css/Popup_MR.css" type="text/css" />
</head>

<body>

<div class="mr_common_popup mr_popup">
					
	<div class="mr_common_popupcont popup_box">
	
		<div class="fr" style="margin-top:10px;margin-right:10px;border:0">
		<a href="#" class="btn27 btnGray27 btn_close_calculate"><span>닫기</span></a>
	</div>
	<!-- <div class="clear"></div> -->

		<!--[타이틀]-->
		<div class="title">알파원 복수예가산출</div>
		<!--[타이틀 end]-->

		<!--[내용]-->
		<div class="mr_popcont_div">

			<form name="calForm" id="calForm" action="/bidding/calculate/result.do">
				<input type="hidden" name="number" value="${noticeBase.number }" />
				<input type="hidden" name="Rrandom" value="Y" />
				<input type="hidden" name="ajaxTab" value="1" />
				<!--[목록]-->
				<div class="popup_cont">
					<table width="100%" class="table09 tb_09">
	                    <colgroup>
	                    	<col width="10%;" />
	                    	<col width=";" />
	                    	<col width="10%;" />
	                    	<col width=";" />
	                    	<col width="10%;" />
	                    	<col width=";" />
	                    </colgroup>
	                    
	                    <tbody>
							<tr>
								<th scope="col">공고번호</th>
								<td scope="col">${noticeBase.noticeNumber }<c:if test="${!empty noticeBase.noticeChasu }">-${noticeBase.noticeChasu }</c:if></td>
								<th scope="col">공사명</th>
								<td scope="col" colspan="3">${noticeBase.noticeName }</td>
							</tr>
							<tr>
								<th>발주기관</th>
								<td>${noticeBase.organOrder }</td>
								<th>투찰마감</th>
								<td><mr:formatDate type="long" value="${noticeBase.closeBidTime }" default="-"/></td>
								<th>입찰일</th>
								<td><mr:formatDate type="long" value="${noticeBase.bidJoinFinishTime }" default="-"/></td>
							</tr>
							<tr>
								<th>기초금액</th>
								<td>
									<input type="hidden" name="basePrice" id="basePrice" value="${noticeBase.basePrice }" />
									<fmt:formatNumber value="${noticeBase.basePrice }" pattern="#,###" /> 원
								</td>
								<th class="last">추정가격</th>
								<td><fmt:formatNumber value="${noticeBase.assumPrice }" pattern="#,###" /> 원</td>
								<th class="last">투찰율</th>
								<td>
									<c:choose>
										<c:when test="${!empty noticeBase.noticeLowLimit }">
											<c:set var="noticeLowLimit" value="${noticeBase.noticeLowLimit }" />
										</c:when>
										<c:otherwise>
											<c:set var="noticeLowLimit" value="87.745" />
										</c:otherwise>
									</c:choose>
									<input type="hidden" name="noticeLowLimit" id="noticeLowLimit" value="${noticeLowLimit }" />
									${noticeLowLimit } %
									<input type="hidden" name="applyCount" id="applyCount" value="15">
									<input type="hidden" name="selectCount" id="selectCount" value="4">
									<input type="hidden" name="calType" value="ceil"/>
								</td>
							</tr>
						</tbody>
					</table>
				</div>
				<!--[목록 end]-->
				
				<!--[목록]-->
				<div class="txt_pad4">
					<table width="100%" class="table09 tb_09">
						<tbody>
							<tr>
								<th class="last" width="10%">사정율범위</th>
								<td colspan="3">
									<c:choose>
										<c:when test="${!empty noticeBase.perLowLimit }">
											<c:set var="perLowLimit" value="${noticeBase.perLowLimit }" />
										</c:when>
										<c:otherwise>
											<c:set var="perLowLimit" value="97" />
										</c:otherwise>
									</c:choose>
									<c:choose>
										<c:when test="${!empty noticeBase.perHighLimit }">
											<c:set var="perHighLimit" value="${noticeBase.perHighLimit }" />
										</c:when>
										<c:otherwise>
											<c:set var="perHighLimit" value="103" />
										</c:otherwise>
									</c:choose>
									<input type="hidden" name="perLowLimit" id="perLowLimit" value="${perLowLimit }" />
									<input type="hidden" name="perHighLimit" id="perHighLimit" value="${perHighLimit }" />
									하한 : ${perLowLimit } %
									~
									상한 : ${perHighLimit } %
								</td>
								<th width="10%">A값</th>
								<td><fmt:formatNumber value="${noticeBase.aPrice }" pattern="#,###" /> 원
								<input type="hidden" name="aPrice" id="aPrice" value="${noticeBase.aPrice}" /></td>
							</tr>
						</tbody>
					</table>
				</div>
				<!--[목록 end]-->
				
				<!--[목록]-->
				<div class="bottom_box">
	
					<h3>적용산출</h3>
	
					<!--[적용산출]-->
					<div class="div_margin11">
						<table width="100%" id="tb_preview">
							<tbody>
								<tr>
									<c:forEach var="i" begin="0" end="2" step="1">
                                    <td>
                                        <table width="100%" class="table04 tb_04">
                                            <caption>목록</caption>
                                            <colgroup>
                                                <col style="width:12%;"/>
                                                <col style="width:auto;"/>
                                                <col style="width:30%;"/>
                                            </colgroup>
                                            <thead>
                                                <tr>
                                                    <th scope="col">번호</th>
                                                    <th scope="col">예비가격</th>
                                                    <th scope="col">사정율</th>
                                                </tr>
                                            </thead>
                                            <tbody>
												<c:forEach var="j" begin="0" end="4" step="1">
													<tr>
														<td class="txt05">&#${9312+(i*5+j)};</td>
														<td>
															<input type="hidden" name="previewPrice" class="previewPrice" value="${prePriceInfo.prePriceList[i*5+j].price}" />
															<span class="previewPriceStr"><fmt:formatNumber value="${prePriceInfo.prePriceList[i*5+j].price}" pattern="#,###" /> </span>
														</td>
														<td>
															<input type="hidden" name="previewRate" class="previewRate" value="${prePriceInfo.prePriceList[i*5+j].percentage}" />
															<span class="previewRateStr"><fmt:formatNumber value="${prePriceInfo.prePriceList[i*5+j].percentage}" pattern="#.####" /></span>
														</td>
													</tr>
												</c:forEach>
											</tbody>
											</table>
										</td>
									</c:forEach>
								</tr>
							</tbody>
	
						</table>
					</div>
					<!--[적용산출 end]-->
	
					<!-- <div class="fl div_margin14">
						<a href="#" class="btn_calculate_result" value="1"><input type="button" value="1356개 예가보기" class="btn3C9CC7 btn_orange"/></a>
						<a href="#" class="btn_calculate_result" value="2"><input type="button" value="동가보기" class="btn3C9CC7 btn_orange"/></a>
						<a href="#" class="btn_calculate_init"><input type="button" value="입력한정보 초기화" class="btn3C9CC7 btn_orange"/></a>
					</div> -->
	
					<%-- <div class="fr div_margin14">
						<a href="#" class="btn_close_calculate"><img src="${resourcePrefix}/images/common/mr_btn_close.gif" align="absmiddle" alt="닫기" /></a>
					</div> --%>
					<div class="clear"></div>
	
				</div>
				<!--[목록 end]-->

			</form>
			<!--[목록]-->
			
			<div id="cacluate_result_container"></div>
			<!--[목록 end]-->

		</div>
		<!--[내용 end]-->
	</div>

</div>

<!-- Script Defined -->
<jsp:include page="/WEB-INF/jsp/common/layout/includeScript.jsp" />

<script type="text/javascript">
$(document).ready(function() {
	$('.input_price').formatter({
		type : 'number',
		after : function(e) {
			alert(e);
		}
	});
	
	ASM.ajax.post('/admin/analysis/calculate/result.do', {
		formSelector : '#calForm',
		success : function(html) {
			$('#cacluate_result_container').html(html);
		}
	});
	
	$('input:radio[name="Rrandom"]').bind('click', function(e) {
		if($(this).val()=="N"){
			$("#userRandom").show();
		}else{
			$("#userRandom").hide();
		}
	});
	
	//투찰금액입력시 임의사정율 계산
	$('.input_price').keyup(function() {
		var price_value = $(this).val();
		setExperctRate(price_value);
	});
	
	// 등비추출 버튼 바인딩
	$('.btn_calculate_equals').bind('click', function(e) {
		e.preventDefault();

		$('#tb_preview .previewRate').val('');
		$('#tb_preview .previewRateStr').text('');
		$('#tb_preview .previewPrice').val('');
		$('#tb_preview .previewPriceStr').text('');
		
		var basePrice = parseFloat($('#basePrice').val());
		var perLowLimit = parseFloat($('#perLowLimit').val());
		var perHighLimit = parseFloat($('#perHighLimit').val());
		
		var perHighLimitInterval = perHighLimit - perLowLimit;
		var applyCount = parseInt($('#applyCount').val());
		var updown = $("input[name='calType']:checked").val();
		var rate = perHighLimitInterval / (applyCount == 1 ? applyCount : applyCount - 1);
		
		$('#tb_preview .previewRate').each(function(idx) {

			if (idx < applyCount) {
				
				var previewRate = Math.round(((rate * idx) + perLowLimit) * 10000) / 10000;
				
				// 사정율 설정
				$('#tb_preview .previewRate').eq(idx).val(previewRate);
				$('#tb_preview .previewRateStr').eq(idx).text(previewRate);
				
				// 예비가격 설정
				var previewPrice = basePrice * previewRate * 0.01;
				
				//절상/절상
				if(updown=="ceil"){
					previewPrice=Math.ceil(previewPrice);
				}else if(updown=="floor"){ //절사
					previewPrice=Math.floor(previewPrice);
				}else if(updown=="round"){ //반올림
					previewPrice=Math.round(previewPrice);
				}
				
				$('#tb_preview .previewPrice').eq(idx).val(previewPrice);
				previewPrice=ASM.util.set_comma(previewPrice);
				$('#tb_preview .previewPriceStr').eq(idx).text(previewPrice);
			}
		});
		
	});
	
	// 난비추출 버튼 바인딩
	$('.btn_calculate_random').bind('click', function(e) {
		e.preventDefault();
		
		$('#tb_preview .previewRate').val('');
		$('#tb_preview .previewRateStr').text('');
		$('#tb_preview .previewPrice').val('');
		$('#tb_preview .previewPriceStr').text('');

		var basePrice = parseFloat($('#basePrice').val());
		var perLowLimit = parseFloat($('#perLowLimit').val());
		var perHighLimit = parseFloat($('#perHighLimit').val());
		
		var perHighLimitInterval = perHighLimit - perLowLimit;
		var applyCount = parseInt($('#applyCount').val());
		var updown = $("input[name='calType']:checked").val();
		
		$('#tb_preview .previewRate').each(function(idx) {
			
			if (idx < applyCount) {

				var division = perHighLimitInterval / applyCount;
				var random = (Math.random() * 100) % division;
				var previewRate = Math.round((perLowLimit + (random + (division * idx))) * 10000) / 10000;

				// 사정율 설정
				$('#tb_preview .previewRate').eq(idx).val(previewRate);
				$('#tb_preview .previewRateStr').eq(idx).text(previewRate);
				
				// 예비가격 설정
				var previewPrice = basePrice * previewRate * 0.01;
				
				//절상/절상
				if(updown=="ceil"){
					previewPrice=Math.ceil(previewPrice);
				}else if(updown=="floor"){ //절사
					previewPrice=Math.floor(previewPrice);
				}else if(updown=="round"){ //반올림
					previewPrice=Math.round(previewPrice);
				}
				
				$('#tb_preview .previewPrice').eq(idx).val(previewPrice);
				previewPrice=ASM.util.set_comma(previewPrice);
				$('#tb_preview .previewPriceStr').eq(idx).text(previewPrice);
				
			}
		});
	});
	
	// 입력한정보 초기화 버튼 바인딩
	$('.btn_calculate_init').bind('click', function(e) {
		e.preventDefault();

		$('#tb_preview .previewRate').val('');
		$('#tb_preview .previewRateStr').text('');
		$('#tb_preview .previewPrice').val('');
		$('#tb_preview .previewPriceStr').text('');
	});
	
	// 닫기 버튼 바인딩
	$('.btn_close_calculate').bind('click', function(e) {
		e.preventDefault();
		
		self.close();
	});
	
	// 1356개 예가출력
	$('.btn_calculate_result').bind('click', function(e) {
		e.preventDefault();
		
		$("input[name='ajaxTab']").val($(this).attr("value"));
		
		if(Number($(':input[name=previewPrice]:eq(0)').val())==0){
			alert("예비가격이 없습니다."); return;	
		}
		
		ASM.ajax.post('/bidding/calculate/result.do', {
			formSelector : '#calForm',
			success : function(html) {
				$('#cacluate_result_container').html(html);
			}
		});
	});
});

//적용산출 체크박스 클릭시 처리
function check_yega_pct(check){
	var init_cost = $("#basePrice").val();
	var total = $("input[name='ckPrice']:checked").length;
	
	if($("#applyCount").val()<=10 && 3<total){
		alert('예정가격 산정을 위해 복수예가10개 미만일경우 3개이하로 선택해 주세요');
		$(':input:checkbox[name=ckPrice]:eq('+(check-1)+')').attr("checked",false);

		return ;
	}else if($("#applyCount").val()>10 && 4<total){
		alert('예정가격 산정을 위해 복수예가15개 미만일경우 4개이하로 선택해 주세요');
		$(':input:checkbox[name=ckPrice]:eq('+(check-1)+')').attr("checked",false);

		return ;
	}
	
	var sum = 0;
	$("input[name='ckPrice']").each(function(idx){
		if($(this).is( ":checked" )){
			sum += Number($(':input[name=previewPrice]:eq('+idx+')').val());
		}
	});
	
	var noticeLowLimit = $("#noticeLowLimit").val(); //투찰율(낙찰하한율)
	var price_value = (sum/total)*noticeLowLimit*0.01;
	
	var updown = $("input[name='calType']:checked").val();
	
	//절상/절상
	if(updown=="ceil"){
		price_value=Math.ceil(price_value);
	}else if(updown=="floor"){ //절사
		price_value=Math.floor(price_value);
	}else if(updown=="round"){ //반올림
		price_value=Math.round(price_value);
	}
	
	price_value=ASM.util.set_comma(price_value);
	$("#expect_yega").val(price_value);
	setExperctRate(price_value);
}

//투찰금액
function setExperctRate(temp_value){
	var basePrice = parseFloat($('#basePrice').val()); //기초금액
	var noticeLowLimit = $("#noticeLowLimit").val(); //투찰율(낙찰하한율)
	var price_value = ASM.util.replaceAll(temp_value, ',', '') / (noticeLowLimit * 0.01);
	
	var expect_rate = expect_rate = (price_value / basePrice) * 100; //임의사정율
	
	$("#expect_rate").val(expect_rate.toFixed(2));
}

//적용산출
function user_expect(){
	var basePrice = parseFloat($('#basePrice').val()); //기초금액
	var expect_rate = $("#expect_rate").val(); //임의사정율
	var previewPrice = basePrice * expect_rate * 0.01; //예정가격
	
	var noticeLowLimit = $("#noticeLowLimit").val(); //투찰율(낙찰하한율)
	var price_value = previewPrice * noticeLowLimit * 0.01;
	
	var updown = $("input[name='calType']:checked").val();
		
	//절상/절상
	if(updown=="ceil"){
		price_value=Math.ceil(price_value);
	}else if(updown=="floor"){ //절사
		price_value=Math.floor(price_value);
	}else if(updown=="round"){ //반올림
		price_value=Math.round(price_value);
	}
	
	price_value=ASM.util.set_comma(price_value);
	$("#expect_yega").val(price_value);
}


</script>
</body>
</html>