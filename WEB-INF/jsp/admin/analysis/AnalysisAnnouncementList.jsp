<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/WEB-INF/jsp/common/layout/includeCommon.jsp" %>
<%--
/**
 * 분석관리 분석공고목록
 * @author yeomisuk
 * @since 2014. 9. 15.
 * @version 1.0
 * @see
 * <pre>
 *  == 개정이력(Modification Information) ==
 *   
 *   수정일      수정자           수정내용
 *  -------    --------    ---------------------------
  * </pre>
 */
--%>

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
			
			<!-- 낙찰사정율 count -->
			<div id="resultContainer" style="margin-top:20px">
			</div>
			<!--// 낙찰사정율 count -->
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

				<form name="searchForm" id="searchForm" method="get" action="/admin/analysis/announcement.do">
					<input type="hidden" name="pageIndex" id="pageIndex" value="${paramMap.pageIndex }" />
					<input type="hidden" name="recordCountPerPage" id="recordCountPerPage" value="${paramMap.recordCountPerPage }" />
					<input type="hidden" name="orderType" id="orderType" value="${paramMap.orderType }" />
				
					<!--[Search area]-->
					<div class="search_box">
	
						<div style="margin-bottom:10px;">
	
<!-- 							<label for="">공고 타입 : </label>
							<select name="">
								<option value="">시설</option>
							</select>
 -->	
							[
							<label for="master">관리자 옵션 : </label>
							<input type="checkbox" name="master" id="master" value="Y" <c:if test="${paramMap.master eq 'Y' }">checked</c:if>/>
							]
							
							<label for="">분석 담당자 : </label>
							<webcmm:combo items="${analysisManagerList }" type="select" name="analysisManagerIdx" selected="${paramMap.analysisManagerIdx }" />
	
							<label for="noticeOrgan">공고 기관 : </label>
							<webcmm:combo items="${organList }" type="select" name="noticeOrgan" id="noticeOrgan" selected="${paramMap.noticeOrgan }" />
	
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
							
							<label for="">금액기준 : </label>
							<select name="searchLimit">
			 				    <option value="" <c:if test="${empty paramMap.searchLimit or paramMap.searchLimit eq ''}">selected</c:if>>전체</option>
			 				    <option value="1" <c:if test="${paramMap.searchLimit eq '1'}">selected</c:if>> 기초금액 1억미만</option>
			 				    <option value="2" <c:if test="${paramMap.searchLimit eq '2'}">selected</c:if>> 기초금액 1억이상</option>
			 				    <option value="0" <c:if test="${paramMap.searchLimit eq '0'}">selected</c:if>> 기초금액 5억미만</option>
			 				    <option value="5" <c:if test="${paramMap.searchLimit eq '5'}">selected</c:if>> 기초금액 5억이상</option>
			 				    <option value="3" <c:if test="${paramMap.searchLimit eq '3'}">selected</c:if>>추정가격 1억미만</option>
								<option value="4" <c:if test="${paramMap.searchLimit eq '4'}">selected</c:if>>추정가격 1억이상</option>
								<option value="9" <c:if test="${paramMap.searchLimit eq '9'}">selected</c:if>>추정가격 10억미만</option>
								<option value="10" <c:if test="${paramMap.searchLimit eq '10'}">selected</c:if>>추정가격 10억이상</option>
								<option value="50" <c:if test="${paramMap.searchLimit eq '50'}">selected</c:if>>추정가격 50억이상</option>
							</select>
							
							<label for="">지역구분 : </label>
							<webcmm:combo items="${localCodeList}" type="select" name="localCode" id="localCode" selected="${paramMap.localCode}" />
							
						</div>
						
						<div style="margin-bottom:10px;">
	
							[
							<label for="mbMemoEmptyYn">메모 미등록 : </label>
							<input type="checkbox" name="mbMemoEmptyYn" id="mbMemoEmptyYn" value="Y" <c:if test="${paramMap.mbMemoEmptyYn eq 'Y' }">checked</c:if> />
							]
							[
							<label for="mbPriceEmptyYn">금액 미제시 : </label>
							<input type="checkbox" name="mbPriceEmptyYn" id="mbPriceEmptyYn" value="Y" <c:if test="${paramMap.mbPriceEmptyYn eq 'Y' }">checked</c:if> />
							]
							[
							<label for="mbPriceCheckYn">금액 미확인 : </label>
							<input type="checkbox" name="mbPriceCheckYn" id="mbPriceCheckYn" value="Y" <c:if test="${paramMap.mbPriceCheckYn eq 'Y' }">checked</c:if> />
							]
							[
							<label for="presentedDayYn">해당일 제시 : </label>
							<input type="checkbox" name="presentedDayYn" id="presentedDayYn" value="Y" <c:if test="${paramMap.presentedDayYn eq 'Y' }">checked</c:if> />
							]
							[
							<label for="isImportanceYn">중요 공고 체크 : </label>
							<input type="checkbox" name="isImportanceYn" id="isImportanceYn" value="Y" <c:if test="${paramMap.isImportanceYn eq 'Y' }">checked</c:if> />
							]
							<%-- <c:choose>
								<c:when test="${adminStaff.idx eq '32'}">
								[
								<label for="isImportanceYn">자동금액 : </label>
								<select name="autoCheckYn2">
									<option value="" <c:if test="${empty paramMap.autoCheckYn2}">selected</c:if>>전체</option>
									<option value="Y" <c:if test="${paramMap.autoCheckYn2 eq 'Y' }">selected</c:if>>검수완료</option>
									<option value="N" <c:if test="${paramMap.autoCheckYn2 eq 'N' }">selected</c:if>>미검수</option>
								</select>
								]
								</c:when>
								<c:when test="${adminStaff.idx eq '239'}">
								[
								<label for="isImportanceYn">자동금액 : </label>
								<select name="autoCheckYn239">
									<option value="" <c:if test="${empty paramMap.autoCheckYn239}">selected</c:if>>전체</option>
									<option value="Y" <c:if test="${paramMap.autoCheckYn239 eq 'Y' }">selected</c:if>>검수완료</option>
									<option value="N" <c:if test="${paramMap.autoCheckYn239 eq 'N' }">selected</c:if>>미검수</option>
								</select>
								]
								</c:when>
								<c:when test="${adminStaff.idx eq '253'}">
								[
								<label for="isImportanceYn">자동금액 : </label>
								<select name="autoCheckYn219">
									<option value="" <c:if test="${empty paramMap.autoCheckYn219}">selected</c:if>>전체</option>
									<option value="Y" <c:if test="${paramMap.autoCheckYn219 eq 'Y' }">selected</c:if>>검수완료</option>
									<option value="N" <c:if test="${paramMap.autoCheckYn219 eq 'N' }">selected</c:if>>미검수</option>
								</select>
								]
								</c:when>
								<c:when test="${adminStaff.idx eq '4'}">
								[
								<label for="isImportanceYn">자동금액 : </label>
								<select name="autoCheckYn5">
									<option value="" <c:if test="${empty paramMap.autoCheckYn5}">selected</c:if>>전체</option>
									<option value="Y" <c:if test="${paramMap.autoCheckYn5 eq 'Y' }">selected</c:if>>검수완료</option>
									<option value="N" <c:if test="${paramMap.autoCheckYn5 eq 'N' }">selected</c:if>>미검수</option>
								</select>
								]
								</c:when>
								<c:when test="${adminStaff.idx eq '265'}">
								[
								<label for="isImportanceYn">자동금액 : </label>
								<select name="autoCheckYn265">
									<option value="" <c:if test="${empty paramMap.autoCheckYn265}">selected</c:if>>전체</option>
									<option value="Y" <c:if test="${paramMap.autoCheckYn265 eq 'Y' }">selected</c:if>>검수완료</option>
									<option value="N" <c:if test="${paramMap.autoCheckYn265 eq 'N' }">selected</c:if>>미검수</option>
								</select>
								]
								</c:when>
								<c:when test="${adminStaff.idx eq '199'}">
								[
								<label for="isImportanceYn">자동금액 : </label>
								<select name="autoCheckYn">
									<option value="" <c:if test="${empty paramMap.autoCheckYn}">selected</c:if>>전체</option>
									<option value="Y" <c:if test="${paramMap.autoCheckYn eq 'Y' }">selected</c:if>>검수완료</option>
									<option value="N" <c:if test="${paramMap.autoCheckYn eq 'N' }">selected</c:if>>미검수</option>
								</select>
								]
								</c:when>
							</c:choose> --%>
							
							[
							<label for="isImportanceYn">자동금액 : </label>
							<select name="autoCheckYn">
								<option value="" <c:if test="${empty paramMap.autoCheckYn}">selected</c:if>>전체</option>
								<option value="Y" <c:if test="${paramMap.autoCheckYn eq 'Y' }">selected</c:if>>검수완료</option>
								<option value="N" <c:if test="${paramMap.autoCheckYn eq 'N' }">selected</c:if>>미검수</option>
							</select>
							]
							[
							<label for="isImportanceYn">결과미입력 : </label>
							<input type="checkbox" name="isResultPriceYn" id="isResultPriceYn" value="Y" <c:if test="${paramMap.isResultPriceYn eq 'Y' }">checked</c:if> />
							]
							<%-- <label for="server_seq"> 사용사이트:</label>
		                    <select name="server_seq" id="server_seq" onchange="goAnnouncementList(1);">
		                        <option value="" label="-전체-" />
		                        <option value="1" ${paramMap.server_seq eq '1' ? "selected":""}>미래입찰연구소</option>
								<option value="4" ${paramMap.server_seq eq '4' ? "selected":""}>비드컨트롤</option>
		                    </select> --%>
		                    [
		                    <label>도급공고 : </label>
		                    <select name="searchKeyword2" id="" onchange="goAnnouncementList(1);">
		                        <option value="" label="-전체-" />
		                        <option value="Li" ${paramMap.searchKeyword2 eq 'Li' ? "selected":""}>면허</option>
								<option value="Lo" ${paramMap.searchKeyword2 eq 'Lo' ? "selected":""}>지역</option>
		                    </select>
		                    ]
		                    <label>순공사원가 : </label>
		                    <select name="costPrice_yn" id="" onchange="goAnnouncementList(1);">
		                        <option value="" label="-전체-" />
		                        <option value="Y" ${paramMap.costPrice_yn eq 'Y' ? "selected":""}>신청</option>
								<option value="N" ${paramMap.costPrice_yn eq 'N' ? "selected":""}>미신청</option>
		                    </select>
						</div>
	
						<div>
							<label for="">기간 : </label>
							
							<webcmm:combo items="${searchDateTypeList }" type="select" name="searchDateType" selected="${paramMap.searchDateType }" />
							<webcmm:combo items="${searchTimeList }" type="select" name="searchTime" id="searchTime" selected="${paramMap.searchTime }" />
							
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
				</form>
					
				<!--[Content area]-->
				<div class="cont_box">

					<!--[Table content area]-->
					<div class="table_box">

						<div class="fb fl" style="margin-bottom:10px; padding-left:10px;">
							총 : <fmt:formatNumber value="${paginationInfo.totalRecordCount }" pattern="#,###" /> 건 
							(<font color="black">${myboxTotalCount.priceCount}</font>/<font color="blue">${myboxTotalCount.okCount}</font>/<font color="red">${myboxTotalCount.notOkCount}</font>)
							수동:${myboxTotalCount.okCount-myboxTotalCount.autoCount}/자동:${myboxTotalCount.autoCount}
						</div>
						 
						<div class="fr" style="margin-bottom:10px; padding-right:10px;">

							<webcmm:combo items="${recordCountPerPageList }" type="select" id="tempRecordCountPerPage" selected="${paramMap.recordCountPerPage }" />
							
							<input type="text" id="listMbMemo" value="" maxlength="100"/>
							<a href="#" class="btn27 btnGray27 btn_all_insert_memo"><span>메모</span></a>
