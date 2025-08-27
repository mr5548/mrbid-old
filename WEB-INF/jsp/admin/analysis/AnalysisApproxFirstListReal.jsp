<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/WEB-INF/jsp/common/layout/includeCommon.jsp" %>
<%--/**
 * 
 * 자동금액(Real)>1순위근사치
 * 순위에 tooltip>vip검색기간,적용률,vip 금액위치
 * @author 
 * @since 2016.08.23
 * @version 1.0
 * @see
 * <pre>
 *  == 개정이력(Modification Information) ==
 *   
 *   수정일      수정자           수정내용
 *  -------    --------    ---------------------------
 *    
 * </pre>
 */ --%>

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

				<form name="searchForm" id="searchForm" method="get" action="/admin/analysis/approx/first.do">
					<input type="hidden" name="pageIndex" id="pageIndex" value="${paramMap.pageIndex }" />
				
					<!--[Search area]-->
					<div class="search_box">
	
						<div style="margin-bottom:10px;">
	
							<label for="">분석 담당자 : </label>
							<webcmm:combo items="${analysisManagerList }" type="select" name="analysisManagerIdx" selected="${paramMap.analysisManagerIdx }" />
							<%-- <select name="analysisManagerIdx"><option value="">전체</option>
							<option value="151" <c:if test="${paramMap.analysisManagerIdx eq '151'}">selected</c:if>>김원종 과장</option>
							<option value="188" <c:if test="${paramMap.analysisManagerIdx eq '188'}">selected</c:if>>이민재 부장</option>
							<option value="223" <c:if test="${paramMap.analysisManagerIdx eq '223'}">selected</c:if>>테스트</option>
							</select> --%>
	
							<label for="">종목 : </label>
							<webcmm:combo items="${licenseList }" type="select" name="license" selected="${paramMap.license }" />
	
							<label for="">지역 : </label>
							<webcmm:combo items="${local1List }" type="select" name="local1" id="local1" selected="${paramMap.local1 }" />
							
							<c:if test="${!empty local2List }">
								<webcmm:combo items="${local2List }" type="select" name="local2" id="local2" selected="${paramMap.local2 }" />
							</c:if>
							
							<label for="noticeOrgan">공고 기관 : </label>
							<webcmm:combo items="${organList }" type="select" name="noticeOrgan" id="noticeOrgan" selected="${paramMap.noticeOrgan }" />
							
							<label for="">제시가순위 : </label>
							<select name="searchGrade">
								<option value="" <c:if test="${empty paramMap.searchGrade or paramMap.searchGrade eq ''}">selected</c:if>>전체</option>
								<option value="1" <c:if test="${paramMap.searchGrade eq '1'}">selected</c:if>>1순위</option>
								<option value="2" <c:if test="${paramMap.searchGrade eq '2'}">selected</c:if>>2순위</option>
								<option value="3" <c:if test="${paramMap.searchGrade eq '3'}">selected</c:if>>3순위</option>
								<option value="4" <c:if test="${paramMap.searchGrade eq '4'}">selected</c:if>>4순위</option>
								<option value="5" <c:if test="${paramMap.searchGrade eq '5'}">selected</c:if>>5순위</option>
							</select>
							<label for="">금액기준 : </label>
							<select name="searchLimit">
			 				    <option value="" <c:if test="${empty paramMap.searchLimit or paramMap.searchLimit eq ''}">selected</c:if>>전체</option>
								<option value="0" <c:if test="${paramMap.searchLimit eq '0'}">selected</c:if>> 기초금액 5억미만</option>
			 				    <option value="5" <c:if test="${paramMap.searchLimit eq '5'}">selected</c:if>> 기초금액 5억이상</option>
								<option value="9" <c:if test="${paramMap.searchLimit eq '9'}">selected</c:if>>추정가격 10억미만</option>
								<option value="10" <c:if test="${paramMap.searchLimit eq '10'}">selected</c:if>>추정가격 10억이상</option>
							</select>
						</div>
	
						<div style="margin-bottom:10px;">
						    
							<label for="">근사치 : </label>
							<input type="text" name="approxResultPrice" value="${paramMap.approxResultPrice}" class="input_price"/>
	
							<label for="">최저 하한가 : </label>
							<input type="text" name="lowResultPrice" value="${paramMap.lowResultPrice}" class="input_price"/>
							<label for="server_seq"> 사용사이트:</label>
		                    <select name="server_seq" id="server_seq" onchange="firstApproxList(1);">
		                        <option value="all" label="-전체-" />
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
							
							<webcmm:combo items="${searchTimeList }" type="select" id="searchTime"  name="searchTime" selected="${paramMap.searchTime }"/>
							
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
								(<font color="black">${myboxTotalCount.priceCount}</font>/<font color="blue">${myboxTotalCount.okCount}</font>)
								
								<c:set var="totalCnt" value="0"/>
								<c:set var="totalPrice" value="0"/>
							    <c:forEach var="firstApprox" items="${firstApproxList}" varStatus="status">
								    <c:if test="${firstApprox.myRank eq 1}">
								    <c:set var="totalPrice" value="${totalPrice+firstApprox.mbPrice}"/>
								    <c:set var="totalCnt" value="${totalCnt+1}"/>
								    </c:if>
							    </c:forEach>
							    낙찰건수:${totalCnt}, 낙찰총계:<fmt:formatNumber value="${totalPrice}" pattern="#,###" />
							</div>
							
							<div class="fr" style="margin-bottom:10px; padding-right:10px;">
								<webcmm:combo items="${recordCountPerPageList }" type="select" name="recordCountPerPage" selected="${paramMap.recordCountPerPage }" />
							</div>
							<div class="clear"></div>
							
							<table class="table01" width="100%">
	
								<colgroup>
									<col width="5%"/>
									<col width="10%"/>
									<col width="10%"/>
									<col width="5%"/>
									<col width="5%"/>
									<col width="5%"/>
									<col width="8%"/>
									<col width="8%"/>
									<col width="8%"/>
									<col width="8%"/>
									<col width="8%"/>
									<col width="7%"/>
									<col width="7%"/>
									<col width="5%"/>
								</colgroup>
	
								<caption>
									목록
								</caption>
	
								<thead>
									<tr>
										<th scope="col">번호</th>
										<th scope="col">업체명</th>
										<th scope="col">낙찰업체명</th>
										<th scope="col">면허</th>
										<th scope="col">지역</th>
										<th scope="col">관내</th>
										<th scope="col">입찰일시</th>
										<th scope="col">공고번호</th>
										<th scope="col">낙찰하한가</th>
										<th scope="col">낙찰가</th>
										<th scope="col">제시가격</th>
										<th scope="col">가격편차</th>
										<th scope="col">담당분석관</th>
										<th scope="col" class="bg">제시가순위</th>
									</tr>
								</thead>
								
								<%-- <c:set var="BP_cnt" value="0"/>
								<c:set var="A_cnt" value="0"/>
								<c:set var="L_cnt" value="0"/>
								<c:set var="cnt" value="0"/>
								<c:forEach var="firstApprox" items="${firstApproxList }" varStatus="status">
								<c:choose>
								<c:when test="${firstApprox.caseCode eq 'BP'}">
								<c:set var="BP_cnt" value="${BP_cnt+1}"/>
								</c:when>
								<c:when test="${firstApprox.caseCode eq 'A'}">
								<c:set var="A_cnt" value="${A_cnt+1}"/>
								</c:when>
								<c:when test="${firstApprox.caseCode eq 'L'}">
								<c:set var="L_cnt" value="${L_cnt+1}"/>
								</c:when>
								<c:otherwise>
								<c:set var="cnt" value="${cnt+1}"/>
								</c:otherwise>
								</c:choose>
								</c:forEach>
								BP_cnt:${BP_cnt}<br/>
								A_cnt:${A_cnt}<br/>
								L_cnt:${L_cnt}<br/>
								cnt:${cnt} --%>
	
								<tbody>
									<c:choose>
										<c:when test="${!empty firstApproxList }">
											<c:forEach var="firstApprox" items="${firstApproxList }" varStatus="status">
												<tr>
													<td class="txt_pad"><asm.egov:pageItemNumber paginationInfo="${paginationInfo }" index="${status.index }" /></td>
													<td class="txt_pad">
														<a href="#" class="blue btn_go_analysis_company_detail" asm-data="mpNum=${firstApprox.mpNum }">
															<c:choose>
																<c:when test="${firstApprox.mpFlag eq 0}">
																	<span class="gray">${firstApprox.mpCName}</span>
																</c:when>
																<c:when test="${firstApprox.mpFlag eq 1}">
																	<span class="blue">${firstApprox.mpCName}</span>
																</c:when>
																<c:when test="${firstApprox.mpFlag eq 2}">
																	<span class="brown">${firstApprox.mpCName}</span>
																</c:when>
																<c:when test="${firstApprox.mpFlag eq 3}">
																	<span class="red">${firstApprox.mpCName}</span>
																</c:when>
																<c:when test="${firstApprox.mpFlag eq 4}">
																	<span class="green">${firstApprox.mpCName}</span>
																</c:when>
																<c:otherwise>
																${firstApprox.mpCName}
																</c:otherwise>
															</c:choose>
														</a>
														<br/>${firstApprox.mpBusyNum }
													</td>
													<td class="txt_pad">
														${firstApprox.companyName }
														<br/>${firstApprox.companyNumber }
													</td>
													<td class="txt_pad">${firstApprox.licenseName }</td>
													<td class="txt_pad">${firstApprox.localName }</td>
													<td class="txt_pad">${firstApprox.sido }</td>
													<td class="txt_pad">
														<mr:formatDate type="long" value="${firstApprox.openBidTime }" view="simple" default="-"/>
													</td>
													<td class="txt_pad">
														<a href="#" class="blue btn_go_front_successbid_detail" asm-data="number=${firstApprox.number }">
															${firstApprox.noticeNumber }<c:if test="${!empty firstApprox.noticeChasu }">-${firstApprox.noticeChasu }</c:if>
														</a>
													</td>
													<td class="txt_pad"><fmt:formatNumber value="${firstApprox.limitPrice }" pattern="#,###" /></td>
													<td class="txt_pad"><fmt:formatNumber value="${firstApprox.resultPrice }" pattern="#,###" /></td>
													<td class="txt_pad">
													<c:choose>
													<c:when test="${paramMap.vipTest eq 'vipTest'}">
													<fmt:formatNumber value="${firstApprox.mbTprice }" pattern="#,###" />
													<c:set var="totalPrice" value="${totalPrice+firstApprox.mbTprice}"/>
													</c:when>
													<c:otherwise>
													<fmt:formatNumber value="${firstApprox.mbPrice }" pattern="#,###" />
													</c:otherwise>
													</c:choose>
													</td>
													<td class="txt_pad">
														<c:choose>
														<c:when test="${paramMap.vipTest eq 'vipTest'}">
														<fmt:formatNumber var="priceInterval" value="${firstApprox.resultPrice - firstApprox.mbTprice }" pattern="#,###" />
														<c:choose>
															<c:when test="${firstApprox.mpBusyNum2 eq firstApprox.companyNumber || firstApprox.mpCName eq firstApprox.companyName }">
																<c:choose>
																	<c:when test="${firstApprox.mbTprice eq 0 }">
																		<font color="blue"><strong>${firstApprox.analysisManagerName }</strong></font>
																	</c:when>
																	<c:when test="${firstApprox.resultPrice eq firstApprox.mbTprice }">
																		<font color="red"><strong>낙찰</strong><br/>(${priceInterval })</font>
																	</c:when>
																	<c:otherwise>
																		<font color="green"><strong>낙찰</strong><br/>(${priceInterval })</font>
																	</c:otherwise>
																</c:choose>
															</c:when>
															<c:otherwise>
																<c:choose>
																	<c:when test="${firstApprox.resultPrice eq firstApprox.mbTprice}" >
																		<font color="red"><strong>동가</strong><br/>(${priceInterval })</font>
																	</c:when>
																	<c:otherwise>
																		${priceInterval }
																	</c:otherwise>
																</c:choose>
															</c:otherwise>
														</c:choose>
														</c:when>
														<c:otherwise>
														<fmt:formatNumber var="priceInterval" value="${firstApprox.resultPrice - firstApprox.mbPrice }" pattern="#,###" />
														<c:choose>
															<c:when test="${firstApprox.mpBusyNum2 eq firstApprox.companyNumber || firstApprox.mpCName eq firstApprox.companyName }">
																<c:choose>
																	<c:when test="${firstApprox.mbPrice eq 0 }">
																		<font color="blue"><strong>${firstApprox.analysisManagerName }</strong></font>
																	</c:when>
																	<c:when test="${firstApprox.resultPrice eq firstApprox.mbPrice }">
																		<font color="red"><strong>낙찰</strong><br/>(${priceInterval })</font>
																	</c:when>
																	<c:otherwise>
																		<font color="green"><strong>낙찰</strong><br/>(${priceInterval })</font>
																	</c:otherwise>
																</c:choose>
															</c:when>
															<c:otherwise>
																<c:choose>
																	<c:when test="${firstApprox.resultPrice eq firstApprox.mbPrice}" >
																		<font color="red"><strong>동가</strong><br/>(${priceInterval })</font>
																	</c:when>
																	<c:otherwise>
																		${priceInterval }
																	</c:otherwise>
																</c:choose>
															</c:otherwise>
														</c:choose>
														</c:otherwise>
														</c:choose>
													</td>
													<td class="txt_pad">${firstApprox.analysisManagerName }</td>
													<td class="txt_pad" style="cursor:pointer" title="vip등록기준:${firstApprox.stepDt}/${firstApprox.weekStr}/${firstApprox.stepIdx}/${firstApprox.hConfirmRate}/${firstApprox.caseCode}"><%--<font color="red">순위:${firstApprox.bidGrade}<br/>제시가순위:${firstApprox.myRank}<br/></font>--%>
													<c:if test="${firstApprox.confirmRate ne firstApprox.hConfirmRate}"><font color="red">작업</font></c:if>
													<c:choose>
														<c:when test="${firstApprox.myRank ne 0}">${firstApprox.myRank}</c:when>
														<c:otherwise>-</c:otherwise>
													</c:choose>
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
								<c:if test="${paramMap.vipTest eq 'vipTest'}">
								<tfoot>
									<tr>
										<td colspan="10" class="txt_pad txt_r" style="font-weight: bold;">총 계 :</td>
										<td class="txt_pad txt_r" style="font-weight: bold;">
											<fmt:formatNumber value="${totalPrice}" pattern="#,###" />
										</td>
										<td class="txt_pad"></td>
										<td class="txt_pad"></td>
										<td class="txt_pad"></td>
									</tr>
								</tfoot>
								</c:if>
	
							</table>
	
						</div>
						<!--[Table content area end]-->
						
						<c:choose>
						<c:when test="${(paramMap.vipTest eq 'vipTest') and (!empty paramMap.searchGrade and paramMap.searchGrade ne '')}">
							
						</c:when>
						<c:otherwise>
							<!--[Paging]-->
							<div style="width:300px; padding-top:10px; margin:auto;">
								<ui:pagination paginationInfo = "${paginationInfo}" type="admin" jsFunction="firstApproxList"/>
								<div class="clear"></div>
							</div>
							<!--[Paging end]-->
						</c:otherwise>
						</c:choose>
	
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
	
	$('.input_price').formatter({
		type : 'number',
		after : function(e) {
		}
	});
	
	$('.input_price').each(function() {
		var value = ASM.util.replaceAll($(this).val(), ',', '');

		$(this).val(value.replace(/\B(?=(\d{3})+(?!\d))/g, ","));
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
		firstApproxList(1);
	});
	
	// 검색 키워드 바인딩
	$('input[name=searchKeyword]').bind('keydown', function(e) {
		if (e.keyCode == 13) {
			firstApproxList(1);
		}
	});
	
	// 분석업체 상세 바로가기 버튼 바인딩
	$('.btn_go_analysis_company_detail').bind('click', function(e) {
		e.preventDefault();
		
		var data = $(this).attr('asm-data');
		var mpNum = ASM.getParameter('mpNum', data);
		
		// 분석업체 상세 이동
		AdminLink.analysisCompanyDetail(mpNum);
	});

	// 사용자 낙찰정보 상세 바로가기 버튼 바인딩
	$('.btn_go_front_successbid_detail').bind('click', function(e) {
		e.preventDefault();
		
		var data = $(this).attr('asm-data');
		var number = ASM.getParameter('number', data);
		
		// 분석업체 상세 이동
		AdminFrontLink.successBidDetail(number);
	});
});

function firstApproxList(pageIndex) {
	$('.input_price').each(function() {
		var value = ASM.util.replaceAll($(this).val(), ',', '');
		$(this).val(value);
 	});
	$('#pageIndex').val(pageIndex);
	
	$('#searchForm').attr("action","/admin/analysis/approx/firstReal.do");
	
	$('#searchForm').submit();
}
</script>

</body>
</html>