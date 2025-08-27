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

	<!--[Content]-->
	<div id="content" class="Middle print_target">

		<%-- <div style="margin-bottom:10px;">
			<table width="100%">

				<tbody>
					<tr>
						<td width="180"><img src="${resourcePrefix}/images/04mybidroom/mr_title_mybidroom01.gif" alt="나의입찰실" /></td>
						<td class="Sub_body013" align="right">

							<div class="Sub_body015 fr">
								나의입찰실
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
                <p class="tit">나의입찰실</p>
        	</div>
            <p class="left_bg"></p>
        	<p class="right_bg"></p>
        </div> <!-- //sub_visual -->

		<div class="navi">
        	<div class="navi_box">
            	<p>Home&nbsp;&nbsp;>&nbsp;&nbsp;나의입찰실&nbsp;&nbsp;>&nbsp;&nbsp;내입찰결과</p>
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

							<!-- 탭영역 -->
							<jsp:include page="./include/myBidTab.jsp" >
								<jsp:param name="tabType" value="result" />
							</jsp:include>

							<!--[검색정보 안내]-->
							<div class="div_margin14">

								<div class="content_ico_div3 div_margin10 tb_left">
									<%-- <span class="fb">총</span> <span class="blue2"><fmt:formatNumber value="${paginationInfo.totalRecordCount }" pattern="#,###" /></span> 건 --%>
									총  <strong><fmt:formatNumber var="totCnt" value="${paginationInfo.totalRecordCount }" pattern="#,###" /></strong> 건
								</div>

							</div>
							<!--[검색정보 안내 end]-->

							<!--[조건검색]-->
							<div class="div_margin14 tb_top">
				
								<form name="searchForm" id="searchForm" method="post" action="/mybox/result.do">
									<input type="hidden" name="excelYn" id="excelYn" value="N"/>
									<input type="hidden" name="printYn" id="printYn" value="N"/>
									<input type="hidden" name="pageIndex" id="pageIndex" value="${paramMap.pageIndex }" />
									
									<div class="fl">
										<!-- <span class="div_margin"> -->
										<span>
											<webcmm:combo items="${searchTimeTypeList }" type="select" name="searchTimeType" id="searchTimeType" selected="${paramMap.searchTimeType }" />
										</span>
	
										<!-- <span class="div_margin"> -->
										<span>
										
											<webcmm:combo items="${searchTimePeriodList }" type="select" name="searchTime" id="searchTime" selected="${paramMap.searchTime}" />
										</span>
	
										<!-- <span class="div_margin"> -->
										<span>
											<input name="startTimeInfo" type="text" id="startTimeInfo" style="width:80px;" value="${paramMap.startTimeInfo }" />
											<a href="#" class="btn_open_start_calendar"><img src="${resourcePrefix}/images/common/mr_btn_cal_s.gif" align="absmiddle" alt="달력" /></a>
										</span>
	
										<!-- <span class="div_margin"> -->
										<span>
											<input name="endTimeInfo" type="text" id="endTimeInfo" style="width:80px;" value="${paramMap.endTimeInfo }" />
											<a href="#" class="btn_open_end_calendar"><img src="${resourcePrefix}/images/common/mr_btn_cal_s.gif" align="absmiddle" alt="달력" /></a>
										</span>
	
										<span class="search">
										
											<label for="">검색어 : </label>
											<webcmm:combo items="${searchTypeList }" type="select" name="searchType" selected="${paramMap.searchType }" />
											<input name="searchKeyword" type="text" style="width:180px;ime-mode:active;" value="${paramMap.searchKeyword }" />
											
											<%-- <a href="#" class="btn_go_search"><img src="${resourcePrefix}/images/common/mr_btn_search2.gif" align="absmiddle" alt="검색" /></a> --%>
											<a href="#" class="btn_go_search">검색</a>
										</span>
									</div>
	
									<div class="fr txt_pad3">
										<a href="#" class="btn_excel_download"><img src="${resourcePrefix}/images/common/mr_btn_xls.gif" align="absmiddle" alt="엑셀저장" /></a>
										<a href="#" class="btn_page_print"><img src="${resourcePrefix}/images/common/mr_btn_print.gif" align="absmiddle" alt="인쇄" /></a>
									</div>
	
									<div class="fr txt_pad3 div_margin">
