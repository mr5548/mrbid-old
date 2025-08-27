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

<div id="new_common_popup" class="mr_common_popup">

	<div class="mr_common_popupcont pop_cont">
	    <div class="fl div_margin14"><a href="/"><img src="${resourcePrefix }/images/common/logo.jpg" width="40"/></a></div>
	  
		
		<!--[타이틀]-->
		<div class="mr_popuptitle tit">복수예가산출</div>
		<!--[타이틀 end]-->

		<!--[내용]-->
		<div class="mr_popcont_div popcont_area">

			<form name="calForm" id="calForm" action="/bidding/calculate/result.do">
				<input type="hidden" name="number" value="${noticeBase.number }" />
				<input type="hidden" name="ajaxTab" value="" />
				<!--[목록]-->
				<div class="txt_pad4">
					<table width="100%" class="table09 tb_09">
	
						<tbody>
							<tr>
								<!-- <td class="tbg txt_c fb" width="10%">공고번호</td> -->
								<th width="10%">공고번호</th>
								<td>
									${noticeBase.noticeNumber }<c:if test="${!empty noticeBase.noticeChasu }">-${noticeBase.noticeChasu }</c:if>
								</td>
								<!-- <td class="tbg txt_c fb" width="10%">공사명</td> -->
								<th width="10%">공사명</th>
								<td colspan="3">${noticeBase.noticeName }</td>
							</tr>
							<tr>
								<!-- <td class="tbg txt_c fb" width="10%">발주기관</td> -->
								<th width="10%">발주기관</th>
								<td>${noticeBase.organOrder }</td>
								<!-- <td class="tbg txt_c fb" width="10%">투찰마감</td> -->
								<th width="10%">투찰마감</th>
								<td><mr:formatDate type="long" value="${noticeBase.closeBidTime }" default="-"/></td>
								<!-- <td class="tbg txt_c fb" width="10%">입찰일</td> -->
								<th width="10%">입찰일</th>
								<td><mr:formatDate type="long" value="${noticeBase.bidJoinFinishTime }" default="-"/></td>
							</tr>
							<tr>
								<!-- <td class="tbg txt_c fb" width="10%">기초금액</td> -->
								<th width="10%">기초금액</th>
								<td>
									<input type="hidden" name="basePrice" id="basePrice" value="${noticeBase.basePrice }" />
									<fmt:formatNumber value="${noticeBase.basePrice }" pattern="#,###" /> 원
								</td>
								<!-- <td class="tbg txt_c fb" width="10%">추정가격</td> -->
								<th width="10%">추정가격</th>
								<td><fmt:formatNumber value="${noticeBase.assumPrice }" pattern="#,###" /> 원</td>
								<!-- <td class="tbg txt_c fb" width="10%">적용/선택수</td> -->
								<th width="10%">적용/선택수</th>
								<td>
									적용개수
									<select name="applyCount" id="applyCount" style="width:60px;">
										<c:forEach begin="5" end="15" var="number">
											<option value="${number }" <c:if test="${number eq 15 }">selected</c:if>>${number }</option>
										</c:forEach>
									</select>
	
									선택수
									<select name="selectCount" id="selectCount" style="width:60px;">
										<c:forEach begin="2" end="4" var="number">
											<option value="${number }" <c:if test="${number eq 4 }">selected</c:if>>${number }</option>
										</c:forEach>
									</select>
								</td>
							</tr>
							<tr>
								<!-- <td class="tbg txt_c fb" width="15%">투찰율</td> -->
								<th width="15%">투찰율</th>
								<td colspan="3">
									<div class="fl div_margin2">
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
									</div>
									<div class="fl div_margin"><input name="calType" type="radio" value="ceil" checked/> 절상 <span class="red">▲</span></div>
									<div class="fl div_margin"><input name="calType" type="radio" value="floor"/> 절사 <span class="blue">▼</span></div>
									<div class="fl div_margin"><input name="calType" type="radio" value="round"/> 반올림 <span class="deepgray">■</span></div>
									<div class="clear"></div>
								</td>
								<th width="15%">A값</th>
								<td><fmt:formatNumber value="${noticeBase.aPrice }" pattern="#,###" /> 원
								<input type="hidden" name="aPrice" id="aPrice" value="${noticeBase.aPrice}" />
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
								<!-- <td class="tbg txt_c fb" width="10%">사정율범위</td> -->
								<th width="15%">사정율범위</th>
								<td colspan="5">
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
							</tr>
						</tbody>
	
					</table>
				</div>
				<!--[목록 end]-->
				
				<br>
	
				<!--[목록]-->
				<div class="txt_pad4 div_margin10">
	
					<div class="content_ico_div5 s_tit">적용산출</div>
	
					<div class="fr div_margin14">
						<a href="#" class="btn_calculate_equals"><img src="${resourcePrefix}/images/common/mr_btn_extraction.gif" align="absmiddle" alt="등비추출" /></a>
						<a href="#" class="btn_calculate_random"><img src="${resourcePrefix}/images/common/mr_btn_extraction2.gif" align="absmiddle" alt="난비추출" /></a>
					</div>
					<div class="clear"></div>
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
													<col style="width:12%;"/>
												</colgroup>
		
												<thead>
													<tr>
														<th scope="col">번호</th>
														<th scope="col">예비가격</th>
														<th scope="col">사정율</th>
														<th scope="col">선택</th>
													</tr>
												</thead>
		
												<tbody>
													<c:forEach var="j" begin="0" end="4" step="1">
														<tr>
															<td>&#${9312+(i*5+j)};</td>
															<td>
																<input type="hidden" name="previewPrice" class="previewPrice" value="${prePriceInfo.prePriceList[i*5+j].price}" />
																<span class="previewPriceStr"><fmt:formatNumber value="${prePriceInfo.prePriceList[i*5+j].price}" pattern="#,###" /> </span>
															</td>
															<td>
																<input type="hidden" name="previewRate" class="previewRate" value="${prePriceInfo.prePriceList[i*5+j].percentage}" />
																<span class="previewRateStr">${prePriceInfo.prePriceList[i*5+j].percentage}</span>
															</td>
															<td><input name="ckPrice" type="checkbox" value="${i*5+j+1}" onclick="check_yega_pct(this.value);"/></td>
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
	
					<div class="div_margin11">
						<table width="100%" class="table07 tb_07">
	
							<tbody>
								<tr>
									<td colspan="4">
										<input type="radio" name="Rrandom" value="Y" checked/> 발주처 통계에의한 산출
										&nbsp;&nbsp;
										<input type="radio" name="Rrandom" value="N"/> 사용자임의산출
									</td>
								</tr>
								<tr id="userRandom" style="display:none"> 
									<td class="td_bg">사정율간격</td>
									<td>
									<input type="radio" name="userlimit" value="0.001" checked/> 0.001
									<input type="radio" name="userlimit" value="0.005"/> 0.005
									<input type="radio" name="userlimit" value="0.01"/> 0.01
									<input type="radio" name="userlimit" value="0.02"/> 0.02
									<input type="radio" name="userlimit" value="0.05"/> 0.05
									<input type="radio" name="userlimit" value="0.1"/> 0.1
									</td>
									<td class="td_bg">사정율범위</td>
									<td>
										하한 :<input type="text" name="userLowLimit" id="userLowLimit" value="${perLowLimit}" style="width:50px; text-align:right; color:#666666;border:1px solid #c5c5c5;"/> % ~ 
										상한 :<input type="text" name="userHighLimit" id="userHighLimit" value="${perHighLimit}" style="width:50px; text-align:right; color:#666666;border:1px solid #c5c5c5;"/> %
									</td>
								</tr>
								<tr> 
									<td class="td_bg">임의사정율</td>
									<td>
										<input type="text" name="expect_rate" id="expect_rate" value="" style="width:100px; text-align:right; color:#666666;border:1px solid #c5c5c5;"/> %
										<a href="javascript:user_expect()"><img src="${resourcePrefix}/images/common/mr_btn_extraction3.gif" align="absmiddle" alt="적용산출" /></a>
									</td>
									<td class="td_bg">투찰금액</td>
									<td>
										<input type="text" name="expect_yega" id="expect_yega" value="" style="width:130px; text-align:right; color:#666666;border:1px solid #c5c5c5;" class="input_price"/> 원
										<%--<a href="#"><img src="${resourcePrefix}/images/common/mr_btn_tuchal3.gif" align="absmiddle" alt="투찰" /></a>--%>
									</td>
								</tr>
							</tbody>
	
						</table>
					</div>
	
					<div class="fl div_margin14">
						<a href="#" class="btn_calculate_result" value="1"><input type="button" value="1356개 예가보기" class="btn3C9CC7 btn_plural"/></a>
						<a href="#" class="btn_calculate_result" value="2"><input type="button" value="동가보기" class="btn3C9CC7 btn_plural"/></a>
						<a href="#" class="btn_calculate_init"><input type="button" value="입력한정보 초기화" class="btn3C9CC7 btn_plural"/></a>
					</div>
	
					<div class="fr div_margin14">
						<a href="#" class="btn_close_calculate"><img src="${resourcePrefix}/images/common/mr_btn_close.gif" align="absmiddle" alt="닫기" /></a>
					</div>
					<div class="clear"></div>
	
				</div>
				<!--[목록 end]-->

			</form>
			<!--[목록]-->
			
			<div id="cacluate_result_container"></div>
			<!--[목록 end]-->

		</div>
		<!--[내용 end]-->

		<!--[팝업 닫기 버튼]
		<div class="mr_popup_close">
			<a href="#" class="btn31 btnGray31"><span>닫기</span></a>
		</div>-->
		<!--[팝업 닫기 버튼 end]-->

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
	
	user_expect(); //a값 확인후 산식변경, 2019-9-10
}

//적용산출
function user_expect(){
	var basePrice = parseFloat($('#basePrice').val()); //기초금액
	var expect_rate = $("#expect_rate").val(); //임의사정율
	var previewPrice = basePrice * expect_rate * 0.01; //예정가격
	
	var noticeLowLimit = $("#noticeLowLimit").val(); //투찰율(낙찰하한율)
	var price_value = previewPrice * noticeLowLimit * 0.01;
	
	//2019-09-05 A값 최종산식
	var aPrice = parseFloat($('#aPrice').val()); //A값
	if(aPrice>0){
		price_value = ((previewPrice-aPrice) * noticeLowLimit * 0.01)+aPrice;
	}
	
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