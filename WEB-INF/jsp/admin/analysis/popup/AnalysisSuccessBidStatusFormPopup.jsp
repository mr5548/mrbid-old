<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/WEB-INF/jsp/common/layout/includeCommon.jsp" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
	<jsp:include page="/WEB-INF/jsp/common/layout/includeAdminHead.jsp" />
	<link rel="stylesheet" href="/resources/admin/css/Popup_ad.css" type="text/css" />
</head>

<body>

<div class="ad_common_popup">

	<div class="ad_common_popupcont">

		<div style="margin-bottom:20px;">
		
			<form id="successBidStatusForm" method="post">
				<input type="hidden" name="seq" value="${successBidStatus.seq }" />
		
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
									<input type="text" name="companyName" value="${successBidStatus.companyName }" style="width:300px;"/>
									<a href="#" class="btn27 btnGray27 btn_go_company" ><span>찾기</span></a>
								</td>
							</tr>
							<tr>
								<td class="tbg"scope="row">면허</td>
								<td class="thb" >
									<input type="text" name="license" value="${successBidStatus.license }" style="width:300px;" readonly="readonly"/>
								</td>
							</tr>
							<tr>
								<td class="tbg"scope="row">지역</td>
								<td class="thb" >
									<input type="text" name="local" value="${successBidStatus.local }" style="width:300px;" readonly="readonly"/>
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
								<td class="tbg"scope="row">공고번호</td>
								<td class="thb" >
									<input type="text" name="noticeNumber" value="${successBidStatus.noticeNumber }" />
								</td>
							</tr>
							<tr>
								<td class="tbg"scope="row">낙찰가</td>
								<td class="thb" >
									<fmt:formatNumber value="${successBidStatus.nakchalPrice}" pattern="#,###" var="nakchalPrice" />
									<input type="text" name="nakchalPrice" value="${nakchalPrice }" style="text-align: right;" readonly="readonly"/>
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
			
			</form>
			
		</div>

		<!--[팝업 닫기 버튼]-->
		<div class="ad_popup_close">
			<a href="#" class="btn31 btnBase31 btn_save_success_bid_status"><span>저장하기</span></a>
			<a href="#" class="btn31 btnBase31 btn_close_popup"><span>닫기</span></a>
		</div>
		<!--[팝업 닫기 버튼 end]-->

	</div>

</div>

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
		
		var seq = '${successBidStatus.seq }';
		
		ASM.ajax.post('/admin/analysis/successbid/status/update.json', {
			formSelector : '#successBidStatusForm',
			before : function() {
				return confirm('저장 하시겠습니까?');
			},
			success : function(data, process) {
// 				self.close();
			}
		});
	});
	
	// 닫기 버튼 바인딩
	$('.btn_close_popup').bind('click', function(e) {
		e.preventDefault();
		
		self.close();
	});
});
</script>
</body>
</html>
