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

				<form name="searchForm" id="searchForm" method="get" action="/admin/analysis/company/new.do">
					<input type="hidden" name="mediaType" id="mediaType" />
					<input type="hidden" name="pageIndex" id="pageIndex" value="${paramMap.pageIndex }" />
				
					<!--[Search area]-->
					<div class="search_box">
	
						<div style="margin-bottom:10px;">
	
							<label for="">상품명 : </label>
							<webcmm:combo items="${productList }" type="select" name="productItem" selected="${paramMap.productItem }" />
							
							<label for="">분석 담당자 : </label>
							<webcmm:combo items="${analysisManagerList }" type="select" name="analysisManagerIdx" selected="${paramMap.analysisManagerIdx }" />
	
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
	
							<webcmm:combo items="${recordCountPerPageList }" type="select" name="recordCountPerPage" selected="${paramMap.recordCountPerPage }" />
						</div>
	
						<div style="margin-bottom:10px;">
							
							<label for="">종료 예정 업체 : </label>
							<input type="checkbox" />
							
							<label for="">검색어 : </label>
							
							<webcmm:combo items="${searchTypeList }" type="select" name="searchType" selected="${paramMap.searchType }" />
							
							<input name="searchKeyword" type="text" style="width:180px;ime-mode:active;" value="${paramMap.searchKeyword }" />
	
							<span><a href="#" class="btn_go_search"><img src="${resourcePrefix}/images/common/an_btn_search.gif" align="absmiddle" alt="검색" /></a></span>
						</div>
	
						<div>
							
							<label for="">서류함 기간 : </label>
							
							<webcmm:combo items="${searchTimeList }" type="select" id="searchTime" selected="${paramMap.searchTime }" />
							
							<input name="startTimeInfo" type="text" id="startTimeInfo" style="width:80px;" value="${paramMap.startTimeInfo }" />
							<span><a href="#" class="btn_open_start_calendar"><img src="${resourcePrefix}/images/common/an_btn_cal.gif" align="absmiddle" alt="달력" /></a></span>
							~
							<input name="endTimeInfo" type="text" id="endTimeInfo" style="width:80px;" value="${paramMap.endTimeInfo }" />
							<span><a href="#" class="btn_open_end_calendar"><img src="${resourcePrefix}/images/common/an_btn_cal.gif" align="absmiddle" alt="달력" /></a></span>
							<span><a href="#" class="btn_init_calendar"><img src="${resourcePrefix}/images/common/an_btn_reset.gif" align="absmiddle" alt="초기화" /></a></span>
							
							<font color="red">※ 업체별 서류함 기간 범위를 지정할 수 있습니다.</font> 
						</div>
						
					</div>
					<!--[Search area end]-->
				
				</form>
					
					<!--[Content area]-->
					<div class="cont_box">
	
						<!--[Table content area]-->
						<div class="table_box">
	
							<div class="fb fl" style="margin-bottom:10px; padding-left:10px;">
								총 : <fmt:formatNumber value="${paginationInfo.totalRecordCount }" pattern="#,###" /> 건
							</div>
							
							<div class="fr" style="margin-bottom:10px; padding-right:10px;">
	
