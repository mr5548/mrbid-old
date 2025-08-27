<%@page import="java.util.ArrayList"%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/WEB-INF/jsp/common/layout/includeCommon.jsp" %>
<%@ page import="java.util.Calendar" %>
<%@ page import="org.apache.commons.lang.time.DateFormatUtils" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
	<jsp:include page="/WEB-INF/jsp/common/layout/includeAdminHead.jsp" />
	<style>
	.wrapper {
	  position: relative;
	  overflow: auto;
	  /*border: 1px solid black;
	  white-space: nowrap;*/
	}
	
	.sticky-col {
	  position: -webkit-sticky;
	  position: sticky;
	  background-color: white;
	}
	
	.first-col {
	  width: 150px;
	  min-width: 150px;
	  max-width: 150px;
	  left: 0px;
	}
	
	.second-col {
	  width: 100px;
	  min-width: 50px;
	  max-width: 50px;
	}
	</style>
</head>
<%-- <%
/* ArrayList yearList = new ArrayList();
ArrayList monList = new ArrayList();
Calendar calendar = Calendar.getInstance(); // 현재 년월일시분초 로 Calendar 객체 초기화
String searchMonth = request.getParameter("searchMonth");
if(searchMonth!=null){
	calendar.set(Integer.parseInt(searchMonth.split("-")[0]),Integer.parseInt(searchMonth.split("-")[1]),0);
}
calendar.add(Calendar.MONTH,-12);
for(int i=1;i<=12;i++){
	calendar.add(Calendar.MONTH,1);
	yearList.add(DateFormatUtils.format(calendar, "yyyy-MM"));
	monList.add(calendar.get(Calendar.MONTH)+1);
} */
%>
<c:set var="yearList" value="<%=yearList%>"/> --%>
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
				<div class="body_ico_title body_cont_title body_cont_line">세이버 매트릭스</div>
				<div class="body_cont_line2"></div>
				<!--[Title End]-->

				<form name="searchForm" id="searchForm" method="get" action="/admin/analysis/successbid/nakchalList2.do">
				<input type="hidden" name="tabIndex" id="tabIndex" value=""/>
				
					<!--[Search area]-->
					<div class="search_box">
						<div>
						     <label for="searchSalesManagerIdx">분석 담당자:</label>
						     <select name="managerName">
						     	<option value="오영문학" <c:if test="${paramMap.managerName eq '오영문학'}"> selected</c:if>>오영문학</option>
						     	<option value="현성식" <c:if test="${paramMap.managerName eq '현성식'}"> selected</c:if>>현성식</option>
						     	<option value="김지현" <c:if test="${paramMap.managerName eq '김지현'}"> selected</c:if>>김지현</option>
						     	<option value="장윤정" <c:if test="${paramMap.managerName eq '장윤정'}"> selected</c:if>>장윤정</option>
						     	<option value="이지현" <c:if test="${paramMap.managerName eq '이지현'}"> selected</c:if>>이지현</option>
						     	<option value="송현지" <c:if test="${paramMap.managerName eq '송현지'}"> selected</c:if>>송현지</option>
						     	<option value="최성호" <c:if test="${paramMap.managerName eq '최성호'}"> selected</c:if>>최성호</option>
						     	<option value="문우희" <c:if test="${paramMap.managerName eq '문우희'}"> selected</c:if>>문우희</option>	
						     	<option value="엄혜린" <c:if test="${paramMap.managerName eq '엄혜린'}"> selected</c:if>>엄혜린</option>
						     	<option value="박은광" <c:if test="${paramMap.managerName eq '박은광'}"> selected</c:if>>박은광</option>
						     </select>
							 <label for="searchSalesManagerIdx">기간검색:</label>
							 <select id="interval" name="interval">
								<option value="3" <c:if test="${paramMap.interval eq '3'}">selected</c:if>>3개월</option>
								<option value="6" <c:if test="${paramMap.interval eq '6'}">selected</c:if>>6개월</option>
								<option value="9" <c:if test="${paramMap.interval eq '9'}">selected</c:if>>9개월</option>
								<option value="12" <c:if test="${paramMap.interval eq '12'}">selected</c:if>>12개월</option>
							</select>
							 <%-- <input type="text" name="searchMonth" id="searchMonth" value="${paramMap.searchMonth}" style="width: 100px;"/> --%>
							 시작월:
							 <input name="startTimeInfo" type="text" id="startTimeInfo" style="width:80px;" value="${paramMap.startTimeInfo }" readonly/>
							~
							종료월:
							<input name="searchMonth" type="text" id="searchMonth" style="width:80px;cursor:pointer" value="${paramMap.searchMonth }" />
		                    <span><a href="#" id="search_btn"><img src="${resourcePrefix}/images/common/an_btn_search.gif" align="absmiddle" alt="검색"/></a></span>
		                    <span style="font-size:13px;font-weight: bold;vertical-align: middle;padding-left:5px;}">(* 종료월 기준으로 검색)</span>
		                </div>
						
					</div>
					<!--[Search area end]-->
					
					<!--[Content area]-->
					<div class="cont_box">
	
						<!--[Table content area]-->
						<div class="table_box">
							<!-- <div class="fr" style="margin-bottom:10px; padding-right:10px;">
								<a href="#" class="btn27 btnRed27 search_excel"><span>Excel저장</span></a>
							</div> -->
	
							<div class="fb fl" style="padding-left:10px;">
							분석관별 낙찰 현황 [검색기간: ${paramMap.startTimeInfo} ~ ${paramMap.searchMonth}]
							</div>
							
							<div class="fr" style="margin-bottom:10px; padding-right:10px;" id="div1">
													
							<table class="table01" width="100%">
	
								<colgroup>
									<col width="5%"/>
									<col width="5%"/>
									<col width="5%"/>
									<col width="5%"/>
									<col width="5%"/>
									<col width="5%"/>
									<col width="5%"/>
									<col width="5%"/>
									<col width="5%"/>
								</colgroup>
	
								<caption>
									목록
								</caption>
	
								<thead>
									<tr>
									    <th scope="col" rowspan="2">분석관</th>
										<th scope="col" colspan="2">전체</th>
										<th scope="col" colspan="2">5억 미만</th>
										<th scope="col" colspan="2">5억-10억</th>
										<th scope="col" colspan="2">10억 이상</th>
									</tr>
									<tr>
									    <th scope="col">낙찰건수</th>
										<th scope="col">낙찰금액</th>
										<th scope="col">낙찰건수</th>
										<th scope="col">낙찰금액</th>
										<th scope="col">낙찰건수</th>
										<th scope="col">낙찰금액</th>
										<th scope="col">낙찰건수</th>
										<th scope="col">낙찰금액</th>
									</tr>
								</thead>
	
								<tbody>
									<c:set var="subTotal" value="0" />
									<c:choose>
										<c:when test="${!empty nakChalList }">
											<c:forEach var="mainList" items="${nakChalList}" varStatus="status">
												<tr>
													<td class="txt_pad">${mainList.bidManagerNm}</td>
													<td class="tooltip_show_detail txt_pad" style="cursor:pointer;">${mainList.scnt}
													<c:if test="${mainList.scnt>0}">
														<table class="table01 detail_tooltip" style="display:none;border:2px solid #0f79aa">
															<thead>
									        					<tr>
																	<th>분석방법</th>
																	<th>낙찰건수</th>
																	<th>낙찰금액</th>
																</tr>
									        				</thead>
															<tbody>
																<c:forEach var="sublist" items="${mainList.getNakchalDayListAll}" varStatus="companyStatus">
																	<tr>
																		<td style="white-space:nowrap;" class="txt_pad">${sublist.caseStr}</td>
																		<td style="white-space:nowrap;text-align:right" class="txt_pad">${sublist.scnt}</td>
																		<td style="white-space:nowrap;text-align:right" class="txt_pad"><fmt:formatNumber value="${sublist.sprice}" pattern="#,###"/></td>
																	</tr>
																</c:forEach>
															</tbody>
														</table>
													</c:if>
													</td>
													<td class="txt_pad txt_r" style="word-break:normal;word-wrap:normal">
													<fmt:formatNumber value="${mainList.sprice}" pattern="#,###" />
													</td>
													<td class="tooltip_show_detail txt_pad" style="cursor:pointer;">${mainList.scnt1}
													<c:if test="${mainList.scnt1>0}">
														<table class="table01 detail_tooltip" style="display:none;border:2px solid #0f79aa">
															<thead>
									        					<tr>
																	<th>분석방법</th>
																	<th>낙찰건수</th>
																	<th>낙찰금액</th>
																</tr>
									        				</thead>
															<tbody>
																<c:forEach var="sublist" items="${mainList.getNakchalDayListAll}" varStatus="companyStatus">
																	<tr>
																		<td style="white-space:nowrap;" class="txt_pad">${sublist.caseStr}</td>
																		<td style="white-space:nowrap;text-align:right" class="txt_pad">${sublist.scnt1}</td>
																		<td style="white-space:nowrap;text-align:right" class="txt_pad"><fmt:formatNumber value="${sublist.sprice1}" pattern="#,###"/></td>
																	</tr>
																</c:forEach>
															</tbody>
														</table>
													</c:if>
													</td>
													<td class="txt_pad txt_r" style="word-break:normal;word-wrap:normal">
													<fmt:formatNumber value="${mainList.sprice1}" pattern="#,###"/>
													</td>
													<td class="tooltip_show_detail txt_pad" style="cursor:pointer;">${mainList.scnt2}
													<c:if test="${mainList.scnt2>0}">
														<table class="table01 detail_tooltip" style="display:none;border:2px solid #0f79aa">
															<thead>
									        					<tr>
																	<th>분석방법</th>
																	<th>낙찰건수</th>
																	<th>낙찰금액</th>
																</tr>
									        				</thead>
															<tbody>
																<c:forEach var="sublist" items="${mainList.getNakchalDayListAll}" varStatus="companyStatus">
																	<tr>
																		<td style="white-space:nowrap;" class="txt_pad">${sublist.caseStr}</td>
																		<td style="white-space:nowrap;text-align:right" class="txt_pad">${sublist.scnt2}</td>
																		<td style="white-space:nowrap;text-align:right" class="txt_pad"><fmt:formatNumber value="${sublist.sprice2}" pattern="#,###"/></td>
																	</tr>
																</c:forEach>
															</tbody>
														</table>
													</c:if>
													</td>
													<td class="txt_pad txt_r" style="word-break:normal;word-wrap:normal">
													<fmt:formatNumber value="${mainList.sprice2}" pattern="#,###"/>
													</td>
													<td class="tooltip_show_detail txt_pad" style="cursor:pointer;">${mainList.scnt3}
													<c:if test="${mainList.scnt3>0}">
														<table class="table01 detail_tooltip" style="display:none;border:2px solid #0f79aa">
															<thead>
									        					<tr>
																	<th>분석방법</th>
																	<th>낙찰건수</th>
																	<th>낙찰금액</th>
																</tr>
									        				</thead>
															<tbody>
																<c:forEach var="sublist" items="${mainList.getNakchalDayListAll}" varStatus="companyStatus">
																	<tr>
																		<td style="white-space:nowrap;" class="txt_pad">${sublist.caseStr}</td>
																		<td style="white-space:nowrap;text-align:right" class="txt_pad">${sublist.scnt3}</td>
																		<td style="white-space:nowrap;text-align:right" class="txt_pad"><fmt:formatNumber value="${sublist.sprice3}" pattern="#,###"/></td>
																	</tr>
																</c:forEach>
															</tbody>
														</table>
													</c:if>
													</td>
													<td class="txt_pad txt_r" style="word-break:normal;word-wrap:normal">
													<fmt:formatNumber value="${mainList.sprice3}" pattern="#,###"/>
													</td>
												</tr>
											</c:forEach>
										</c:when>
										<c:otherwise>
											<tr>
												<td class="txt_pad" colspan="9">데이터가 없습니다.</td>
											</tr>
										</c:otherwise>
									</c:choose>
								</tbody>
							</table>
							</div>
							
							<!--[Tab]-->
							<div class="tab_analysis_result_type tabs_box">
								<ul class="tab_s tab_s02">
									<li id="tab1" style="width:200px"><a href="javascript:goList('t1')"><span>면허 현황</span></a></li>
									<li id="tab2" style="width:200px"><a href="javascript:goList('t2')"><span>지역 현황</span></a></li>
									<li id="tab3" style="width:200px"><a href="javascript:goList('t3')"><span>공고기관 현황</span></a></li>
									<li id="tab4" style="width:200px"><a href="javascript:goList('t4')"><span>분석방법 현황</span></a></li>
									<li id="tab5" style="width:200px"><a href="javascript:goList('t5')"><span>참여업체 현황</span></a></li>
								</ul>
							</div>
							<!--[Tab end]-->
							<div class="clear"></div>
							<div id="t5" style="display:none">
							<div class="fb fl" style="margin-bottom:10px; padding-left:10px;">
							 ${paramMap.managerName} 분석관 - 참여업체 낙찰 현황
							</div>
							<div id="t5view" class="wrapper" style="clear:both;">
							</div>
							</div> 
							<!-- 면허별 -->
							<div id="t1" style="display:none">
							<div class="fb fl" style="margin-bottom:10px; padding-left:10px;">
							 ${paramMap.managerName} 분석관 - 면허별 낙찰 현황
							</div>
							<div class="wrapper" style="clear:both;" id="liview1">
						    <table class="table01">
						      <thead>
						        <tr>
								    <th class="sticky-col first-col" width="250px" rowspan="3">면허</th>
								    <th scope="col" colspan="8">
										${paramMap.searchYear}년
									</th>
								    <c:forEach var="list" items="${monList}" varStatus="status">
									<th scope="col" colspan="8">
										${list}월
									</th>
									</c:forEach>
								</tr>
								<tr>
								    <c:forEach begin="1" end="${paramMap.interval+2}">
								    <th colspan="4">낙찰건수</th>
									<th colspan="4">낙찰금액</th>
								    </c:forEach>
								</tr>
								<tr>
									<c:forEach begin="1" end="${paramMap.interval+2}">
									<th style="white-space:nowrap;">전체</th>
									<th style="white-space:nowrap;">5억 미만</th>
									<th style="white-space:nowrap;">5억-10억</th>
									<th style="white-space:nowrap;">10억이상</th>
									<th style="white-space:nowrap;">전체</th>
									<th style="white-space:nowrap;">5억 미만</th>
									<th style="white-space:nowrap;">5억-10억</th>
									<th style="white-space:nowrap;">10억이상</th>
									</c:forEach>
								</tr>
						      </thead>
						      <tbody>
						        <c:forEach var="liList" items="${nakChalLIListY}" varStatus="status">
									<tr>
										<td class="sticky-col first-col txt_pad txt_l">${liList.license}</td>
										<c:set var="subList" value=""/>
										<c:set var="rank" value=""/>
										<c:set var="col" value="0"/>
										<c:set var="col1" value="0"/>
									    <c:set var="col2" value="0"/>
									    <c:set var="col3" value="0"/>
									    <c:set var="col4" value="0"/>
									    <c:set var="col5" value="0"/>
									    <c:set var="col6" value="0"/>
									    <c:set var="col7" value="0"/>
									    <c:set var="rowNm" value=""/>
									    <!-- 합계 -->
									    <c:forEach var="liListMonth" items="${nakChalLIListS}" varStatus="status">
										    <c:if test="${liList.license eq liListMonth.license}">
										    <c:set var="rank" value="${liListMonth.rank}"/>
										    <c:set var="col" value="${liListMonth.scnt}"/>
										    <c:set var="col1" value="${liListMonth.scnt1}"/>
										    <c:set var="col2" value="${liListMonth.scnt2}"/>
										    <c:set var="col3" value="${liListMonth.scnt3}"/>
										    <c:set var="col4" value="${liListMonth.sprice1}"/>
										    <c:set var="col5" value="${liListMonth.sprice2}"/>
										    <c:set var="col6" value="${liListMonth.sprice3}"/>
										    <c:set var="col7" value="${liListMonth.sprice}"/>
										    <c:set var="rowNm" value="${liListMonth.license}"/>
										    <c:set var="subList" value="${liListMonth.getNakChalCaseAll}"/>
										    </c:if>
										 </c:forEach>
										<td style="white-space:nowrap;text-align:right;border-left: #D5D5D5 solid 1px;cursor:pointer;<c:if test='${rank eq 1}'>background:#FFD9FA;</c:if>" class="tooltip_show_detail txt_pad" title="${paramMap.searchYear}년-${liList.license}">${col}
										<c:if test="${rowNm eq liList.license and col>0}">
											<table class="table01 detail_tooltip" style="border:2px solid #0f79aa">
												<thead>
						        					<tr>
						        						<th colspan="9" style="text-align:left">${paramMap.searchYear}년-${liList.license}</th>
						        					</tr>
						        					<tr>
														<th rowspan="2">분석방법</th>
														<th colspan="4">낙찰건수</th>
														<th colspan="4">낙찰금액</th>
													</tr>
													<tr>
														<th style="white-space:nowrap;">전체</th>
														<th style="white-space:nowrap;">5억 미만</th>
														<th style="white-space:nowrap;">5억-10억</th>
														<th style="white-space:nowrap;">10억이상</th>
														<th style="white-space:nowrap;">전체</th>
														<th style="white-space:nowrap;">5억 미만</th>
														<th style="white-space:nowrap;">5억-10억</th>
														<th style="white-space:nowrap;">10억이상</th>
													</tr>
						        				</thead>
												<tbody>
													<c:forEach var="sublist" items="${subList}" varStatus="companyStatus">
														<tr>
															<td style="white-space:nowrap;" class="txt_pad">${sublist.caseStr}</td>
															<td style="white-space:nowrap;text-align:right" class="txt_pad">${sublist.scnt}</td>
															<td style="white-space:nowrap;text-align:right" class="txt_pad">${sublist.scnt1}</td>
															<td style="white-space:nowrap;text-align:right" class="txt_pad">${sublist.scnt2}</td>
															<td style="white-space:nowrap;text-align:right" class="txt_pad">${sublist.scnt3}</td>
															<td style="white-space:nowrap;text-align:right" class="txt_pad"><fmt:formatNumber value="${sublist.sprice}" pattern="#,###"/></td>
															<td style="white-space:nowrap;text-align:right" class="txt_pad"><fmt:formatNumber value="${sublist.sprice1}" pattern="#,###"/></td>
															<td style="white-space:nowrap;text-align:right" class="txt_pad"><fmt:formatNumber value="${sublist.sprice2}" pattern="#,###"/></td>
															<td style="white-space:nowrap;text-align:right" class="txt_pad"><fmt:formatNumber value="${sublist.sprice3}" pattern="#,###"/></td>
														</tr>
													</c:forEach>
												</tbody>
											</table>
										</c:if>
										</td>
										<td style="white-space:nowrap;text-align:right" class="txt_pad">${col1}</td>
										<td style="white-space:nowrap;text-align:right" class="txt_pad">${col2}</td>
										<td style="white-space:nowrap;text-align:right" class="txt_pad">${col3}</td>
										<td style="white-space:nowrap;text-align:right">&nbsp;&nbsp;<fmt:formatNumber value="${col7}" pattern="#,###"/></td>
										<td style="white-space:nowrap;text-align:right">&nbsp;&nbsp;<fmt:formatNumber value="${col4}" pattern="#,###"/></td>
										<td style="white-space:nowrap;text-align:right;">&nbsp;&nbsp;<fmt:formatNumber value="${col5}" pattern="#,###"/></td>
										<td style="white-space:nowrap;text-align:right">&nbsp;&nbsp;<fmt:formatNumber value="${col6}" pattern="#,###"/></td>
									    <!-- //합계 -->
										    
										<c:forEach var="list" items="${monList}" varStatus="listStatus">
										    <c:set var="subList" value=""/>
										    <c:set var="rank" value=""/>
										    <c:set var="col" value="0"/>
										    <c:set var="col1" value="0"/>
										    <c:set var="col2" value="0"/>
										    <c:set var="col3" value="0"/>
										    <c:set var="col4" value="0"/>
										    <c:set var="col5" value="0"/>
										    <c:set var="col6" value="0"/>
										    <c:set var="col7" value="0"/>
										    <c:forEach var="liListMonth" items="${nakChalLIList}" varStatus="status">
										    <c:if test="${(liListMonth.nakchalDate eq list) and (liList.license eq liListMonth.license)}">
										    <c:set var="rank" value="${liListMonth.rank}"/>
										    <c:set var="col" value="${liListMonth.scnt}"/>
										    <c:set var="col1" value="${liListMonth.scnt1}"/>
										    <c:set var="col2" value="${liListMonth.scnt2}"/>
										    <c:set var="col3" value="${liListMonth.scnt3}"/>
										    <fmt:formatNumber value="${liListMonth.sprice1}" pattern="#,###" var="col4"/>
										    <fmt:formatNumber value="${liListMonth.sprice2}" pattern="#,###" var="col5"/>
										    <fmt:formatNumber value="${liListMonth.sprice3}" pattern="#,###" var="col6"/>
										    <fmt:formatNumber value="${liListMonth.sprice}" pattern="#,###" var="col7"/>
										    <c:set var="subList" value="${liListMonth.getNakChalCaseAll}"/>
										    </c:if>
										    </c:forEach>
											<td style="white-space:nowrap;text-align:right;border-left: #D5D5D5 solid 1px;cursor:pointer;<c:if test='${rank eq 1}'>background:#FFD9FA;</c:if>" class="tooltip_show_detail txt_pad" title="${list}월-${liList.license}">${col}
											<c:if test="${col>0}">
												<table class="table01 detail_tooltip" style="border:2px solid #0f79aa">
													<thead>
							        					<tr>
							        						<th colspan="9" style="text-align:left">${list}월-${liList.license}</th>
							        					</tr>
							        					<tr>
															<th rowspan="2">분석방법</th>
															<th colspan="4">낙찰건수</th>
															<th colspan="4">낙찰금액</th>
														</tr>
														<tr>
															<th style="white-space:nowrap;">전체</th>
															<th style="white-space:nowrap;">5억 미만</th>
															<th style="white-space:nowrap;">5억-10억</th>
															<th style="white-space:nowrap;">10억이상</th>
															<th style="white-space:nowrap;">전체</th>
															<th style="white-space:nowrap;">5억 미만</th>
															<th style="white-space:nowrap;">5억-10억</th>
															<th style="white-space:nowrap;">10억이상</th>
														</tr>
							        				</thead>
													<tbody>
														<c:forEach var="sublist" items="${subList}" varStatus="companyStatus">
															<tr>
																<td style="white-space:nowrap;" class="txt_pad">${sublist.caseStr}</td>
																<td style="white-space:nowrap;text-align:right" class="txt_pad">${sublist.scnt}</td>
																<td style="white-space:nowrap;text-align:right" class="txt_pad">${sublist.scnt1}</td>
																<td style="white-space:nowrap;text-align:right" class="txt_pad">${sublist.scnt2}</td>
																<td style="white-space:nowrap;text-align:right" class="txt_pad">${sublist.scnt3}</td>
																<td style="white-space:nowrap;text-align:right" class="txt_pad"><fmt:formatNumber value="${sublist.sprice}" pattern="#,###"/></td>
																<td style="white-space:nowrap;text-align:right" class="txt_pad"><fmt:formatNumber value="${sublist.sprice1}" pattern="#,###"/></td>
																<td style="white-space:nowrap;text-align:right" class="txt_pad"><fmt:formatNumber value="${sublist.sprice2}" pattern="#,###"/></td>
																<td style="white-space:nowrap;text-align:right" class="txt_pad"><fmt:formatNumber value="${sublist.sprice3}" pattern="#,###"/></td>
															</tr>
														</c:forEach>
													</tbody>
												</table>
											</c:if>
											</td>
											<td style="white-space:nowrap;text-align:right" class="txt_pad">${col1}</td>
											<td style="white-space:nowrap;text-align:right" class="txt_pad">${col2}</td>
											<td style="white-space:nowrap;text-align:right" class="txt_pad">${col3}</td>
											<td style="white-space:nowrap;text-align:right">&nbsp;&nbsp;${col7}</td>
											<td style="white-space:nowrap;text-align:right">&nbsp;&nbsp;${col4}</td>
											<td style="white-space:nowrap;text-align:right">&nbsp;&nbsp;${col5}</td>
											<td style="white-space:nowrap;text-align:right">&nbsp;&nbsp;${col6}</td>
										</c:forEach>
									</tr>
								</c:forEach>
						      </tbody>
						    </table>
						  </div>
						  </div>
						  <!--//  면허별  -->
						  
						  <!--  지역별  -->
						  <div id="t2" style="display:none">
						  <div class="fb fl" style="margin-bottom:10px; padding-left:10px;">
							 ${paramMap.managerName} 분석관 - 지역별 낙찰 현황
							</div>
							<div class="wrapper" style="clear:both;">
						    <table class="table01">
						      <thead>
						        <tr>
								    <th class="sticky-col first-col" width="250px" rowspan="3">지역</th>
								    <th scope="col" colspan="8">
										${paramMap.searchYear}년
									</th>
								    <c:forEach var="list" items="${monList}" varStatus="status">
									<th scope="col" colspan="8">
										${list}월
									</th>
									</c:forEach>
								</tr>
								<tr>
								    <c:forEach begin="1" end="${paramMap.interval+2}">
								    <th colspan="4">낙찰건수</th>
									<th colspan="4">낙찰금액</th>
								    </c:forEach>
								</tr>
								<tr>
									<c:forEach begin="1" end="${paramMap.interval+2}">
									<th style="white-space:nowrap;">전체</th>
									<th style="white-space:nowrap;">5억 미만</th>
									<th style="white-space:nowrap;">5억-10억</th>
									<th style="white-space:nowrap;">10억이상</th>
									<th style="white-space:nowrap;">전체</th>
									<th style="white-space:nowrap;">5억 미만</th>
									<th style="white-space:nowrap;">5억-10억</th>
									<th style="white-space:nowrap;">10억이상</th>
									</c:forEach>
								</tr>
						      </thead>
						      <tbody>
						        <c:forEach var="liList" items="${nakChalLOListY}" varStatus="status">
									<tr>
										<td class="sticky-col first-col txt_pad txt_l">${liList.local}</td>
										    <c:set var="rank" value=""/>
										    <c:set var="col" value="0"/>
											<c:set var="col1" value="0"/>
										    <c:set var="col2" value="0"/>
										    <c:set var="col3" value="0"/>
										    <c:set var="col4" value="0"/>
										    <c:set var="col5" value="0"/>
										    <c:set var="col6" value="0"/>
										    <c:set var="col7" value="0"/>
										    <c:set var="subList" value=""/>
										    <!-- 합계 -->
										    <c:forEach var="liListMonth" items="${nakChalLOListS}" varStatus="status">
											    <c:if test="${liList.local eq liListMonth.local}">
											    <c:set var="rank" value="${liListMonth.rank}"/>
											    <c:set var="col" value="${liListMonth.scnt}"/>
											    <c:set var="col1" value="${liListMonth.scnt1}"/>
											    <c:set var="col2" value="${liListMonth.scnt2}"/>
											    <c:set var="col3" value="${liListMonth.scnt3}"/>
											    <c:set var="col4" value="${liListMonth.sprice1}"/>
											    <c:set var="col5" value="${liListMonth.sprice2}"/>
											    <c:set var="col6" value="${liListMonth.sprice3}"/>
											    <c:set var="col7" value="${liListMonth.sprice}"/>
											    <c:set var="subList" value="${liListMonth.getNakChalCaseAll}"/>
											    </c:if>
											 </c:forEach>
											<td style="white-space:nowrap;text-align:right;border-left: #D5D5D5 solid 1px;cursor:pointer;<c:if test='${rank eq 1}'>background:#FFD9FA;</c:if>" class="tooltip_show_detail txt_pad" title="${paramMap.searchYear}년-${liList.local}">${col}
											<c:if test="${col>0}">
												<table class="table01 detail_tooltip" style="border:2px solid #0f79aa">
													<thead>
							        					<tr>
							        						<th colspan="9" style="text-align:left">${paramMap.searchYear}년-${liList.local}</th>
							        					</tr>
							        					<tr>
															<th rowspan="2">분석방법</th>
															<th colspan="4">낙찰건수</th>
															<th colspan="4">낙찰금액</th>
														</tr>
														<tr>
															<th style="white-space:nowrap;">전체</th>
															<th style="white-space:nowrap;">5억 미만</th>
															<th style="white-space:nowrap;">5억-10억</th>
															<th style="white-space:nowrap;">10억이상</th>
															<th style="white-space:nowrap;">전체</th>
															<th style="white-space:nowrap;">5억 미만</th>
															<th style="white-space:nowrap;">5억-10억</th>
															<th style="white-space:nowrap;">10억이상</th>
														</tr>
							        				</thead>
													<tbody>
														<c:forEach var="sublist" items="${subList}" varStatus="companyStatus">
															<tr>
																<td style="white-space:nowrap;" class="txt_pad">${sublist.caseStr}</td>
																<td style="white-space:nowrap;text-align:right" class="txt_pad">${sublist.scnt}</td>
																<td style="white-space:nowrap;text-align:right" class="txt_pad">${sublist.scnt1}</td>
																<td style="white-space:nowrap;text-align:right" class="txt_pad">${sublist.scnt2}</td>
																<td style="white-space:nowrap;text-align:right" class="txt_pad">${sublist.scnt3}</td>
																<td style="white-space:nowrap;text-align:right" class="txt_pad"><fmt:formatNumber value="${sublist.sprice}" pattern="#,###"/></td>
																<td style="white-space:nowrap;text-align:right" class="txt_pad"><fmt:formatNumber value="${sublist.sprice1}" pattern="#,###"/></td>
																<td style="white-space:nowrap;text-align:right" class="txt_pad"><fmt:formatNumber value="${sublist.sprice2}" pattern="#,###"/></td>
																<td style="white-space:nowrap;text-align:right" class="txt_pad"><fmt:formatNumber value="${sublist.sprice3}" pattern="#,###"/></td>																				
															</tr>
														</c:forEach>
													</tbody>
												</table>
											</c:if>
											</td>
											<td style="white-space:nowrap;text-align:right" class="txt_pad">${col1}</td>
											<td style="white-space:nowrap;text-align:right" class="txt_pad">${col2}</td>
											<td style="white-space:nowrap;text-align:right" class="txt_pad">${col3}</td>
											<td style="white-space:nowrap;text-align:right">&nbsp;&nbsp;<fmt:formatNumber value="${col7}" pattern="#,###"/></td>
											<td style="white-space:nowrap;text-align:right">&nbsp;&nbsp;<fmt:formatNumber value="${col4}" pattern="#,###"/></td>
											<td style="white-space:nowrap;text-align:right;">&nbsp;&nbsp;<fmt:formatNumber value="${col5}" pattern="#,###"/></td>
											<td style="white-space:nowrap;text-align:right">&nbsp;&nbsp;<fmt:formatNumber value="${col6}" pattern="#,###"/></td>
										    <!-- //지역 합계 -->
										    
											<c:forEach var="list" items="${monList}" varStatus="listStatus">
											    <c:set var="subList" value=""/>
											    <c:set var="rank" value=""/>
											    <c:set var="col" value="0"/>
											    <c:set var="col1" value="0"/>
											    <c:set var="col2" value="0"/>
											    <c:set var="col3" value="0"/>
											    <c:set var="col4" value="0"/>
											    <c:set var="col5" value="0"/>
											    <c:set var="col6" value="0"/>
											    <c:set var="col7" value="0"/>
											    <c:forEach var="liListMonth" items="${nakChalLOList}" varStatus="status">
											    <c:if test="${(liListMonth.nakchalDate eq list) and (liList.local eq liListMonth.local)}">
											    <c:set var="rank" value="${liListMonth.rank}"/>
											    <c:set var="col" value="${liListMonth.scnt}"/>
											    <c:set var="col1" value="${liListMonth.scnt1}"/>
											    <c:set var="col2" value="${liListMonth.scnt2}"/>
											    <c:set var="col3" value="${liListMonth.scnt3}"/>
											    <fmt:formatNumber value="${liListMonth.sprice1}" pattern="#,###" var="col4"/>
											    <fmt:formatNumber value="${liListMonth.sprice2}" pattern="#,###" var="col5"/>
											    <fmt:formatNumber value="${liListMonth.sprice3}" pattern="#,###" var="col6"/>
											    <fmt:formatNumber value="${liListMonth.sprice}" pattern="#,###" var="col7"/>
											    <c:set var="subList" value="${liListMonth.getNakChalCaseAll}"/>
											    </c:if>
											    </c:forEach>
												<td style="white-space:nowrap;text-align:right;border-left: #D5D5D5 solid 1px;cursor:pointer;<c:if test='${rank eq 1}'>background:#FFD9FA;</c:if>" class="tooltip_show_detail txt_pad" title="${list}월-${liList.local}">${col}
												<c:if test="${col>0}">
													<table class="table01 detail_tooltip" style="border:2px solid #0f79aa">
														<thead>
								        					<tr>
								        						<th colspan="9" style="text-align:left">${list}월-${liList.local}</th>
								        					</tr>
								        					<tr>
																<th rowspan="2">분석방법</th>
																<th colspan="4">낙찰건수</th>
																<th colspan="4">낙찰금액</th>
															</tr>
															<tr>
																<th style="white-space:nowrap;">전체</th>
																<th style="white-space:nowrap;">5억 미만</th>
																<th style="white-space:nowrap;">5억-10억</th>
																<th style="white-space:nowrap;">10억이상</th>
																<th style="white-space:nowrap;">전체</th>
																<th style="white-space:nowrap;">5억 미만</th>
																<th style="white-space:nowrap;">5억-10억</th>
																<th style="white-space:nowrap;">10억이상</th>
															</tr>
								        				</thead>
														<tbody>
															<c:forEach var="sublist" items="${subList}" varStatus="companyStatus">
																<tr>
																	<td style="white-space:nowrap;" class="txt_pad">${sublist.caseStr}</td>
																	<td style="white-space:nowrap;text-align:right" class="txt_pad">${sublist.scnt}</td>
																	<td style="white-space:nowrap;text-align:right" class="txt_pad">${sublist.scnt1}</td>
																	<td style="white-space:nowrap;text-align:right" class="txt_pad">${sublist.scnt2}</td>
																	<td style="white-space:nowrap;text-align:right" class="txt_pad">${sublist.scnt3}</td>
																	<td style="white-space:nowrap;text-align:right" class="txt_pad"><fmt:formatNumber value="${sublist.sprice}" pattern="#,###"/></td>
																	<td style="white-space:nowrap;text-align:right" class="txt_pad"><fmt:formatNumber value="${sublist.sprice1}" pattern="#,###"/></td>
																	<td style="white-space:nowrap;text-align:right" class="txt_pad"><fmt:formatNumber value="${sublist.sprice2}" pattern="#,###"/></td>
																	<td style="white-space:nowrap;text-align:right" class="txt_pad"><fmt:formatNumber value="${sublist.sprice3}" pattern="#,###"/></td>
																</tr>
															</c:forEach>
														</tbody>
													</table>
												</c:if>
												</td>
												<td style="white-space:nowrap;text-align:right" class="txt_pad">${col1}</td>
												<td style="white-space:nowrap;text-align:right" class="txt_pad">${col2}</td>
												<td style="white-space:nowrap;text-align:right" class="txt_pad">${col3}</td>
												<td style="white-space:nowrap;text-align:right">&nbsp;&nbsp;${col7}</td>
												<td style="white-space:nowrap;text-align:right">&nbsp;&nbsp;${col4}</td>
												<td style="white-space:nowrap;text-align:right">&nbsp;&nbsp;${col5}</td>
												<td style="white-space:nowrap;text-align:right">&nbsp;&nbsp;${col6}</td>
											</c:forEach>
									</tr>
								</c:forEach>
						      </tbody>
						    </table>
						  </div>
						  </div>
						  <!--//  지역별  -->
						  
						  <!--  공고기관별  -->
						  <div id="t3" style="display:none">
						  	<div class="fb fl" style="margin-bottom:10px; padding-left:10px;">
							 ${paramMap.managerName} 분석관 - 공고기관별 낙찰 현황
							</div>
							<div class="wrapper" style="clear:both;">
						    <table class="table01">
						      <thead>
						        <tr>
								    <th class="sticky-col first-col" width="250px" rowspan="3">공고기관</th>
								    <th scope="col" colspan="8">
										${paramMap.searchYear}년
									</th>
								    <c:forEach var="list" items="${monList}" varStatus="status">
									<th scope="col" colspan="8">
										${list}월
									</th>
									</c:forEach>
								</tr>
								<tr>
								    <c:forEach begin="1" end="${paramMap.interval+2}">
								    <th colspan="4">낙찰건수</th>
									<th colspan="4">낙찰금액</th>
								    </c:forEach>
								</tr>
								<tr>
									<c:forEach begin="1" end="${paramMap.interval+2}">
									<th style="white-space:nowrap;">전체</th>
									<th style="white-space:nowrap;">5억 미만</th>
									<th style="white-space:nowrap;">5억-10억</th>
									<th style="white-space:nowrap;">10억이상</th>
									<th style="white-space:nowrap;">전체</th>
									<th style="white-space:nowrap;">5억 미만</th>
									<th style="white-space:nowrap;">5억-10억</th>
									<th style="white-space:nowrap;">10억이상</th>
									</c:forEach>
								</tr>
						      </thead>
						      <tbody>
						        <c:forEach var="liList" items="${nakChalOrganNameY}" varStatus="status">
									<tr>
										<td class="sticky-col first-col txt_pad txt_l">${liList.organName}</td>
										<c:set var="rank" value=""/>
										<c:set var="subList" value=""/>
										<c:set var="col" value="0"/>
										<c:set var="col1" value="0"/>
									    <c:set var="col2" value="0"/>
									    <c:set var="col3" value="0"/>
									    <c:set var="col4" value="0"/>
									    <c:set var="col5" value="0"/>
									    <c:set var="col6" value="0"/>
									    <c:set var="col7" value="0"/>
									    <!-- 합계 -->
									    <c:forEach var="liListMonth" items="${nakChalOrganNameS}" varStatus="status">
										    <c:if test="${liList.organName eq liListMonth.organName}">
										    <c:set var="rank" value="${liListMonth.rank}"/>
										    <c:set var="col" value="${liListMonth.scnt}"/>
										    <c:set var="col1" value="${liListMonth.scnt1}"/>
										    <c:set var="col2" value="${liListMonth.scnt2}"/>
										    <c:set var="col3" value="${liListMonth.scnt3}"/>
										    <c:set var="col4" value="${liListMonth.sprice1}"/>
										    <c:set var="col5" value="${liListMonth.sprice2}"/>
										    <c:set var="col6" value="${liListMonth.sprice3}"/>
										    <c:set var="col7" value="${liListMonth.sprice}"/>
										    <c:set var="subList" value="${liListMonth.getNakChalCaseAll}"/>
										    </c:if>
										 </c:forEach>
										<td style="white-space:nowrap;text-align:right;border-left: #D5D5D5 solid 1px;cursor:pointer;<c:if test='${rank eq 1}'>background:#FFD9FA;</c:if>" class="tooltip_show_detail txt_pad" title="${paramMap.searchYear}년-${liList.organName}">${col}
										<c:if test="${col>0}">
												<table class="table01 detail_tooltip" style="border:2px solid #0f79aa">
													<thead>
							        					<tr>
							        						<th colspan="9" style="text-align:left">${paramMap.searchYear}년-${liList.organName}</th>
							        					</tr>
							        					<tr>
															<th rowspan="2">분석방법</th>
															<th colspan="4">낙찰건수</th>
															<th colspan="4">낙찰금액</th>
														</tr>
														<tr>
															<th style="white-space:nowrap;">전체</th>
															<th style="white-space:nowrap;">5억 미만</th>
															<th style="white-space:nowrap;">5억-10억</th>
															<th style="white-space:nowrap;">10억이상</th>
															<th style="white-space:nowrap;">전체</th>
															<th style="white-space:nowrap;">5억 미만</th>
															<th style="white-space:nowrap;">5억-10억</th>
															<th style="white-space:nowrap;">10억이상</th>
														</tr>
							        				</thead>
													<tbody>
														<c:forEach var="sublist" items="${subList}" varStatus="companyStatus">
															<tr>
																<td style="white-space:nowrap;" class="txt_pad">${sublist.caseStr}</td>
																<td style="white-space:nowrap;text-align:right" class="txt_pad">${sublist.scnt}</td>
																<td style="white-space:nowrap;text-align:right" class="txt_pad">${sublist.scnt1}</td>
																<td style="white-space:nowrap;text-align:right" class="txt_pad">${sublist.scnt2}</td>
																<td style="white-space:nowrap;text-align:right" class="txt_pad">${sublist.scnt3}</td>
																<td style="white-space:nowrap;text-align:right" class="txt_pad"><fmt:formatNumber value="${sublist.sprice}" pattern="#,###"/></td>
																<td style="white-space:nowrap;text-align:right" class="txt_pad"><fmt:formatNumber value="${sublist.sprice1}" pattern="#,###"/></td>
																<td style="white-space:nowrap;text-align:right" class="txt_pad"><fmt:formatNumber value="${sublist.sprice2}" pattern="#,###"/></td>
																<td style="white-space:nowrap;text-align:right" class="txt_pad"><fmt:formatNumber value="${sublist.sprice3}" pattern="#,###"/></td>
															</tr>
														</c:forEach>
													</tbody>
												</table>
											</c:if>
										</td>
										<td style="white-space:nowrap;text-align:right" class="txt_pad">${col1}</td>
										<td style="white-space:nowrap;text-align:right" class="txt_pad">${col2}</td>
										<td style="white-space:nowrap;text-align:right" class="txt_pad">${col3}</td>
										<td style="white-space:nowrap;text-align:right">&nbsp;&nbsp;<fmt:formatNumber value="${col7}" pattern="#,###"/></td>
										<td style="white-space:nowrap;text-align:right">&nbsp;&nbsp;<fmt:formatNumber value="${col4}" pattern="#,###"/></td>
										<td style="white-space:nowrap;text-align:right;">&nbsp;&nbsp;<fmt:formatNumber value="${col5}" pattern="#,###"/></td>
										<td style="white-space:nowrap;text-align:right">&nbsp;&nbsp;<fmt:formatNumber value="${col6}" pattern="#,###"/></td>
									    <!-- //합계 -->
										<c:forEach var="list" items="${monList}" varStatus="listStatus">
										    <c:set var="rank" value=""/>
										    <c:set var="subList" value=""/>
										    <c:set var="col" value="0"/>
										    <c:set var="col1" value="0"/>
										    <c:set var="col2" value="0"/>
										    <c:set var="col3" value="0"/>
										    <c:set var="col4" value="0"/>
										    <c:set var="col5" value="0"/>
										    <c:set var="col6" value="0"/>
										    <c:set var="col7" value="0"/>
										    <c:forEach var="liListMonth" items="${nakChalOrganNameList}" varStatus="status">
										    <c:if test="${(liListMonth.nakchalDate eq list) and (liList.organName eq liListMonth.organName)}">
										    <c:set var="rank" value="${liListMonth.rank}"/>
										    <c:set var="col" value="${liListMonth.scnt}"/>
										    <c:set var="col1" value="${liListMonth.scnt1}"/>
										    <c:set var="col2" value="${liListMonth.scnt2}"/>
										    <c:set var="col3" value="${liListMonth.scnt3}"/>
										    <fmt:formatNumber value="${liListMonth.sprice1}" pattern="#,###" var="col4"/>
										    <fmt:formatNumber value="${liListMonth.sprice2}" pattern="#,###" var="col5"/>
										    <fmt:formatNumber value="${liListMonth.sprice3}" pattern="#,###" var="col6"/>
										    <fmt:formatNumber value="${liListMonth.sprice}" pattern="#,###" var="col7"/>
										    <c:set var="subList" value="${liListMonth.getNakChalCaseAll}"/>
										    </c:if>
										    </c:forEach>
											<td style="white-space:nowrap;text-align:right;border-left: #D5D5D5 solid 1px;cursor:pointer;<c:if test='${rank eq 1}'>background:#FFD9FA;</c:if>" class="tooltip_show_detail txt_pad" title="${list}월-${liList.organName}">${col}
											<c:if test="${col>0}">
												<table class="table01 detail_tooltip" style="border:2px solid #0f79aa">
													<thead>
							        					<tr>
							        						<th colspan="9" style="text-align:left">${list}월-${liList.organName}</th>
							        					</tr>
							        					<tr>
															<th rowspan="2">분석방법</th>
															<th colspan="4">낙찰건수</th>
															<th colspan="4">낙찰금액</th>
														</tr>
														<tr>
															<th style="white-space:nowrap;">전체</th>
															<th style="white-space:nowrap;">5억 미만</th>
															<th style="white-space:nowrap;">5억-10억</th>
															<th style="white-space:nowrap;">10억이상</th>
															<th style="white-space:nowrap;">전체</th>
															<th style="white-space:nowrap;">5억 미만</th>
															<th style="white-space:nowrap;">5억-10억</th>
															<th style="white-space:nowrap;">10억이상</th>
														</tr>
							        				</thead>
													<tbody>
														<c:forEach var="sublist" items="${subList}" varStatus="companyStatus">
															<tr>
																<td style="white-space:nowrap;" class="txt_pad">${sublist.caseStr}</td>
																<td style="white-space:nowrap;text-align:right" class="txt_pad">${sublist.scnt}</td>
																<td style="white-space:nowrap;text-align:right" class="txt_pad">${sublist.scnt1}</td>
																<td style="white-space:nowrap;text-align:right" class="txt_pad">${sublist.scnt2}</td>
																<td style="white-space:nowrap;text-align:right" class="txt_pad">${sublist.scnt3}</td>
																<td style="white-space:nowrap;text-align:right" class="txt_pad"><fmt:formatNumber value="${sublist.sprice}" pattern="#,###"/></td>
																<td style="white-space:nowrap;text-align:right" class="txt_pad"><fmt:formatNumber value="${sublist.sprice1}" pattern="#,###"/></td>
																<td style="white-space:nowrap;text-align:right" class="txt_pad"><fmt:formatNumber value="${sublist.sprice2}" pattern="#,###"/></td>
																<td style="white-space:nowrap;text-align:right" class="txt_pad"><fmt:formatNumber value="${sublist.sprice3}" pattern="#,###"/></td>
															</tr>
														</c:forEach>
													</tbody>
												</table>
											</c:if>
											</td>
											<td style="white-space:nowrap;text-align:right" class="txt_pad">${col1}</td>
											<td style="white-space:nowrap;text-align:right" class="txt_pad">${col2}</td>
											<td style="white-space:nowrap;text-align:right" class="txt_pad">${col3}</td>
											<td style="white-space:nowrap;text-align:right">&nbsp;&nbsp;${col7}</td>
											<td style="white-space:nowrap;text-align:right">&nbsp;&nbsp;${col4}</td>
											<td style="white-space:nowrap;text-align:right">&nbsp;&nbsp;${col5}</td>
											<td style="white-space:nowrap;text-align:right">&nbsp;&nbsp;${col6}</td>
										</c:forEach>
									</tr>
								</c:forEach>
						      </tbody>
						    </table>
						  </div>
						  </div>
						  <!--//  공고기관별  -->
						 
						  <!--  분석방법별  -->
						  <div id="t4" style="display:none">
						  <div class="fb fl" style="margin-bottom:10px; padding-left:10px;">
							 ${paramMap.managerName} 분석관 - 분석방법 낙찰 현황
							</div>
							<div class="wrapper" style="clear:both;">
						    <table class="table01">
						      <thead>
						        <tr>
								    <th class="sticky-col first-col" width="250px" rowspan="3">분석방법</th>
								    <th scope="col" colspan="8">
										${paramMap.searchYear}년
									</th>
								    <c:forEach var="list" items="${monList}" varStatus="status">
									<th scope="col" colspan="8">
										${list}월
									</th>
									</c:forEach>
								</tr>
								<tr>
								    <c:forEach begin="1" end="${paramMap.interval+2}">
								    <th colspan="4">낙찰건수</th>
									<th colspan="4">낙찰금액</th>
								    </c:forEach>
								</tr>
								<tr>
									<c:forEach begin="1" end="${paramMap.interval+2}">
									<th style="white-space:nowrap;">전체</th>
									<th style="white-space:nowrap;">5억 미만</th>
									<th style="white-space:nowrap;">5억-10억</th>
									<th style="white-space:nowrap;">10억이상</th>
									<th style="white-space:nowrap;">전체</th>
									<th style="white-space:nowrap;">5억 미만</th>
									<th style="white-space:nowrap;">5억-10억</th>
									<th style="white-space:nowrap;">10억이상</th>
									</c:forEach>
								</tr>
						      </thead>
						      <tbody>
						        <c:forTokens var="liList" items="수동|고정|알파원|알파비" delims="|" varStatus="status">
									<tr>
										<td class="sticky-col first-col txt_pad txt_l">${liList}</td>
										<c:set var="rank" value=""/>
										<c:set var="col" value="0"/>
										<c:set var="col1" value="0"/>
									    <c:set var="col2" value="0"/>
									    <c:set var="col3" value="0"/>
									    <c:set var="col4" value="0"/>
									    <c:set var="col5" value="0"/>
									    <c:set var="col6" value="0"/>
									    <c:set var="col7" value="0"/>
									    <!-- 합계 -->
									    <c:forEach var="liListMonth" items="${nakChalCaseListS}" varStatus="status">
										    <c:if test="${liList eq liListMonth.caseStr}">
										    <c:set var="rank" value="${liListMonth.rank}"/>
										    <c:set var="col" value="${liListMonth.scnt}"/>
										    <c:set var="col1" value="${liListMonth.scnt1}"/>
										    <c:set var="col2" value="${liListMonth.scnt2}"/>
										    <c:set var="col3" value="${liListMonth.scnt3}"/>
										    <c:set var="col4" value="${liListMonth.sprice1}"/>
										    <c:set var="col5" value="${liListMonth.sprice2}"/>
										    <c:set var="col6" value="${liListMonth.sprice3}"/>
										    <c:set var="col7" value="${liListMonth.sprice}"/>
										    </c:if>
										 </c:forEach>
										<td style="white-space:nowrap;text-align:right;border-left: #D5D5D5 solid 1px;<c:if test='${rank eq 1}'>background:#FFD9FA;</c:if>" class="txt_pad" title="${paramMap.searchYear}년-${liList}">${col}</td>
										<td style="white-space:nowrap;text-align:right" class="txt_pad">${col1}</td>
										<td style="white-space:nowrap;text-align:right" class="txt_pad">${col2}</td>
										<td style="white-space:nowrap;text-align:right" class="txt_pad">${col3}</td>
										<td style="white-space:nowrap;text-align:right">&nbsp;&nbsp;<fmt:formatNumber value="${col7}" pattern="#,###"/></td>
										<td style="white-space:nowrap;text-align:right">&nbsp;&nbsp;<fmt:formatNumber value="${col4}" pattern="#,###"/></td>
										<td style="white-space:nowrap;text-align:right;">&nbsp;&nbsp;<fmt:formatNumber value="${col5}" pattern="#,###"/></td>
										<td style="white-space:nowrap;text-align:right">&nbsp;&nbsp;<fmt:formatNumber value="${col6}" pattern="#,###"/></td>
									    <!-- //합계 -->
										<c:forEach var="list" items="${monList}" varStatus="listStatus">
										    <c:set var="rank" value=""/>
										    <c:set var="col" value="0"/>
										    <c:set var="col1" value="0"/>
										    <c:set var="col2" value="0"/>
										    <c:set var="col3" value="0"/>
										    <c:set var="col4" value="0"/>
										    <c:set var="col5" value="0"/>
										    <c:set var="col6" value="0"/>
										    <c:set var="col7" value="0"/>
										    <c:forEach var="liListMonth" items="${nakChalCaseList}" varStatus="status">
										    <c:if test="${(liListMonth.nakchalDate eq list) and (liList eq liListMonth.caseStr)}">
										    <c:set var="rank" value="${liListMonth.rank}"/>
										    <c:set var="col" value="${liListMonth.scnt}"/>
										    <c:set var="col1" value="${liListMonth.scnt1}"/>
										    <c:set var="col2" value="${liListMonth.scnt2}"/>
										    <c:set var="col3" value="${liListMonth.scnt3}"/>
										    <fmt:formatNumber value="${liListMonth.sprice1}" pattern="#,###" var="col4"/>
										    <fmt:formatNumber value="${liListMonth.sprice2}" pattern="#,###" var="col5"/>
										    <fmt:formatNumber value="${liListMonth.sprice3}" pattern="#,###" var="col6"/>
										    <c:set var="col7" value="${liListMonth.sprice}"/>
										    </c:if>
										    </c:forEach>
											<td style="white-space:nowrap;text-align:right;border-left: #D5D5D5 solid 1px;<c:if test='${rank eq 1}'>background:#FFD9FA;</c:if>" class="txt_pad" title="${list}월-${liList}">${col}</td>
											<td style="white-space:nowrap;text-align:right" class="txt_pad">${col1}</td>
											<td style="white-space:nowrap;text-align:right" class="txt_pad">${col2}</td>
											<td style="white-space:nowrap;text-align:right" class="txt_pad">${col3}</td>
											<td style="white-space:nowrap;text-align:right">&nbsp;&nbsp;<fmt:formatNumber value="${col7}" pattern="#,###"/></td>
											<td style="white-space:nowrap;text-align:right">&nbsp;&nbsp;${col4}</td>
											<td style="white-space:nowrap;text-align:right">&nbsp;&nbsp;${col5}</td>
											<td style="white-space:nowrap;text-align:right">&nbsp;&nbsp;${col6}</td>
										</c:forEach>
									</tr>
								</c:forTokens>
						      </tbody>
						    </table>
						  </div>
						  
						  <div class="fb fl" style="margin-top:10px;margin-bottom:10px; padding-left:10px;">
							 (테스트) 분석방법 낙찰 현황
							</div>
							<div class="wrapper" style="clear:both;">
						    <table class="table01">
						      <thead>
						        <tr>
								    <th class="sticky-col first-col" width="250px" rowspan="3">분석방법</th>
								    <th scope="col" colspan="8">
										${paramMap.searchYear}년
									</th>
								    <c:forEach var="list" items="${monList}" varStatus="status">
									<th scope="col" colspan="8">
										${list}월
									</th>
									</c:forEach>
								</tr>
								<tr>
								    <c:forEach begin="1" end="${paramMap.interval+2}">
								    <th colspan="4">낙찰건수</th>
									<th colspan="4">낙찰금액</th>
								    </c:forEach>
								</tr>
								<tr>
									<c:forEach begin="1" end="${paramMap.interval+2}">
									<th style="white-space:nowrap;">전체</th>
									<th style="white-space:nowrap;">5억 미만</th>
									<th style="white-space:nowrap;">5억-10억</th>
									<th style="white-space:nowrap;">10억이상</th>
									<th style="white-space:nowrap;">전체</th>
									<th style="white-space:nowrap;">5억 미만</th>
									<th style="white-space:nowrap;">5억-10억</th>
									<th style="white-space:nowrap;">10억이상</th>
									</c:forEach>
								</tr>
						      </thead>
						  
						      <tbody>
						        <c:forTokens var="liList" items="알파원|알파비" delims="|" varStatus="status">
									<tr>
										<td class="sticky-col first-col txt_pad txt_l">${liList}</td>
										<c:set var="rank" value=""/>
										<c:set var="col" value="0"/>
										<c:set var="col1" value="0"/>
									    <c:set var="col2" value="0"/>
									    <c:set var="col3" value="0"/>
									    <c:set var="col4" value="0"/>
									    <c:set var="col5" value="0"/>
									    <c:set var="col6" value="0"/>
									    <c:set var="Col7" value="0"/>
									    <!-- 합계 -->
									    <c:forEach var="liListMonth" items="${nakChalCaseListTestS}" varStatus="status">
										    <c:if test="${liList eq liListMonth.caseStr}">
										    <c:set var="rank" value="${liListMonth.rank}"/>
										    <c:set var="col" value="${liListMonth.scnt}"/>
										    <c:set var="col1" value="${liListMonth.scnt1}"/>
										    <c:set var="col2" value="${liListMonth.scnt2}"/>
										    <c:set var="col3" value="${liListMonth.scnt3}"/>
										    <c:set var="col4" value="${liListMonth.sprice1}"/>
										    <c:set var="col5" value="${liListMonth.sprice2}"/>
										    <c:set var="col6" value="${liListMonth.sprice3}"/>
										    <c:set var="col7" value="${liListMonth.sprice}"/>
										    </c:if>
										 </c:forEach>
										<td style="white-space:nowrap;text-align:right;border-left: #D5D5D5 solid 1px;<c:if test='${rank eq 1}'>background:#FFD9FA;</c:if>" class="txt_pad" title="${paramMap.searchYear}년-${liList}">${col}</td>
										<td style="white-space:nowrap;text-align:right" class="txt_pad">${col1}</td>
										<td style="white-space:nowrap;text-align:right" class="txt_pad">${col2}</td>
										<td style="white-space:nowrap;text-align:right" class="txt_pad">${col3}</td>
										<td style="white-space:nowrap;text-align:right">&nbsp;&nbsp;<fmt:formatNumber value="${col7}" pattern="#,###"/></td>
										<td style="white-space:nowrap;text-align:right">&nbsp;&nbsp;<fmt:formatNumber value="${col4}" pattern="#,###"/></td>
										<td style="white-space:nowrap;text-align:right;">&nbsp;&nbsp;<fmt:formatNumber value="${col5}" pattern="#,###"/></td>
										<td style="white-space:nowrap;text-align:right">&nbsp;&nbsp;<fmt:formatNumber value="${col6}" pattern="#,###"/></td>
									    <!-- //합계 -->
										<c:forEach var="list" items="${monList}" varStatus="listStatus">
										    <c:set var="rank" value=""/>
										    <c:set var="col" value="0"/>
										    <c:set var="col1" value="0"/>
										    <c:set var="col2" value="0"/>
										    <c:set var="col3" value="0"/>
										    <c:set var="col4" value="0"/>
										    <c:set var="col5" value="0"/>
										    <c:set var="col6" value="0"/>
										    <c:set var="col7" value="0"/>
										    <c:forEach var="liListMonth" items="${nakChalCaseListTest}" varStatus="status">
										    <c:if test="${(liListMonth.nakchalDate eq list) and (liList eq liListMonth.caseStr)}">
										    <c:set var="rank" value="${liListMonth.rank}"/>
										    <c:set var="col" value="${liListMonth.scnt}"/>
										    <c:set var="col1" value="${liListMonth.scnt1}"/>
										    <c:set var="col2" value="${liListMonth.scnt2}"/>
										    <c:set var="col3" value="${liListMonth.scnt3}"/>
											<!-- 송현지님 오류 지점  -->
										    <fmt:formatNumber value="${liListMonth.sprice1}" pattern="#,###" var="col4"/>
										    <fmt:formatNumber value="${liListMonth.sprice2}" pattern="#,###" var="col5"/>
										    <fmt:formatNumber value="${liListMonth.sprice3}" pattern="#,###" var="col6"/>
										    <!-- 여기서 오류터짐  -->
										    <c:set var="col7" value="${liListMonth.sprice}"/>	
										    <%-- <fmt:formatNumber value="${liListMonth.sprice}" pattern="#,###" var="col7"/> --%>
										    <%-- ${liListMonth.sprice}	 --%>															    			    
										    </c:if>
										    </c:forEach>
											<td style="white-space:nowrap;text-align:right;border-left: #D5D5D5 solid 1px;<c:if test='${rank eq 1}'>background:#FFD9FA;</c:if>" class="txt_pad" title="${list}월-${liList}">${col}</td>
											<td style="white-space:nowrap;text-align:right" class="txt_pad">${col1}</td>
											<td style="white-space:nowrap;text-align:right" class="txt_pad">${col2}</td>
											<td style="white-space:nowrap;text-align:right" class="txt_pad">${col3}</td>
											<td style="white-space:nowrap;text-align:right">&nbsp;&nbsp;${col7}</td>
											<td style="white-space:nowrap;text-align:right">&nbsp;&nbsp;${col4}</td>
											<td style="white-space:nowrap;text-align:right">&nbsp;&nbsp;${col5}</td>
											<td style="white-space:nowrap;text-align:right">&nbsp;&nbsp;${col6}</td>
										</c:forEach>
									</tr>
								</c:forTokens>
						      </tbody>
						    </table>
						  </div> 
						  </div>
						  <!--//  분석방법별  -->
						</div>
						<!--[Table content area end]-->
	
	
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