<!-- 							<a href="#" class="btn27 btnGray27 btn_mybox_update"><span>갱신</span></a> -->
                            <a href="#" class="btn27 btnGreen27 btn_vip"><span>VIP 낙찰사정율 분포조회</span></a>
							<c:if test="${paramMap.vipTest eq 'vipTest'}">
                            <a href="javascript:fnMyboxResult()" class="btn27 btnGreen27"><span>자동등록 결과</span></a>
                            </c:if>
						</div>
						<div class="clear"></div>
						<div class="fb fl" style="padding-left:10px;color:red" id="changeCheckDiv"></div>	
						
						<c:set var="iframeCol" value="14"/>
						<c:if test="${paramMap.vipTest eq 'vipTest'}">
						<c:set var="iframeCol" value="12"/>
						</c:if>
						
						<table class="table01" width="100%">

							<colgroup>
								<col width="30px;"/>
								<col width="30px;"/>
								<col width="50px;"/>
								<col width="50px;"/>
								<col width="80px;"/>
								<col width="auto;"/>
								<col width="auto;"/>
								<col width="auto;"/>
								<col width="auto;"/>
								<col width="120px;"/>
								<col width="90px;"/>
								<col width="90px;"/>
								<c:if test="${paramMap.vipTest ne 'vipTest'}">
								<col width="auto;"/>
								<col width="auto;"/>
								</c:if>
							</colgroup>

							<caption>
								목록
							</caption>

							<thead>
								<tr>
									<th scope="col"><input type="checkbox" name="memoAll" class="memoAll"/></th>
									<th scope="col">자동</th>
									<th scope="col">번호</th>
									<th scope="col">분류</th>
									<th scope="col">업체</th>
									<th scope="col">공고명</th>
									<th scope="col">공고번호<br/>발주처</th>
									<th scope="col">면허</th>
									<th scope="col">지역제한</th>
									<th scope="col">기초금액<br/>추정가격</th>
									<th scope="col">투찰마감<br/>등록마감</th>
									<th scope="col">개찰일시</th>
									<c:if test="${paramMap.vipTest ne 'vipTest'}">
									<th scope="col">업체명</th>
									<th scope="col" class="bg">낙찰가</th>
									</c:if>
								</tr>
							</thead>

							<tbody>
								<c:choose>
									<c:when test="${!empty announcementList }">
										<c:forEach var="announcement" items="${announcementList }" varStatus="status">
											<%-- mybox 처리 여부에 따른 활성화 표시 처리 --%>
											<c:choose>
												<c:when test="${!empty announcement.totalMyboxCnt && (announcement.myBoxCompleteYn ne 'Y' or announcement.alphaNotChkCnt ne '0')}">
													<c:set var="trStyle" value=";background-color:#fff4cb" />
												</c:when>
												<c:otherwise>
													<c:set var="trStyle" value="" />
												</c:otherwise>
											</c:choose>
											<tr style="${trStyle}">
												<td class="txt_pad">
													<c:choose>
														<c:when test="${announcement.isImportance == 'Y' }">
															<a href="#" class="btn_star_off" asm-data="number=${announcement.number }">
																<img src="${resourcePrefix }/images/common/icon/icon_star_on.gif" alt="" />
															</a>
														</c:when>
														<c:otherwise>
															<a href="#" class="btn_star_on" asm-data="number=${announcement.number }">
																<img src="${resourcePrefix }/images/common/icon/icon_star_off.gif" alt="" />
															</a>
														</c:otherwise>
													</c:choose>
													<br/>
													<input type="checkbox" name="number" value="${announcement.number }" />
												</td>
												<td class="txt_pad">
												<c:choose>
													<c:when test="${adminStaff.partNum eq '13'}">
													${announcement.autoCheckStr}
													</c:when>
													<c:otherwise>
														<c:forEach var="autoStr" items="${fn:split(announcement.autoCheckStr,'|')}" varStatus="autoStatus">
														<c:if test="${autoStr eq adminStaff.name}"><font color="red">√</font></c:if>
														</c:forEach>
													</c:otherwise>
												</c:choose>
												</td>
												<td class="txt_pad">
													<asm.egov:pageItemNumber paginationInfo="${paginationInfo }" index="${status.index }" />
													<a href="#" class="btn_analysis_announcement_detail" asm-data="number=${announcement.number }">▼</a>
												</td>
												<td class="txt_pad">시설</td>
												<td class="txt_pad">
													<c:choose>
														<c:when test="${!empty announcement.totalMyboxCnt }">
															<c:choose>
																<c:when test="${announcement.myBoxCompleteYn eq 'Y' }">
																	<font color="black">${announcement.totalMyboxCnt }</font>
																	/<font color="blue">${announcement.priceChkCnt }</font>
																	:<font color="red">${announcement.memoAllChkCnt }</font><!-- 메모있는건수 -->
																</c:when>
																<c:otherwise>
																	<strong>
																	<font color="black">${announcement.totalMyboxCnt }</font>
																	/<font color="blue">${announcement.priceChkCnt }</font>
																	:<font color="red">${announcement.memoAllChkCnt }</font>
																	</strong>
																</c:otherwise>
															</c:choose>
														</c:when>
														<c:otherwise>-</c:otherwise>
													</c:choose>
												</td>
												<td class="txt_pad">
													<a href="#" class="blue btn_go_front_bidding_detail" asm-data="number=${announcement.number }">
														${announcement.noticeName }
														<!-- 공고 아이콘 -->
														<mr:noticeIcon contractMethod="${announcement.contractMethod }"
																		noticeType="${announcement.noticeType }"
																		bidType="${announcement.bidType }"
																		explainLimit="${announcement.explainLimit }"
																		coWorkAccept="${announcement.coWorkAccept }"
																		coWorkAcceptClose="${announcement.coWorkAcceptClose }"/>
														<c:if test="${announcement.aPrice>0}"><span style="padding-left:2px;padding-right:2px;vertical-align:text-bottom;color:#fff;" class="btnBase31">A</span></c:if>
														<c:if test="${announcement.costPrice>0}"><span style="vertical-align:text-bottom;color:#fff;" class="btnRed27">순</span></c:if>				
													</a>
												</td>
												<td class="txt_pad">
													${announcement.noticeNumber }<c:if test="${!empty announcement.noticeChasu }">-${announcement.noticeChasu }</c:if>
													<br/>
													<a href="#" class="btn_go_admin_analysis_organ_basic_list1" asm-data="organOrder=${announcement.organOrder}&local1=${announcement.local1}&local2=${announcement.local2}&licenseCode=">${announcement.organOrder }</a>
													
												</td>
												<td class="txt_pad"><a href="#" class="btn_go_admin_analysis_organ_basic_list2" asm-data="organOrder=${announcement.organOrder}&local1=${announcement.local1}&local2=${announcement.local2}&licenseCode=${announcement.licenseCode}">${announcement.licenseName }</a></td>
												<td class="txt_pad"><a href="#" class="btn_go_admin_analysis_organ_basic_list3" asm-data="noticeOrgan=${announcement.noticeOrgan}&local1=${announcement.local1}&local2=${announcement.local2}&licenseCode=${announcement.licenseCode}">${announcement.localName }</a></td>
												<td class="txt_pad txt_r">
													<font color="blue" style="font-weight: bold;"><fmt:formatNumber value="${announcement.basePrice}" pattern="#,###" /></font><br/><fmt:formatNumber value="${announcement.assumPrice}" pattern="#,###" />
												</td>
												<td class="txt_pad">
												<fmt:formatDate value="${now}" pattern="yyyy-MM-dd" var="nyear1"/>
												<mr:formatDate type="long" value="${announcement.closeBidTime }" view="nowDate" var="nyear2"/>
												<c:choose>
													<c:when test="${nyear1 eq nyear2}">
													<font color="red" style="font-weight: bold;">
														<mr:formatDate type="long" value="${announcement.closeBidTime }" view="simple" default="-"/></font>
														<br/><mr:formatDate type="long" value="${announcement.bidJoinFinishTime }" view="simple" default="-"/>
													
													</c:when>
													<c:otherwise>
													<font color="green" style="font-weight: bold;">
														<mr:formatDate type="long" value="${announcement.closeBidTime }" view="simple" default="-"/></font>
														<br/><mr:formatDate type="long" value="${announcement.bidJoinFinishTime }" view="simple" default="-"/>
													</c:otherwise>
												</c:choose>
												</td>
												<td class="txt_pad">
													<mr:formatDate type="long" value="${announcement.openBidTime }" view="simple" default="-"/>
												</td>
												<c:set var="companyName">${announcement.companyName }</c:set>
												<c:set var="styleBox" value=""/>
												<c:if test="${ not empty companyName}">
													<c:if test="${not empty announcement.hasMemberColor}">
													<c:set var="styleBox">style='border:2px solid ${announcement.hasMemberColor};'</c:set>
													</c:if>
													<c:if test="${empty announcement.hasMemberColor}">
														<c:choose>
															<c:when test="${announcement.companyName eq '재입찰'}">
																<c:set var="styleBox">style='border:5px solid black;font-weight: bold;'</c:set>
															</c:when>	
															<c:when test="${announcement.checkMember eq 'Y' }">
															<c:set var="styleBox">style='border:2px solid grey;'</c:set>
															</c:when>
														</c:choose>
													</c:if>
												</c:if>
												<c:if test="${paramMap.vipTest ne 'vipTest'}">
												<td class="txt_pad" ${styleBox}>
												${announcement.companyName} 
												<c:if test="${announcement.companyName ne announcement.nfCompanyName}">
												<font color='red'><br/>${announcement.nfCompanyName}</font>
												<%-- 색상:${announcement.nfHasMemberColor} --%>
												</c:if>
												</td>
												<td class="txt_pad" >
													<c:if test="${!empty announcement.resultPrice && announcement.resultPrice > 0 }">													
														<a href="#" class="blue btn_go_front_successbid_detail" asm-data="number=${announcement.number }">
															<fmt:formatNumber value="${announcement.resultPrice }" pattern="#,###" />
														</a>
													<br/><font color='red'><fmt:formatNumber value="${announcement.confirmRateString }" type="pattern" pattern="0.0000" /> %</font>
													 <%--
													 <c:choose>
													 	<c:when test="${announcement.costPriceYn eq 'Y'}">
													 		<fmt:formatNumber value="${(announcement.costPrice*0.98)*(announcement.prePrice / announcement.basePrice)}" pattern="#,###" />
													 	</c:when>
													 	<c:when test="${announcement.aPrice > 0}">
													 		<fmt:formatNumber value="${((announcement.prePrice -  announcement.aPrice)*(announcement.lowLimit*0.01))+announcement.aPrice}" pattern="#,###" />
													 	</c:when>
													 	<c:otherwise>
													 	</c:otherwise>
													 </c:choose>
													 costPriceYn= ${announcement.costPriceYn}
													costPrice = ${announcement.costPrice }
													prePrice= ${announcement.prePrice }
													basePrice= ${announcement.basePrice }
													aPrice= ${announcement.aPrice }
													lowLimit= ${announcement.lowLimit } --%>
													</c:if>
												</td>
												</c:if>
											</tr>
											<tr>
												<td colspan="${iframeCol}"><iframe src="" width="98%"  id="iframe_${announcement.number }" style="display: none;" scrolling="no" class="iframe"></iframe></td>
											</tr>
										</c:forEach>
									</c:when>
									<c:otherwise>
										<tr>
											<td class="txt_pad" colspan="${iframeCol}">데이터가 없습니다.</td>
										</tr>
									</c:otherwise>
								</c:choose>
							</tbody>

						</table>

					</div>
					<!--[Table content area end]-->

					<!--[Paging]-->
					<div style="width:300px; padding-top:10px; margin:auto;">
						<ui:pagination paginationInfo = "${paginationInfo}" type="admin" jsFunction="goAnnouncementList"/>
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

