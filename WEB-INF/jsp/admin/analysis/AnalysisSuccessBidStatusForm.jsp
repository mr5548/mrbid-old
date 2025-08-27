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
				<div class="body_ico_title body_cont_title body_cont_line">${menuInfo.name }</div>
				<div class="body_cont_line2"></div>
				<!--[Title End]-->

					
					<!--[Content area]-->
					<div class="cont_box">
	
						<!--[Table content area]-->
						<div class="table_box">
						<form id="successBidStatusForm" method="post">
						<input type="hidden" name="seq" id="seq" value="${successBidStatus.seq }" />
						<input type="hidden" name="phoneStr" value="01072076424,01094853887,01022759587,01079198884,01022051415"/>

						<div style="margin-bottom:10px;">
						<table width="100%" class="table06">
							<caption>
								목록
							</caption>
			
							<colgroup>
								<col style="width:20%;"/>
								<col style="width:auto;"/>
							</colgroup>
			
							<tbody>
									<tr>
										<td class="tbg" scope="row">업체명</td>
										<td class="thb" >
											<input type="hidden" name="mpNum" id="mpNum" value="${successBidStatus.mpNum }" />
											<input type="hidden" name="mpServerSeq" id="mpServerSeq" value="${successBidStatus.mpServerSeq}" />
											<input type="text" name="companyName" id="companyName" value="${successBidStatus.companyName }" style="width:300px;" onkeydown="$('#mpNum').val('');"/>
											<a href="#" class="btn27 btnGray27 btn_search_company" ><span>업체찾기</span></a>
										</td>
									</tr>
									<tr>
										<td class="tbg"scope="row">공고번호</td>
										<td class="thb" >
											<input type="hidden" name="keyBaseTable" id="keyBaseTable" value="${successBidStatus.keyBaseTable }" />
											<input type="text" name="noticeNumber" id="noticeNumber" value="${successBidStatus.noticeNumber }" />
											 
											<a href="#" class="btn27 btnGray27 btn_search_noticeNumber" ><span>공고찾기</span></a>
											 
										</td>
									</tr>
									<tr>
										<td class="tbg"scope="row">면허</td>
										<td class="thb" >
											<input type="text" name="license" value="${successBidStatus.license }" style="width:300px;" />
										</td>
									</tr>
									<tr>
										<td class="tbg"scope="row">지역</td>
										<td class="thb" >
											<input type="text" name="local" value="${successBidStatus.local }" style="width:300px;" />
										</td>
									</tr>
									<tr>
										<td class="tbg"scope="row">낙찰일시</td>
										<td class="thb" >
											<input type="text" name="nakchalDate" id="nakchalDate" style="width:80px;" value="${successBidStatus.nakchalDate }" style="width:80px;"/>
											<span><a href="#" class="btn_open_start_calendar"><img src="${resourcePrefix}/images/common/an_btn_cal.gif" align="absmiddle" alt="달력" /></a></span>
										</td>
									</tr>
									<tr>
										<td class="tbg"scope="row">낙찰가</td>
										<td class="thb" >
											<fmt:formatNumber value="${successBidStatus.nakchalPrice}" pattern="#,###" var="nakchalPrice" />
											<input type="text" name="nakchalPrice" value="${nakchalPrice }" style="text-align: right;" />
										</td>
									</tr>
									<tr>
										<td class="tbg"scope="row">분석담당자</td>
										<td class="thb" >
											<input type="text" name="bidManager" value="${successBidStatus.bidManager }" />
										</td>
									</tr>
									<tr>
										<td class="tbg"scope="row">영업담당자</td>
										<td class="thb" >
											<input type="text" name="mpBidinManager" value="${successBidStatus.mpBidinManager }" />
										</td>
									</tr>
							</tbody>
			
						</table>
						</div>
						</form>
						<div class="fr" style="margin-bottom:10px; padding-right:10px;">
							<a href="#" class="btn27 btnGray27 btn_save_success_bid_status"><span>낙찰저장</span></a>
							<a href="#" class="btn27 btnGray27 btn_go_success_bid_status"><span>목록이동</span></a>
						</div>
			
						</div>
						<!--[Table content area end]-->
	
	
					</div>
					<!--[Content area end]-->

			</div>
			<!--[body End]-->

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
<form name="searchForm" id="searchForm" method="post" action="/admin/analysis/successbid/status.do">
<input type="hidden" name="pageIndex" value="${paramMap.pageIndex}" />
<input type="hidden" name="analysisManagerNm" value="${paramMap.analysisManagerNm}" />
<input type="hidden" name="businessManagerNm" value="${paramMap.businessManagerNm}" />
<input type="hidden" name="license" value="${paramMap.license}" />
<input type="hidden" name="startTimeInfo" value="${paramMap.startTimeInfo}" />
<input type="hidden" name="endTimeInfo" value="${paramMap.endTimeInfo}" />
<input type="hidden" name="searchType" value="${paramMap.searchType}" />
<input type="hidden" name="searchKeyword" value="${paramMap.searchKeyword}" />
<input type="hidden" name="recordCountPerPage" value="${paramMap.recordCountPerPage}" />
<input type="hidden" name="searchTime" value="${paramMap.searchTime}" />
</form>