<%-- 								<webcmm:combo items="${recordCountPerPageList }" type="select" name="recordCountPerPage" selected="${paramMap.recordCountPerPage }" /> --%>
							
								<a href="#" class="btn27 btnGray27 btn_excel_download"><span>엑셀편집</span></a>
								<a href="#" class="btn27 btnGray27 btn_word_download"><span>워드편집</span></a>
							</div>
							<div class="clear"></div>
							
							<table class="table01" width="100%">
								<caption>
									목록
								</caption>
	
								<thead>
									<tr>
										<th>번호</th>
										<th>업체명</th>
										<th>상품</th>
										<th>서류함</th>
										<th>면허(한도금액)</th>
										<th>지역</th>
										<th>관내</th>
										<th>업태</th>
										<th>특이사항</th>
										<th>분석담당자<br/>영업담당자</th>
										<th>낙찰</th>
										<th>종료일</th>
										<th>마지막<br/>로그인</th>
										<th>로그인<br/>회수</th>
										<th class="bg" style="width: 100px;">담당자 지정</th>
									</tr>
								</thead>
	
								<tbody>
									<c:choose>
										<c:when test="${!empty newCompanyList }">
											<c:forEach var="newCompany" items="${newCompanyList }" varStatus="status">
												<tr>
													<td class="txt_pad"><asm.egov:pageItemNumber paginationInfo="${paginationInfo }" index="${status.index }" /></a></td>
													<td class="txt_pad blue bod_lk">
														<a href="/admin/analysis/company/new/detail.do?mpNum=${newCompany.mpNum }">${newCompany.mpCName}</a>
													</td>
													<td class="txt_pad">${newCompany.productItem}</td>
													<td class="txt_pad">
														<c:if test="${!empty newCompany.totalMyboxCnt}">
															<a href="javascript:goFrontMyboxBidroom(${newCompany.mpNum },${newCompany.serverSeq})">
																${newCompany.totalMyboxCnt}/${newCompany.priceChkCnt}:${newCompany.memoChkCnt}
															</a>
														</c:if>
													</td>
													<td class="txt_pad">${newCompany.licenseInfo}</td>
													<td class="txt_pad">${newCompany.sido}</td>
													<td class="txt_pad">${newCompany.gugun}</td>
													<td class="txt_pad">${newCompany.mpCKindType}</td>
													<td class="txt_pad">${newCompany.isWomen }</td>
													<td class="txt_pad">
														${newCompany.analysisManagerName }
														<br/>/ ${newCompany.salesManagerName }
													</td>
													<td class="txt_pad">
														<c:if test="${!empty newCompany.bidCnt && newCompany.bidCnt gt 0}">
															${newCompany.bidCnt}회
														</c:if>
													</td>
													<td class="txt_pad">
														<c:if test="${!empty newCompany.endDay }">
															${newCompany.endDay}일
														</c:if>
													</td>
													<td class="txt_pad">
														<mr:formatDate type="integer" value="${newCompany.mpLLogin }" view="simple" default="-"/>
													</td>
													<td class="txt_pad">${newCompany.mpLoginNum}</td>
													<td class="txt_pad">
														<webcmm:combo items="${analysisManagerSelectList }" type="select" name="analysisManagerIdx" selected="${newCompany.analysisManagerIdx }" />
														<input type="button" value="변경" class="btn_change_analysis_manager" asm-data="mpNum=${newCompany.mpNum }" />
													</td>
												</tr>
											</c:forEach>
										</c:when>
										<c:otherwise>
											<tr>
												<td class="txt_pad" colspan="14">데이터가 없습니다.</td>
											</tr>
										</c:otherwise>
									</c:choose>
								</tbody>
	
							</table>
	
						</div>
						<!--[Table content area end]-->
	
						<!--[Paging]-->
						<div style="width:300px; padding-top:10px; margin:auto;">
							<ui:pagination paginationInfo = "${paginationInfo}" type="admin" jsFunction="goCompanyManageList"/>
							<div class="clear"></div>
						</div>
						<!--[Paging end]-->
	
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
		goCompanyManageList(1);
	});
	
	// 검색 키워드 바인딩
	$('input[name=searchKeyword]').bind('keydown', function(e) {
		if (e.keyCode == 13) {
			goCompanyManageList(1);
		}
	});
	
	// 담당자 변경 버튼 바인딩
	$('.btn_change_analysis_manager').bind('click', function(e) {
		e.preventDefault();
		
		if (!confirm('분석담당자를 변경하시겠습니까?')) return false;
		
		var data = $(this).attr('asm-data');
		var memberNumber = ASM.getParameter('mpNum', data);
		var adminIdx = $(this).prev().val();
		
		console.log(data);
		console.log(memberNumber);
		console.log(adminIdx);
		
		// ajax 전송
		ASM.ajax.post('/admin/analysis/company/manager/analysis/update.json', {
			data : {
				memberNumber : memberNumber,
				adminIdx : adminIdx
			},
			success : function(data, processResult) {
				ASM.reload();
			},
			fail : function(data, processResult) {
				console.log(data);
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
});
//마이박스 이동
function goFrontMyboxBidroom(mpNum,serverSeq){
	AdminFrontLink.myBoxBidRoomList(mpNum,serverSeq);
}

function goCompanyManageList(pageIndex) {
	$('#pageIndex').val(pageIndex);
	$('#mediaType').val('');
	$('#searchForm').submit();
}
</script>

</body>
</html>