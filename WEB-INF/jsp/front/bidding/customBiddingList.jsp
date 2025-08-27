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
						<td width="180"><img src="${resourcePrefix}/images/03custominfo/mr_title_custominfo01.gif" alt="맞춤정보" /></td>
						<td class="Sub_body013" align="right">

							<div class="Sub_body015 fr">
								맞춤정보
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
                <p class="tit">맞춤정보</p>
        	</div>
            <p class="left_bg"></p>
        	<p class="right_bg"></p>
        </div> <!-- //sub_visual -->

		<div class="navi">
        	<div class="navi_box">
            	<p>Home&nbsp;&nbsp;>&nbsp;&nbsp;맞춤정보</p>
            </div>
        </div> <!-- //navi -->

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
							<jsp:include page="./include/customBidTab.jsp" >
								<jsp:param name="tabType" value="bidding" />
							</jsp:include>

							<div class="fl content_ico_div5 search_bullet">공사입찰</div>

							<div class="fr">
								<img src="${resourcePrefix}/images/common/mr_s2_icons.gif" alt="현장필:현장설명필, 급:긴급, 정:정정, 의무:지역의무" />
							</div>
							<div class="clear"></div>

							<!--[검색옵션]-->
							<form name="searchForm" id="searchForm" action="/custom/bidding.do">
								<input type="hidden" name="excelYn" id="excelYn" />
								<input type="hidden" name="pageIndex" id="pageIndex" value="${paginationInfo.currentPageNo }" />
								
								<div class="search_div_box search_box">
									<div class="search_div_box2 search_area">
	
										<!--[설정변경]-->
										<!-- <div style="margin-bottom:5px;"> -->
										<div class="box">
	
											<!-- <div class="fl" style="width:94%;"> -->
											<div class="cont">
	
												<!-- <div class="div_margin14"> -->
												<div class="box_st mb_20">
													<!-- <div class="fl fb" style="width:8%;"> -->
													<div class="tit">
														<span>종목</span>
													</div>
													<!-- <div class="fl" style="width:92%;"> -->
													<div class="txt">
														
														<c:if test="${!empty myInfo.licenseList }">
														<input type="hidden" name="searchLicense" id="searchLicense" value="${paramMap.searchLicense }"/>
															<c:forEach var="licenseCode" items="${myInfo.licenseList }" varStatus="licenseCodeStatus">
																<c:if test="${!empty licenseCode }">
																	<c:if test="${ licenseCodeStatus.count > 1 }">
																		&nbsp;|&nbsp;
																	</c:if>
																	<a href="#" class="license" asm-data="${licenseCode}"><asm.core:combo items="${licenseDetailList }" nameKey="licenseName" valueKey="code" type="print" name="licenseCode" selected="${licenseCode}" /></a>
																</c:if>
															</c:forEach>
														</c:if>
														
														 
													</div>
													<div class="clear"></div>
												</div>
	
												<!-- <div class="div_margin14"> -->
												<div class="box_st mb_20">
													<!-- <div class="fl fb" style="width:8%;"> -->
													<div class="tit">
														<span>지역</span>
													</div>
													<%-- <div class="fl <!-- txt_hit txtLink--> " style="width:92%;"> --%>
													<div class="txt">
														<c:if test="${!empty localCodeList }">
														<input	type="hidden" name="searchLocal" id="searchLocal" value="${paramMap.searchLocal }"/>
															<c:forEach var="localCode" items="${localCodeList }" varStatus="localCodeStatus">
															
																<c:set var="sido" value="${localCode.sido }" />
																
																<div class="fb fl">
																	<a href="#" class='local' asm-data="${sido.code}">${sido.name}&nbsp;</a>
																</div>
																
																<c:if test="${!empty localCode.sigunguList }">
																	<div class="">
																		<c:forEach var="sigungu" items="${localCode.sigunguList }" varStatus="sigunguStatus">
																			<a href="#" class='local' asm-data="${sigungu.code}">${sigungu.name }</a>
																			<c:if test="${fn:length(localCode.sigunguList) ne sigunguStatus.count }">
																				&nbsp;|&nbsp;
																			</c:if>
																		</c:forEach>
																	</div>
																</c:if>
																<div class="clear"></div>
															</c:forEach>
														</c:if>
													</div>
													<div class="clear"></div>
												</div>
	
												<!-- <div class="div_margin14"> -->
												<div>
													<!-- <div class="fl fb" style="width:8%;"> -->
													<div class="tit">
														<span>발주처</span>
													</div>
													<%-- <div class="fl <!-- txt_hit txtLink--> " style="width:92%;"> --%>
													<div class="txt">
														<c:if test="${!empty organCodeList }">
														<input	type="hidden" name="searchOrgan" id="searchOrgan" value="${paramMap.searchOrgan }"/>
															<c:forEach var="licenseCode" items="${organCodeList }" varStatus="licenseCodeStatus">
																<a href="#" class="organ" asm-data="${licenseCode.code }">${licenseCode.name }</a>
																<c:if test="${fn:length(licenseCodeList) ne licenseCodeStatus.count }">
																	&nbsp;|&nbsp;
																</c:if>
															</c:forEach>
														</c:if>
													</div>
													<div class="clear"></div>
												</div>
											</div>
	
											<%-- <div class="fr" style="width:6%;">
												<div class="main_search_btn01">
													<a href="#" class="btn_go_search1"><img src="${resourcePrefix}/images/common/mr_btn_search.gif" alt="검색" /></a>
												</div>
											</div> --%>
											<div class="clear"></div>
	
										</div>
										<!--[설정변경 end]-->
	
										<!--[검색옵션]-->
										<!-- <div class="contentbox_div02"> -->
										<div class="box right_box">
											<div class="cont">
											
											<!-- <div class="contentbox_div02_1 bg fs2 txt_c" style="width:800px;"> -->
											<div class="bottom_box">
												<!-- <span class="div_margin"> -->
												<span>
													<webcmm:combo items="${searchTypeList }" type="select" name="searchType" selected="${paramMap.searchType }" />
												</span>
	
												<input name="searchKeyword" type="text" value="${paramMap.searchKeyword }" size="40" />
												<a href="#" class="btn_go_search"><img src="${resourcePrefix}/images/common/mr_btn_search6.gif" align="absmiddle" alt="검색" /></a>
											</div>
										</div>
										<!--[검색옵션 end]-->
										
										</div>
	
									</div>
								</div>


								<!-- <div class="fl txt_pad4"> -->
								<div class="fl">
									<span class="fb div_margin2 tb_left">검색된 자료 <fmt:formatNumber value="${paginationInfo.totalRecordCount }" pattern="#,###" />건</span>
									<%--
									<span class="fb div_margin2">*종목 :
										<c:choose>
											<c:when test="${!empty licenseCodeList }">
												<c:forEach var="licenseCode" items="${licenseCodeList }" varStatus="licenseCodeStatus">
													${licenseCode.name }
													<c:if test="${fn:length(licenseCodeList) ne licenseCodeStatus.count }">
														/
													</c:if>
												</c:forEach>
											</c:when>
											<c:otherwise>-</c:otherwise>
										</c:choose>
									</span>
									<span class="fb div_margin2">*지역 :
										<c:choose>
											<c:when test="${!empty localCodeList }">
												<c:forEach var="localCode" items="${localCodeList }" varStatus="localCodeStatus">
												
													<c:set var="sido" value="${localCode.sido }" />
													
													[${sido.name }]
													
													<c:if test="${!empty localCode.sigunguList }">
														<c:forEach var="sigungu" items="${localCode.sigunguList }" varStatus="sigunguStatus">
															${sigungu.name }
														</c:forEach>
													</c:if>
													
													<c:if test="${fn:length(localCodeList) ne localCodeStatus.count }">
														/
													</c:if>
												</c:forEach>
											</c:when>
											<c:otherwise>-</c:otherwise>
										</c:choose>
									</span>
									 --%>
								</div>
	
								<!-- <div class="fr txt_pad4"> -->
								<div class="fr tb_right">
									<webcmm:combo items="${configTypeList }" type="select" name="configType" id="configType" selected="${paramMap.configType }" />
									<webcmm:combo items="${orderTypeList }" type="select" name="orderType" id="orderType" selected="${paramMap.orderType }" />
									<webcmm:combo items="${recordCountPerPageList }" type="select" name="recordCountPerPage" id="recordCountPerPage" selected="${paramMap.recordCountPerPage }" />
									<a href="#" class="btn_excel_download"><img src="${resourcePrefix}/images/common/mr_btn_xls.gif" align="absmiddle" alt="엑셀저장" /></a>
									<a href="#" class="btn_page_print"><img src="${resourcePrefix}/images/common/mr_btn_print.gif" align="absmiddle" alt="인쇄" /></a>
									<a href="#" class="btn_insert_mybox"><img src="${resourcePrefix}/images/common/mr_btn_tuchal.gif" align="absmiddle" alt="투찰실" /></a>
								</div>
	
								<%-- <div class="fr txt_pad4 div_margin">
									<webcmm:combo items="${configTypeList }" type="select" name="configType" id="configType" selected="${paramMap.configType }" />
	
									<webcmm:combo items="${orderTypeList }" type="select" name="orderType" id="orderType" selected="${paramMap.orderType }" />
	
									<webcmm:combo items="${recordCountPerPageList }" type="select" name="recordCountPerPage" id="recordCountPerPage" selected="${paramMap.recordCountPerPage }" />
									
								</div> --%>
							
							</form>
							
							<div class="clear"></div>

							<!--[분석유형 목록]-->
							<div class="txt_pad4" >
							
								<form name="itemForm" id="itemForm" method="post">
									<table width="100%" class="table04 tb_04">
										<caption>목록</caption>
										
										<colgroup>
											<col width="2%;"/>
											<col width="4%;"/>
											<col width="auto"/>
											<col width="10%"/>
											<col width="8%"/>
											<col width="7%"/>
											<col width="7%"/>
											<col width="7%"/>
											<col width="7%"/>
											<col width="10%"/>
											<col width="10%"/>
										</colgroup>
	
										<thead>
											<tr>
											    <th scope="col"><input type="checkbox" class="btn_all_check" /></th>
												<th scope="col">번호</th>
												<th scope="col">건명</th>
												<th scope="col">발주(수요)</th>
												<th scope="col">기초금액</th>
												<th scope="col">입찰일</th>
												<th scope="col">등록마감</th>
												<th scope="col">투찰마감</th>
												<th scope="col">입력일</th>
												<th scope="col">업종</th>
												<th scope="col">지역</th>
											</tr>
										</thead>
	
										<tbody>
											<c:choose>
												<c:when test="${!empty biddingList }">
													<c:forEach var="bidding" items="${biddingList }" varStatus="biddingStatus">
														<tr>
														    <td class="bod_l txt_c"><input name="number" class="number" type="checkbox" value="${bidding.number }" /></td>
															<td class="txt_c">
																<asm.egov:pageItemNumber paginationInfo="${paginationInfo }" index="${biddingStatus.index }" />
															</td>
															<td class="txt_l">
																<a href="/bidding/detail.do?number=${bidding.number }">${bidding.noticeName }</a>
																<br />
																<span>[${bidding.noticeNumber }<c:if test="${!empty bidding.noticeChasu }">-${bidding.noticeChasu }</c:if>]</span>
																<!-- 공고 아이콘 -->
																<mr:noticeIcon contractMethod="${bidding.contractMethod }"
																				noticeType="${bidding.noticeType }"
																				bidType="${bidding.bidType }"
																				explainLimit="${bidding.explainLimit }"
																				coWorkAccept="${bidding.coWorkAccept }"
																				coWorkAcceptClose="${bidding.coWorkAcceptClose }"
																				lastNumber="${bidding.lastNumber }"
																				noticeOrgan="${bidding.noticeOrgan }"/>
															</td>
															<td class="txt_c">${bidding.organReal }</td>
															<td class="txt_r">
																<c:choose>
																	<c:when test="${!empty bidding.basePrice && bidding.basePrice > 0}">
																		<font color="#fc0000"><fmt:formatNumber value="${bidding.basePrice }" pattern="#,###" /></font>
																	</c:when>
																	<c:otherwise>
																		<font color="#2744F4"><fmt:formatNumber value="${bidding.assumPrice }" pattern="#,###" /></font>
																	</c:otherwise>
																</c:choose>
															</td>
															<td class="txt_c"><mr:formatDate type="long" value="${bidding.openBidTime }" view="simple" default="-"/></td>
															<td class="txt_c">
																<c:choose>
																	<c:when test="${bidding.noticeOrgan eq '3' || bidding.noticeOrgan eq '4' }">
																		<font color="#fc0000"><mr:formatDate type="long" value="${bidding.bidJoinFinishTime }" view="simple" default="-"/></font>
																	</c:when>
																	<c:otherwise>
																		<mr:formatDate type="long" value="${bidding.bidJoinFinishTime }" view="simple" default="-"/>
																	</c:otherwise>
																</c:choose>
															</td>
															<td class="txt_c"><mr:formatDate type="long" value="${bidding.closeBidTime }" view="simple" default="-"/></td>
															<td class="txt_c"><mr:formatDate type="long" value="${bidding.inputTime }" view="simple" default="-"/></td>
															<td class="txt_c">${bidding.categoryName }</td>
															<td class="txt_c bod_r">${bidding.localName }</td>
														</tr>
													</c:forEach>
												</c:when>
												<c:otherwise>
													<tr>
														<td colspan="11">종목.지역을 설정하셔야 입찰정보가 검색됩니다.</td>
													</tr>
												</c:otherwise>
											</c:choose>
										</tbody>
									</table>
								</form>
							</div>
							<!--[분석유형 목록 end]-->

							<!--[Paging]-->
							<!-- <div style="width:300px; padding-top:10px; margin:auto;"> -->
							<div class="page">
								<div class="page_box">
									<ui:pagination paginationInfo = "${paginationInfo}" type="front" jsFunction="goBiddingList"/>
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

