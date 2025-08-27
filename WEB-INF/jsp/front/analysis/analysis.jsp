<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/WEB-INF/jsp/common/layout/includeCommon.jsp" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
	<jsp:include page="/WEB-INF/jsp/common/layout/includeFrontHead.jsp" />
</head>
<body>

<div id="index" class="Layout02">

	<div id="wrap">

	<!--[Top]-->
	<jsp:include page="/WEB-INF/jsp/common/layout/includeFrontTopNew.jsp" />
	<!--[Top End]-->
	
		<%-- <div style="margin-bottom:10px;">
			<table width="100%">

				<tbody>
					<tr>
						<td width="180"><img src="${resourcePrefix}/images/05mranalysis/mr_title_analysis01.gif" alt="미래분석실" /></td>
						<td class="Sub_body013" align="right">

							<div class="Sub_body015 fr">
								미래분석실
							</div>
							<div class="clear"></div>


						</td>
						<td class="Sub_body014"></td>
					</tr>
				</tbody>

			</table>
		</div> --%>
		
		<!-- 18.05 만듬 -->
		<div class="sub_visual">
        	<div>
                <p class="tit">미래분석실</p>
        	</div>
            <p class="left_bg"></p>
        	<p class="right_bg"></p>
        </div> <!-- //sub_visual -->

		<div class="navi">
        	<div class="navi_box">
            	<p>Home&nbsp;&nbsp;>&nbsp;&nbsp;미래분석실</p>
            </div>
		</div>

		<div class="content_box">
			<table width="100%">

				<tbody>
					<!-- <tr>
						<td class="Sub_body04"></td>
						<td class="Sub_body06"></td>
						<td class="Sub_body05"></td>
					</tr> -->
					<tr>
						<!-- <td class="Sub_body010"></td> -->
						<td class="Sub_body012" valign="top">
						
							<!--[Tab]-->
							<div class="tabs01 new_tab tab_04 div_margin11">
								<ul>
									<li<c:if test="${analysisType eq 'organ' }"> class="current"</c:if>>
										<a href="#" class="tab_analysisType_go" asm-data="callUrl=/analysis/organ.do&analysisType=organ" ><span>발주처 낙찰분석</span></a>
									</li>
									<li<c:if test="${analysisType eq 'competitor' }"> class="current"</c:if>>
										<a href="#" class="tab_analysisType_go m_left" asm-data="callUrl=/analysis/competitor.do&analysisType=competitor"><span>경쟁사 투찰성향분석</span></a>
									</li>
									<li<c:if test="${analysisType eq 'ranking' }"> class="current"</c:if>>
										<a href="#" class="tab_analysisType_go m_left" asm-data="callUrl=/analysis/ranking.do&analysisType=ranking"><span>1순위업체 투찰분석</span></a>
									</li>
									<li<c:if test="${analysisType eq 'myBidding' }"> class="current"</c:if>>
										<a href="#" class="tab_analysisType_go m_left" asm-data="callUrl=/analysis/myBidding.do&analysisType=myBidding"><span>나의 투찰분석</span></a>
									</li>
								</ul>
							</div>
							<div class="clear"></div>
							<!--[Tab end]-->

							<!--[검색옵션]-->
							<form name="analysisForm" id="analysisForm">
								<input type="hidden" name="analysisType" value="${analysisType }" />
								<input type="hidden" name="analysisNumber" id="analysisNumber" value="${paramMap.analysisNumber}" />
								<input type="hidden" name="excelYn" id="excelYn" value=""/>
								<!-- <div class="contentbox_div"> -->
								<div class="option_box">
									<table width="100%" class="table03 tb_03">
										<caption>검색옵션</caption>
										 <colgroup>
                                        	<col width="10%" />
                                            <col width="" />
                                            <col width="25%" />
                                            <col width="25%" />
                                        </colgroup>
	
										<tbody>
											<tr>
												<th scope="col" rowspan="5"><span>검색옵션</span></th>
												<td scope="col">
													<select name="searchType" id="searchType" onChange="fnsearchType()">
														<option value="organOrder" <c:if test="${paramMap.searchType eq 'organOrder'}">selected</c:if>>발주처</option>
														<option value="noticeOrgan" <c:if test="${paramMap.searchType eq 'noticeOrgan'}">selected</c:if>>공고기관</option>
														<option value="noticeNumber2" <c:if test="${paramMap.searchType eq 'noticeNumber2'}">selected</c:if>>공고번호</option>
													</select>
													<span id="view1">
													<input name="organOrder" id="organOrder" type="text" value="${paramMap.organOrder}" />
													<a href="#" class="btn_open_organ_search_popup btn_find"><%-- <img src="${resourcePrefix}/images/common/mr_btn_baljusearch.gif" align="absmiddle" alt="발주처찾기" /> --%>발주처찾기</a>
													</span>
													<span id="view2" style="display:none">
							            			<webcmm:combo items="${organList }" type="select" name="noticeOrgan" id="noticeOrgan" selected="${paramMap.noticeOrgan }" />
													</span>
													<span id="view3" style="display:none">
													<input name="noticeNumber2" id="noticeNumber2" type="text" value="${paramMap.noticeNumber2}" />													
													</span>
												</td>
												<td scope="col">
													<select name="">
														<option selected>공사입찰</option>
													</select>
												</td>
												<td scope="col" class="bod_r">
													<label for="">업종1 : </label>
													<%-- <webcmm:combo items="${licenseList }" type="select" name="license" id="license" selected="${paramMap.license }" /> --%>
													<select name="license">
													<c:forEach var="licenseCode" items="${licenseList}" varStatus="status">
													<option value="${licenseCode.code}" ${licenseCode.code eq paramMap.license ? "selected":""} ${(4999>=licenseCode.code and licenseCode.code >= 4989) or (6203>=licenseCode.code and licenseCode.code >=6201) ? 'style="color:red"':''}>${licenseCode.name}</option>
													</c:forEach>
													</select>
													<label for="">업종2 : </label>
													<%-- <webcmm:combo items="${licenseList }" type="select" name="license" id="license" selected="${paramMap.license }" /> --%>
													<select name="license2">
													<c:forEach var="licenseCode" items="${licenseList}" varStatus="status">
													<option value="${licenseCode.code}" ${licenseCode.code eq paramMap.license2 ? "selected":""} ${(4999>=licenseCode.code and licenseCode.code >= 4989) or (6203>=licenseCode.code and licenseCode.code >=6201) ? 'style="color:red"':''}>${licenseCode.name}</option>
													</c:forEach>
													</select>
												
												</td>
											</tr>
											<tr>
												<td>
													<label for="">기초금액 : </label>
													<input name="minBasePrice" type="text" style="width:100px" value="${paramMap.minBasePrice }"/> 이상
													 ~ 
													<input name="maxBasePrice" type="text" style="width:100px" value="${paramMap.maxBasePrice }"/> 미만
												</td>
												<td>
													<label for="">지역 : </label>
													<webcmm:combo items="${local1List }" type="select" name="local1" id="local1" selected="${paramMap.local1 }" />
													
													<c:if test="${!empty local2List }">
														<webcmm:combo items="${local2List }" type="select" name="local2" id="local2" selected="${paramMap.local2 }" />
													</c:if>
												</td>
												<td class="bod_r">
													<label for="">조회건수 : </label>
													<webcmm:combo items="${recordCountPerMaxPageList }" type="select" name="recordCountPerPage" id="recordCountPerPage" selected="${paramMap.recordCountPerPage }" />
													
												</td>
											</tr>
											<tr>
												<td class="bod_r" colspan="3">
												
													<label for="">기간 검색 : </label>
	
													<span class="div_margin2">
														<webcmm:combo items="${searchTimeTypeList }" type="select" name="searchTimeType" id="searchTimeType" selected="${paramMap.searchTimeType }" />
													</span>
	
													<span class="div_margin2">
													
														<webcmm:combo items="${searchTimePeriodList }" type="select" name="searchTimePeriodList" id="searchTimePeriodList" selected="${paramMap.searchTimePeriodList }" />
													
														<input name="startTimeInfo" type="text" id="startTimeInfo" value="${paramMap.startTimeInfo }" />
														<span><a href="#" class="btn_open_start_calendar"><img src="${resourcePrefix}/images/common/mr_btn_cal_s.gif" align="absmiddle" alt="달력" /></a></span>
														~
														<input name="endTimeInfo" type="text" id="endTimeInfo" value="${paramMap.endTimeInfo }" />
														<span><a href="#" class="btn_open_end_calendar"><img src="${resourcePrefix}/images/common/mr_btn_cal_s.gif" align="absmiddle" alt="달력" /></a></span>
													</span>
												</td>
											</tr>
											 <tr>
                                            	<td class="bod_r" colspan="3">
                                            	<c:choose>
													<c:when test="${analysisType eq 'competitor' || analysisType eq 'ranking'}">
	                                                    <span class="fb">경쟁사</span>
	                                                    <input name="companyNumber" id="companyNumber" type="hidden" />
	                                                    <input name="companyName" id="companyName" type="text" readonly class="btn_open_competitor_search_popup"/>
	                                                    <a href="#" class="btn_open_competitor_search_popup btn_find"><!--<img align="absmiddle" alt="경쟁사 찾기" src="/resources/front/images/common/mr_btn_competitor_search.gif">-->경쟁사 찾기</a>
                                                    </c:when>
													<c:when test="${analysisType eq 'myBidding' }">
														<div class="fl txt_pad4">
															<input type="hidden" name="companyNumber" value="${frontUser.mpBusNum2 }" />
															<span class="fb ico_div01">${frontUser.mpCName }</span>
														</div>
													</c:when>
												</c:choose>
                                                </td>
                                            </tr>
                                            <tr>
	                                           <td id="bidPercent" style="display:none;" class="bod_r" colspan="3">
													<label for="">사정율 : </label>
													<webcmm:combo items="${maxBidPercentList }" type="select" name="maxBidPercent" id="maxBidPercent" selected="102" />
													~
													<webcmm:combo items="${mixBidPercentList }" type="select" name="minBidPercent" id="minBidPercent" selected="98" />
												</td>
                                            </tr>
										</tbody>
	
									</table>
	
	
									<%-- <c:choose>
										<c:when test="${analysisType eq 'competitor' || analysisType eq 'ranking'}">
											<div class="fl txt_pad4">
												<span class="fb">경쟁사</span>
												<input name="companyNumber" id="companyNumber" type="hidden" />
												<input name="companyName" id="companyName" type="text" readonly class="btn_open_competitor_search_popup"/>
												<a href="#" class="btn_open_competitor_search_popup"><img src="${resourcePrefix}/images/common/mr_btn_competitor_search.gif" align="absmiddle" alt="경쟁사 찾기" /></a>
											</div>
										</c:when>
										<c:when test="${analysisType eq 'myBidding' }">
											<div class="fl txt_pad4">
												<input type="hidden" name="companyNumber" value="${frontUser.mpBusNum2 }" />
												<span class="fb ico_div01">${frontUser.mpCName }</span>
											</div>
										</c:when>
									</c:choose> --%>
	
									<div class="fr txt_pad4">
										
										<%-- <span id="bidPercent" class="bid_p" style="display:none;">
											<label for="">사정율 : </label>
											<webcmm:combo items="${maxBidPercentList }" type="select" name="maxBidPercent" id="maxBidPercent" selected="102" />
											~
											<webcmm:combo items="${mixBidPercentList }" type="select" name="minBidPercent" id="minBidPercent" selected="98" />
										</span> --%>
										<!-- hojin dev -->
										<%-- <c:if test="${analysisType eq 'myBidding' }"><a href="#" style="margin-left:10px" class="btn_go btn_excel"><span>Excel저장 (기본분석)</span></a></c:if> --%>
										<a href="#" style="margin-left:10px" class="btn_go btn_excel"><span>Excel저장</span></a>
										<a href="#" class="btn_go_search btn_go"><%-- <img src="${resourcePrefix}/images/common/mr_btn_search2.gif" align="absmiddle" alt="검색" /> --%>검색</a>
									
									
									</div>
									<div class="clear"></div>
								</div>
								<!--[검색옵션 end]-->
							
							</form>

							<div id="resultContainer">
								<!--[검색 코멘트]-->
								<%-- <div class="contentbox_div02">
									<div class="contentbox_div02_1">
										<c:choose>
											<c:when test="${analysisType eq 'organ' }">발주처를 기준으로 조건을 검색해주세요.</c:when>
											<c:when test="${analysisType eq 'competitor' }">경쟁사를 기준으로 조건을 검색해주세요.</c:when>
											<c:when test="${analysisType eq 'ranking' }">1순위 업체를 기준으로 조건을 검색해주세요.</c:when>
											<c:when test="${analysisType eq 'myBidding' }">나의 투찰정보가 없습니다.</c:when>
										</c:choose>
									</div>
								</div> --%>
								
								<div class="option_box_2">
									<c:choose>
										<c:when test="${analysisType eq 'organ' }">" 발주처를 기준으로 조건을 검색해주세요. "</c:when>
										<c:when test="${analysisType eq 'competitor' }">" 경쟁사를 기준으로 조건을 검색해주세요. "</c:when>
										<c:when test="${analysisType eq 'ranking' }">" 1순위 업체를 기준으로 조건을 검색해주세요. "</c:when>
										<c:when test="${analysisType eq 'myBidding' }">" 나의 투찰정보가 없습니다. "</c:when>
									</c:choose>
								</div>
								
								<!--[검색 코멘트 end]-->
							</div>

						</td>
						<!-- <td class="Sub_body011"></td> -->
					</tr>
					<!-- <tr>
						<td class="Sub_body07"></td>
						<td class="Sub_body09"></td>
						<td class="Sub_body08"></td>
					</tr> -->
				</tbody>

			</table>
		</div>

	<!--[Content]-->
	<div class="Middle">

	</div>
	<!--[Content End]-->

	<!--[Copyright]-->
	<jsp:include page="/WEB-INF/jsp/common/layout/includeFrontFooterNew.jsp" />
	<!--[Copyright end]-->
	
	</div> <!-- //warp -->

