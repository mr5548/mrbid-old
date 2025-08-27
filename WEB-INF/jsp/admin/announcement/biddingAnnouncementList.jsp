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

				<form name="searchForm" id="searchForm" method="get" action="/admin/announcement/bidding.do">
					<input type="hidden" name="mediaType" id="mediaType" />
					<input type="hidden" name="pageIndex" id="pageIndex" value="${paramMap.pageIndex }" />
					<input type="hidden" name="number" id="number" />
					
					<!--[Search area]-->
					<div class="search_box">
	
						<div style="margin-bottom:10px;">
							<label for="">검수 구분 : </label>
							<webcmm:combo items="${noticeCheckYnList }" type="select" name="snoticeCheckYn" selected="${paramMap.snoticeCheckYn }" />
	
							<label for="">필수사항 미입력 : </label>
							<webcmm:combo items="${inspectionTypeList }" type="select" name="inspectionType" selected="${paramMap.inspectionType }" />
	
							<label for="">공고 기관 : </label>
							<webcmm:combo items="${organList }" type="select" name="snoticeOrgan" selected="${paramMap.snoticeOrgan }" />
	
							<label for="">종목 : </label>
							<%-- <webcmm:combo items="${licenseList }" type="select" name="license" selected="${paramMap.license }" /> --%>
							<select name="license">
							<c:forEach var="licenseCode" items="${licenseList}" varStatus="status">
							<option value="${licenseCode.code}" ${licenseCode.code eq paramMap.license ? "selected":""} ${(4999>=licenseCode.code and licenseCode.code >= 4989) or (6203>=licenseCode.code and licenseCode.code >=6201) ? 'style="color:red"':''}>${licenseCode.name}</option>
							</c:forEach>
							</select>
	
							<label for="">지역 : </label>
							<webcmm:combo items="${local1List }" type="select" name="local1" id="local1" selected="${paramMap.local1 }" />
							
							<c:if test="${!empty local2List }">
								<webcmm:combo items="${local2List }" type="select" name="local2" id="local2" selected="${paramMap.local2 }" />
							</c:if>
							
						</div>
	
						<div>
							
							<label for="">기간 : </label>
							
							<webcmm:combo items="${searchDateTypeList }" type="select" name="searchDateType" selected="${paramMap.searchDateType }" />
							
							<webcmm:combo items="${searchTimeList }" type="select" id="searchTime" name="searchTime" selected="${paramMap.searchTime}"/>
							
							<input name="startTimeInfo" type="text" id="startTimeInfo" style="width:80px;" value="${paramMap.startTimeInfo }" />
							<span><a href="#" class="btn_open_start_calendar"><img src="${resourcePrefix}/images/common/an_btn_cal.gif" align="absmiddle" alt="달력" /></a></span>
							~
							<input name="endTimeInfo" type="text" id="endTimeInfo" style="width:80px;" value="${paramMap.endTimeInfo }" />
							<span><a href="#" class="btn_open_end_calendar"><img src="${resourcePrefix}/images/common/an_btn_cal.gif" align="absmiddle" alt="달력" /></a></span>
							<span><a href="#" class="btn_init_calendar"><img src="${resourcePrefix}/images/common/an_btn_reset.gif" align="absmiddle" alt="초기화" /></a></span>
	
							<label for="">검색어 : </label>
							
							<webcmm:combo items="${searchTypeList }" type="select" name="searchType" selected="${paramMap.searchType }" />
							
							<input name="searchKeyword" type="text" style="width:180px;ime-mode:active;" value="${paramMap.searchKeyword }" />
	
							<span><a href="#" class="btn_go_search"><img src="${resourcePrefix}/images/common/an_btn_search.gif" align="absmiddle" alt="검색" /></a></span>
						</div>
	
					</div>
					<!--[Search area end]-->
	
					<!--[Content area]-->
					<div class="cont_box">
	
						<!--[Table content area]-->
						<div class="table_box">
	
							<div class="fb fl" style="margin-bottom:10px; padding-left:10px;">
								총 : <fmt:formatNumber value="${paginationInfo.totalRecordCount }" pattern="#,###" /> 건
							</div>
							
							<div class="fr" style="margin-bottom:10px; padding-right:10px;">
	
								<webcmm:combo items="${recordCountPerPageList }" type="select" name="recordCountPerPage" selected="${paramMap.recordCountPerPage }" />
							
								<a href="/admin/announcement/bidding/form.do" class="btn27 btnGray27"><span>입찰공고추가</span></a>
								<a href="#" class="btn27 btnGray27 btn_open_baseprice_check_popup"><span>기초금액확인</span></a>
								<a href="#" class="btn27 btnGray27 btn_excel_download"><span>엑셀편집</span></a>
								<a href="#" class="btn27 btnGray27 btn_word_download"><span>워드편집</span></a>
							</div>
							<div class="clear"></div>
	
							<table class="table01" width="100%">
	
								<colgroup>
									<col width="5%"/>
									<col width="12%"/>
									<col width="38%"/>
									<col width="10%"/>
									<col width="12%"/>
									<col width="10%"/>
									<col width="8%"/>
									<col width="10%"/>
								</colgroup>
	
								<caption>
									목록
								</caption>
	
								<thead>
									<tr>
										<th scope="col" rowspan="2">번호</th>
										<th scope="col">공고번호</th>
										<th scope="col">공고명</th>
										<th scope="col">기초금액</th>
										<th scope="col">등록마감</th>
										<th scope="col">투찰마감</th>
										<th scope="col">사정율</th>
										<th scope="col" class="bg">검수자</th>
									</tr>
									<tr>
										<th scope="col" style="border-top:none;">입력일</th>
										<th scope="col" style="border-top:none;">발주처/실수요기관</th>
										<th scope="col" style="border-top:none;">업종</th>
										<th scope="col" style="border-top:none;">지역</th>
										<th scope="col" style="border-top:none;">개찰일시</th>
										<th scope="col" style="border-top:none;">하한율</th>
										<th scope="col" style="border-top:none;" class="bg">삭제</th>
									</tr>
								</thead>
	
								<tbody>
									<c:choose>
										<c:when test="${!empty biddingList }">
											<c:forEach var="bidding" items="${biddingList }" varStatus="biddingStatus">
												<tr>
													<td class="txt_pad" rowspan="2" style="border-right:#cdcdcd solid 1px">
														<span><asm.egov:pageItemNumber paginationInfo="${paginationInfo }" index="${biddingStatus.index }" /></span>
													</td>
													<td class="txt_pad" style="border-right:#cdcdcd solid 1px">
														${bidding.noticeNumber }<c:if test="${!empty bidding.noticeChasu }">-${bidding.noticeChasu }</c:if>
													</td>
													<td class="txt_pad blue bod_lk" style="border-right:#cdcdcd solid 1px">
														<a href="#" asm-data="${bidding.number }" class="btn_form" >${bidding.noticeName }</a>
														<c:if test="${adminStaff.idx eq '199'}">
														<!-- 공고 아이콘 -->
														<mr:noticeIcon contractMethod="${bidding.contractMethod }"
																		noticeType="${bidding.noticeType }"
																		bidType="${bidding.bidType }"
																		explainLimit="${bidding.explainLimit }"
																		coWorkAccept="${bidding.coWorkAccept }"
																		coWorkAcceptClose="${bidding.coWorkAcceptClose }"/>
														</c:if>
													</td>
													<td class="txt_pad" style="border-right:#cdcdcd solid 1px">
														<fmt:formatNumber value="${bidding.basePrice }" pattern="#,###" />
													</td>
													<td class="txt_pad" style="border-right:#cdcdcd solid 1px">
														<mr:formatDate type="long" value="${bidding.bidJoinFinishTime }" view="simple" default="-"/>
													</td>
													<td class="txt_pad" style="border-right:#cdcdcd solid 1px">
														<mr:formatDate type="long" value="${bidding.closeBidTime }" view="simple" default="-"/>
													</td>
													<td class="txt_pad" style="border-right:#cdcdcd solid 1px">${bidding.perLowLimit }~${bidding.perHighLimit }</td>
													<td class="txt_pad">${bidding.anaAdminName} 
													<c:if test="${!empty bidding.anaAdminName}">
													<br/><fmt:parseDate value="${bidding.anaCheckDate }" var="anaCheckDate_1" pattern="yyyy-MM-dd HH:mm:ss"/>
														<fmt:formatDate value="${anaCheckDate_1}" pattern="MM/dd HH:mm"/>	
														<%-- <fmt:formatDate value="${bidding.anaCheckDate }" pattern="MM-dd HH:mm"/> --%><%-- <mr:formatDate value="${bidding.anaCheckDate }" view="simple" default="-"/> --%>
													</c:if>
													</td>
												</tr>
												<tr>
													<td class="txt_pad" style="border-right:#cdcdcd solid 1px">
														<mr:formatDate type="long" value="${bidding.inputTime }" view="simple" default="-"/>
													</td>
													<td class="txt_pad" style="border-right:#cdcdcd solid 1px">${bidding.organOrder}/[${bidding.organReal}]</td>
													<td class="txt_pad" style="border-right:#cdcdcd solid 1px">${bidding.licenseName }</td>
													<td class="txt_pad" style="border-right:#cdcdcd solid 1px">${bidding.localName }</td>
													<td class="txt_pad" style="border-right:#cdcdcd solid 1px">
														<mr:formatDate type="long" value="${bidding.openBidTime }" view="simple" default="-"/>
													</td>
													<td class="txt_pad" style="border-right:#cdcdcd solid 1px">${bidding.noticeLowLimit }</td>
													<td class="txt_pad">
														<a href="#" class="btn_del_bidding_announcement" asm-data="number=${bidding.number }">삭제</a>
													</td>
												</tr>
											</c:forEach>
										</c:when>
										<c:otherwise>
										</c:otherwise>
									</c:choose>
								</tbody>
	
							</table>
	
						</div>
						<!--[Table content area end]-->
	
						<!--[Paging]-->
						<div style="width:300px; padding-top:10px; margin:auto;">
							<ui:pagination paginationInfo = "${paginationInfo}" type="admin" jsFunction="goBiddingList"/>
							<div class="clear"></div>
						</div>
						<!--[Paging end]-->
	
					</div>
					<!--[Content area end]-->
				
				</form>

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