<c:if test="${paramMap.vipTest eq 'vipTest'}">
<div id="result_dialog" title="자동등록 결과" style="background-color: white;display:none">
	<p> > 입력대상 : 개찰마감일 기준 기초금액이 있는 공고</p>
	<p> > VIP 기준데이터 : 낙찰사정율, 예외구간, 10억이상, 10억이상 예외구간 적용</p>
	<table width="100%" class="table06">
		<tr>
		<td class="tbg" style="border-left:#cdcdcd solid 1px;width:15%">공고번호</td>
		<td class="tbg" style="border-left:#cdcdcd solid 1px;width:10%">공고차수</td>
		<td class="tbg" style="border-left:#cdcdcd solid 1px;width:auto">공고명</td>
		<td class="tbg" style="border-left:#cdcdcd solid 1px;width:10%">업체수</td>
		<td class="tbg" style="border-left:#cdcdcd solid 1px;width:10%">완료건수</td>
		<td class="tbg" style="border-left:#cdcdcd solid 1px;width:10%">실패건수</td>
		</tr>
	<tbody>
	<c:forEach var="row" items="${myboxResultList}" varStatus="status">
	<tr>
	    <td style='border-left:#cdcdcd solid 1px' align='center'>${row.noticeNumber}</td>
	    <td align='center'>${row.noticeChasu}</td>
		<td>${row.noticeName}</td>
		<td align='center'>${row.compCnt}</td>
		<td align='center'>${row.resultCnt}</td>
		<td align='center'>${row.errorCnt}</td>
	</tr>
	</c:forEach>
	<c:if test="${empty myboxResultList}">
	<tr>
		<td colspan="6" style='border-left:#cdcdcd solid 1px' align='center'>검색결과가 없습니다.</td>
	</tr>
	</c:if>
	</tbody>
	</table>
