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
						<td width="180"><img src="${resourcePrefix}/images/02su_bidinfo/mr_title_su_bidinfo01.gif" alt="낙찰정보" /></td>
						<td class="Sub_body013" align="right">

							<div class="Sub_body015 fr"><mr:navigation navi="${menuNavi }" /></div>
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
                <p class="tit">낙찰정보</p>
        	</div>
            <p class="left_bg"></p>
        	<p class="right_bg"></p>
        </div> <!-- //sub_visual -->

		<div class="navi">
        	<div class="navi_box">
            	<p>Home&nbsp;&nbsp;>&nbsp;&nbsp;낙찰정보</p>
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

							<form name="searchForm" id="searchForm" action="/successbid.do">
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
														<%-- <span><a href="#" class="btn_show_license_setting"><img src="${resourcePrefix}/images/common/mr_btn_plus.gif" align="absmiddle" alt="설정변경" /></a></span> --%>
														<a href="#" class="btn_show_license_setting"><img src="${resourcePrefix}/images/common/mr_btn_plus.gif" align="absmiddle" alt="설정변경" /></a>
													</div>
													<!-- <div class="fl txt_hit txtLink" style="width:92%;"> -->
													<div class="txt">
														<c:forEach items="${paramMap.searchLicenseCodeList }" var ="license">
														<c:if test="${paramMap.searchLicenseSort eq license}"><c:set var="prefix" value="*"/></c:if>
														<c:set var="license_1"><webcmm:combo items="${licenseCodeList1}" type="print" selected="${license}"/></c:set>
														<c:set var="license_2"><webcmm:combo items="${licenseCodeList2}" type="print" selected="${license}"/></c:set>
														<c:set var="license_3"><webcmm:combo items="${licenseCodeList3}" type="print" selected="${license}"/></c:set>
														<c:set var="license_4"><webcmm:combo items="${licenseCodeList4}" type="print" selected="${license}"/></c:set>
														<c:choose>
															<c:when test="${not empty license_1 }"><a href="#" asm-data="${license}" class="btn_license_sorting">${prefix }${license_1 }</a>&nbsp;&nbsp;|</c:when>
															<c:when test="${not empty license_2 }"><a href="#" asm-data="${license}" class="btn_license_sorting">${prefix }${license_2 }</a>&nbsp;&nbsp;|</c:when>
															<c:when test="${not empty license_3 }"><a href="#" asm-data="${license}" class="btn_license_sorting">${prefix }${license_3 }</a>&nbsp;&nbsp;|</c:when>
															<c:when test="${not empty license_4 }"><a href="#" asm-data="${license}" class="btn_license_sorting">${prefix }${license_4 }</a>&nbsp;&nbsp;|</c:when>
														</c:choose>
														<c:set var="prefix" value=""/>
														</c:forEach>
													</div>
													<div class="clear"></div>
												</div>
	
												<div class="box_st">
													<!-- <div class="fl fb" style="width:8%;"> -->
													<div class="tit">
														<span>지역</span>
														<%-- <span><a href="#" class="btn_show_local_setting"><img src="${resourcePrefix}/images/common/mr_btn_plus.gif" align="absmiddle" alt="설정변경" /></a></span> --%>
														<a href="#" class="btn_show_local_setting"><img src="${resourcePrefix}/images/common/mr_btn_plus.gif" align="absmiddle" alt="설정변경" /></a>
													</div>
													<!-- <div class="fl txt_hit txtLink" style="width:92%;"> -->
													<div class="txt">
													<c:if test="${not empty paramMap.localCode }">
													<c:forEach items="${paramMap.localCode }" var ="local">
														<c:if test="${fn:substring(local,2,4) eq '00'}">
														<div>
															<%-- <span class="fb"><a href="#" asm-data="${local}" class="btn_sub_sorting"><webcmm:combo items="${localSidoList}" type="print" selected="${local}" /></a></span> --%>
															<a href="#" asm-data="${local}" class="btn_sub_sorting fb"><webcmm:combo items="${localSidoList}" type="print" selected="${local}" /></a>
															<c:set var="gubun" value="${paramMap.sigunGuMap[local] }"/>
															<c:forEach items="${paramMap.localCode }" var ="local2">
															<c:if test="${fn:substring(local2,2,4) ne '00'}">
																<c:if test="${fn:substring(local,0,2) eq fn:substring(local2,0,2)}">
																	<a href="#" asm-data="${local2}" class="btn_sub_sorting"><webcmm:combo items="${gubun}" type="print" selected="${local2}" prefix="&nbsp;|"/></a>
																</c:if>
															</c:if>
															</c:forEach>
														</div>
														</c:if>
													</c:forEach>
														
													</c:if>
													</div>
											</div>
	
											</div>
	
											<%-- <div class="fr" style="width:6%;">
												<div class="main_search_btn01">
													<a href="#" class="btn_go_search"><img src="${resourcePrefix}/images/common/mr_btn_search.gif" alt="검색" /></a>
												</div>
											</div> --%>
											<div class="clear"></div>
	
										</div>
										<!--[설정변경 end]-->
	
										<!--[검색옵션]-->
										<!-- <div class="contentbox_div02"> -->
										<div class="box right_box">
											<!-- <div class="contentbox_div02_1 bg fs2 txt_c" style="width:800px;"> -->
											<div class="cont">
												<webcmm:combo items="${searchDateTypeList }" type="radio" name="searchDateType" id="searchDateType" prefix='<span class="div_margin">' suffix="</span>" selected="${paramMap.searchDateType }" />
												
												<div class="bottom_box">
													<!-- <span class="div_margin"> -->
													<span>
														<webcmm:combo items="${searchTypeList }" type="select" name="searchType" selected="${paramMap.searchType }" />
													</span>
													
													<input name="searchKeyword" type="text" value="${paramMap.searchKeyword }" size="40" />
													<a href="#" class="btn_go_search"><img src="${resourcePrefix}/images/common/mr_btn_search2.gif" align="absmiddle" alt="검색" /></a>
												</div>
											</div>
										</div>
										<!--[검색옵션 end]-->
	
									</div>
								</div>
	
								<!-- <div class="fl txt_pad4"> -->
								<div class="fl">
									<span class="fb div_margin2 tb_left">검색자료 : <fmt:formatNumber value="${paginationInfo.totalRecordCount }" pattern="#,###" />건</span>
	
									<webcmm:combo items="${recordCountPerPageList }" type="select" name="recordCountPerPage" id="recordCountPerPage" selected="${paramMap.recordCountPerPage }" />
								</div>
								
								<!--[관심종목 팝업]-->
								<jsp:include page="/WEB-INF/jsp/front/bidding/include/favoriteLicense.jsp" />
								<!--[관심종목 팝업 end]-->

								<!-- 지역/관내 검색팝업  -->
								<jsp:include page="/WEB-INF/jsp/front/bidding/include/favoriteLocal.jsp" />
								<!-- 지역/관내 검색팝업  end-->
							</form>

							<!-- <div class="fr txt_pad4"> -->
							<div class="fr tb_right">
								<a href="#" class="btn_excel_download"><img src="${resourcePrefix}/images/common/mr_btn_xls.gif" align="absmiddle" alt="엑셀저장" /></a>
							</div>
							<div class="clear"></div>
							
							<!--[분석유형 목록]-->
							<div class="txt_pad4">
								<table width="100%" class="table04 tb_04">
									<caption>목록</caption>

									<colgroup>
										<col width="5%;"/>
										<col width="20%;"/>
										<col width="10%"/>
										<col width="7%"/>
										<col width="7%"/>
										<col width="7%"/>
										<col width="7%"/>
										<col width="10%"/>
										<col width="7%"/>
										<col width="5%"/>
										<col width="5%"/>
										<col width="10%"/>