<!-- 										<select name=""> -->
<!-- 											<option>계약전체보기</option> -->
<!-- 										</select> -->
	
										<webcmm:combo items="${recordCountPerPageList }" type="select" name="recordCountPerPage" id="recordCountPerPage" selected="${paramMap.recordCountPerPage }" />
										
									</div>
									<div class="clear"></div>

							</div>
							<!--[조건검색 end]-->
					
							<!--[검색목록]-->
							<table width="100%" class="table010 tb_10">
								<caption>목록</caption>

								<colgroup>
								    <col style="width:auto;"/>
									<col style="width:5%;"/>
									<col style="width:25%;"/>
									<col style="width:auto;"/>
									<col style="width:auto;"/>
									<col style="width:auto;"/>
									<col style="width:auto;"/>
									<col style="width:auto;"/>
									<col style="width:15%;"/>
								</colgroup>

								<thead>
									<tr>
									    <th rowspan="2" scope="col" class="bod_l">선택<br/><input type="checkbox" name="chk_all" value="Y" checked/></th>
										<th rowspan="2" scope="col">번호</th>
										<th scope="col">공고명</th>
										<th scope="col">입찰일자</th>
										<th scope="col">업종</th>
										<th scope="col">예가 사정율</th>
										<th scope="col">내투찰율</th>
										<th scope="col">1순위투찰율</th>
										<th rowspan="2" scope="col">1순위업체명</th>
										<th rowspan="2" scope="col" class="bod_r">내순위</th>
									</tr>
									<tr>
										<th scope="col" class="th_bg">발주기관</th>
										<th scope="col" class="th_bg">공고번호</th>
										<th scope="col" class="th_bg">기초금액</th>
										<th scope="col" class="th_bg">예정가격</th>
										<th scope="col" class="th_bg">내투찰금액</th>
										<th scope="col" class="th_bg">1순위투찰금액</th>
									</tr>
								</thead>

								<tbody>
									<c:choose>
										<c:when test="${!empty successBidList }">
											<c:forEach var="successBid" items="${successBidList }" varStatus="successBidStatus">
												<%-- <fmt:formatNumber var="totCnt2" value="${totCnt - successBidStatus.index}" pattern="#,###" />		 --%>									
												<tr>
													<td rowspan="2" class="bod_l">
			                                        	<input name="chkReload" type="checkbox" value="${successBid.mbNum}" checked/>
			                                        </td>
													<td rowspan="2">
														<asm.egov:pageItemNumber paginationInfo="${paginationInfo }" index="${successBidStatus.index }" />
													</td>
													<td class="txt_l"><a href="/successbid/detail.do?number=${successBid.number }">${successBid.noticeName }</a></td>
													<td><mr:formatDate type="long" value="${successBid.openBidTime }" view="simple" default="-"/></td>
													<td>${successBid.licenseShort}<%-- ${successBid.licenseName } --%></td>
													<td>${successBid.confirmRateStr }</td>
													<td>${successBid.mySoldRateStr }</td>
													<td>${successBid.soldRateStr }</td>
													<td rowspan="2">${successBid.rank1CompanyName }</td>
													<td rowspan="2" class="bod_r color">
														<c:if test="${!empty successBid.joinCompanyCnt }">
															<!-- <span class="blue2"> -->
															<strong>
																<c:choose>
																	<c:when test="${!empty successBid.myBidGrade }">
																		<c:choose>
																			<c:when test="${successBid.myBidGrade eq 1 }">낙찰</c:when>
																			<c:when test="${(successBid.noticeOrgan eq '1' or successBid.noticeOrgan eq '2' or successBid.noticeOrgan eq '9' or successBid.noticeOrgan eq '5' or successBid.noticeOrgan eq '15' or successBid.noticeOrgan eq '16' or successBid.noticeOrgan eq '17' or successBid.noticeOrgan eq '18' or successBid.noticeOrgan eq '19' or successBid.noticeOrgan eq '23' or successBid.noticeOrgan eq '24' or successBid.noticeOrgan eq '56') and successBid.soldRate gt successBid.mySoldRate }">
																				<c:if test="${successBid.myBidGrade<0}">${successBid.myBidGrade}</c:if>
																			    <c:if test="${successBid.myBidGrade>0}">${successBid.myBidGrade -1 - successBid.joinCompanyCnt + successBid.miCompanySize }</c:if>
																			</c:when>
																			<c:when test="${(successBid.noticeOrgan eq '4' or successBid.noticeOrgan eq '3' or successBid.noticeOrgan eq '6' or successBid.noticeOrgan eq '7' or successBid.noticeOrgan eq '10' or successBid.noticeOrgan eq '11' or successBid.noticeOrgan eq '12' or successBid.noticeOrgan eq '13') and successBid.soldRate gt successBid.mySoldRate }">
																				<c:if test="${successBid.myBidGrade<0}">${successBid.myBidGrade}</c:if>
																				<c:if test="${successBid.myBidGrade>0}">${successBid.myBidGrade-1}</c:if>
																			</c:when>
																			<c:otherwise>
																				${successBid.myBidGrade}
																			</c:otherwise>
																		</c:choose>
																	</c:when>
																	
																	<c:otherwise>-</c:otherwise>
																</c:choose>
															<!-- </span> -->
															</strong>
															<span>/</span>
															<span>${successBid.joinCompanyCnt }</span>
														</c:if>
			                                        </td>
												</tr>
												<tr class="td_robg tr_bg">
													<td class="txt_l">${successBid.organReal }</td>
													<td>${successBid.noticeNumber }<c:if test="${!empty successBid.noticeChasu }">-${successBid.noticeChasu }</c:if></td>
													<td><fmt:formatNumber value="${successBid.basePrice }" pattern="#,###" /></td>
													<td><fmt:formatNumber value="${successBid.prePrice }" pattern="#,###" /></td>
													<td><fmt:formatNumber value="${successBid.myBidPrice }" pattern="#,###" /></td>
													<td><fmt:formatNumber value="${successBid.resultPrice }" pattern="#,###" /></td>
												</tr>
											</c:forEach>
										</c:when>
										<c:otherwise>
											<td colspan="10">내입찰결과가 없습니다.</td>
										</c:otherwise>
									</c:choose>
								</tbody>

							</table>
							<!--[검색목록 end]-->
							</form>

							<!--[검색영역]-->
							<!-- <div style="width:300px; padding-top:10px; margin:auto;"> -->
							<div class="page">
								<div class="page_box">
									<ui:pagination paginationInfo = "${paginationInfo}" type="front" jsFunction="goSuccessBidList"/>
									<div class="clear"></div>
								</div>
							</div>
							<!--[Paging end]-->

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

	</div>
	<!--[Content End]-->

	<!--[Copyright]-->
	<jsp:include page="/WEB-INF/jsp/common/layout/includeFrontFooterNew.jsp" />
	<!--[Copyright end]-->
	
	</div> <!-- //warp -->