<style>
.detail_tooltip { background-color:#fff; display:none;}
</style>
<!-- Script Defined -->
<jsp:include page="/WEB-INF/jsp/common/layout/includeScript.jsp" />
<script src="/resources/js/jquery.mtz.monthpicker.js" type="text/javascript"></script> 
<script type="text/javascript">
$(document).ready(function() {
	//초기화
	$('.wrapper').css("width",$('#div1').css("width"));
	goList('t1');
	
	setDiv('<c:out value="${paramMap.report_cd}"/>');
	
	// 건수 툴팁 바인딩
	$('.tooltip_show_detail').tooltipster({
		theme: 'tooltipster-noir',
		contentAsHTML: true,
		position : 'bottom',
	    functionBefore: function(origin, continueTooltip) {

			var data = origin.find('.detail_tooltip').clone().show().wrapAll("<div/>").parent().html();
			
			console.log('--------');
			console.log(data);
			
			origin.tooltipster('content', data);
	        continueTooltip();
	    }
	});

	options = {
		    pattern: 'yyyy-mm', 
		    startYear: 2019,
		    finalYear: 2023,
		    monthNames: ['1월', '2월','3월','4월','5월','6월','7월','8월','9월','10월','11월','12월'] 
			};

	$('#searchMonth').monthpicker(options);
		
    // 검색 기간 변경 바인딩
	$('#searchMonth,#interval').bind('change', function(e) {
		
		var value = $('#interval').val();
		var seperator = '-';

		var startDateStr = '';
		var endDateStr = $('#searchMonth').val();
		
		if (value != '') {
			var startDate = new Date(endDateStr);
			startDate.setMonth(startDate.getMonth() - value);
			
			startDateStr += startDate.getFullYear();
			startDateStr += seperator;
			startDateStr += ASM.util.leftPad(startDate.getMonth() + 1, 2, '0');
		}

		$('#startTimeInfo').val(startDateStr);
	});
	
	// 기간 초기화 버튼 바인딩
	$('.btn_init_calendar').bind('click', function(e) {
		e.preventDefault();
		$('#startTimeInfo').val('');
		$('#endTimeInfo').val('');
	});

	// 검색 버튼 바인딩
	$('#search_btn').bind('click', function(e) {
		e.preventDefault();
		$('#excelYn').val('N');
		$('#searchForm').submit();
	});
	
    // 참여업체 현황
	$('.search_detail').bind('click', function(e) {
		e.preventDefault();
		
		var data = $(this).attr('asm-data');
		var category = ASM.getParameter('category', data);
		var sido = ASM.getParameter('sido', data);
		var mp_stat = ASM.getParameter('mp_stat', data);
		var idx = ASM.getParameter('idx', data);
		
		var startTimeInfo = '${paramMap.startTimeInfo}';
		var endTimeInfo = '${paramMap.endTimeInfo}';
		ASM.ajax.layer({
			url : '/admin/member/license/detail2.do',
			data : {
				category : category , sido:sido, mp_stat:mp_stat, idx : idx, startTimeInfo:startTimeInfo, endTimeInfo:endTimeInfo
			}
		});
	});
});

function setDiv(index){
	if(index=='D'){
		$('#spanDay').show();
		$('#spanYear').hide();
		$('#spanMonth').hide();
	}else if(index=='M'){
		$('#spanMonth').show();
		$('#spanDay').hide();
		$('#spanYear').hide();
	}else if(index=='Y'){
		$('#spanYear').show();
		$('#spanMonth').hide();
		$('#spanDay').hide();
	}
}

//탭목록
function goList(index){
	$('#tab1').removeClass();
	$('#tab2').removeClass();
	$('#tab3').removeClass();
	$('#tab4').removeClass();
	$('#tab5').removeClass();
	$('#t1').hide();
	$('#t2').hide();
	$('#t3').hide();
	$('#t4').hide();
	$('#t5').hide();
	
	$('#tabIndex').val(index);
	
	if(index=='t1'){
		$('#tab1').attr("class","current first");
		$('#t1').show();
	}else if(index=='t2'){
		$('#tab2').attr("class","current");
		$('#t2').show();
	}else if(index=='t3'){
		$('#tab3').attr("class","current");
		$('#t3').show();
	}else if(index=='t4'){
		$('#tab4').attr("class","current");
		$('#t4').show();
	}else if(index=='t5'){
		$('#tab5').attr("class","current");
		$('#t5').show();
		
		actionUrl = '/admin/analysis/successbid/nakchalList2Ajax.do';
		ASM.ajax.post(actionUrl, {
			formSelector : '#searchForm',
			success : function(data) {
				$('#t5view').html(data);
			}
		});
	}
}
</script>

</body>
</html>