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

				<form name="searchForm" id="searchForm" method="get" action="/admin/analysis/successbid/status.do">
					<input type="hidden" name="pageIndex" id="pageIndex" value="${paramMap.pageIndex }" />
					<input type="hidden" name="seq" id="seq"  />
				
					<!--[Search area]-->
					<div class="search_box">
	
						<div style="margin-bottom:10px;">
	
							<label for="">공고 타입 : </label>
							<select name="">
								<option value="">시설</option>
							</select>
							<label for="analysisManagerNm">분석 담당자 : </label>
							<select name="analysisManagerNm" id="analysisManagerNm">
								<c:forEach var="analysisManager" items="${analysisManagerList }" varStatus="status" >
									<option value="${analysisManager.name }" <c:if test="${analysisManager.name eq paramMap.analysisManagerNm }">selected</c:if>>${analysisManager.name }</option>
								</c:forEach>
							</select>
							<label for="businessManagerNm">영업 담당자 : </label>
							<select name="businessManagerNm" id="businessManagerNm">
							    <option value="" label="전체" />
								<c:forEach var="businessManager" items="${staffList}" varStatus="status" >
									<option value="${businessManager.name }" <c:if test="${businessManager.name eq paramMap.businessManagerNm }">selected</c:if>>${businessManager.name }</option>
								</c:forEach>
							</select>
							<c:if test="${adminStaff.idx eq '239'}">
							<label for="caseCode">자동방법 : </label>
							<select name="caseCode" id="caseCode">
							    <option value="" label="전체" />
							    <option value="BP" label="기본관내" <c:if test="${paramMap.caseCode eq 'BP'}">selected</c:if>/>
							    <option value="L2" label="경쟁률관내" <c:if test="${paramMap.caseCode eq 'L2'}">selected</c:if>/>
								<option value="BPN" label="(주력)기본관내" <c:if test="${paramMap.caseCode eq 'BPN'}">selected</c:if>/>
								<option value="A" label="알파비" <c:if test="${paramMap.caseCode eq 'A'}">selected</c:if>/>
								<option value="A2" label="알파원" <c:if test="${paramMap.caseCode eq 'A2'}">selected</c:if>/>
								<option value="AL" label="알파원(고액)" <c:if test="${paramMap.caseCode eq 'AL'}">selected</c:if>/>
								<option value="A1" label="예가" <c:if test="${paramMap.caseCode eq 'A1'}">selected</c:if>/>
							</select>
							<label for="">지역 : </label>
							<webcmm:combo items="${local1List }" type="select" name="local1" id="local1" selected="${paramMap.local1 }" />
							
							<c:if test="${!empty local2List }">
								<webcmm:combo items="${local2List }" type="select" name="local2" id="local2" selected="${paramMap.local2 }" />
							</c:if>
							</c:if>
	
							<label for="license">종목 : </label>
							<select name="license" id="license">
								<c:forEach var="license" items="${licenseList }" varStatus="status" >
									<option value="${license.code }" <c:if test="${license.code eq paramMap.license }">selected</c:if> ${(4999>=license.code and license.code >= 4989) or (6203>=license.code and license.code >=6201) ? 'style="color:red"':''}>${license.name }</option>
								</c:forEach>
							</select>
							
							<label for="server_seq"> 사용사이트:</label>
		                    <select name="server_seq" id="server_seq" onchange="goSuccessBidList(1);">
		                        <option value="" label="-전체-" />
		                        <option value="1" ${paramMap.server_seq eq '1' ? "selected":""}>미래입찰연구소</option>
								<option value="4" ${paramMap.server_seq eq '4' ? "selected":""}>비드컨트롤</option>
		                    </select>
	
						</div>
	
						<div>
							
							<label for="">기간 : </label>
							
							<webcmm:combo items="${searchTimeList }" type="select" id="searchTime" name="searchTime" selected="${paramMap.searchTime }"/>
							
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
								검색건수 : <fmt:formatNumber value="${paginationInfo.totalRecordCount }" pattern="#,###" /> 건, 낙찰 총계 : <fmt:formatNumber value="${paramMap.totalPrice}" pattern="#,###" /> 원
								<c:if test="${adminStaff.partNum eq '13' or adminStaff.idx eq '3' or adminStaff.idx eq '4' or adminStaff.idx eq '74'}">(&nbsp;자동 건수 : <fmt:formatNumber value="${paramMap.autoPriceCnt}" pattern="#,###" /> 건, 총계 : <fmt:formatNumber value="${paramMap.autoPrice}" pattern="#,###" /> 원&nbsp;/
								&nbsp;수동 건수 : <fmt:formatNumber value="${paramMap.adminPriceCnt}" pattern="#,###" /> 건, 총계 : <fmt:formatNumber value="${paramMap.adminPrice}" pattern="#,###" /> 원)
								</c:if>
							</div>
							
							<div class="fr" style="margin-bottom:10px; padding-right:10px;">
	
								<webcmm:combo items="${recordCountPerPageList }" type="select" name="recordCountPerPage" selected="${paramMap.recordCountPerPage }" />
								<a href="#" class="btn27 btnGray27 btn_insert_successbid_status" ><span>등록</span></a>
							</div>
							<div class="clear"></div>
							
							<table class="table01" width="100%">
	
								<colgroup>
									<col width="5%"/>
									<col width="15%"/>
									<col width="10%"/>
									<col width="10%"/>
									<col width="8%"/>
									<col width="12%"/>
									<col width="10%"/>
									<col width="10%"/>
									<col width="10%"/>
									<col width="10%"/>
								</colgroup>
	
								<caption>
									목록
								</caption>
	
								<thead>
									<tr>
										<th scope="col">번호</th>
										<th scope="col">업체명</th>
										<th scope="col">면허</th>
										<th scope="col">지역</th>
										<th scope="col">낙찰일시</th>
										<th scope="col">공고번호</th>
										<th scope="col">낙찰가</th>
										<th scope="col">분석담당자</th>
										<th scope="col">영업담당자</th>
										<th scope="col" class="bg">관리</th>
									</tr>
								</thead>
	
								<tbody>
									<c:set var="subTotal" value="0" />
									<c:choose>
										<c:when test="${!empty successBidStatusList }">
											<c:forEach var="successBidStatus" items="${successBidStatusList }" varStatus="status">
												<tr>
													<td class="txt_pad" <c:if test="${successBidStatus.serverSeq eq '4'}">style="background-color: #FFB2D9"</c:if>><asm.egov:pageItemNumber paginationInfo="${paginationInfo }" index="${status.index }" /></td>
													<td class="txt_pad">
													<c:choose>
														<c:when test="${successBidStatus.mpFlag eq 0}">
															<span class="gray">${successBidStatus.companyName }</span>
														</c:when>
														<c:when test="${successBidStatus.mpFlag eq 1}">
															<span class="blue">${successBidStatus.companyName }</span>
														</c:when>
														<c:when test="${successBidStatus.mpFlag eq 2}">
															<span class="brown">${successBidStatus.companyName }</span>
														</c:when>
														<c:when test="${successBidStatus.mpFlag eq 3}">
															<span class="red">${successBidStatus.companyName }</span>
														</c:when>
														<c:when test="${successBidStatus.mpFlag eq 4}">
															<span class="green">${successBidStatus.companyName }</span>
														</c:when>
														<c:otherwise>
														${successBidStatus.companyName }
														</c:otherwise>
													</c:choose>
													</td>
													<td class="txt_pad">${successBidStatus.license }</td>
													<td class="txt_pad">${successBidStatus.local }</td>
													<td class="txt_pad">${successBidStatus.nakchalDate }</td>
													<td class="txt_pad">${successBidStatus.noticeNumber }</td>
													<td class="txt_pad txt_r" style="word-break:normal;word-wrap:normal">
													    <c:if test="${adminStaff.partNum ne '12'}">
													    <c:if test="${successBidStatus.prCheck eq 'Y'}"><font color="red">(고정)</font></c:if>
													    </c:if>
													    <c:if test="${(adminStaff.partNum ne '12') and (!empty successBidStatus.myboxNum)}">
													    	<c:choose>
													    	<c:when test="${successBidStatus.caseCode eq 'A1'}"><font color="green">√</font></c:when>
													    	<c:when test="${successBidStatus.caseCode eq 'A3' or successBidStatus.caseCode eq 'A2' or successBidStatus.caseCode eq 'AL'}"><font color="red">√</font></c:when>
													    	<c:when test="${successBidStatus.caseCode eq 'CN'}"><font color="black">√</font></c:when>
													    	<c:when test="${!empty successBidStatus.caseCode}"><font color="blue">√</font></c:when>
													    	</c:choose>
													    </c:if>
													    <c:if test="${adminStaff.idx eq '199' and empty successBidStatus.myboxNum}">
													    	<c:if test="${successBidStatus.autoCnt > 0}">(${successBidStatus.mbNum})√</c:if>
													    </c:if>
														<c:set var="subTotal" value="${subTotal+successBidStatus.nakchalPrice}" />
														<fmt:formatNumber value="${successBidStatus.nakchalPrice }" pattern="#,###" />
													</td>
													<td class="txt_pad">${successBidStatus.bidManager }</td>
													<td class="txt_pad">${successBidStatus.mpBidinManager }</td>
													<td class="txt_pad">
														<a href="#" class="btn_update_successbid_status" asm-data="seq=${successBidStatus.seq }">[수정]</a>
														<a href="#" class="btn_del_successbid_status" asm-data="seq=${successBidStatus.seq }">[삭제]</a>
													</td>
												</tr>
											</c:forEach>
										</c:when>
										<c:otherwise>
											<tr>
												<td class="txt_pad" colspan="10">데이터가 없습니다.</td>
											</tr>
										</c:otherwise>
									</c:choose>
								</tbody>
								<tfoot>
									<tr>
										<td class="txt_pad"></td>
										<td class="txt_pad"></td>
										<td class="txt_pad"></td>
										<td class="txt_pad"></td>
										<td class="txt_pad"></td>
										<td class="txt_pad txt_r" style="font-weight: bold;">총 계 :</td>
										<td class="txt_pad txt_r" style="font-weight: bold;">
											<fmt:formatNumber value="${paramMap.totalPrice}" pattern="#,###" />
										</td>
										<td class="txt_pad"></td>
										<td class="txt_pad"></td>
										<td class="txt_pad"></td>
									</tr>
								</tfoot>
	
							</table>
	
						</div>
						<!--[Table content area end]-->
	
						<!--[Paging]-->
						<div style="width:300px; padding-top:10px; margin:auto;">
							<ui:pagination paginationInfo = "${paginationInfo}" type="admin" jsFunction="goSuccessBidList"/>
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
		ASM.ajax.get('/common/code/local/sigungu2.json', {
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
		goSuccessBidList(1);
	});
	
	// 검색 키워드 바인딩
	$('input[name=searchKeyword]').bind('keydown', function(e) {
		if (e.keyCode == 13) {
			goSuccessBidList(1);
		}
	});
	
	// 수정 버튼 클릭 바인딩
	$('.btn_update_successbid_status').bind('click', function(e) {
		if('${adminStaff.idx}'==151||'${adminStaff.idx}'==147||'${adminStaff.idx}'==199||'${adminStaff.idx}'==194||'${adminStaff.idx}'==188||'${adminStaff.idx}'==4||'${adminStaff.idx}'==3||'${adminStaff.idx}'==274||'${adminStaff.idx}'==299||'${adminStaff.idx}'==300||'${adminStaff.idx}'==306){
		e.preventDefault();

		var data = $(this).attr('asm-data');
		var seq = ASM.getParameter('seq', data);

		var callUrl = '/admin/analysis/successbid/status/form.do';
		$('#seq').val(seq);
		$('#searchForm').attr('action',callUrl);
		$('#searchForm').submit();
		}else{
			alert("등록 권한이 없습니다.");
			return;
		}
		
	});
	
	//등록버튼 클릭 바인딩
	$('.btn_insert_successbid_status').bind('click', function(e) {
		if('${adminStaff.idx}'==294||'${adminStaff.idx}'==274||'${adminStaff.idx}'==275||'${adminStaff.idx}'==199||'${adminStaff.idx}'==239||'${adminStaff.idx}'==4||'${adminStaff.idx}'==3||'${adminStaff.idx}'==299||'${adminStaff.idx}'==300||'${adminStaff.idx}'==306){
		e.preventDefault();
		var callUrl = '/admin/analysis/successbid/status/form.do';
		//ASM.send(callUrl, 'post');
		$('#searchForm').attr('action',callUrl);
		$('#searchForm').submit();
		}else{
			alert("등록 권한이 없습니다.");
			return;
		}
	});
	
	
	// 삭제 버튼 바인딩
	$('.btn_del_successbid_status').bind('click', function(e) {
		if('${adminStaff.idx}'==151||'${adminStaff.idx}'==147||'${adminStaff.idx}'==199||'${adminStaff.idx}'==194||'${adminStaff.idx}'==188||'${adminStaff.idx}'==239||'${adminStaff.idx}'==4||'${adminStaff.idx}'==3||'${adminStaff.idx}'==5||'${adminStaff.idx}'==274||'${adminStaff.idx}'==299||'${adminStaff.idx}'==300||'${adminStaff.idx}'==306){
		e.preventDefault();

		var data = $(this).attr('asm-data');
		var seq = ASM.getParameter('seq', data);

		ASM.ajax.post('/admin/analysis/successbid/status/delete.json', {
			data : {
				seq : seq
			},
			before : function() {
				return confirm('삭제 하시겠습니까?');
			},
			success : function(data, process) {
				ASM.reload();
			}
		});
		}else{
			alert("등록 권한이 없습니다.");
			return;
		}
	});
});

function goSuccessBidList(pageIndex) {
	$('#pageIndex').val(pageIndex);
	$('#searchForm').submit();
}
</script>

</body>
</html>