</div>

<!-- Script Defined -->
<jsp:include page="/WEB-INF/jsp/common/layout/includeScript.jsp" />
<script src="/resources/Highcharts-4.2.1/js/highcharts.js"></script>
<script src="/resources/Highcharts-4.2.1/js/modules/exporting.js"></script>
<script type="text/javascript" src="/resources/js/lib/fusioncharts/fusioncharts.js"></script>
<script type="text/javascript" src="/resources/js/lib/fusioncharts/themes/fusioncharts.theme.zune.js"></script>

<script type="text/javascript">
$(document).ready(function() {
	// 시작 달력 설정
	ASM.comp.calendar('#startTimeInfo', {
		showOn : 'focus'
	});

	// 종료 달력 설정
	ASM.comp.calendar('#endTimeInfo', {
		showOn : 'focus'
	});
	
	fnsearchType();
	
	// 시작 날짜 버튼 바인딩
	$('.btn_open_start_calendar').bind('click', function(e) {
		e.preventDefault();
		$('#startTimeInfo').focus();
	});
	
	// 종료 날짜 버튼 바인딩
	$('.btn_open_end_calendar').bind('click', function(e) {
		e.preventDefault();
		$('#endTimeInfo').focus();
	});
	
	// 검색 기간 변경 바인딩
	$('#searchTimePeriodList').bind('change', function(e) {
		
		var value = $(this).val();
		var seperator = '-';

		var startDateStr = '';
		var endDateStr = '';
		
		if (value != '') {
			var endDate = new Date();
			var startDate = new Date();
			
			if (value == '1W') {
				startDate.setDate(startDate.getDate() - 7);
			} else if (value.indexOf('M') > -1) {
				var prev = Number(value.replace('M', ''));
				startDate.setMonth(startDate.getMonth() - prev);
			}
			
			console.log(startDate.getMonth());
			startDateStr += startDate.getFullYear();
			startDateStr += seperator;
			startDateStr += ASM.util.leftPad(startDate.getMonth() + 1, 2, '0');
			startDateStr += seperator;
			startDateStr += ASM.util.leftPad(startDate.getDate(), 2, '0');
			
			endDateStr += endDate.getFullYear();
			endDateStr += seperator;
			endDateStr += ASM.util.leftPad(endDate.getMonth() + 1, 2, '0');
			endDateStr += seperator;
			endDateStr += ASM.util.leftPad(endDate.getDate(), 2, '0');

		}

		$('#startTimeInfo').val(startDateStr);
		$('#endTimeInfo').val(endDateStr);
		
	});
	
	// 발주처 찾기 팝업 호출 버튼 바인딩
	$('.btn_open_organ_search_popup').bind('click', function(e) {
		e.preventDefault();
		
		var organOrder = $('#organOrder').val();
		ASM.open('/analysis/search/organ.do', {
			height : 670,
			params : {
				searchType : 'organOrder',
				searchKeyword : organOrder
			},
			scrollbars : "yes"
		});
	});
	
	// 경쟁사 찾기 팝업 호출 버튼 바인딩
	$('.btn_open_competitor_search_popup').bind('click', function(e) {
		e.preventDefault();
		
		ASM.open('/analysis/search/competitor.do', {
			height : 670
		});
	});
	
	// 상단tab 클릭시 바인딩
	$('.tab_analysisType_go').bind('click', function(e) {
		e.preventDefault();
		
		var data = $(this).attr('asm-data');
		var url = ASM.getParameter('callUrl', data);
		var analysisType = ASM.getParameter('analysisType', data);
		$('input[name="analysisType"]').val(analysisType);
		$('#analysisForm').attr('action',url);
		$('#analysisForm').submit();
		
	});

	// 지역 조회 셀렉트 박스 변경 바인딩
	$('#local1').bind('change', function(e) {
		
		// local2는 삭제
		$('#local2').remove();
		
		var value = $(this).val();
		
		// 값이 없거나 전국인 경우
		if (value == '' || value == '0000') {
			return false;
		}
		
		// 시군구 조회시 시도 코드의 앞 2자리만 사용
		value = value.substring(0, 2);
		
		// 시군구 데이터 조회 요청
		ASM.ajax.get('/common/code/local/sigungu.json', {
			enableMessage : false,
			data : {
				sido : value
			},
			success : function(data, processResult) {
				
				var sigunguList = data.sigunguList;
				
				if (sigunguList.length > 0) {
					
					var $select = $('<select/>');
					
					// 시군구 셀렉트 박스 생성
					$select.attr({
						name : 'local2',
						id : 'local2'
					});
					
					$select.append($('<option/>').attr({ value : '' }).text('전체'));
					
					for (var i = 0; i < sigunguList.length; i++) {
						
						// 시군구만큼 옵션 생성
						var sigungu = sigunguList[i];
						var $option = $('<option />');
						
						$option.attr({
							value : sigungu.code
						}).text(sigungu.name);
						
						$select.append($option);
					}
					
					$('#local1').after($select);
				}
			}
		});
			
	});
	
	// 검색 버튼 바인딩
	$('.btn_go_search').bind('click', function(e) {
		e.preventDefault();
		/* if('${paramMap.analysisType}' == '' && $('#organOrder').val() == ''){
			alert('발주처를 입력하세요.');
			return false;
		} */
		
		if($('#searchType').val()=="organOrder"){
			/* if($('#organOrder').val() == ''){
				alert('발주처를 입력하세요.');
				return false;
			} */
		}else{
			if($('#license').val() == ''){
				alert('업종을 선택하세요.');
				return false;
			}
		}
		
		if ( $("#companyNumber").length > 0 && $("#companyNumber").val() =='') {
			alert('경쟁사를 입력하세요');
			return false;
		}
		
		$('#excelYn').val('');
		processAnalysis();
	});
	
	// 엑셀 다운로드 버튼 바인딩
	$('.btn_excel').bind('click', function(e) {
		e.preventDefault();
		
		if($('#searchType').val()=="organOrder"){
			/* if($('#organOrder').val() == ''){
				alert('발주처를 입력하세요.');
				return false;
			} */
		}else{
			if($('#license').val() == ''){
				alert('업종을 선택하세요.');
				return false;
			}
		}
		
		if ( $("#companyNumber").length > 0 && $("#companyNumber").val() =='') {
			alert('경쟁사를 입력하세요');
			return false;
		}
		
		$('#excelYn').val('Y');
		processAnalysis('/analysis/result/basic.do');
	});
	
	// 최초 실행 여부 확인
	if ('${paramMap.autoStart}' == 'Y') {
		$('.btn_go_search:eq(0)').click();
	}
	
});