<!-- Script Defined -->
<jsp:include page="/WEB-INF/jsp/common/layout/includeScript.jsp" />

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
	
	// 기간 초기화 버튼 바인딩
	$('.btn_init_calendar').bind('click', function(e) {
		e.preventDefault();
		$('#startTimeInfo').val('');
		$('#endTimeInfo').val('');
	});
	
	// 검색 기간 변경 바인딩
	$('#searchTime').bind('change', function(e) {
		
		var value = $(this).val();
		var seperator = '-';

		var startDateStr = '';
		var endDateStr = '';
		
		if (value != '') {
			var endDate = new Date();
			var startDate = new Date();
			
			if (value == '1w') {
				startDate.setDate(startDate.getDate() - 7);
			} else if (value.indexOf('m') > -1) {
				var prev = Number(value.replace('m', ''));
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
		goBiddingList(1);
	});
	
	// 검색 키워드 바인딩
	$('input[name=searchKeyword]').bind('keydown', function(e) {
		if (e.keyCode == 13) {
			goBiddingList(1);
		}
	});
	
	// 삭제 버튼 바인딩
	$('.btn_del_bidding_announcement').bind('click', function(e) {
		e.preventDefault();
		
		if (!confirm('정말로 삭제하시겠습니까?')) return false;
		
		var data = $(this).attr('asm-data');
		var number = ASM.getParameter('number', data);
		
		ASM.ajax.post('/admin/announcement/bidding/delete.json', {
			data : {
				number : number
			},
			success : function(data, processResult) {
				ASM.reload();
			}
		});
	});
	
	// 엑셀 다운로드 버튼 바인딩
	$('.btn_excel_download').bind('click', function(e) {
		e.preventDefault();

		$('#mediaType').val('excel');
		$('#searchForm').submit();
	});
	
	// 엑셀 다운로드 버튼 바인딩
	$('.btn_word_download').bind('click', function(e) {
		e.preventDefault();

		$('#mediaType').val('word');
		$('#searchForm').submit();
	});
	
	// 기초금액확인 버튼 바인딩
	$('.btn_open_baseprice_check_popup').bind('click', function(e) {
		e.preventDefault();
		
		// 권한 관리 팝업 호출
		ASM.open('/admin/announcement/bidding/baseprice.do', {
			width : 800,
			height : 460
		});
	});
	
	//btn_form
	//상세화면 이동 버튼 바인딩
	$('.btn_form').bind('click', function(e) {
		e.preventDefault();
		var number = $(this).attr('asm-data');
		$('#number').val(number);
		$('#searchForm').attr('action','/admin/announcement/bidding/form.do');
		$('#searchForm').submit();
	});
});

function goBiddingList(pageIndex) {
	$('#pageIndex').val(pageIndex);
	$('#mediaType').val('');
	$('#searchForm').submit();
}
</script>

</body>
</html>