</div>
</c:if>

<!-- Script Defined -->
<jsp:include page="/WEB-INF/jsp/common/layout/includeScript.jsp" />

<script type="text/javascript">
$(document).ready(function() {
	changeCheck();

	if("${paramMap.vipTest}"!="vipTest"){
		//사정율목록
		processAnalysis();
	}
	
	// 노출 개수 변경
	$('#tempRecordCountPerPage').bind('change', function() {
		$('#recordCountPerPage').val($(this).val());
		goAnnouncementList(1);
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
		goAnnouncementList(1);
	});
	
	// 검색 키워드 바인딩
	$('input[name=searchKeyword]').bind('keydown', function(e) {
		if (e.keyCode == 13) {
			goAnnouncementList(1);
		}
	});
	
	// 분석 공고 상세보기 버튼 바인딩
	$('.btn_analysis_announcement_detail').bind('click', function(e) {
		e.preventDefault();
		
		var data = $(this).attr('asm-data');
		var number = ASM.getParameter('number', data);
		var masterCheck = '';
		if($('input:checkbox[name=master]').is(':checked') == true){
			masterCheck = 'Y';
		}
		
		$iframe = $('#iframe_'+number);
		

		if($iframe.css('display') == 'none'){
			$('iframe').hide();
			$('iframe').attr('src','');
			
			var url = '/admin/analysis/announcement/detail.do?number=' + number + '&master='+masterCheck ;
			if("${paramMap.vipTest}"=="vipTest"){
				url = '/admin/analysis/announcement/Tdetail.do?number=' + number + '&master='+masterCheck ;
			}
			$('#iframe_'+number).attr('src', url);
			$('#iframe_'+number).show();
	
		}else{
			//현재 펼처진 모든 아이프레임 숨기기
			$('iframe').hide();
			$('iframe').attr('src','');
		}
		 
	});

	$("iframe").load( function () {
		console.log("1");
        var c = (this.contentWindow || this.contentDocument);
        if (c.document) d = c.document;
        var ih = $(d).outerHeight();
        //var iw = $(d).outerWidth();
        $(this).css({
            height: ih
        });
        

    }); 
	// 사용자 입찰공고 상세 바로가기 버튼 바인딩
	$('.btn_go_front_bidding_detail').bind('click', function(e) {
		e.preventDefault();
		
		var data = $(this).attr('asm-data');
		var number = ASM.getParameter('number', data);
		
		// 관리자로 사용자 입찰공고 상세 이동
		AdminFrontLink.biddingDetail(number);
	});
	
	// 사용자 낙찰정보 상세 바로가기 버튼 바인딩
	$('.btn_go_front_successbid_detail').bind('click', function(e) {
		e.preventDefault();
		
		var data = $(this).attr('asm-data');
		var number = ASM.getParameter('number', data);
		
		// 분석업체 상세 이동
		AdminFrontLink.successBidDetail(number);
	});
	
	//전체 체크박스
	$('.memoAll').bind('click', function(e) {
		if($(this).is(":checked") ){
			$("input[name=number]").prop("checked", true);//전체체크
			
		}else{
			$("input[name=number]").prop("checked", false);//전체체크해제
		}
	});
	
	// 전체 메모 등록 버튼 바인딩 (체크된 항목들에 일괄적으로 메모를 넣는다.)
	$('.btn_all_insert_memo').bind('click', function(e) {
		e.preventDefault();
		
		var listMbMemo = $('#listMbMemo').val();
		var numberList = new Array();
		
		$('input[name=number]:checked').each(function() {
			numberList.push($(this).val());
		});
		
		if (ASM.util.isEmpty(listMbMemo)) {
			alert('메모를 입력 해주세요.');
			$('#listMbMemo').focus();
			return false;
		}
		
		if (numberList.length == 0) {
			alert('공고를 선택해주세요.');
			$('input[name=number]:first').focus();
			return false;
		}
		
		//2019-09-06
		var masterCheck = 'N';
		if($('input:checkbox[name=master]').is(':checked') == true){
			masterCheck = 'Y';
		}
		
		ASM.ajax.post('/admin/analysis/announcement/mybox/memo/update.json', {
			data : {
				mbMemo : listMbMemo,
				number : numberList,
				master : masterCheck
			},
			success : function(data, processResult) {
				ASM.reload();
			}
		});
	});
	
	// 별 활성화 바인딩
	$('.btn_star_on').bind('click', function(e) {
		e.preventDefault();
		
		var data = $(this).attr('asm-data');
		var number = ASM.getParameter('number', data);
		
		ASM.ajax.post('/admin/analysis/announcement/importance/update.json', {
			data : {
				number : number,
				isImportance : 'Y'
			},
			success : function(data, processResult) {
				ASM.reload();
			}
		});
	});
	
	// 별 비활성화 바인딩
	$('.btn_star_off').bind('click', function(e) {
		e.preventDefault();
		
		var data = $(this).attr('asm-data');
		var number = ASM.getParameter('number', data);
		
		ASM.ajax.post('/admin/analysis/announcement/importance/update.json', {
			data : {
				number : number,
				isImportance : 'N'
			},
			success : function(data, processResult) {
				ASM.reload();
			}
		});
	});
	
	// 갱신 버튼 바인딩
	$('.btn_mybox_update').bind('click', function(e) {
		e.preventDefault();
		
		alert('서비스 준비중 입니다.');
	});
	
	// vip 낙찰사정율 분포조회 Link
	$('.btn_vip').bind('click', function(e) {
		e.preventDefault();
				
		// 나의 입찰실 > 투찰실 이동
		AdminFrontLink.vipAdmin();
	});
	
	// 분석실 발주처 낙찰 분석 기본분석 바로가기 버튼 바인딩
	$('.btn_go_admin_analysis_organ_basic_list1').bind('click', function(e) {
		e.preventDefault();
		
		var data = $(this).attr('asm-data');
		
		AdminLink.adminOrganBasicListNew(data);
	});
	
	// 분석실 발주처 낙찰 분석 기본분석 바로가기 버튼 바인딩
	$('.btn_go_admin_analysis_organ_basic_list2').bind('click', function(e) {
		e.preventDefault();
		
		var data = $(this).attr('asm-data');
		
		AdminLink.adminOrganBasicListNew(data);
	});
	
	// 분석실 발주처 낙찰 분석 기본분석 바로가기 버튼 바인딩
	$('.btn_go_admin_analysis_organ_basic_list3').bind('click', function(e) {
		e.preventDefault();
		
		var data = $(this).attr('asm-data');
		
		AdminLink.adminOrganBasicListNew(data);
	});
});

