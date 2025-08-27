<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/WEB-INF/jsp/common/layout/includeCommon.jsp" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
	<jsp:include page="/WEB-INF/jsp/common/layout/includeAdminHead.jsp" />
</head>

<body>
<table class="layout">

	<tr>
		<td class="lay_td01" valign="top" colspan="2">

			<!--[Top]-->
			<jsp:include page="/WEB-INF/jsp/common/layout/includeAdminTop.jsp" />
			<!--[Top End]-->

		</td>
	</tr>

	<tr>
		<td class="lay_td02" valign="top">
			<!--[Left]-->
			<jsp:include page="/WEB-INF/jsp/common/layout/includeAdminLnb.jsp" />
			<!--[Left End]-->
		</td>


		<td class="lay_td03" valign="top">

			<!--[body]-->
			<div class="body">
				
				<!--[Left]-->
				<jsp:include page="/WEB-INF/jsp/common/layout/includeAdminNavi.jsp" />
				<!--[Left End]-->

				<!--[Title]-->
				<div class="body_ico_title body_cont_title body_cont_line"><%-- ${menuInfo.name } --%>미래분석실</div>
				<div class="body_cont_line2"></div>
				<!--[Title End]-->
		
				<form name="analysisForm" id="analysisForm" method="post">
				<input type="hidden" name="analysisType" value="${analysisType }" />
				<input type="hidden" name="analysisNumber" id="analysisNumber" value="${paramMap.analysisNumber}" />
				
				<!--[Search area]-->
				<div class="search_box">
					<div style="margin-bottom:10px;">

						<select name="searchType" id="searchType" onChange="fnsearchType()">
							<option value="organOrder" <c:if test="${paramMap.searchType eq 'organOrder'}">selected</c:if>>발주처</option>
							<option value="noticeOrgan" <c:if test="${paramMap.searchType eq 'noticeOrgan'}">selected</c:if>>공고기관</option>
						</select>
						<span id="view1">
						<input name="organOrder" id="organOrder" type="text" value="${paramMap.organOrder}" />
						<a href="#" class="btn27 btnGray27 btn_open_organ_search_popup btn_find"><span>발주처찾기</span></a>
						</span>
						<span id="view2" style="display:none">
            			<webcmm:combo items="${organList }" type="select" name="noticeOrgan" id="noticeOrgan" selected="${paramMap.noticeOrgan }" />
						</span>
						
						<select name="">
							<option selected>공사입찰</option>
						</select>
						
						<label for="">업종 : </label>
						<webcmm:combo items="${licenseList }" type="select" name="license" id="license" selected="${paramMap.license }" />
					</div>
					<div style="margin-bottom:10px;">
						<label for="">기초금액 : </label>
						<select name="minBasePrice">
							<option value="">미적용</option>
							<option value="100000000">1억</option>
							<option value="150000000">1억5천</option>
							<option value="300000000">3억</option>
							<option value="1000000000">10억</option>
							<option value="2000000000">20억</option>
							<option value="3000000000">30억</option>
							<option value="4000000000">40억</option>
							<option value="5000000000">50억</option>
							<option value="6000000000">60억</option>
							<option value="7000000000">70억</option>
							<option value="8000000000">80억</option>
							<option value="9000000000">90억</option>
							<option value="10000000000">100억</option>
						</select>
						~
						<select name="maxBasePrice">
							<option value="">미적용</option>
							<option value="100000000">1억</option>
							<option value="150000000">1억5천</option>
							<option value="300000000">3억</option>
							<option value="1000000000">10억</option>
							<option value="2000000000">20억</option>
							<option value="3000000000">30억</option>
							<option value="4000000000">40억</option>
							<option value="5000000000">50억</option>
							<option value="6000000000">60억</option>
							<option value="7000000000">70억</option>
							<option value="8000000000">80억</option>
							<option value="9000000000">90억</option>
							<option value="10000000000">100억</option>
						</select>
						
						<label for="">지역 : </label>
						<webcmm:combo items="${local1List }" type="select" name="local1" id="local1" selected="${paramMap.local1 }" />
						
						<c:if test="${!empty local2List }">
							<webcmm:combo items="${local2List }" type="select" name="local2" id="local2" selected="${paramMap.local2 }" />
						</c:if>
					</div>
					<div style="margin-bottom:10px;">
						<label for="">기간 검색 : </label>

						<span class="div_margin2">
							<webcmm:combo items="${searchTimeTypeList }" type="select" name="searchTimeType" id="searchTimeType" selected="${paramMap.searchTimeType }" />
						</span>

						<span class="div_margin2">
						
							<webcmm:combo items="${searchTimePeriodList }" type="select" name="searchTimePeriodList" id="searchTimePeriodList" selected="${paramMap.searchTimePeriodList }" />
						
							<input name="startTimeInfo" type="text" id="startTimeInfo" value="${paramMap.startTimeInfo }" />
							<span><a href="#" class="btn_open_start_calendar"><img src="${resourcePrefix}/images/common/an_btn_cal.gif" align="absmiddle" alt="달력" /></a></span>
							~
							<input name="endTimeInfo" type="text" id="endTimeInfo" value="${paramMap.endTimeInfo }" />
							<span><a href="#" class="btn_open_end_calendar"><img src="${resourcePrefix}/images/common/an_btn_cal.gif" align="absmiddle" alt="달력" /></a></span>
						</span>
						
						<label for="">조회건수 : </label>
						<webcmm:combo items="${recordCountPerMaxPageList }" type="select" name="recordCountPerPage" id="recordCountPerPage" selected="${paramMap.recordCountPerPage }" />
					</div>
					<div>
						<label for="">사정율 : </label>
						<webcmm:combo items="${mixBidPercentList }" type="select" name="minBidPercent" id="minBidPercent" selected="98" />
						~
						<webcmm:combo items="${maxBidPercentList }" type="select" name="maxBidPercent" id="maxBidPercent" selected="102" />
						&nbsp;<a href="#" class="btn_go_search btn_go"><img src="${resourcePrefix}/images/common/an_btn_search.gif" align="absmiddle" alt="검색" /></a>
					</div>
									
				</div>
				<!--[Search area end]-->
			</form>

			<div id="resultContainer">
			</div>
			
			<div id="resultContainer2">
			</div>

			<!--[Content]-->
			<div class="Middle">
		
			</div>
			<!--[Content End]-->
			
		</td>
	</tr>	
	
	<tr>
		<td class="lay_td04" valign="top" colspan="2">
			<!--[Footer]-->
			<jsp:include page="/WEB-INF/jsp/common/layout/includeAdminFooter.jsp" />
			<!--[Footer End]-->
		</td>
	</tr>	
