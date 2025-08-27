<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/WEB-INF/jsp/common/layout/includeCommon.jsp" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
	<jsp:include page="/WEB-INF/jsp/common/layout/includeAdminHead.jsp" />
</head>
<jsp:useBean id="now" class="java.util.Date" />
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

				<form name="searchForm" id="searchForm" method="get" action="${paramMap.action }">
					<input type="hidden" name="mediaType" id="mediaType" />
					<input type="hidden" name="pageIndex" id="pageIndex" value="${paramMap.pageIndex }" />
				
					<!--[Search area]-->
					<div class="search_box">
	
						<div style="margin-bottom:10px;">
						
							<label for="">상품명 : </label>
							<webcmm:combo items="${productList }" type="select" name="productItem" selected="${paramMap.productItem }" />
							
							<label for="">업체상태 : </label>
							<webcmm:combo items="${companyStatusList}" type="select" name="companyStatusList" selected="${paramMap.companyStatusList}" />
							
							<label for="">분석 담당자 :</label>
							<webcmm:combo items="${analysisManagerList}" type="select" name="analysisManagerIdx" id="analysisManagerIdx" selected="${paramMap.analysisManagerIdx}" />
														
							<label for="">영업 담당자 : </label>
							<webcmm:combo items="${businessManagerList }" type="select" name="businessManagerIdx" selected="${paramMap.businessManagerIdx }" />
	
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
							<c:if test="${paramMap.action eq '/admin/analysis/company/soon/manage.do'}">
							<input type="hidden" name="mpEndYn" value="Y" />
							</c:if>
							<c:if test="${paramMap.action ne '/admin/analysis/company/soon/manage.do'}">
							[<label for="">종료 예정 업체 : </label>
							<input type="checkbox" name="mpEndYn" value="Y" <c:if test="${paramMap.mpEndYn eq 'Y'}">checked="checked"</c:if>/>]
							</c:if>
							[<label for="">특이 업체 : </label>
							<input type="checkbox" name="etcYn" value="Y" <c:if test="${paramMap.etcYn eq 'Y'}">checked="checked"</c:if>/>]			
							[<label for="">무정전 : </label>
							<input type="checkbox" name="check1_yn" value="Y" <c:if test="${paramMap.check1_yn eq 'Y'}">checked="checked"</c:if>/>]
							[<label for="">지중배전 : </label>
							<input type="checkbox" name="check3_yn" value="Y" <c:if test="${paramMap.check3_yn eq 'Y'}">checked="checked"</c:if>/>]
							[<label for="">고압가능 : </label>
							<input type="checkbox" name="check2_yn" value="Y" <c:if test="${paramMap.check2_yn eq 'Y'}">checked="checked"</c:if>/>]
							[<label for="">지중가능 : </label>
							<input type="checkbox" name="check4_yn" value="Y" <c:if test="${paramMap.check4_yn eq 'Y'}">checked="checked"</c:if>/>]
							<label for="">도내/관내 : </label>
							<select name="check56">
							<option value="">선택</option>
							<option value="56" ${paramMap.check56 eq '56' ? "selected":""} >모두</option>
							<option value="5" ${paramMap.check56 eq '5' ? "selected":""}>도내만</option>
							<option value="6" ${paramMap.check56 eq '6' ? "selected":""}>관내만</option>
							</select>
							&nbsp;<label for="">검색어 : </label>
							
							<webcmm:combo items="${searchTypeList }" type="select" name="searchType" selected="${paramMap.searchType }" />
							
							<input name="searchKeyword" type="text" style="width:180px;ime-mode:active;" value="${paramMap.searchKeyword }" />
	
							<span><a href="#" class="btn_go_search"><img src="${resourcePrefix}/images/common/an_btn_search.gif" align="absmiddle" alt="검색" /></a></span>
						</div>
	
						<div>
							<label for="server_seq"> 사용사이트:</label>
		                    <select name="server_seq" id="server_seq">
		                        <option value="" label="-선택-" />
		                        <option value="1" ${paramMap.server_seq eq '1' ? "selected":""}>미래입찰연구소</option>
								<option value="4" ${paramMap.server_seq eq '4' ? "selected":""}>비드컨트롤</option>
		                    </select>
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
							<a href="#" class="btn27 btnGreen27 btn_statistics"><span>현황</span></a>
							<a href="#" class="btn27 btnGray27 btn_excel_download"><span>엑셀편집</span></a>
							<a href="#" class="btn27 btnGray27 btn_word_download"><span>워드편집</span></a>
						</div>
						<div class="clear"></div>
						
						<table class="table01" width="100%">
							<caption>
								목록
							</caption>
							
							<colgroup>
								<col width="5%"/>
								<col width="10%"/>
								<col width="2%"/>
								<col width="5%"/>
								<col width="15%"/>
								<col width="5%"/>
								<col width="5%"/>
								<col width="4%"/>
								<col width="4%"/>
								<col width="7%"/>
								<col width="4%"/>
								<col width="4%"/>
								<col width="7%"/>
								<col width="7%"/>
								<col width="5%"/>
								<col width="15%"/>
							</colgroup>

							<thead>
								<tr>
									<th scope="col">번호</th>
									<th scope="col">업체명</th>
									<th scope="col">자동<br/>이관</th>
									<th scope="col">서류함</th>
									<th scope="col">면허(한도금액)</th>
									<th scope="col">지역</th>
									<th scope="col">관내</th>
									<th scope="col">업태</th>
									<th scope="col">특이사항</th>
									<th scope="col">분석담당자<br/>영업담당자</th>
									<th scope="col">낙찰</th>
									<th scope="col">종료일</th>
									<th scope="col">가입일</th>
									<th scope="col">마지막<br/>로그인</th>
									<th scope="col" title="최근한달전부터 전일까지"><!-- 로그인 -->투찰율</th>
									<th scope="col" class="bg">담당자 지정</th>
								</tr>
							</thead>

							<tbody>
								<c:choose>
									<c:when test="${!empty manageCompanyList }">
										<c:forEach var="manageCompany" items="${manageCompanyList }" varStatus="status">
											<tr>
												<td class="txt_pad" <c:if test="${manageCompany.serverSeq eq '4' and manageCompany.mpLevel eq '낙찰서비스'}">style="background-color: #FFB2D9"</c:if> <c:if test="${manageCompany.serverSeq eq '4' and manageCompany.mpLevel eq '분석서비스'}">style="background-color: lightgreen"</c:if> <c:if test="${manageCompany.serverSeq eq '4' and manageCompany.mpLevel eq '유료'}">style="background-color: #ABF200"</c:if>><asm.egov:pageItemNumber paginationInfo="${paginationInfo }" index="${status.index }" /></td>
												<td class="txt_pad blue bod_lk">
													<a href="/admin/analysis/company/manage/detail.do?mpNum=${manageCompany.mpNum}&serverSeq=${manageCompany.serverSeq}" target="blank">
													<c:choose>
														<c:when test="${manageCompany.mpFlag eq 0}">
															<span class="gray">${manageCompany.mpCName}</span>
														</c:when>
														<c:when test="${manageCompany.mpFlag eq 1}">
															<span class="blue">${manageCompany.mpCName}</span>
														</c:when>
														<c:when test="${manageCompany.mpFlag eq 2}">
															<span class="brown">${manageCompany.mpCName}</span>
														</c:when>
														<c:when test="${manageCompany.mpFlag eq 3}">
															<span class="red">${manageCompany.mpCName}</span>
														</c:when>
														<c:when test="${manageCompany.mpFlag eq 4}">
															<span class="green">${manageCompany.mpCName}</span>
														</c:when>
														<c:when test="${manageCompany.mpFlag eq 5}">
															<span class="bora2">${manageCompany.mpCName}</span>
														</c:when>
														<c:otherwise>
														${manageCompany.mpCName}
														</c:otherwise>
													</c:choose>
													</a>
												</td>
												<td class="txt_pad"><c:if test="${manageCompany.autoMove eq 'Y'}"><font color='red'>√</font></c:if></td>
												<td class="txt_pad">
													<c:if test="${!empty manageCompany.totalMyboxCnt}">
														<a href="javascript:goFrontMyboxBidroom(${manageCompany.mpNum },${manageCompany.serverSeq})">
															<font color="black">${manageCompany.totalMyboxCnt}</font> 
															/<font color="blue">${manageCompany.priceChkCnt}</font>
															:<font color="red">${manageCompany.memoChkCnt}</font>
														</a>
													</c:if>
												</td>
												<td class="txt_pad">${manageCompany.licenseInfo}</td>
												<td class="txt_pad">${manageCompany.sido}</td>
												<td class="txt_pad">${manageCompany.gugun}</td>
												<td class="txt_pad">${manageCompany.mpCKindType}</td>
												<td class="txt_pad">${manageCompany.isWomen }</td>
												<td class="txt_pad">
													${manageCompany.analysisManagerName }
													<br/>/ ${manageCompany.salesManagerName }
												</td>
												<td class="txt_pad">
													<c:if test="${!empty manageCompany.bidCnt && manageCompany.bidCnt gt 0}">
														${manageCompany.bidCnt}회
													</c:if>
												</td>
												<td class="txt_pad">
													<c:if test="${!empty manageCompany.endDay }">
														${manageCompany.endDay}일
													</c:if>
												</td>
												<td class="txt_pad">
													<%-- <mr:formatDate type="integer" value="${manageCompany.mpLCall }" view="simple" default="-"/> --%>
													${manageCompany.mpFDate}
												</td>
												<td class="txt_pad">
													<fmt:formatDate value="${now}" pattern="yyyy-MM-dd" var="nyear1"/>
													<mr:formatDate type="integer" value="${manageCompany.mpLLogin }" view="nowDate" var="nyear2"/>
													<c:choose>
														<c:when test="${nyear1 eq nyear2}">
															<font color="blue"><mr:formatDate type="integer" value="${manageCompany.mpLLogin }" view="simple" default="-"/></font>	
														</c:when>
														<c:otherwise>
															<mr:formatDate type="integer" value="${manageCompany.mpLLogin }" view="simple" default="-"/>
														</c:otherwise>
													</c:choose>
												</td>
												<td class="txt_pad"><%-- ${manageCompany.mpLoginNum} --%>${manageCompany.tRate}</td>
												<td class="txt_pad">
													<webcmm:combo items="${analysisManagerSelectList }" type="select" name="analysisManagerIdx2" selected="${manageCompany.analysisManagerIdx }" />
													<input type="button" value="변경" class="btn_change_analysis_manager" asm-data="mpNum=${manageCompany.mpNum }" />
												</td>
											</tr>
										</c:forEach>
									</c:when>
									<c:otherwise>
										<tr>
											<td class="txt_pad" colspan="16">데이터가 없습니다.</td>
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
	
	//$('#analysisManagerIdx option:eq(0)').replaceWith("<option value='0000'>전체</option>");
	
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
	
	// 현황버튼 바인딩
	$('.btn_statistics').bind('click', function(e) {
		e.preventDefault();
		var callUrl = '/admin/member/licenseList.do?idx='+${adminStaff.idx};
		ASM.send(callUrl, 'post', '_blank');
	});
	
	// 나의 입찰실 > 투찰실 바로가기 버튼 바인딩
	$('.btn_go_front_mybox_bidroom').bind('click', function(e) {
		e.preventDefault();
		
		var data = $(this).attr('asm-data');
		var mpNum = ASM.getParameter('mpNum', data);
		var serverSeq = ASM.getParameter('serverSeq', data);
		
		// 나의 입찰실 > 투찰실 이동
		AdminFrontLink.myBoxBidRoomList(mpNum,serverSeq);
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