<!-- 										<col width="3%;"/> -->
									</colgroup>

									<thead>
										<tr>
											<th class="bod_l" scope="col">번호</th>
											<th scope="col">건명</th>
											<th scope="col">발주(수요)</th>
											<th scope="col">기초금액</th>
											<th scope="col">예정가격</th>
											<th scope="col">투찰금액</th>
											<th scope="col">기초대비</th>
											<th scope="col">1순위업체</th>
											<th scope="col">예가/기초</th>
											<th scope="col">투찰마감</th>
											<th scope="col">입찰일</th>
											<th class="bod_r" scope="col">업종</th>
<!-- 											<th class="bod_r" scope="col"><input name="" type="checkbox" value=""></th> -->
										</tr>
									</thead>

									<tbody>
										<c:choose>
											<c:when test="${!empty successBidList }">
												<c:forEach var="successBid" items="${successBidList }" varStatus="successBidStatus">
													<tr>
														<td class="bod_l txt_c">
															<asm.egov:pageItemNumber paginationInfo="${paginationInfo }" index="${successBidStatus.index }" />
														</td>
														<td class="txt_l">
															<a href="/successbid/detail.do?number=${successBid.number }">${successBid.noticeName }</a>
															<br />
															<span>[${successBid.noticeNumber }<c:if test="${!empty successBid.noticeChasu }">-${successBid.noticeChasu }</c:if>]</span>
															<!-- 공고 아이콘 -->
															<mr:noticeIcon contractMethod="${successBid.contractMethod }"
																			noticeType="${successBid.noticeType }"
																			bidType="${successBid.bidType }"
																			explainLimit="${successBid.explainLimit }"
																			coWorkAccept="${successBid.coWorkAccept }"
																			coWorkAcceptClose="${successBid.coWorkAcceptClose }"
																			lastNumber="${successBid.lastNumber }"
																			noticeOrgan="${successBid.noticeOrgan }"/>
														</td>
														<td class="txt_c">${successBid.organReal }</td>
														<td class="txt_r">
															<c:choose>
																<c:when test="${!empty successBid.basePrice }">
																	<fmt:formatNumber value="${successBid.basePrice }" pattern="#,###" />
																</c:when>
																<c:otherwise>0</c:otherwise>
															</c:choose>
														</td>
														<td class="txt_c">
															<c:choose>
																<c:when test="${!empty successBid.prePrice }">
																	<fmt:formatNumber value="${successBid.prePrice }" pattern="#,###" />
																</c:when>
																<c:otherwise>0</c:otherwise>
															</c:choose>
														</td>
														<td class="txt_c">
															<c:choose>
																<c:when test="${!empty successBid.resultPrice }">
																	<fmt:formatNumber value="${successBid.resultPrice }" pattern="#,###" />
																</c:when>
																<c:otherwise>0</c:otherwise>
															</c:choose>
														</td>
														<td class="txt_c">
															<c:if test="${!empty successBid.confirmRateString }">
																${successBid.confirmRateString } %
															</c:if>
														</td>
														<td class="txt_c">${successBid.companyName }</td>
														<td class="txt_c">
															<c:choose>
																<c:when test="${!empty successBid.confirmRateBaseString }">
																	${successBid.confirmRateBaseString } %
																</c:when>
																<c:otherwise>0%</c:otherwise>
															</c:choose>
														</td>
														<td class="txt_c">
															<mr:formatDate var="closeBidTime" type="long" value="${successBid.closeBidTime }" view="simple" default="-"/>
															${fn:split(closeBidTime, ' ')[0] }<br/>${fn:split(closeBidTime, ' ')[1] }
														</td>
														<td class="txt_c">
															<mr:formatDate var="openBidTime" type="long" value="${successBid.openBidTime }" view="simple" default="-"/>
															${fn:split(openBidTime, ' ')[0] }<br/>${fn:split(openBidTime, ' ')[1] }
														</td>
														<td class="txt_c">
															${successBid.categoryName }
														</td>