</table>

<!-- Script Defined -->
<jsp:include page="/WEB-INF/jsp/common/layout/includeScript.jsp" />
<script src="/resources/Highcharts-4.2.1/js/highcharts.js"></script>
<script src="/resources/Highcharts-4.2.1/js/modules/exporting.js"></script>
<script type="text/javascript" src="/resources/js/lib/fusioncharts/fusioncharts.js"></script>
<script type="text/javascript" src="/resources/js/lib/fusioncharts/themes/fusioncharts.theme.zune.js"></script>

<script type="text/javascript">
$(document).ready(function() {
	processAnalysis('/admin/analysis/result/basic.do'); //새탭으로 열기
	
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
		ASM.open('/admin/analysis/search/organ.do', {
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
		
		$('#analysisForm').attr('action','/admin/analysis/organ.do');
		$('#analysisForm').attr('target','_blank');
		$('#analysisForm').submit();
	});
	
	// 최초 실행 여부 확인
	/* if ('${paramMap.autoStart}' == 'Y') {
		$('.btn_go_search:eq(0)').click();
	} */
	
});

// 호출 URL
var actionUrl = '/admin/analysis/result/basic.do';

function processAnalysis(url) {
	var numberStr = "";
	/* if(actionUrl.indexOf("/admin/analysis/result/basic.do")>-1){
		$('input:checkbox[name="number"]').each(function(){
		      if(this.checked){
		         numberStr += ","+$(this).val();
		      }
		});
		
		$('#analysisNumber').val(numberStr.substring(1,numberStr.length));
	} */
	
	$('input:checkbox[name="number"]').each(function(){
	      if(this.checked){
	         numberStr += ","+$(this).val();
	      }
	});
	
	$('#analysisNumber').val(numberStr.substring(1,numberStr.length));
	
	// 호출되는 시점마다 갱신해줌.
	if (ASM.util.isNotEmpty(url)) {
		actionUrl = url;
	}
	
	if(actionUrl=="/admin/analysis/result/basic.do"){
		ASM.ajax.post(actionUrl, {
			formSelector : '#analysisForm',
			success : function(data) {
				$('#resultContainer').html(data);
			}
		});
		
		processAnalysis("/admin/analysis/result/graph_admin.do?pageIndex=1"); // 그래프분석
		
	}else{
		ASM.ajax.post(actionUrl, {
			formSelector : '#analysisForm',
			success : function(data) {
				$('#resultContainer2').html(data);
			}
		});
	}
}

//그래프분석 페이지
function processAnalysisPage(pageIndex){
	//alert(pageIndex);
	processAnalysis("/admin/analysis/result/graph_admin.do?pageIndex="+pageIndex);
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
		$('#view1').show();
		$('#view2').hide();
	}else{
		$('#organOrder').val('');
		$('#view1').hide();
		$('#view2').show();
	}
}
</script>

</body>
</html>