<!-- Script Defined -->
<jsp:include page="/WEB-INF/jsp/common/layout/includeScript.jsp" />

<script type="text/javascript">
$(document).ready(function() {
	
	// 시작 달력 설정
	ASM.comp.calendar('#nakchalDate', {
		showOn : 'focus'
	});
	// 시작 날짜 버튼 바인딩
	$('.btn_open_start_calendar').bind('click', function(e) {
		e.preventDefault();
		$('#nakchalDate').focus();
	});

	// 저장 버튼 바인딩
	$('.btn_save_success_bid_status').bind('click', function(e) {
		e.preventDefault();
		
		if($('#mpNum').val() == ''){
			alert('업체찾기 버튼을 클릭하여 업체정보를 조회하세요.');
			return false;
		}
		
		if($('#keyBaseTable').val() == ''){
			alert('공고찾기 버튼을 클릭하여 공고정보를 조회하세요.');
			return false;
		}
		
		var callUrl = '/admin/analysis/successbid/status/insert2.json';
		if('${successBidStatus.seq}' != ''){
			callUrl = '/admin/analysis/successbid/status/update.json';
		}
		ASM.ajax.post(callUrl, {
			formSelector : '#successBidStatusForm',
			before : function() {
				return confirm('저장 하시겠습니까?');
			},
			success : function(data, process) {
				$('#searchForm').submit();
			},
			validate : {
				rules : {
					companyName : { required : true},
					noticeNumber : { required : true},
					license : { required : true},
					local : { required : true},
					nakchalDate : { required : true},
					nakchalPrice : { required : true}
				}
			}			
		});
	});
	
	// 업체찾기 버튼 바인딩
	$('.btn_search_company').bind('click', function(e) {
		e.preventDefault();
		var companyName = $('#companyName').val();
		var searchType = 'mp_c_name';
		
		if(companyName == ''){
			alert('업체명을 입력하세요' );
			return false;
		}
		var callUrl = '/admin/member/popup/clientList.do?searchMpPay=Y';
		callUrl += '&searchType=' + searchType;
		callUrl += '&searchKeyword=' + companyName;
		
		ASM.open(callUrl, {
			width : '600',
			height : '600',
			scrollbars : 'yes'
		});
	});
	
	//공고정보 찾기
	$('.btn_search_noticeNumber').bind('click', function(e) {
		e.preventDefault();
		
		var noticeNumber = $('#noticeNumber').val();
		
		if(noticeNumber == ''){
			alert('차수를 제외한 공고번호를 입력하세요.');
			return false;
		}

		ASM.ajax.post('/admin/analysis/successbid/status/notice.json', {
			data : {noticeNumber : noticeNumber},
			before : function() {
				return confirm('차수를 제외한 공고번호로만 조회됩니다. 조회하시겠습니까?');
			},
			success : function(data, process) {
				console.log(data.result);
				var noticeNumber = data.result.noticeNumber;
				if(data.result.noticeChasu != ''){
					noticeNumber += "-" + data.result.noticeChasu ;
				}
				$("input[name='license']").val(data.result.licenseName);
				$("input[name='local']").val(data.result.localName);
				$("input[name='noticeNumber']").val(noticeNumber);
				$("input[name='keyBaseTable']").val(data.result.number);
				$("input[name='nakchalPrice']").val(data.result.resultPrice);
				$("input[name='nakchalDate']").val(data.result.nakchalDate);
			}
		});

	});
	
	//목록버튼 바인딩
	$('.btn_go_success_bid_status').bind('click', function(e) {
		e.preventDefault();
		$('#searchForm').submit();
	});
	
	//공고번호 변경시 연결필드 클리어
	$('#noticeNumber').bind('keydown', function(e) {
		$("input[name='license']").val('');
		$("input[name='local']").val('');
		$("input[name='keyBaseTable']").val('');
		$("input[name='nakchalPrice']").val('');
		$("input[name='nakchalDate']").val('');
	});
	
	//업체명 변경시 연결필드 클리어
	$('#companyName').bind('keydown', function(e) {
		$("input[name='mpNum']").val('');
		$("input[name='bidManager']").val('');
		$("input[name='mpBidinManager']").val('');
	});
});

	function fnSetPopupVal(data){
		//alert(data);
		var mpNum = ASM.getParameter('mpNum', data);	
		var bidManager = ASM.getParameter('bidManager', data);	
		var salesManager = ASM.getParameter('salesManager', data);	
		var companyName = ASM.getParameter('companyName', data);
		var mpServerSeq = ASM.getParameter('mpServerSeq', data);
		
		$("input[name='mpNum']").val(mpNum);
		$("input[name='bidManager']").val(bidManager);
		$("input[name='mpBidinManager']").val(salesManager);
		$("input[name='companyName']").val(companyName);
		$("input[name='mpServerSeq']").val(mpServerSeq);
		$('#phoneStr').val($('#phoneStr').val()+","+ASM.getParameter('saleTel', data));
	}

</script>


</body>
</html>