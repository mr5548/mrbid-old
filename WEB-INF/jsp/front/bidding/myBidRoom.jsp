<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/WEB-INF/jsp/common/layout/includeCommon.jsp" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
	<jsp:include page="/WEB-INF/jsp/common/layout/includeFrontHead.jsp" />
	<style>
	.selected {background-color:#eee;}
<%--input[type="button"].checkPrice {font-size:9pt; color:red; padding-top:3px; cursor:hand; width:92px;}--%>
	.checkPrice {font-size:9pt; color:red; padding:10px; cursor:pointer; width:92px; border: 1px solid #ececec; background-color: #bdc1d1;}
	@page {
	  size: 297mm 210mm; // 프린트 사이즈	 
	}
	</style>
</head>
<jsp:useBean id="now" class="java.util.Date" />
<body>
<div id="index" class="Layout02">
	
	<div id="wrap">

	<!--[Top]-->
	<jsp:include page="/WEB-INF/jsp/common/layout/includeFrontTopNew.jsp" />
	<!--[Top End]-->

	<!--[Content]-->
	<div id="content" class="Middle">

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
            	<p>Home&nbsp;&nbsp;>&nbsp;&nbsp;나의입찰실&nbsp;&nbsp;>&nbsp;&nbsp;투찰실</p>
            </div>
        </div>

		<div class="content_box">
			<table width="100%">
				<tbody>
					<tr>
						<!-- <td class="Sub_body010"></td> -->
						<td class="Sub_body012" valign="top">

							<!-- 탭영역 -->
							<jsp:include page="./include/myBidTab.jsp" >
								<jsp:param name="tabType" value="room" />
							</jsp:include>
							
							<!-- 이벤트 안내글 -->
							
							<!-- <div style="width: 95%;height:180px; padding: 5px; border: 1px solid #B6B6B6;margin: auto;outline: 5px dotted #B6B6B6; background-color: #F7F7ED;">
								<h3 style="background:url(/resources/front/images/event/btn_title.png) left top no-repeat;background-size: 25px;padding-top:3px;padding-left:30px;margin-top:10px;margin-left:50px;font:bold 16px Dotum,'돋움', tahoma,sans-serif,arial,verdana;">
								새해맞이 이벤트
								</h3>
								
								<div style="float:left;width: 50%;margin-top:15px; padding-left:100px;">
								  <dl>
								    <dt style="font-weight:700">응모기간</dt>
								    <dd>- (응모권 지급) 2016.1.11(월) ~ 2.12(금)</dd>
								    <dd>- (룰렛 실행) 2016.1.11(월) ~ 2.19(금)</dd>
								    <dt style="font-weight:700;margin-top:15px">응모대상</dt>
								    <dd>- 해당일의 대상 입찰공고 제시금액 100% 이행시 개찰마감일로 부터 3일까지 응모권 1개 지급</dd>
								    <dt style="font-weight:700;margin-top:15px">응모방법</dt>
								    <dd>- 응모기간중 이벤트 메뉴로 이동하여 사용가능한 응모권 만큼 룰렛 실행하여 당첨 여부 확인</dd>
								  </dl> 
								</div>
								 
								<div style="float:right;width: 30%;padding-top:40px">
								<img src="/resources/front/images/event/btn_event.gif" width="180px" onclick="fnSetEvent()" style="cursor: pointer;"/>
								</div>
							</div> -->
							  
							<!--// 이벤트 안내글 -->
							
							<div class="clear" style="margin-top:30px"></div>
							
							<!--[달력 테이블]-->
							<table width="100%" class="bid_box">
								<tbody>
									<tr>
										<td colspan="2" align="center">

											<!--[달력버튼]-->
											<div class="calendar_btn">
												<!-- <div class="fl"> -->
												<div>
													<a href="/mybox/bidroom.do?year=${dailyInfo.prevYear }&month=${dailyInfo.prevMonth }" class="btn_calendar_navi"><img src="${resourcePrefix}/images/common/mr_previous_month.gif" alt="지난달" /></a>
												</div>
												<!-- <div class="fl fb txt_pad2" style="width:100px; margin:auto;"> -->
												<div class="txt">
													${dailyInfo.year }년 ${dailyInfo.month }월
												</div>
												<!-- <div class="fl"> -->
												<div>
													<a href="/mybox/bidroom.do?year=${dailyInfo.nextYear }&month=${dailyInfo.nextMonth }" class="btn_calendar_navi"><img src="${resourcePrefix}/images/common/mr_next_month.gif" alt="다음달" /></a>
												</div>
												<div class="clear"></div>
											</div>
											<!--[달력버튼 end]-->

										</td>
									</tr>
									<tr>
										<!-- <td valign="top" style="width:120px;"> -->
										<td valign="top" class="left_td">

											<!--[왼쪽 메뉴 항목]-->
											<!-- <div class="div_margin8" style="width:120px;"> -->
											<div>
												<table width="100%" class="calendar_table calendar_tb tb_style">

													<tbody>
														<tr>
															<!-- <td class="topbg fb txt_c">날짜</td> -->
															<th>날짜</th>
														</tr>
														<tr>
															<!-- <td class="topbg fb txt_c">요일</td> -->
															<th>요일</th>
														</tr>
														<tr>
															<%-- <td class="fb txt_c <c:if test="${paramMap.biddingType eq 'bidJoinFinish' }">selected</c:if>"> --%>
															<td <c:if test="${paramMap.biddingType eq 'bidJoinFinish' }">selected</c:if>">
																<a href="/mybox/bidroom.do?biddingType=bidJoinFinish" class="btn_bidding_type">등록마감</a>
															</td>
														</tr>
														<tr>
															<%-- <td class="fb txt_c <c:if test="${paramMap.biddingType eq 'closeBid' }">selected</c:if>"> --%>
															<td <c:if test="${paramMap.biddingType eq 'closeBid' }">selected</c:if>">
																<a href="/mybox/bidroom.do?biddingType=closeBid" class="btn_bidding_type">투찰마감</a>
															</td>
														</tr>
														<tr>
															<%-- <td class="fb txt_c <c:if test="${paramMap.biddingType eq 'analysis' }">selected</c:if>"> --%>
															<td <c:if test="${paramMap.biddingType eq 'analysis' }">selected</c:if>">
																<a href="/mybox/bidroom.do?biddingType=analysis" class="btn_bidding_type">분석완료</a>
															</td>
														</tr>
														<tr>
															<%-- <td class="fb txt_c <c:if test="${paramMap.biddingType eq 'noBid' }">selected</c:if>"> --%>
															<td <c:if test="${paramMap.biddingType eq 'noBid' }">selected</c:if>">
																<a href="/mybox/bidroom.do?biddingType=noBid" class="btn_bidding_type">미확인</a>
															</td>
														</tr>
													</tbody>

												</table>
											</div>
											<!--[왼쪽 메뉴 항목 end]-->

										</td>
										<!-- <td valign="top" style="width:auto;"> -->
										<td valign="top" class="calendar_tb right_tb">
											
											<!--[달력]-->
											<!-- <div class="div_margin11"> -->
											<div>
												<table width="100%" class="calendar_table line_tb">

													<tbody>
														<!-- <tr class="topbg fb"> -->
														<tr>
															<c:forEach var="daily" items="${dailyInfo.dailyList }" varStatus="dailyStatus">
																<c:choose>
																	<c:when test="${daily.current eq 'Y' }">
																		<c:set var="dailyCss" value=" class=\"currentday\"" />
																	</c:when>
																	<c:when test="${daily.dayOfWeek eq '토' }">
																		<c:set var="dailyCss" value=" class=\"tblue\"" />
																	</c:when>
																	<c:when test="${daily.dayOfWeek eq '일' }">
																		<c:set var="dailyCss" value=" class=\"tred\"" />
																	</c:when>
																	<c:otherwise>
																		<c:set var="dailyCss" value="" />
																	</c:otherwise>
																</c:choose>
																<%-- <td${dailyCss }>${daily.date }</td> --%>
																<th${dailyCss } id="async_table_date_${dailyStatus.index}">${daily.date }</th>
															</c:forEach>
														</tr>
														<!-- <tr class="topbg"> -->
														<tr class="txt">
															<c:forEach var="daily" items="${dailyInfo.dailyList }" varStatus="dailyStatus">
																<c:choose>
																	<c:when test="${daily.current eq 'Y' }">
																		<c:set var="dailyCss" value=" class=\"currentday\"" />
																	</c:when>
																	<c:when test="${daily.dayOfWeek eq '토' }">
																		<c:set var="dailyCss" value=" class=\"tblue\"" />
																	</c:when>
																	<c:when test="${daily.dayOfWeek eq '일' }">
																		<c:set var="dailyCss" value=" class=\"tred\"" />
																	</c:when>
																	<c:otherwise>
																		<c:set var="dailyCss" value="" />
																	</c:otherwise>
																</c:choose>
																<td${dailyCss }>${daily.dayOfWeek }</td>
															</c:forEach>
														</tr>
														<tr>
															<c:forEach var="daily" items="${dailyInfo.dailyList }" varStatus="dailyStatus">
																<c:set var="dateSelected" value="" />
																<c:if test="${paramMap.biddingType eq 'bidJoinFinish'}">
																	<c:choose>
																		<c:when test="${!empty paramMap.date }">
																			<c:if test="${paramMap.date eq daily.date }">
																				<c:set var="dateSelected" value="class=\"selected\"" />
																			</c:if>
																		</c:when>
																		<c:otherwise>
																			<c:set var="dateSelected" value="class=\"selected\"" />
																		</c:otherwise>
																	</c:choose>
																</c:if>
																<td ${dateSelected }>
																	<c:choose>
																		<c:when test="${!empty daily.bidJoinFinishCount &&  daily.bidJoinFinishCount > 0}">
																			<a href="/mybox/bidroom.do?biddingType=bidJoinFinish&year=${daily.year }&month=${daily.month }&date=${daily.date}&isMemo=all" class="btn_calendar_date">${daily.bidJoinFinishCount }</a>
																		</c:when>
																		<c:otherwise>&nbsp;</c:otherwise>
																	</c:choose>
																</td>
															</c:forEach>
														</tr>
														<tr>
															<c:forEach var="daily" items="${dailyInfo.dailyList }" varStatus="dailyStatus">
																<c:set var="dateSelected" value="" />
																<c:if test="${paramMap.biddingType eq 'closeBid'}">
																	<c:choose>
																		<c:when test="${!empty paramMap.date }">
																			<c:if test="${paramMap.date eq daily.date }">
																				<c:set var="dateSelected" value="class=\"selected\"" />
																			</c:if>
																		</c:when>
																		<c:otherwise>
																			<c:set var="dateSelected" value="class=\"selected\"" />
																		</c:otherwise>
																	</c:choose>
																</c:if>
																<td ${dateSelected }>
																	<c:choose>
																		<c:when test="${!empty daily.closeBidCount &&  daily.closeBidCount > 0}">
																			<a href="/mybox/bidroom.do?biddingType=closeBid&year=${daily.year }&month=${daily.month }&date=${daily.date}&isMemo=all" class="btn_calendar_date">${daily.closeBidCount }</a>
																		</c:when>
																		<c:otherwise>&nbsp;</c:otherwise>
																	</c:choose>
																</td>
															</c:forEach>
														</tr>
														<tr>
															<c:forEach var="daily" items="${dailyInfo.dailyList }" varStatus="dailyStatus">
																<c:set var="dateSelected" value="" />
																<c:if test="${paramMap.biddingType eq 'analysis'}">
																	<c:choose>
																		<c:when test="${!empty paramMap.date }">
																			<c:if test="${paramMap.date eq daily.date }">
																				<c:set var="dateSelected" value="class=\"selected\"" />
																			</c:if>
																		</c:when>
																		<c:otherwise>
																			<c:set var="dateSelected" value="class=\"selected\"" />
																		</c:otherwise>
																	</c:choose>
																</c:if>
																<td ${dateSelected }>
																	<c:choose>
																		<c:when test="${!empty daily.analysisCount &&  daily.analysisCount > 0}">
																			<a href="/mybox/bidroom.do?biddingType=analysis&year=${daily.year }&month=${daily.month }&date=${daily.date}&isMemo=all" class="btn_calendar_date">${daily.analysisCount }</a>
																		</c:when>
																		<c:otherwise>&nbsp;</c:otherwise>
																	</c:choose>
																</td>
															</c:forEach>
														</tr>
														<tr>
															<c:forEach var="daily" items="${dailyInfo.dailyList }" varStatus="dailyStatus">
																<c:set var="dateSelected" value="" />
																<c:if test="${paramMap.biddingType eq 'noBid'}">
																	<c:choose>
																		<c:when test="${!empty paramMap.date }">
																			<c:if test="${paramMap.date eq daily.date }">
																				<c:set var="dateSelected" value="class=\"selected\"" />
																			</c:if>
																		</c:when>
																		<c:otherwise>
																			<c:set var="dateSelected" value="class=\"selected\"" />
																		</c:otherwise>
																	</c:choose>
																</c:if>
																<td ${dateSelected }>
																	<c:choose>
																		<c:when test="${!empty daily.noBidCount &&  daily.noBidCount > 0}">
																			<a href="/mybox/bidroom.do?biddingType=noBid&year=${daily.year }&month=${daily.month }&date=${daily.date}&isMemo=all" id="async_calendar_data_${dailyStatus.index}" class="btn_calendar_date">${daily.noBidCount }</a>
																		</c:when>
																		<c:otherwise>&nbsp;</c:otherwise>
																	</c:choose>
																</td>
															</c:forEach>
														</tr>
													</tbody>

												</table>
											</div>
											<!--[달력 end]-->

										</td>
									</tr>
								</tbody>

							</table>
							<!--[달력 테이블 end]-->
							
							<form name="searchForm" id="searchForm" method="post" action="/mybox/bidroom.do">
							<!--[정보 안내]-->
							<div class="div_margin14 cont_top">
							
								<div class="memo">* <strong>분석금액</strong>에 마우스를 올리시면 메모확인이 가능합니다.</div>

								<!-- <div class="fl content_ico_div3 div_margin10"> -->
								<div class="cont_tit">
									<%-- [<span class="blue2">${frontUser.mpCName }</span>] 검색결과 : <span class="blue2"><fmt:formatNumber value="${paginationInfo.totalRecordCount }" pattern="#,###" /></span> 건이 검색되었습니다. --%>
									[<strong>${frontUser.mpCName }</strong>] 검색결과 : <strong><fmt:formatNumber value="${paginationInfo.totalRecordCount }" pattern="#,###" /></strong> 건이 검색되었습니다.
								</div>

								<!-- <div class="fl fb blue2 contentbox_div06_01 div_margin13"> -->
								<div class="contbox_txt">
									담당자 : ${managerInfo.name } 분석관/ 직통전화번호 : <c:out value="${frontUser.mpNum eq '7734' ? '031-484-8848': managerInfo.tel}"/>
									<%-- 담당자 : ${managerInfo.name } ${managerInfo.position eq '사원' ? "분석관":managerInfo.position}/ 직통전화번호 : <c:out value="${frontUser.mpNum eq '7734' ? '031-484-8848': managerInfo.tel}"/> --%>
								</div>

								<!-- <div class="fr txt_pad3"> -->
								<div class="btn_box">
									<a href="#" class="btn_excel_download"><img src="${resourcePrefix}/images/common/mr_btn_xls.gif" align="absmiddle" alt="엑셀저장" /></a>
									<a href="#" class="btn_page_print"><img src="${resourcePrefix}/images/common/mr_btn_print.gif" align="absmiddle" alt="인쇄" /></a>
									<a href="#" class="2024_table_border">테두리보이게</a>									
									<c:if test="${not empty adminStaff}">
									<%-- <a href="#"><img src="${resourceprefix}/images/common/mr_btn_delete2.gif" align="absmiddle" alt="삭제" /></a> --%>
									</c:if>
								</div>

								
									<input type="hidden" name="pageIndex" id="pageIndex" value="${paramMap.pageIndex }" />
									<input type="hidden" name="excelYn" id="excelYn" value="N"/>
									<input type="hidden" name="printYn" id="printYn" value="N"/>
									<input type="hidden" name="biddingType" value="${paramMap.biddingType }" />
									<input type="hidden" name="year" value="${paramMap.year }" /> 
									<input type="hidden" name="month" value="${paramMap.month }" /> 
									<input type="hidden" name="date" value="${paramMap.date }" /> 
									<input type="hidden" name="reLoad" id="reLoad" value="${paramMap.reLoad }" /> 
									<!-- <div class="fr txt_pad3 div_margin"> -->
									<div class="select_box_02">
										<%-- <label for="noticeOrgan">공고 기관 : </label>
							            <webcmm:combo items="${organList }" type="select" name="noticeOrgan" id="noticeOrgan" selected="${paramMap.noticeOrgan }" /> --%>
										
										<select name="license" id="license">
											<option value="">업종전체</option>
											<c:forEach var="licenseCode" items="${licenseDetailList}" varStatus="status">
											<option value="${licenseCode.code}" ${licenseCode.code eq paramMap.license ? "selected":""}>${licenseCode.category}</option>
											</c:forEach>
										</select>
										<select name="isMemo" id="isMemo">
											<option value="all" selected="selected">전체보기</option>
											<option value="price" <c:if test="${paramMap.isMemo eq 'price' }">selected="selected"</c:if>>금액보기</option>
											<option value="memo" <c:if test="${paramMap.isMemo eq 'memo' }">selected="selected"</c:if>>메모보기</option>
										</select>
										<select name="orderType" id="orderType">
										    <option value="openBidTime" ${paramMap.orderType eq 'openBidTime' ? "selected":""}>입찰(개찰)일순</option>
											<option value="closeBidTime" ${paramMap.orderType eq 'closeBidTime' ? "selected":""}>투찰마감일순</option>
											<option value="bidJoinFinishTime" ${paramMap.orderType eq 'bidJoinFinishTime' ? "selected":""}>등록마감일순</option>
											<option value="inputTime" ${paramMap.orderType eq 'inputTime' ? "selected":""}>입력일순</option>
										</select>
	
										<webcmm:combo items="${recordCountPerPageList }" type="select" name="recordCountPerPage" id="recordCountPerPage" selected="${paramMap.recordCountPerPage }" />
									</div>
								
								<div class="clear"></div>
								
								<!-- <div class="memo">* <strong>분석금액</strong>에 마우스를 올리시면 메모확인이 가능합니다.</div> -->

							</div>
							<!--[정보 안내 end]-->

					
							<!--[검색목록]-->
							<table width="100%" class="table04 tb_04 print_target" id="reTop">
								<caption>목록</caption>
								<colgroup>
								    <!-- <col width="2%;"/>
									<col width="4%;"/>
									<col width="auto;"/>
									<col width="8%;"/>
									<col width="10%;"/>
									<col width="8%"/>
									<col width="8%"/>
									<col width="4%"/>
									<col width="8%;"/>
									<col width="120px;"/>
									<col width="45px"/>
									<col width="8%;"/>
									<col width="2%;"/>
									<col width="2%;"/> -->
									 <col width="3%;"/>
									<col width="3%;"/>
									<col width=""/>
									<col width="9%;"/>
									<col width="9%;"/>
									<col width="7%"/>
									<col width="8%"/>
									<col width="7%"/>
									<col width="8%;"/>
									<col width="120px;"/>
									<col width="45px"/>
									<col width="8%;"/>
									<col width="3%;"/>
									<col width="3%;"/>
								</colgroup>

								<thead>
									<tr>
									    <th scope="col" class="bod_l">선택<input type="checkbox" name="chk_all" value="Y"/></th>
										<th scope="col">번호</th>
										<th scope="col">공고명</th>
										<th scope="col">발주기관</th>
										<th scope="col">기초금액<br/>(추정가격)</th>
										<th scope="col">개찰일시<br/>등록마감일</th>
										<th scope="col" class="th_co">투찰마감</th>
										<!-- <th scope="col">갱신일자</th> -->
										<th scope="col">지역</th>
										<th scope="col">업종</th>
										<th scope="col" colspan="2">분석금액</th>
										<th scope="col">버튼</th>
										<th scope="col">신청</th>
										<th scope="col" class="bod_r">투찰</th>
									</tr>
								</thead>

								<tbody>
									<c:choose>
										<c:when test="${!empty biddingList }">
											<c:forEach var="bidding" items="${biddingList }" varStatus="biddingStatus">
												<tr >
												    <td class="bod_l  txt_c"><input name="chkReload" type="checkbox" value="${bidding.mbNum}"/></td>
													<td class="txt_c">
														<asm.egov:pageItemNumber paginationInfo="${paginationInfo }" index="${biddingStatus.index }" />
													</td>
													<td class="txt_l">
														<a href="/bidding/detail.do?number=${bidding.number }&mbNum=${bidding.mbNum }&mbResult=${bidding.mbResult }">${bidding.noticeName }</a>
														<br />
														<span style="cursor: pointer;" onclick="CopyToClipboard('${bidding.noticeNumber}', myClipboard)">[<font color="#0100FF"><b>${bidding.shortName}</b>&nbsp;</font>${bidding.noticeNumber }<c:if test="${!empty bidding.noticeChasu }">-${bidding.noticeChasu }</c:if>&nbsp;]</span>
														<!-- 공고 아이콘 -->
														<mr:noticeIcon contractMethod="${bidding.contractMethod }"
																		noticeType="${bidding.noticeType }"
																		bidType="${bidding.bidType }"
																		explainLimit="${bidding.explainLimit }"
																		coWorkAccept="${bidding.coWorkAccept }"
																		coWorkAcceptClose="${bidding.coWorkAcceptClose }"/>
													</td>
													<td class="txt_c">${bidding.organReal }</td>
													<td class="txt_c">
														<strong style="color: blue;"><fmt:formatNumber value="${bidding.basePrice }" pattern="#,###" /></strong>
														<br/>(<fmt:formatNumber value="${bidding.assumPrice }" pattern="#,###" />)
													</td>
													<td class="txt_c">
														<mr:formatDate type="long" value="${bidding.openBidTime }" view="simple" default="-"/>
														<br/>
														<fmt:formatDate value="${now}" pattern="yyyy-MM-dd" var="nyear1"/>
														<mr:formatDate type="long" value="${bidding.bidJoinFinishTime }" view="nowDate" var="checkNow"/>
														<mr:formatDate type="long" value="${bidding.bidJoinFinishTime }" view="simple" default="-" var="bidJoinFinishTime"/>
														<c:set var="chkvalue" value="N"/>
														<c:if test="${bidding.noticeOrgan eq '3' || bidding.noticeOrgan eq '4' || bidding.noticeOrgan eq '9' || bidding.noticeOrgan eq '11'
														|| bidding.noticeOrgan eq '12' || bidding.noticeOrgan eq '13' || bidding.noticeOrgan eq '14'
														|| bidding.noticeOrgan eq '15' || bidding.noticeOrgan eq '17' || bidding.noticeOrgan eq '18'
														|| bidding.noticeOrgan eq '21' || bidding.noticeOrgan eq '22'}">
														<c:set var="chkvalue" value="Y"/>
														</c:if>
														
														<%-- <c:set var="chkTime" value="259200"/> --%><!-- 2일->3일로 변경(2018.10.30) / 주석(2024.05.16)-->
														<c:set var="chkTime" value="518400"/><!-- 상관없이 5일차이로 하기로함(2024.05.16) -->
														<%-- <c:if test="${bidding.closeBidWeek eq 0 or bidding.closeBidWeek eq 1}"><c:set var="chkTime" value="518400"/></c:if> --%><!-- 투찰마감일이 월,화인 경우 5일->6일로 변경(2024.05.03),상관없이 5일차이로 하기로함 -->
														<c:choose>
															<%--<c:when test="${nyear1 eq checkNow}"><font color="red">${bidJoinFinishTime}</font></c:when> --%>
															<c:when test="${chkvalue eq 'Y' && bidding.closeBidTime-bidding.bidJoinFinishTime <= chkTime}"><font color="#F5B041" style="font-weight: bold;">${bidJoinFinishTime}</font></c:when>
															<c:otherwise>${bidJoinFinishTime}</c:otherwise>
														</c:choose>
														
													</td>
													<td class="txt_c fb tr_co">
													<mr:formatDate type="long" value="${bidding.closeBidTime }" view="nowDate" var="nyear2"/>
													<c:choose>
														<c:when test="${nyear1 eq nyear2}">
															<font id="close_bidTime_${biddingStatus.index}" color="red"><mr:formatDate type="long" value="${bidding.closeBidTime }" view="simple" default="-"/></font>	
														</c:when>
														<c:otherwise>
															<font id="close_bidTime_${biddingStatus.index}" color="green"><mr:formatDate type="long" value="${bidding.closeBidTime }" view="simple" default="-"/></font>
														</c:otherwise>
													</c:choose>
													
													</td>
													<%-- <td class="txt_c">
													<mr:formatDate type="long" value="${bidding.inputTime }" view="simple" default="-"/>
													
													</td> --%>
													<td class="txt_c">${bidding.localName }</td>
													<td class="txt_c">${bidding.licenseShort}<%-- ${bid
													ding.licenseName } --%></td>
													<!-- 분석금액 -->
													<td id="tuchal_price_tab_${biddingStatus.index}" class="txt_r border_r" style="font-size:17px;/* letter-spacing: 2px; */" <c:if test="${bidding.mbChkprice > 0}">onclick="CopyToClipboard('<fmt:formatNumber value="${bidding.mbPrice}" pattern="#,###" />', myClipboard);"</c:if>>
														<c:set var="mbIntime"><mr:formatDate type="long" value="${bidding.mbIntime }" view="simple" default="-"/></c:set>
														<c:set var="mbFirstInput"><mr:formatDate type="long" value="${bidding.mbFirstInput }" view="simple" default="-"/></c:set>
														<c:set var="mbChkprice"><mr:formatDate type="long" value="${bidding.mbChkprice }" view="simple" default="-"/></c:set>
														
														<c:set var="toochal_layer_string">
														<fmt:formatNumber value="${bidding.mbPrice }" pattern="#,###" />;${mbIntime};${mbFirstInput};${mbChkprice}
														</c:set>
														<c:if test="${not empty bidding.mbMemo}">
															<c:if test="${not empty bidding.mbPrice && bidding.mbPrice ne '0'}">
																
																<c:set var="tuchalPrice"><font color='#ff0000'><fmt:formatNumber value="${bidding.mbPrice }" pattern="#,###" /></font></c:set>
																<c:set var="tuchalPrice2"><fmt:formatNumber value="${bidding.mbPrice }" pattern="#,###" /></c:set>
																<c:if test="${bidding.mbChkprice > 0}">
																	<c:set var="tuchalPrice3"><span class="tooltip_mybox_info" asm-data="memo;${bidding.mbMemo}" onmouseover="mouseInPrice('${biddingStatus.index}')"  onmouseout="mouseOut();" style="cursor: pointer;">${tuchalPrice}</span></c:set>
																</c:if>
																<!-- 비동기 분석금액 오픈 -->
																<span id="tuchal_price_${biddingStatus.index}" class="tooltip_mybox_info" asm-data="memo;${bidding.mbMemo}" onmouseover="mouseInPrice('${biddingStatus.index}')"  onmouseout="mouseOut();" style="cursor: pointer;display:none">${tuchalPrice}</span>
																<c:if test="${bidding.mbChkprice == 0}">
																	<c:set var="tuchalPrice3">
																	<span id="tuchal_price_button_${biddingStatus.index}" class="checkPrice" onclick="javascript:fnCheckPrice('${bidding.mbNum}','${biddingStatus.index}')">분석금액</span>
																	</c:set>
																</c:if>																																																
															</c:if>
															
															<c:if test="${empty bidding.mbPrice || bidding.mbPrice eq '0'}">
																<c:set var="memo" value="${bidding.mbMemo}"/>
																<c:if test="${fn:length(bidding.mbMemo)>= 6}">
																<c:set var="memo">${fn:substring(bidding.mbMemo,0,6)}...</c:set>
																</c:if>
																<c:set var="tuchalPrice"><font color='#008000'>${memo}</font></c:set>
																<c:set var="tuchalPrice3"><span class="tooltip_mybox_info" asm-data="memo;${bidding.mbMemo}" onmouseover="mouseInPrice('${biddingStatus.index}')" onmouseout="mouseOut();"  style="cursor: pointer;">${tuchalPrice}</span></c:set>
															</c:if>
														</c:if>
														
														<c:if test="${empty bidding.mbMemo}">
															<c:set var="tuchalPrice"><font color='#ff0000'><fmt:formatNumber value="${bidding.mbPrice }" pattern="#,###" /></font></c:set>
															<c:set var="tuchalPrice2"><fmt:formatNumber value="${bidding.mbPrice }" pattern="#,###" /></c:set>
															
															<c:if test="${not empty bidding.mbPrice && bidding.mbPrice ne '0'}">
															
																<c:if test="${bidding.mbChkprice > 0}">
																	<c:set var="tuchalPrice3"><span class="tooltip_mybox_info" asm-data="price;${toochal_layer_string}" onmouseover="mouseInPrice('${biddingStatus.index}')"  onmouseout="mouseOut();"  style="cursor: pointer;">${tuchalPrice}</span></c:set>
																</c:if>
																<!-- 비동기 분석금액 오픈 -->
																<span id="tuchal_price_${biddingStatus.index}" class="tooltip_mybox_info" asm-data="memo;${bidding.mbMemo}" onmouseover="mouseInPrice('${biddingStatus.index}')"  onmouseout="mouseOut();" style="cursor: pointer;display:none">${tuchalPrice}</span>
																<c:if test="${bidding.mbChkprice == 0}">
																	<c:set var="tuchalPrice3"><%--<input type="button" value="분석금액"  class="checkPrice" asm-data="mbNum=${ bidding.mbNum}" style="cursor: pointer;"/> --%>
																	<span id="tuchal_price_button_${biddingStatus.index}" class="checkPrice" onclick="javascript:fnCheckPrice('${bidding.mbNum}','${biddingStatus.index}')">분석금액</span>
																	<%--
																	 <div class="fb contentbox_div06_01 div_margin13">
																		
																	</div> --%>
																	</c:set>
																</c:if>
																
															</c:if>
															
															<c:if test="${empty bidding.mbPrice || bidding.mbPrice eq '0'}">
															
																<c:set var="tuchalPrice3"><font color="green"><b>0</b></font></c:set>
															
															</c:if> 
														</c:if>
														${tuchalPrice3}
													<div class="hiddenLine" id="hiddenLine${biddingStatus.index}" style="position: absolute;display:none;">
													<table border='0' style='width:280px;margin:8px;background-color:#ffffff;border:5px solid #799de5;'>
								                      <tr class='line18'>
								                        <td style='padding:5 5 5 5;'>
								                        <c:set var="toochal" value="${fn:split(toochal_layer_string,';') }" />
							                        	<c:forEach var="s1" items="${toochal }" varStatus="stat">
							                        		<c:if test="${stat.count==1 }" ><c:set var="too1" value="${s1 }"></c:set> </c:if>
							                        		<c:if test="${stat.count==2 }" ><c:set var="too2" value="${s1 }"></c:set> </c:if>
							                        		<c:if test="${stat.count==3 }" ><c:set var="too3" value="${s1 }"></c:set> </c:if>
							                        		<c:if test="${stat.count==4 }" ><c:set var="too4" value="${s1 }"></c:set> </c:if>
							                        		
							                        	</c:forEach>
									                          <table border='0' width='100%' cellpadding='3' cellspacing='0'>
									                            <tr>
									                              <td width='100' height='15' bgcolor='#f1f1f1' style='padding-left:8px;'>금액</td>
									                              <td style='padding-left:8px'>${too1}</td>
									                            </tr>
									                            <tr>
									                              <td width='100'  height='15' bgcolor='#f1f1f1' style='padding-left:8px'>입찰실입력시간</td>
									                              <td style='padding-left:8px'>${too2}</td>
									                            </tr>
									                            <tr>
									                              <td width='100'  height='15' bgcolor='#f1f1f1' style='padding-left:8px'>가격제시시간</td>
									                              <td style='padding-left:8px'>${too3}</td>
									                            </tr>
									                            <tr>
									                              <td width='100'  height='15' bgcolor='#f1f1f1' style='padding-left:8px'>가격확인시간</td>
									                              <td id="tuchal_price_chkTime_${biddingStatus.index}" style='padding-left:8px'>${too4}</td>
									                            </tr>
									                            <tr>
							    	                             <td width='40' height='50' bgcolor='#f1f1f1' style='padding-left:8px'><b>메모</b></td>
							    	                             <td style='padding-left:8px'>${bidding.mbMemo}
							    	                             <%-- <c:if test="${frontUser.mpNum eq '7296' and bidding.mbPrice>0}">
																 (<fmt:formatNumber value="${bidding.confirmRate-100}" pattern="#.####" />)
																 </c:if> --%>
																 <c:if test="${bidding.viewYn eq 'Y' and bidding.mbPrice>0}">
																 <fmt:formatNumber value="${bidding.mbPrice}" pattern="0.0000" var="mbPrice"/>
																 <fmt:formatNumber value="${bidding.basePrice}" pattern="0.0000" var="basePrice"/>
																 <c:choose>
																 	<c:when test="${bidding.costPriceYn eq 'Y' and bidding.costPrice>0}">
																 	<fmt:formatNumber value="${bidding.costPrice}" pattern="0.0000" var="costPrice"/>
																 	<fmt:formatNumber value="${((mbPrice/costPrice)/0.98)*100}" pattern="0.0000" var="v1"/>
																 	(${v1})
																 	</c:when>
																 	<c:when test="${bidding.aPrice>0}">
																 	<fmt:formatNumber value="${bidding.aPrice}" pattern="0.0000" var="aPrice"/>
																 	<fmt:formatNumber value="${(((((mbPrice-aPrice)/(bidding.noticeLowLimit*0.01))+aPrice)/basePrice)*100)}" pattern="0.0000" var="v1"/>
																 	(${v1})
																 	</c:when>
																 	<c:otherwise>
																 	<fmt:formatNumber value="${mbPrice / (basePrice * (bidding.noticeLowLimit * 0.01))*100}" pattern="0.0000" var="v1"/>
																 	(${v1})
																 	</c:otherwise>
																 </c:choose>
																 </c:if>
							    	                             </td>
							    	                           </tr>
									                          </table>
								                        </td>
								                      </tr>
								                    </table>
													</div>
													<div class="hiddenLine" id="hiddenMemo${biddingStatus.index}" style="position: absolute;display:none;">
														<table border='0' style='width:220px;margin:8px;background-color:#ffffff;border:5px solid #799de5;'>
							    	                     <tr>
							    	                       <td>
							    	                         <table border='0' width='100%' cellpadding='0' cellspacing='0'>
							    	                           <tr>
							    	                             <td width='40' height='50' bgcolor='#f1f1f1' style='padding-left:8px'><b>메모</b></td>
							    	                             <td style='padding-left:8px'>${bidding.mbMemo}</td>
							    	                           </tr>
							    	                         </table>
							    	                       </td>
							    	                     </tr>
							    	                   </table>
													</div>
													</td>
													<td class="txt_c"><c:if test="${bidding.mbPrice > 0 and !empty bidding.mbMemo}"><span class="icon_memo">메모</span></c:if></td>
													<!--// 분석금액 -->
													<td class="txt_c">
													    <c:set var="requestCheck" value="N"/>
														<c:choose>
															<c:when test="${bidding.requestYN eq 'Y' or bidding.requestYN eq 'N'}">
															<c:set var="requestCheck" value="${bidding.requestYN}"/>
															</c:when>
															<c:otherwise>
																<c:if test="${bidding.noticeOrgan eq '3' or bidding.noticeOrgan eq '22' or bidding.noticeOrgan eq '11' or bidding.noticeOrgan eq '12'}">
																<c:set var="requestCheck" value="Y"/>
																</c:if>
														        <c:if test="${bidding.noticeOrgan eq '4' and fn:length(bidding.noticeNumber) > 10}">
														        <c:set var="requestCheck" value="Y"/>
														        </c:if>
															</c:otherwise>
														</c:choose>
														<!-- 버튼 -->
														<mr:myBoxButton isResult="${bidding.isResult }"
																		number="${bidding.number }"
														                closeBidTime="${bidding.closeBidTime }"
														                openBidTime="${bidding.openBidTime }"
														                noticeOrgan="${bidding.noticeOrgan }"
														                mbResult="${bidding.mbResult }"
														                companyName="${bidding.companyName}"
														                mpAskSer=""
														                requestCheck="${requestCheck}"
														                bidScript="annotationBid('${bidding.noticeOrgan }','${bidding.noticeNumber}', '${bidding.noticeChasu}', '${bidding.mbNum }','${bidding.contractMethod }');"
														                bidG2BScript="bidG2BScript('${bidding.noticeNumber}', '${bidding.noticeChasu}', '${bidding.mbNum }', '${bidding.mbResult }');"
														                requestScript="annotationRequest('${bidding.noticeOrgan }','${bidding.number}', '${bidding.mbNum }', '${bidding.mbResult }','${bidding.noticeNumber}','${bidding.contractMethod }');"
														                calculatorScript="openCalculator('${bidding.number}');"
														                admin="false"  />
														                
													</td>
													<td class="txt_c">
														<%-- 신청 : 특이발주처만 보이게 --%>
														<c:set var="reqCheck">
															<c:if test="${bidding.mbResult == 2 || bidding.mbResult == 3 }">checked="checked"</c:if>
														</c:set>
														<c:if test="${bidding.noticeOrgan ne '1' && bidding.noticeOrgan ne '2'}">
															<c:if test="${bidding.closeBidTime  > nowtime}">
															<input class="mbResultCheck" type="checkbox" asm-data="mbNum=${ bidding.mbNum}" value="2" onclick="" ${reqCheck } />
															</c:if>
															<c:if test="${bidding.closeBidTime  <= nowtime}">
																<c:if test="${bidding.mbResult >=2 }"><font color='green'>√</font></c:if>
															</c:if>
														</c:if>
													</td>
													<td class="txt_c bod_r">
														<%-- 투찰 --%>
														<c:set var="tuchalCheck">
															<c:if test="${bidding.mbResult == 1 || bidding.mbResult == 3 }">checked="checked"</c:if>
														</c:set>
														
														<c:if test="${bidding.closeBidTime  > nowtime}">
														<input class="mbResultCheck" type="checkbox" asm-data="mbNum=${ bidding.mbNum}" value="1" onclick="" ${tuchalCheck } />
														</c:if>
														<c:if test="${bidding.closeBidTime  <= nowtime}">
															<c:if test="${bidding.mbResult == 1 || bidding.mbResult == 3 }"><font color='red'>√</font></c:if>
														</c:if>
													</td>
												</tr>
											</c:forEach>
										</c:when>
										<c:otherwise>
											<tr>
												<td colspan="14">데이터가 없습니다.</td>
											</tr>
										</c:otherwise>
									</c:choose>
									
								</tbody>

							</table>
							<!--[검색목록 end]-->
							</form>
							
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

<!-- 프린트영역 -->
<div id="print_area"></div>


<div id="myClipboardDiv" style="display: none;"><textarea id="myClipboard"></textarea></div>

<form name="linkForm" id="linkForm" method="post" action="https://www.g2b.go.kr/pt/menu/selectSubFrame.do?framesrc=/pt/menu/frameTgong.do?url=https://www.g2b.go.kr:8101/ep/tbid/tbidList.do?bidSearchType=1&bidno=20221030729&searchType=2">

</form>

<!-- Script Defined -->
<jsp:include page="/WEB-INF/jsp/common/layout/includeScript.jsp" />

<script type="text/javascript">
function CopyToClipboard ( tagToCopy, textarea ){ 

    textarea.parentNode.style.display = "block"; 

    var textToClipboard = tagToCopy; 
   /*  if ( "value" in tagToCopy ){    textToClipboard = tagToCopy.value;    } 
    else {    textToClipboard = ( tagToCopy.innerText ) ? tagToCopy.innerText : tagToCopy.textContent;    }  */

    var success = false; 

    if ( window.clipboardData ){ 
            window.clipboardData.setData ( "Text", textToClipboard ); 
            success = true; 
    }else{ 
            textarea.value = textToClipboard; 

            var rangeToSelect = document.createRange(); 
            rangeToSelect.selectNodeContents( textarea ); 

            var selection = window.getSelection(); 
            selection.removeAllRanges(); 
            selection.addRange( rangeToSelect ); 

            success = true; 

            try { 
                if ( window.netscape && (netscape.security && netscape.security.PrivilegeManager) ){ 
                    netscape.security.PrivilegeManager.enablePrivilege( "UniversalXPConnect" ); 
                } 

                textarea.select(); 
                success = document.execCommand( "copy", false, null ); 
            } 
            catch ( error ){ 
                success = false; 
                console.log( error ); 
            } 
    } 

    textarea.parentNode.style.display = "none"; 
    textarea.value = ""; 

    if ( success ){ alert('복사되었습니다. \n "Ctrl+v"를 사용하여 원하는 곳에 붙여넣기 하세요.'); } 
    else {    alert( "복사하지 못했습니다." );    }
} 


$(document).ready(function() {
	
	window.addEventListener("afterprint", function(event){
		location.reload(true);
        
		// 복사할 영역 삭제 후 body 영역을 노출
		$printContainer.remove();
		$('#print_area').html('');
		
		$('body > *').show();
		$("#print_area").hide();
		$("#myClipboardDiv").hide();
	});
	
	
	if("Y"==$("#reLoad").val()){
		//분석금액 누르고 다시 LOAD
		var _position = $("#reTop").offset();
		$( 'html, body' ).animate( { scrollTop: _position.top }, 500 );
	}
	
	$('.hiddenLine').hide();
	
	
	//2024.04.30 테이블 영역 검정선
	var borderYN = getCookie_2024("borderYN");
	if(borderYN === 'Y'){
		$('.print_target').css({"border": "1px solid #444444","border-collapse": "collapse"});
		$('.print_target td').css("border", "1px solid #444444");
		$('.print_target th').css("border", "1px solid #444444");
		$('.border_r').css("border-right","none");
		$('.2024_table_border').html("테두리안보이게");
	}
	
	$('.2024_table_border').bind('click',function(e){
		var borderYN_ = getCookie_2024("borderYN");
		if(borderYN_ === 'Y'){
			setCookie_2024("borderYN","N",1);
			$('.2024_table_border').html("테두리보이게");
		}else{
			setCookie_2024("borderYN","Y",1);
			$('.2024_table_border').html("테두리안보이게");
		}
		
		location.reload(true);
	});
	
	
	
	
	//엑셀,인쇄 전체선택
	$('input[name="chk_all"]').bind('click', function() {
		if($('input[name="chk_all"]:checked').val() == 'Y'){
			$('input[name="chkReload"]').prop("checked",true);
		}else{
			$('input[name="chkReload"]').prop("checked",false);
		}
	});
	
	// 툴팁 바인딩
	<%--
	$('.tooltip_mybox_info').tooltipster({
		theme: 'tooltipster-noir',
		contentAsHTML: true,
		position : 'bottom',
	    functionBefore: function(origin, continueTooltip) {
	    	//var tmp = "sss;aaa;ccc;sss".split(";");
	    	var tmp = origin.attr('asm-data').split(";");

	    	var innerBuffer ;
	    	console.log(origin);
	    	if(tmp[0] == 'price'){
	        innerBuffer = "              <table border='0' style='width:280px;margin:8px;background-color:#ffffff;border:5px solid #799de5;'>";
	        innerBuffer += "               <tr class='line18'>";
	        innerBuffer += "                 <td style='padding:5 5 5 5;'>";
	        innerBuffer += "                   <table border='0' width='100%' cellpadding='3' cellspacing='0'>";
	        innerBuffer += "                     <tr>";
	        innerBuffer += "                       <td width='100' height='30' bgcolor='#f1f1f1' style='padding-left:8px;line-height:18px;'>금액</td>";
	        innerBuffer += "                       <td style='padding-left:8px'>"+tmp[1]+"</td>";
	        innerBuffer += "                     </tr>";
	        innerBuffer += "                     <tr>";
	        innerBuffer += "                       <td width='100'  height='30' bgcolor='#f1f1f1' style='padding-left:8px'>입찰실입력시간</td>";
	        innerBuffer += "                       <td style='padding-left:8px'>"+tmp[2]+"</td>";
	        innerBuffer += "                     </tr>";
	        innerBuffer += "                     <tr>";
	        innerBuffer += "                       <td width='100'  height='30' bgcolor='#f1f1f1' style='padding-left:8px'>가격제시시간</td>";
	        innerBuffer += "                       <td style='padding-left:8px'>"+tmp[3]+"</td>";
	        innerBuffer += "                     </tr>";
	        innerBuffer += "                     <tr>";
	        innerBuffer += "                       <td width='100'  height='30' bgcolor='#f1f1f1' style='padding-left:8px'>가격확인시간</td>";
	        innerBuffer += "                       <td style='padding-left:8px'>"+tmp[4]+"</td>";
	        innerBuffer += "                     </tr>";
	        innerBuffer += "                   </table>";
	        innerBuffer += "                 </td>";
	        innerBuffer += "               </tr>";
	        innerBuffer += "             </table>";
	    	}else{
	    	      innerBuffer = "              <table border='0' style='width:220px;margin:8px;background-color:#ffffff;border:5px solid #799de5;'>";
	    	      innerBuffer += "               <tr>";
	    	      innerBuffer += "                 <td>";
	    	      innerBuffer += "                   <table border='0' width='100%' cellpadding='0' cellspacing='0'>";
	    	      innerBuffer += "                     <tr>";
	    	      innerBuffer += "                       <td width='40' height='50' bgcolor='#f1f1f1' style='padding-left:8px'><b>메모</b></td>";
	    	      innerBuffer += "                       <td style='padding-left:8px'>"+tmp[1]+"</td>";
	    	      innerBuffer += "                     </tr>";
	    	      innerBuffer += "                   </table>";
	    	      innerBuffer += "                 </td>";
	    	      innerBuffer += "               </tr>";
	    	      innerBuffer += "             </table>";
	    		
	    	}
	    	

            origin.tooltipster('content', innerBuffer);
	        continueTooltip();
	    }
	});
	--%>
	// 입찰 타입 버튼 바인딩
	$('.btn_bidding_type').bind('click', function(e) {
		e.preventDefault();

		var biddingType = ASM.getParameter('biddingType', this.href);
		
		$('#searchForm input[name=biddingType]').val(biddingType);
		$('#searchForm input[name=date]').val('');
		
		goBiddingList(1);
	});
	
	// 달력 이동 버튼 바인딩
	/* $('.btn_calendar_navi').bind('click', function(e) {
		e.preventDefault();
		
		var year = ASM.getParameter('year', this.href);
		var month = ASM.getParameter('month', this.href);
		
		$('#searchForm input[name=year]').val(year);
		$('#searchForm input[name=month]').val(month);
		$('#searchForm input[name=date]').val('');
		
		goBiddingList(1);
	}); */
	
	// 날짜 선택 버튼 바인딩
	/* $('.btn_calendar_date').bind('click', function(e) {

		e.preventDefault();

		var biddingType = ASM.getParameter('biddingType', this.href);
		var year = ASM.getParameter('year', this.href);
		var month = ASM.getParameter('month', this.href);
		var date = ASM.getParameter('date', this.href);
		var isMemo = ASM.getParameter('isMemo', this.href);

		$('#searchForm input[name=biddingType]').val(biddingType);
		$('#searchForm input[name=year]').val(year);
		$('#searchForm input[name=month]').val(month);
		$('#searchForm input[name=date]').val(date);
		$('#isMemo').val(isMemo);
		
		goBiddingList(1);
	}); */
	
	// 페이지 개수 셀렉트 박스 변경 바인딩
	$('#recordCountPerPage').bind('change', function(e) {
		goBiddingList(1);
	});
	
	// 정렬 순서 셀렉트 박스 변경 바인딩
	$('#orderType').bind('change', function(e) {
		goBiddingList(1);
	});
	
	$('#license').bind('change', function(e){
		goBiddingList(1);
	});
	
	// 금액보기 /메모보기  셀렉트 박스 변경 바인딩
	$('#isMemo').bind('change', function(e) {
		goBiddingList(1);
	});
	
	// 공고기관 셀렉트 박스 변경 바인딩
	$('#noticeOrgan').bind('change', function(e) {
		goBiddingList(1);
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
		ASM.ajax.post('/mybox/bidroom.do', {
			formSelector : '#searchForm',
			success : function(data, processResult) {
				console.log(data);
				
				$('#print_area').html(data);
				
				var $printContainer = $('<div/>');
				
				//2023.10.26 업체명도 포함되게 설정
				$printContainer.append($(".cont_tit").clone().wrapAll("<div/>").html());
				//끝
				
				$printContainer.append($("#print_area").find('.print_target').clone().wrapAll("<div/>").parent().html());
				// body 영역을 숨기고 복사 영역 등록
				$('body > *').hide();
				
				$('body').append($printContainer);
				var table_borderYn_print = getCookie_2024("borderYN");
				if(table_borderYn_print === 'Y'){
					$('.print_target').css({"border": "1px solid #444444","border-collapse": "collapse"});
					$('.print_target td').css("border", "1px solid #444444");
					$('.print_target th').css("border", "1px solid #444444");
					$('.border_r').css("border-right","none");
				}
				
				
                window.print();
                
                //print 이후 
                /* window.onafterprint = function(){
                	location.reload(true);
                    
    				// 복사할 영역 삭제 후 body 영역을 노출
    				$printContainer.remove();
    				$('#print_area').html('');
    				
    				$('body > *').show();
    				$("#print_area").hide();
    				$("#myClipboardDiv").hide();
                }; */
                
                
                

			}
		});
	});
	
	
	$('.mbResultCheck').bind('click', function(e) {

		var data = $(this).attr('asm-data');
		
		var mbNum =  ASM.getParameter('mbNum', data);
		var delYn = !$(this).is(':checked') ? 'Y' : 'N';
		var mbResult = $(this).val();

		updateMbResult(mbNum, mbResult, delYn);
	});
});

//분석금액 체크 -> 서버단에서 메소드 변경해서 사용할것. 포인트부분
function fnCheckPrice(data,idx){
	var tab_idx = idx;
	var mbNum =  data;
	//포인트용 - 동전 효과
	/* $.blockUI({
		message: '<img src="/resources/front/images/point/loding.gif" />',
		overlayCSS: { backgroundColor: '#fff', opacity:	1 },
		css: {border:		'none'}
	}); */
	//$.blockUI();
	
	// ajax 전송
	ASM.ajax.post('/mybox/checkPrice.json', {
		data : {
			mbNum : mbNum 
		},
		enableMessage : false, // 메시지 노출 여부
		//process : true,
		process : false,
		blockui : false,
		success : function(data, processResult) {
			//$('#reLoad').val("Y");
			//$('#searchForm').submit();
			//23.07.28 비동기방식으로 변경하면서 reSet함수 미사용
			//setTimeout(reSet, 500); //포인트용
			//setTimeout(function(){reSet2(tab_idx);}, 150);
			reSet2(tab_idx);
			//alert("data -"+data.tester+"processResult -"+processResult);
		},
		fail : function(data, processResult) {
			alert(processResult.message);
		}
	});
}
//2023.07.31 현재 날짜 포맷
function hDateFormat(){
	var curDate = new Date();
	var cur_mm = curDate.getMonth()+1;
	if(cur_mm < 10){
		cur_mm = '0' + cur_mm;
	}
	var cur_dd = curDate.getDate();
	if(cur_dd < 10){
		cur_dd = '0' + cur_dd;
	}
	var cur_hh = curDate.getHours();
	if(cur_hh < 10){
		cur_hh = '0' + cur_hh;
	}
	var cur_min = curDate.getMinutes();
	if(cur_min < 10){
		cur_min = '0' + cur_min;
	}
	return cur_mm + '/' + cur_dd + ' ' + cur_hh + ':' + cur_min;
}

//2023.08.07 투찰마감 날짜 표현식에서 일자 추출 함수
function getBidDate(date){
	//slice시작 인덱스 추출 
	var getBidDatestartIdx = date.indexOf('/');
	var getBidDateRes = date.slice(getBidDatestartIdx+1,getBidDatestartIdx+3);
	if(getBidDateRes.charAt(0) === '0'){
		return getBidDateRes.slice(1);
	}
	return getBidDateRes; 
}

//2023.07.31 비동기 전환으로 인한 함수추가
function reSet2(idx){
	//$.unblockUI();
	var onclickAttrPrice = $('#tuchal_price_'+idx).text();
	var onclickAttr = "CopyToClipboard(\'"+onclickAttrPrice+"\', myClipboard);";
	//투찰마감일 
	var closeBidTime = $('#close_bidTime_'+idx).text();
	//날짜 컨버팅 - getBidDate(closeBidTime)
	var convertBidDate = getBidDate(closeBidTime);
	//캘린더 인덱스 추출 
	var calIdx = $('th:contains(\"'+convertBidDate+'\")').attr("id").split('_')[3];
	//미확인 캘린더 값 -1 카운팅
	var beforeCalCnt = $('#async_calendar_data_'+calIdx).text();
	
	$('#tuchal_price_button_'+idx).css('display','none');
	$('#tuchal_price_'+idx).css('display','block');
	$('#tuchal_price_tab_'+idx).attr('onclick',onclickAttr);
	$('#tuchal_price_chkTime_'+idx).text(hDateFormat());
	
	if(beforeCalCnt <= 1){
		$('#async_calendar_data_'+calIdx).css('display','none');
	}else{
		$('#async_calendar_data_'+calIdx).text(beforeCalCnt-1);
	}
	
}

function reSet(){
	$.unblockUI();
	$('#reLoad').val("Y");
	$('#searchForm').submit();
}

//유료회원 분석금액 산출
function fnAlphaB(noticeNubmer,mbNum){
	// ajax 전송
	ASM.ajax.post('/mybox/autoAlphaB.json', {
		data : {
			noticeNubmer : noticeNubmer,
			mbNum : mbNum 
		},
		enableMessage : false, // 메시지 노출 여부
		process : true,
		success : function(data, processResult) {
			//ASM.reload();
			$('#reLoad').val("Y");
			$('#searchForm').submit();
		},
		fail : function(data, processResult) {
			alert(processResult.message);
		}
	});
	
}


//이벤트
function fnSetEvent(){
	if("<c:out value='${isAdminLogin}'/>"=="true" && '${adminStaff.idNum}'!="0854"){
		alert("관리자는 실행권한이 없습니다.");
		return;
	}else{
		$.blockUI({message: "processing..."});
		ASM.ajax.post('/mybox/mbEvent.json', {
			enableMessage : false, // 메시지 노출 여부
			process : true,
			success : function(data, processResult) {
				alert(processResult.message);
				$.unblockUI();
				/*if (typeof(callback) == 'function') {
					callback();
				} else {
					ASM.reload();
				}*/
				
			},
			fail : function(data, processResult) {
				alert(processResult.message);
				$.unblockUI();
			}
		});
	}
}

function mouseInMemo(num){
	$('#hiddenMemo'+num).show();
}

function mouseInPrice(num){
	$('#hiddenLine'+num).show();
}

function mouseOut(){
	$('.hiddenLine').hide();
}

function goBiddingList(pageIndex) {
	$('#pageIndex').val(pageIndex);
	$('#excelYn').val('N');
	$('#printYn').val('N');
	$('#searchForm').attr("action","/mybox/bidroom.do");
	$('#searchForm').submit();
}


// mbResult 수정
function updateMbResult(mbNum, mbResult, delYn, callback) {
	
	ASM.ajax.post('/mybox/mbResult.json', {
		data : {
			mbNum : mbNum,
			mbResult : mbResult,
			delYn : delYn
		},
		enableMessage : false, // 메시지 노출 여부
		process : true,
		success : function(data, processResult) {
			/* if (typeof(callback) == 'function') {
				callback();
			} else {
				ASM.reload();
			} */
			
		},
		fail : function(data, processResult) {
			alert(processResult.message);
		}
	});
}

// 타공고 투찰 버튼 클릭

function annotationBid(noticeOrgan, noticeNumber, noticeChasu, mbNum, contractMethod) {
	//updateMbResult(mbNum, 1); //2020.11.19 김대리 요청으로 주석처리함
	
	var callUrl = "";
	
	 if( noticeOrgan == 3 )// 한전
		{
		//callUrl = "http://srm.kepco.net/ba/TPBaUfAnnList.jsp?strSelAnn=LGANNOUNCE_NO&strTxtAnn=$NoticeNumber";
			//callUrl = "http://cbid.kepco.net:82/main.jsp";
			callUrl = "http://srm.kepco.net";
		 
		//// 여기부터 새로
		} else  if ( noticeOrgan == 0 ) {// 한국철도공사 jslee 061010

			if(noticeNumber.match("-"))
			requestUrl = "http://ebid.krnetwork.or.kr"; //한국철도 시설공사
			else
			requestUrl = "http://ebid.korail.com"; //철도공사 전자조달
		callUrl = requestUrl;

		} else  if ( noticeOrgan == 3 ) {// 한국전력공사
			requestUrl = "http://srm.kepco.net";
			callUrl = requestUrl;

		} else  if ( noticeOrgan == 4 ) {// 국방전자조달
			//requestUrl = "http://www.d2b.go.kr";
			//alert('국방전자조달');
				//수의시 시설공사 공개수의협상 페이지로
			if (contractMethod >= "22" && contractMethod <= "22"  || contractMethod == "59" || contractMethod == "60" 
				|| contractMethod == "62" || contractMethod == "102" || contractMethod == "104" || contractMethod >= "121"  && contractMethod <= "121"){

							requestUrl = "http://www.d2b.go.kr/Internet/jsp/peb/HI_PEB_Main.jsp?md=441&cfn=HI_PEB_OpenNego_Lst";
			    	requestUrl += "&txtNegoDateFrom="+eval(${dailyInfo.year }-1)+"/01/01&txtNegoDateTo="+eval(${dailyInfo.year }+1)+"/01/01&txtAnmtNumb="+noticeNumber;
					
			}
			else{

				requestUrl = "http://www.d2b.go.kr/Internet/jsp/peb/HI_PEB_Main.jsp?md=421&cfn=HI_PEB_Announce_Lst";

				requestUrl += "&txtBidxDateFrom="+eval(${dailyInfo.year }-1)+"/01/01&txtBidxDateTo="+eval(${dailyInfo.year }+1)+"/01/01&txtG2bNumb="+noticeNumber+"&startPageNo=1&pagePerRow=10";

			}
			//console.log(requestUrl);
			callUrl = requestUrl;

		} else  if ( noticeOrgan == 5 ) {// 한국전자통신연구원
		requestUrl = "https://ebid.etri.re.kr/ebid/index.do";
		callUrl = requestUrl;

		} else  if ( noticeOrgan == 6 ) {// 대한주택공사
		requestUrl = "http://ebid.lh.or.kr";
		callUrl = requestUrl;

		} else  if ( noticeOrgan == 7 ) {// 한국도로공사
		requestUrl = "https://ebid.ex.co.kr";
		//requestUrl = "http://ebid.freeway.co.kr";
		//requestUrl = "http://ebid.ex.co.kr/ebid/jsps/index.html";
		callUrl = requestUrl;

		} else  if ( noticeOrgan == 8 ) {// 한국통신
		requestUrl = "https://partner.kt.com";
		callUrl = requestUrl;

		} else  if ( noticeOrgan == 9 ) {// 한국마사회
		requestUrl = "http://ebid.kra.co.kr/main/home.do";
		callUrl = requestUrl;

		} else  if ( noticeOrgan == 10 ) {// 한국가스공사
		requestUrl = "http://bid.kogas.or.kr/jsp/index_frame.jsp?menutype=2";
		callUrl = requestUrl;

		} else  if ( noticeOrgan == 11 ) {// 한국수자원공사
		requestUrl = "http://ebid.kwater.or.kr";
		callUrl = requestUrl;

		} else  if ( noticeOrgan == 12 ) {// 인천국제공항공사
		requestUrl = "http://ebid.airport.kr/UserMain.dc";
		callUrl = requestUrl;

		} else  if ( noticeOrgan == 13 ) {// 한국수력원자력
		requestUrl = "http://ebiz.khnp.co.kr";
		callUrl = requestUrl;

		} else  if ( noticeOrgan == 14 ) {// 한전 KDN 전자입찰
		requestUrl = "https://www.power-ec.com/bid/Common/Menu/newBizMainFrm.jsp";
		callUrl = requestUrl;

		}else  if ( noticeOrgan == 15 ) {// 한국석유공사
		requestUrl = "http://ebid.knoc.co.kr/supplier/index.jsp";
		callUrl = requestUrl;

		}else  if ( noticeOrgan == 16 ) {// 한국방송공사
		requestUrl = "https://tender.kbs.co.kr/index.kbs";
		callUrl = requestUrl;

		}else  if ( noticeOrgan == 17 || noticeOrgan == 24) {// 철도시설공단
		requestUrl = "http://ebid.kr.or.kr";
		callUrl = requestUrl;

		}else  if ( noticeOrgan == 18 ) {// 한국난방공사
		requestUrl = "http://econtract.kdhc.co.kr/econtract/index.jsp";
		callUrl = requestUrl;

		}else  if ( noticeOrgan == 20 ) {// 한국철도공사(코레일) 전자조달
			requestUrl = "http://ebid.korail.com";
			callUrl = requestUrl;

		}else  if ( noticeOrgan == 26 ) {// 공항철도주식회사
			requestUrl = "https://ebid.arex.or.kr:444/login.do";
			callUrl = requestUrl;

		}else  if ( noticeOrgan == 23 ) {//한국과학기술정보연구원
			requestUrl = "https://ebid.kisti.re.kr/kisti_bidding/outer/main.do";
			callUrl = requestUrl;

		}else  if ( noticeOrgan == 22 ) {//한국국토정보공사
			requestUrl = "http://ebid.lx.or.kr/";
			callUrl = requestUrl;
		}else  if ( noticeOrgan == 21 ) {//강원랜드 , 22.11.10 추가 요청
			requestUrl = "https://ebd.high1.co.kr:444/index.jsp";
			callUrl = requestUrl;

		}
	window.open(callUrl,'pop_etc','');
}

// 공고 투찰 버튼 클릭 - G2B
function bidG2BScript(noticeNumber, noticeChasu, mbNum, mbResult) {
	//2019.6.13 김주임 요청으로...url 주석하고...alert복구함
	//2025.01.07 나라장터 차세대로인하여 직접적인 url로 접근불가.
	/* var win = "https://www.g2b.go.kr/pt/menu/selectSubFrame.do?framesrc=/pt/menu/frameTgong.do?url=https://www.g2b.go.kr:8101/ep/tbid/tbidList.do?bidno="
		+ noticeNumber
		+"&searchType=2&bidSearchType=1"; */
	
	var win = "https://www.g2b.go.kr/";
		
	window.open(win,'pop_G2b','');
	
	//2022.10.28 김지현과장 요청으로  팝업 복원하고 알림 주석
	//alert('나라장터 안전 입찰서비스를 이용하세요');

	// 기존 소스의 clipSet 로직 체크 후 추가 필요
	
	// 투찰 신청이 안된 상태면 갱신, 2020.11.19 김대리 요청으로 주석처리.
	/* if (!(mbResult == 1 || mbResult == 3)) {
		updateMbResult(mbNum, 1, 'N');
	} */
	
	//var test="https://www.g2b.go.kr/pt/menu/selectSubFrame.do?framesrc=/pt/menu/frameTgong.do?url=https://www.g2b.go.kr:8101/ep/tbid/tbidList.do?bidSearchType=1&bidno=20221030792&searchType=2";
	//$('#linkFrom').attr("action",win);
	//$('#linkForm').submit();
	
}

// 공고 신청 버튼 클릭
function annotationRequest(noticeOrgan, number, mbNum, mbResult,noticeNumber, contractMethod) {

	//alert('공고를 신청하였습니다.');
	
	var callUrl = "";
	
	 if( noticeOrgan == 3 )// 한전
		{
		//callUrl = "http://srm.kepco.net/ba/TPBaUfAnnList.jsp?strSelAnn=LGANNOUNCE_NO&strTxtAnn=$NoticeNumber";
			//callUrl = "http://cbid.kepco.net:82/main.jsp";
			callUrl = "http://srm.kepco.net";
		 
		//// 여기부터 새로
		} else  if ( noticeOrgan == 0 ) {// 한국철도공사 jslee 061010

			if(noticeNumber.match("-"))
			requestUrl = "http://ebid.krnetwork.or.kr"; //한국철도 시설공사
			else
			requestUrl = "http://ebid.korail.com"; //철도공사 전자조달
		callUrl = requestUrl;

		} else  if ( noticeOrgan == 3 ) {// 한국전력공사
			requestUrl = "http://srm.kepco.net";
			callUrl = requestUrl;

		} else  if ( noticeOrgan == 4 ) {// 국방전자조달
			//requestUrl = "http://www.d2b.go.kr";
			
				//수의시 시설공사 공개수의협상 페이지로
			if (contractMethod >= "22" && contractMethod <= "22"  || contractMethod == "59" || contractMethod == "60" 
				|| contractMethod == "62" || contractMethod == "102" || contractMethod == "104" || contractMethod >= "121"  && contractMethod <= "121"){

							requestUrl = "http://www.d2b.go.kr/Internet/jsp/peb/HI_PEB_Main.jsp?md=441&cfn=HI_PEB_OpenNego_Lst";
			    	requestUrl += "&txtNegoDateFrom="+eval(${dailyInfo.year }-1)+"/01/01&txtNegoDateTo="+eval(${dailyInfo.year }+1)+"/01/01&txtAnmtNumb="+noticeNumber;
					
			}else{

				requestUrl = "http://www.d2b.go.kr/Internet/jsp/peb/HI_PEB_Main.jsp?md=421&cfn=HI_PEB_Announce_Lst";

				requestUrl += "&txtBidxDateFrom="+eval(${dailyInfo.year }-1)+"/01/01&txtBidxDateTo="+eval(${dailyInfo.year }+1)+"/01/01&txtG2bNumb="+noticeNumber+"&startPageNo=1&pagePerRow=10";

			}
			//console.log(requestUrl);
			callUrl = requestUrl;

		} else  if ( noticeOrgan == 5 ) {// 한국전자통신연구원
		requestUrl = "https://ebid.etri.re.kr/ebid/index.do";
		callUrl = requestUrl;

		} else  if ( noticeOrgan == 6 ) {// 대한주택공사
		requestUrl = "http://ebid.lh.or.kr";
		callUrl = requestUrl;

		} else  if ( noticeOrgan == 7 ) {// 한국도로공사
		requestUrl = "https://ebid.ex.co.kr";
		//requestUrl = "http://ebid.freeway.co.kr";
		//requestUrl = "http://ebid.ex.co.kr/ebid/jsps/index.html";
		callUrl = requestUrl;

		} else  if ( noticeOrgan == 8 ) {// 한국통신
		requestUrl = "https://partner.kt.com";
		callUrl = requestUrl;

		} else  if ( noticeOrgan == 9 ) {// 한국마사회
		requestUrl = "http://ebid.kra.co.kr/main/home.do";
		callUrl = requestUrl;

		} else  if ( noticeOrgan == 10 ) {// 한국가스공사
		requestUrl = "http://bid.kogas.or.kr/jsp/index_frame.jsp?menutype=2";
		callUrl = requestUrl;

		} else  if ( noticeOrgan == 11 ) {// 한국수자원공사
		requestUrl = "http://ebid.kwater.or.kr";
		callUrl = requestUrl;

		} else  if ( noticeOrgan == 12 ) {// 인천국제공항공사
		requestUrl = "http://ebid.airport.kr/UserMain.dc";
		callUrl = requestUrl;

		} else  if ( noticeOrgan == 13 ) {// 한국수력원자력
		requestUrl = "http://ebiz.khnp.co.kr";
		callUrl = requestUrl;

		} else  if ( noticeOrgan == 14 ) {// 한전 KDN 전자입찰
		requestUrl = "https://www.power-ec.com/bid/Common/Menu/newBizMainFrm.jsp";
		callUrl = requestUrl;

		}else  if ( noticeOrgan == 15 ) {// 한국석유공사
		requestUrl = "http://ebid.knoc.co.kr/supplier/index.jsp";
		callUrl = requestUrl;

		}else  if ( noticeOrgan == 16 ) {// 한국방송공사
		requestUrl = "https://tender.kbs.co.kr/index.kbs";
		callUrl = requestUrl;

		}else  if ( noticeOrgan == 17 ) {// 철도시설공단
		requestUrl = "http://ebid.kr.or.kr";
		callUrl = requestUrl;

		}else  if ( noticeOrgan == 18 ) {// 한국난방공사
		requestUrl = "http://econtract.kdhc.co.kr/econtract/index.jsp";
		callUrl = requestUrl;

		}else  if ( noticeOrgan == 20 ) {// 한국철도공사(코레일) 전자조달
			requestUrl = "http://ebid.korail.com";
			callUrl = requestUrl;

		}else  if ( noticeOrgan == 26 ) {// 공항철도주식회사
			requestUrl = "https://ebid.arex.or.kr:444/login.do";
			callUrl = requestUrl;

		}else  if ( noticeOrgan == 22 ) {//한국국토정보공사
			requestUrl = "http://ebid.lx.or.kr/";
			callUrl = requestUrl;

		}else  if ( noticeOrgan == 21 ) {//강원랜드 , 22.11.10 추가 요청
			requestUrl = "https://ebd.high1.co.kr:444/index.jsp";
			callUrl = requestUrl;

		}
	window.open(callUrl,'pop_etc','');

	// 투찰 신청이 안된 상태면 갱신, 2020.11.19 김대리 요청으로 주석처리
	 
	/* if (!(mbResult == 2 || mbResult == 3)) {
		updateMbResult(mbNum, 2, 'N');
	}  */
}

// 계산기 팝업 열기
function openCalculator(number) {
	alert('지원되지 않는 기능 입니다.');
	
}
//2024.04.30 테이블 테두리 on off 쿠키
var setCookie_2024 = function(name, value, exp) {      
	var date_2024 = new Date();      
	date_2024.setTime(date_2024.getTime() + exp*24*60*60*1000);      
	document.cookie = name + '=' + value + ';expires=' + date_2024.toUTCString() + ';path=/';  
};
var getCookie_2024 = function(name) {      
	var value_2024 = document.cookie.match('(^|;) ?' + name + '=([^;]*)(;|$)');     
	return value_2024? value_2024[2] : null;  
};


</script>

</body>
</html>