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

				<form name="searchForm" id="searchForm" method="get" action="/admin/analysis/bidprice/first.do">
					<input type="hidden" name="pageIndex" id="pageIndex" value="${paramMap.pageIndex }" />
					<input type="hidden" name="phoneStr" id="phoneStr" value="01072076424,01094853887,01022759587,01079198884,01022051415"/>
				
					<!--[Search area]-->
					<div class="search_box">
	
						<div style="margin-bottom:10px;">
	
							<label for="">분석 담당자 : </label>
							<select name="analysisManagerIdx">
								<c:forEach var="analysisManager" items="${analysisManagerList}" varStatus="status" >
									<c:if test="${analysisManager.code ne '223'}">
									<option value="${analysisManager.code}" <c:if test="${analysisManager.code eq paramMap.analysisManagerIdx}">selected</c:if>>${analysisManager.name}</option>
									</c:if>
								</c:forEach>
							</select>
	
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
							<label for="server_seq"> 사용사이트:</label>
		                    <select name="server_seq" id="server_seq" onchange="goFirstBidPriceList(1);">
		                        <option value="" label="-전체-" />
		                        <option value="1" ${paramMap.server_seq eq '1' ? "selected":""}>미래입찰연구소</option>
								<option value="4" ${paramMap.server_seq eq '4' ? "selected":""}>비드컨트롤</option>
		                    </select>
						</div>
	
						<div>
							
							<label for="">기간 : </label>
							
<!-- 							<select name=""> -->
<!-- 								<option value="">등록마감</option> -->
<!-- 								<option value="">투찰마감</option> -->
<!-- 								<option value="">개찰일시</option> -->
<!-- 							</select> -->
							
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
								총 : <fmt:formatNumber value="${paginationInfo.totalRecordCount }" pattern="#,###" /> 건
							</div>
							
							<div class="fr" style="margin-bottom:10px; padding-right:10px;">
								<c:if test="${paramMap.vipTest ne 'vipTest'}">
								<a href="#" class="btn27 btnGreen27 btn_go_nobid_status" ><span>미낙찰등록</span></a>
								<a href="#" class="btn27 btnGray27 btn_go_successbid_status" ><span>낙찰등록</span></a>
								</c:if>