<!-- Script Defined -->
<jsp:include page="/WEB-INF/jsp/common/layout/includeScript.jsp" />

<script type="text/javascript">
$(document).ready(function() {
	
	// 검색 버튼 클릭 바인딩
	$('.btn_go_search1').bind('click', function(e) {
		$('#searchLocal').val( '');
		$('#searchLicense').val( '');
		$('#searchOrgan').val('');
		goBiddingList(1);
	});
	
	//결과내 검색 버튼 클릭 바인딩
	$('.btn_go_search').bind('click', function(e) {
		goBiddingList(1);
	});

	// 검색 키워드 바인딩
	$('input[name=searchKeyword]').bind('keydown', function(e) {
		if (e.keyCode == 13) {
			goBiddingList(1);
		}
	});
	
	//종목 클릭시 바인딩 
	$('.license').bind('click', function(e) {
		e.preventDefault();
		var searchLicense = $(this).attr('asm-data');
		console.log('searchLicense='+searchLicense);
		$('#searchLicense').val(  searchLicense );
		goBiddingList(1);
	});
	
	//지역 클릭시 바인딩 
	$('.local').bind('click', function(e) {
		e.preventDefault();
		$('#searchLocal').val(  $(this).attr('asm-data'));
		goBiddingList(1);
	});
	//지역 클릭시 바인딩 
	$('.organ').bind('click', function(e) {
		e.preventDefault();
		$('#searchOrgan').val(  $(this).attr('asm-data'));
		goBiddingList(1);
	});
	

	// 개수 셀렉트박스 변경 바인딩
	$('#recordCountPerPage').bind('change', function(e) {
		goBiddingList(1);
	});

	// 정렬순서 셀렉트박스 변경 바인딩
	$('#orderType').bind('change', function(e) {
		goBiddingList(1);
	});
	
	// 엑셀 다운로드 버튼 바인딩
	$('.btn_excel_download').bind('click', function(e) {
		e.preventDefault();

		$('#excelYn').val('Y');
		$('#searchForm').submit();
	});
	
	// 인쇄 버튼 바인딩
	$('.btn_page_print').bind('click', function(e) {
		e.preventDefault();
		
		ASM.print('.print_target');
	});
	
	// 환경설정 셀렉트박스 변경 바인딩
	$('#configType').bind('change', function(e) {
		goBiddingList(1);
	});
	
	// 전체 선택 체크박스 바인딩
	$('.btn_all_check').bind('click', function(e) {
		$('#itemForm .number').prop('checked', $(this).is(':checked'));
	});
	
	// 투찰실 버튼 바인딩
	$('.btn_insert_mybox').bind('click', function(e) {
		e.preventDefault();
		
		if ($('#itemForm .number:checked').length == 0) {
			alert('입찰정보를 선택해 주세요.');
			return false;
		}
		
		ASM.ajax.post('/mybox/insert.json', {
			formSelector : '#itemForm',
			success : function(data) {
				console.log(data);
			},
			fail : function(data) {
				console.log(data);
			}
		});
	});
});

function goBiddingList(pageIndex) {
	$('#pageIndex').val(pageIndex);
	$('#excelYn').val('N');
	
	$('#searchForm').submit();
}
</script>

</body>
</html>