<!-- 														<td class="txt_c bod_r"><input name="" type="checkbox" value=""></td> -->
													</tr>
												</c:forEach>
											</c:when>
											<c:otherwise>
												<td colspan="12">낙찰정보가 없습니다.</td>
											</c:otherwise>
										</c:choose>
									</tbody>

								</table>
							</div>
							<!--[분석유형 목록 end]-->

							<!--[Paging]-->
							<div style="width:300px; padding-top:10px; margin:auto;">
								<ui:pagination paginationInfo = "${paginationInfo}" type="front" jsFunction="goSuccessBidList"/>
								<div class="clear"></div>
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
	$('#local_setting').hide();
	$('#license_setting').hide();
	
	
	// 지역세팅 버튼 클릭 바인딩
	$('.btn_show_local_setting').bind('click', function(e) {
		e.preventDefault();
		$('#local_setting').toggle();
	});
	
	// 종목세팅 버튼 클릭 바인딩
	$('.btn_show_license_setting').bind('click', function(e) {
		e.preventDefault();
		$('#license_setting').toggle();
		
		//$('#license_setting').bPopup();
	});

	// 검색 버튼 클릭 바인딩
	$('.btn_go_search').bind('click', function(e) {
		goSuccessBidList(1);
	});

	// 검색 키워드 입력 바인딩
	$('input[name=searchKeyword]').bind('keydown', function(e) {
		if (e.keyCode == 13) {
			goSuccessBidList(1);
		}
	});

	// 개수 셀렉트박스 변경 바인딩
	$('#recordCountPerPage').bind('change', function(e) {
		goSuccessBidList(1);
	});
	
	// 엑셀 다운로드 버튼 바인딩
	$('.btn_excel_download').bind('click', function(e) {
		e.preventDefault();

		$('#excelYn').val('Y');
		$('#searchForm').submit();
	});

	// 지역 선택 이벤트 바인딩
	$('.sidoCode').bind('click', function() {
		
		var sidoCode = $(this).val().substring(0, 2);
		var sidoName = $(this).next().text();
		
		if ($(this).is(':checked')) {
			// 체크가 되면 시군구 정보 조회
			ASM.ajax.post('/bidding/sigungu.do', {
				data : {
					sidoCode : sidoCode,
					sidoName : sidoName
				},
				success : function(html) {
					$('#localSigunguContainer').append(html);
				}
			});
		} else {
			// 체크를 해제하면 삭제
			$('#localSigunguContainer').find('#localSigunguComponent_' + sidoCode).remove();
		}
		
	});
	
	// 지역 선택 초기화
	$('.sidoCode:checked').each(function() {
	 
		var sidoCode = $(this).val().substring(0, 2);
		var sidoName = $(this).next().text();
		
		var localCode = new Array();
		<c:forEach items="${myInfo.localList}" var="local">
		localCode.push('${local}');
		</c:forEach>		
		// 체크가 되면 시군구 정보 조회

		ASM.ajax.post('/bidding/sigungu.do', {
			data : {
				sidoCode : sidoCode,
				sidoName : sidoName,
				localCode : localCode
			},
			success : function(html) {
				$('#localSigunguContainer').append(html);
			}
		});
	});
	
	//종목  sorting
	$('.btn_license_sorting').bind('click', function() {
		//e.preventDefault();
		var searchLicense = $(this).attr('asm-data');
		
		$('#searchLicenseSort').val(searchLicense);
		
		goSuccessBidList(1);
	});

	//지역 sorting
	$('.btn_sub_sorting').bind('click', function() {
		//e.preventDefault();
		var searchLocal = $(this).attr('asm-data');
		
		$('#searchLocal').val(searchLocal);
		goSuccessBidList(1);
	});
	
	//종목전체 선택/해제
	$('.btn_all_license').bind('click', function() {
		if($(this).val() == 'Y'){
			$('input[name="licenseCode"]').prop("checked", true);
		}else{
			$('input[name="licenseCode"]').prop("checked", false);
		}
	});

});

function goSuccessBidList(pageIndex) {
	$.blockUI({message: "processing..."});
	
	$('#pageIndex').val(pageIndex);
	$('#excelYn').val('N');
	
	$('#searchForm').submit();
}
</script>

</body>
</html>