//사정율 목록
function processAnalysis() {
	var actionUrl = "/admin/analysis/all.do";
	var numberStr = "";
		
	ASM.ajax.post(actionUrl, {
		formSelector : '#analysisForm',
		success : function(data) {
			$('#resultContainer').html(data);
		}
	});
}

function goAnnouncementList(pageIndex) {
	$('input[name=searchKeyword]').val($.trim($('input[name=searchKeyword]').val()));
	$('#pageIndex').val(pageIndex);
	if("${paramMap.vipTest}"=="vipTest"){
		$('#searchForm').attr("action","/admin/analysis/Tannouncement.do");
	}else{
		$('#searchForm').attr("action","/admin/analysis/announcement.do");
	}
	$('#searchForm').submit();
}


function fnMyboxResult(){
	$( "#result_dialog" ).dialog({
	      autoOpen: false,
	      resizable: false,
	      width:700,
	      height:500,
	      modal: true,
	      title:"자동등록 결과확인(매일 오전9시 자동등록)"		    	    
	});
	
	$( "#result_dialog" ).dialog( "open" );
}

//기초금액 변경 확인
function changeCheck(){
	const time = new Date();
    const hour = time.getHours();
    const minutes = time.getMinutes();
    const seconds = time.getSeconds();
    
    //$('#changeCheckDiv').text(hour +":" + minutes + ":"+seconds);
   	console.log("check..."+hour +":" + minutes + ":"+seconds);
    
    $.ajax({
    	type:"POST",
    	url:'/admin/analysis/announcement/isBasePriceUpdateList.json',
    	success : function(data, processResult) {
    		if(data.processResult.resultCode==200){
    			$('#changeCheckDiv').text("기초금액 변경 공고가 있습니다.");
    		}else{
    			$('#changeCheckDiv').text("");
    		}
		},
		fail : function(data, processResult) {
			console.log(data);
		}
    });
	
	setTimeout(changeCheck,(1000*60)*30); //30분
}

</script>
</body>
</html>