// 호출 URL
var actionUrl = '/analysis/result/basic.do';

function processAnalysis(url) {
	var numberStr = "";
	if(actionUrl.indexOf("/analysis/result/basic.do")>-1){
		$('input:checkbox[name="number"]').each(function(){
		      if(this.checked){
		         numberStr += ","+$(this).val();
		      }
		});
		
		$('#analysisNumber').val(numberStr.substring(1,numberStr.length));
	}
	
	// 호출되는 시점마다 갱신해줌.
	if (ASM.util.isNotEmpty(url)) {
		actionUrl = url;
	}
	
	if($('#excelYn').val()=="Y"){
		$('#analysisForm').attr("action",actionUrl);
		$('#analysisForm').submit();
	}else{
		ASM.ajax.post(actionUrl, {
			formSelector : '#analysisForm',
			success : function(data) {
				$('#resultContainer').html(data);
			}
		});
	}
}

function setOrganSub(organSub) {
	$('#organOrder').val(organSub.organName);
}

function setCompany(company) {
	$('#companyName').val(company.companyName);
	$('#companyNumber').val(company.companyNumber);
}

function fnsearchType(){
	if($('#searchType').val()=="organOrder"){
		$('#noticeNumber2').val('');
		$('.option_box_2').html('\" 발주처를 기준으로 조건을 검색해주세요. \"');
		$('#view1').show();
		$('#view2').hide();
		$('#view3').hide();
	}else if($('#searchType').val()=="noticeOrgan"){
		$('#organOrder').val('');
		$('#noticeNumber2').val('');
		$('.option_box_2').html('\" 공고기관을 기준으로 조건을 검색해주세요. \"');
		$('#view1').hide();
		$('#view2').show();
		$('#view3').hide();
	}else{
		$('#organOrder').val('');
		$('.option_box_2').html('\" 공고번호를 기준으로 조건을 검색해주세요. \"');
		$('#view1').hide();
		$('#view2').hide();
		$('#view3').show();
	}
}
</script>

</body>
</html>