<%-- 								<webcmm:combo items="${recordCountPerPageList }" type="select" name="recordCountPerPage" selected="${paramMap.recordCountPerPage }" /> --%>
							
							</div>
							<div class="clear"></div>
							
							<table class="table01" width="100%">
	
								<caption>
									목록
								</caption>
	
								<thead>
									<tr>
										<th scope="col" width="30">번호</th>
										<th scope="col">업체명</th>
										<th scope="col">낙찰업체명</th>
										<th scope="col">면허</th>
										<th scope="col">지역</th>
										<th scope="col">도내</th>
										<th scope="col">입찰일시</th>
										<th scope="col">공고번호</th>
										<th scope="col">낙찰하한가</th>
										<th scope="col">낙찰가</th>
										<th scope="col">제시가격</th>
										<th scope="col">가격편차</th>
										<th scope="col">분석담당자</th>
										<th scope="col">영업담당자</th>
										<th scope="col" class="bg" width="30">금액확인</th>
									</tr>
								</thead>
								<tbody>
									<c:choose>
										<c:when test="${!empty firstBidPriceList }">
											<c:forEach var="firstBidPrice" items="${firstBidPriceList }" varStatus="status">
												<tr <c:if test="${firstBidPrice.nakchalCnt > 0}">style="background-color:#fff4cb"</c:if>>
													<td class="txt_pad" <c:if test="${firstBidPrice.serverSeq eq '4'}">style="background-color: #FFB2D9"</c:if>>
														<mr:formatDate type="long" value="${firstBidPrice.openBidTime }" pattern="yyyy-MM-dd" var="nakchalDate"/>
														<input type="checkbox" name="nackChalData"  value="mpNum=${firstBidPrice.mpNum}&companyName=${firstBidPrice.mpCName}&license=${firstBidPrice.licenseName }&local=${firstBidPrice.localName }&nakchalDate=${nakchalDate }&noticeNumber=${firstBidPrice.noticeNumber }&nakchalPrice=${firstBidPrice.resultPrice }&keyBaseTable=${firstBidPrice.number }&bidManager=${firstBidPrice.analysisManagerName}&mpBidinManager=${firstBidPrice.salesManagerName }&mpServerSeq=${firstBidPrice.serverSeq}&mbPrice=${firstBidPrice.mbPrice}&saleTel=${firstBidPrice.salesManagerTel}" />
													<c:if test="${firstBidPrice.nakCnt >= 1}"><font color="red">√</font></c:if>
													</td>
													<td class="txt_pad">
														<a href="#" class="blue btn_go_analysis_company_detail" asm-data="mpNum=${firstBidPrice.mpNum }" >
														<c:choose>
														<c:when test="${firstBidPrice.mpFlag eq 0}">
															<span class="gray">${firstBidPrice.mpCName}</span>
														</c:when>
														<c:when test="${firstBidPrice.mpFlag eq 1}">
															<span class="blue">${firstBidPrice.mpCName}</span>
														</c:when>
														<c:when test="${firstBidPrice.mpFlag eq 2}">
															<span class="brown">${firstBidPrice.mpCName}</span>
														</c:when>
														<c:when test="${firstBidPrice.mpFlag eq 3}">
															<span class="red">${firstBidPrice.mpCName}</span>
														</c:when>
														<c:when test="${firstBidPrice.mpFlag eq 4}">
															<span class="green">${firstBidPrice.mpCName}</span>
														</c:when>
														<c:when test="${firstBidPrice.mpFlag eq 5}">
															<span class="bora2">${firstBidPrice.mpCName}</span>
														</c:when>
														<c:otherwise>
														${firstBidPrice.mpCName}
														</c:otherwise>
													</c:choose>
														</a>
													</td>
													<td class="txt_pad">
														${firstBidPrice.companyName }
														<br/>${firstBidPrice.companyNumber }
													</td>
													<td class="txt_pad">${firstBidPrice.licenseName }</td>
													<td class="txt_pad">${firstBidPrice.localName }</td>
													<td class="txt_pad">${firstBidPrice.sido }</td>
													<td class="txt_pad">
														<mr:formatDate type="long" value="${firstBidPrice.openBidTime }" view="simple" default="-"/>
													</td>
													<td class="txt_pad" style="word-break:normal;word-wrap:normal">
														<a href="#" class="blue btn_go_front_successbid_detail" asm-data="number=${firstBidPrice.number }">
															${firstBidPrice.noticeNumber }<c:if test="${!empty firstBidPrice.noticeChasu }">-${firstBidPrice.noticeChasu }</c:if>
														</a>
													</td>
													<td class="txt_pad" style="word-break:normal;word-wrap:normal">
														<c:choose>
															<c:when test="${firstBidPrice.costPriceYn eq 'Y'}"><fmt:formatNumber value="${firstBidPrice.limitCostPrice}" pattern="#,###" /></c:when>
															<c:otherwise><fmt:formatNumber value="${firstBidPrice.limitPrice }" pattern="#,###" /></c:otherwise>
														</c:choose>
													</td>
													<td class="txt_pad" style="word-break:normal;word-wrap:normal"><fmt:formatNumber value="${firstBidPrice.resultPrice }" pattern="#,###" /></td>
													<td class="txt_pad" style="word-break:normal;word-wrap:normal">
													<c:choose>
														<c:when test="${paramMap.vipTest eq 'vipTest'}">
														<fmt:formatNumber value="${firstBidPrice.mbTprice }" pattern="#,###" />
														</c:when>
														<c:otherwise>
															<!-- 2023.10.10 제시가격 없을시 = 0  메모띄우는 기능 추가 -->
															<c:choose>
																<c:when test="${firstBidPrice.mbPrice eq '0'}">														
																	<!-- ${fn:replace(firstBidPrice.mbMemo,' ','<br>')} -->
																	${firstBidPrice.mbMemo }											
																</c:when>
																<c:otherwise>
																	<fmt:formatNumber value="${firstBidPrice.mbPrice }" pattern="#,###" />
																</c:otherwise>
															</c:choose>
														</c:otherwise>
													</c:choose>
													</td>
													<td class="txt_pad">
													    <c:choose>
															<c:when test="${paramMap.vipTest eq 'vipTest'}">
																<fmt:formatNumber var="priceInterval" value="${firstBidPrice.resultPrice - firstBidPrice.mbTprice}" pattern="#,###" />
																<c:choose>
																	<c:when test="${firstBidPrice.mpBusyNum2 eq firstBidPrice.companyNumber}">
																		<c:choose>
																			<c:when test="${empty firstBidPrice.mbTprice or firstBidPrice.mbTprice eq 0 }">
																				<font color="blue"><strong>${firstApprox.analysisManagerName }</strong></font>
																			</c:when>
																			<c:when test="${firstBidPrice.resultPrice eq firstBidPrice.mbTprice }">
																				<font color="red"><strong>낙찰</strong><br/>(${priceInterval })</font>
																				<br/><font color="blue"><strong>${firstApprox.analysisManagerName }</strong></font>
																			</c:when>
																			<c:otherwise>
																				<font color="green"><strong>낙찰</strong><br/>(${priceInterval })</font>
																				<br/><font color="blue"><strong>${firstApprox.analysisManagerName }</strong></font>
																			</c:otherwise>
																		</c:choose>
																	</c:when>
																	<c:otherwise>
																		<c:choose>
																			<c:when test="${firstBidPrice.resultPrice eq firstBidPrice.mbTprice}" >
																				<font color="red"><strong>동가</strong><br/>(${priceInterval })</font>
																				<br/><font color="blue"><strong>${firstApprox.analysisManagerName }</strong></font>
																			</c:when>
																			<c:otherwise>
																			    <c:if test="${!empty firstBidPrice.mbTprice}">
																			    ${priceInterval}
																			    </c:if>
																				<br/><font color="blue"><strong>${firstApprox.analysisManagerName }</strong></font>
																			</c:otherwise>
																		</c:choose>
																	</c:otherwise>
																</c:choose>
															</c:when>
															<c:otherwise>
																<fmt:formatNumber var="priceInterval" value="${firstBidPrice.resultPrice - firstBidPrice.mbPrice }" pattern="#,###" />																
																<c:choose>
																	<c:when test="${firstBidPrice.mpBusyNum2 eq firstBidPrice.companyNumber}">
																		<c:choose>
																			<c:when test="${firstBidPrice.mbPrice eq 0 }">
																				<font color="blue"><strong>${firstApprox.analysisManagerName }</strong></font>
																			</c:when>
																			<c:when test="${firstBidPrice.resultPrice eq firstBidPrice.mbPrice }">
																				<font color="red"><strong>낙찰</strong><br/>(${priceInterval })</font>
																				<br/><font color="blue"><strong>${firstApprox.analysisManagerName }</strong></font>
																			</c:when>
																			<c:otherwise>
																				<font color="green"><strong>낙찰</strong><br/>(${priceInterval })</font>
																				<br/><font color="blue"><strong>${firstApprox.analysisManagerName }</strong></font>
																			</c:otherwise>
																		</c:choose>
																	</c:when>
																	<c:otherwise>
																		<c:choose>
																			<c:when test="${firstBidPrice.resultPrice eq firstBidPrice.mbPrice}" >
																				<font color="red"><strong>동가</strong><br/>(${priceInterval })</font>
																				<br/><font color="blue"><strong>${firstApprox.analysisManagerName }</strong></font>
																			</c:when>
																			<c:otherwise>
																				${priceInterval }
																				<br/><font color="blue"><strong>${firstApprox.analysisManagerName }</strong></font>
																			</c:otherwise>
																		</c:choose>
																	</c:otherwise>
																</c:choose>
															</c:otherwise>
														</c:choose>
													</td>
													<td class="txt_pad">
														${firstBidPrice.analysisManagerName }
													</td>
													<td class="txt_pad">${firstBidPrice.salesManagerName }</td>
													<%-- <td class="txt_pad">${firstBidPrice.winCnt }</td> --%>
													<td class="txt_pad">${firstBidPrice.mbChkprice>0?"O":"X"}</td>
												</tr>
											</c:forEach>
										</c:when>
										<c:otherwise>
											<tr>
												<td class="txt_pad" colspan="15">데이터가 없습니다.</td>
											</tr>
										</c:otherwise>
									</c:choose>
								</tbody>
	
							</table>
	
						</div>
						<!--[Table content area end]-->
	
						<!--[Paging]-->
						<div style="width:300px; padding-top:10px; margin:auto;">
							<ui:pagination paginationInfo = "${paginationInfo}" type="admin" jsFunction="goFirstBidPriceList"/>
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
		goFirstBidPriceList(1);
	});
	
	// 검색 키워드 바인딩
	$('input[name=searchKeyword]').bind('keydown', function(e) {
		if (e.keyCode == 13) {
			goFirstBidPriceList(1);
		}
	});
	
	// 사용자 개찰공고 상세 바로가기 버튼 바인딩
	$('.btn_go_front_successbid_detail').bind('click', function(e) {
		e.preventDefault();
		
		var data = $(this).attr('asm-data');
		var number = ASM.getParameter('number', data);
		
		// 관리자로 사용자 개찰공고 상세 이동
		AdminFrontLink.successBidDetail(number);
	});
	
	// 분석업체 상세 바로가기 버튼 바인딩
	$('.btn_go_analysis_company_detail').bind('click', function(e) {
		e.preventDefault();
		
		var data = $(this).attr('asm-data');
		var mpNum = ASM.getParameter('mpNum', data);
		
		// 분석업체 상세 이동
		AdminLink.analysisCompanyDetail(mpNum);
	});

	//번호 클릭시 낙찰현황에 자동 등록
	$('.btn_go_successbid_status').bind('click', function(e) {
		if('${adminStaff.idx}'==274||'${adminStaff.idx}'==271||'${adminStaff.idx}'==199||'${adminStaff.idx}'==239||'${adminStaff.idx}'==4||'${adminStaff.idx}'==3||'${adminStaff.idx}'==300||'${adminStaff.idx}'==299||'${adminStaff.idx}'==306){
		e.preventDefault();
		
		var checkCount = $('input:checkbox[name="nackChalData"]:checked').length;
		if(checkCount == 0){
			alert('낙찰등록할 내용을 선택하세요. ');
			return false;
		}
		
		//영업자번호 추가, 2023-5-18
		var data = $('input:checkbox[name="nackChalData"]:checked').val();
		$('#phoneStr').val($('#phoneStr').val()+","+ASM.getParameter('saleTel', data));
		
		/*
		var data = $(this).attr('asm-data');
		var mpNum = ASM.getParameter('mpNum', data);
		var companyName = ASM.getParameter('companyName', data);
		var license = ASM.getParameter('license', data);
		var local = ASM.getParameter('local', data);
		var nakchalDate = ASM.getParameter('nakchalDate', data);
		var noticeNumber = ASM.getParameter('noticeNumber', data);
		var nakchalPrice = ASM.getParameter('nakchalPrice', data);
		var keyBaseTable = ASM.getParameter('keyBaseTable', data);
		var bidManager = ASM.getParameter('bidManager', data);
		var mpBidinManager = ASM.getParameter('mpBidinManager', data);
		*/
		
		//등록처리
		ASM.ajax.post('/admin/analysis/successbid/status/insert.json', {
			/*
			data : {
				mpNum : mpNum
				,companyName : companyName
				,license :license
				,local : local
				,nakchalDate : nakchalDate
				,noticeNumber : noticeNumber
				,nakchalPrice : nakchalPrice
				,keyBaseTable : keyBaseTable
				,bidManager : bidManager
				,mpBidinManager : mpBidinManager
			},*/
			formSelector : '#searchForm',
			before : function() {
  				return confirm('낙찰 등록 하시겠습니까?');
  			},
			success : function(data, processResult) {
				$('#searchForm').submit();
			}
		});
		}else{
			alert("등록 권한이 없습니다.");
			return;
		}
	});
	
	//미낙찰등록
	$('.btn_go_nobid_status').bind('click', function(e) {
		if('${adminStaff.partNum}'==2||'${adminStaff.partNum}'==13){
			e.preventDefault();
			
			var checkCount = $('input:checkbox[name="nackChalData"]:checked').length;
			if(checkCount == 0){
				alert('미낙찰 등록할 내용을 선택하세요. ');
				return false;
			}
			
			//영업자번호 추가, 2023-5-18
			var data = $('input:checkbox[name="nackChalData"]:checked').val();
			$('#phoneStr').val($('#phoneStr').val()+","+ASM.getParameter('saleTel', data));
			
			//등록처리
			ASM.ajax.post('/admin/analysis/successbidno/status/insert.json', {
				formSelector : '#searchForm',
				before : function() {
	  				return confirm('미낙찰 등록 하시겠습니까?');
	  			},
				success : function(data, processResult) {
					$('#searchForm').submit();
				}
			});
			}else{
				alert("등록 권한이 없습니다.");
				return;
			}
	});
});

function goFirstBidPriceList(pageIndex) {
	$('#pageIndex').val(pageIndex);
	if("${paramMap.vipTest}"=="vipTest"){
		$('#searchForm').attr("action","/admin/analysis/bidprice/Tfirst.do");
	}else{
		$('#searchForm').attr("action","/admin/analysis/bidprice/first.do");
	}
	$('#searchForm').submit();
}
</script>

</body>
</html>