</div>

<!-- 프린트영역 -->
<div id="print_area"></div>

<!-- Script Defined -->
<jsp:include page="/WEB-INF/jsp/common/layout/includeScript.jsp" />

<script type="text/javascript">
$(document).ready(function() {
	
	window.addEventListener("afterprint", function(event){
		location.reload(true);
        
		// 복사할 영역 삭제 후 body 영역을 노출
		$printContainer.remove();
		$('body > *').show();
		$("#print_area").hide();
	});
	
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
	
	//엑셀,인쇄 전체선택
	$('input[name="chk_all"]').bind('click', function() {
		if($('input[name="chk_all"]:checked').val() == 'Y'){
			$('input[name="chkReload"]').prop("checked",true);
		}else{
			$('input[name="chkReload"]').prop("checked",false);
		}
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
		
		var value = $(this).val();
		
		if (value != '') {
			
			ASM.ajax.get('/common/code/local/sigungu.json', {
				enableMessage : false,
				data : {
					sido : value
				},
				success : function(data, processResult) {
					console.log(data);
				}
			});
			
		} else {
			
		}
		
	});
	
	// 검색 버튼 바인딩
	$('.btn_go_search').bind('click', function(e) {
		goSuccessBidList(1);
	});
	
	// 검색 키워드 바인딩
	$('input[name=searchKeyword]').bind('keydown', function(e) {
		if (e.keyCode == 13) {
			goSuccessBidList(1);
		}
	});
	
	// 엑셀 다운로드 버튼 바인딩
	$('.btn_excel_download').bind('click', function(e) {
		e.preventDefault();
		
		if($("input[name='chkReload']:checked" ).length==0){
			alert("1개 이상 선택해주세요.");
			return;
		};

		$('#excelYn').val('Y');
		$('#searchForm').submit();
	});
	
	// 인쇄 버튼 바인딩
	$('.btn_page_print').bind('click', function(e) {
		e.preventDefault();
		
		if($("input[name='chkReload']:checked" ).length==0){
			alert("1개 이상 선택해주세요.");
			return;
		};
		
		//ASM.print('.print_target');
		$('#printYn').val('Y');
		ASM.ajax.post('/mybox/result.do', {
			formSelector : '#searchForm',
			success : function(data, processResult) {
				$('#print_area').html(data);
				
				var $printContainer = $('<div/>');
				$printContainer.append($("#print_area").find('.print_target').clone().wrapAll("<div/>").parent().html());
				
				// body 영역을 숨기고 복사 영역 등록
				$('body > *').hide();
				$('body').append($printContainer);
			
                window.print();
			
				// 복사할 영역 삭제 후 body 영역을 노출
				/* $printContainer.remove();
				$('body > *').show();
				$("#print_area").hide(); */
			}
		});
	});
	
	// 개수 셀렉트박스 변경 바인딩
	$('#recordCountPerPage').bind('change', function(e) {
		goSuccessBidList(1);
	});
	
	//test
	console.log($('#forPrintTop_5').children('chkReload').is(':checked'));
});

function goSuccessBidList(pageIndex) {
	$('#pageIndex').val(pageIndex);
	$('#printYn').val('N');
	$('#excelYn').val('N');
	
	$('#searchForm').submit();
}
</script>

</body>
</html>