<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/WEB-INF/jsp/common/layout/includeCommon.jsp" %>
<%--/**
 * 
 * 1순위근사치
 * 
 * @author 
 * @since 2014. 11. 11.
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
					<input type="hidden" name="excelYn" id="excelYn"/>
					<input type="hidden" name="testType" id="testType" value="${paramMap.testType}"/>
				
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
							
							<c:if test="${paramMap.vipTest eq 'vipTest' or adminStaff.idNum eq '0854'}">
							<label for="noticeOrgan">공고 기관 : </label>
							<webcmm:combo items="${organList }" type="select" name="noticeOrgan" id="noticeOrgan" selected="${paramMap.noticeOrgan }" />
							
							<label for="">제시가순위 : </label>
							<select name="searchGrade">
								<option value="" <c:if test="${empty paramMap.searchGrade or paramMap.searchGrade eq ''}">selected</c:if>>전체</option>
								<option value="-1" <c:if test="${paramMap.searchGrade eq '-1'}">selected</c:if>>-1순위</option>
								<option value="-2" <c:if test="${paramMap.searchGrade eq '-2'}">selected</c:if>>-2순위</option>
								<option value="-3" <c:if test="${paramMap.searchGrade eq '-3'}">selected</c:if>>-3순위</option>
								<option value="-4" <c:if test="${paramMap.searchGrade eq '-4'}">selected</c:if>>-4순위</option>
								<option value="-5" <c:if test="${paramMap.searchGrade eq '-5'}">selected</c:if>>-5순위</option>
								<option value="1" <c:if test="${paramMap.searchGrade eq '1'}">selected</c:if>>1순위</option>
								<option value="2" <c:if test="${paramMap.searchGrade eq '2'}">selected</c:if>>2순위</option>
								<option value="3" <c:if test="${paramMap.searchGrade eq '3'}">selected</c:if>>3순위</option>
								<option value="4" <c:if test="${paramMap.searchGrade eq '4'}">selected</c:if>>4순위</option>
								<option value="5" <c:if test="${paramMap.searchGrade eq '5'}">selected</c:if>>5순위</option>
							</select>
							</c:if>
						</div>
	
						<div style="margin-bottom:10px;">
						    
							<%-- <label for="">근사치 : </label>
							<input type="text" name="approxResultPrice" value="${paramMap.approxResultPrice}" class="input_price"/>
	
							<label for="">최저 하한가 : </label>
							<input type="text" name="lowResultPrice" value="${paramMap.lowResultPrice}" class="input_price"/> --%>
							<label for="">순위기준 : </label>
							<input type="number" name="addRank2024_1" value="${paramMap.addRank2024_1}" min ="-5" max ="5"/>
							 ~
							<input type="number" name="addRank2024_2" value="${paramMap.addRank2024_2}" min ="-5" max ="5"/>
							<%-- <select name="addRank2024">
								<option value="" <c:if test="${empty paramMap.addRank2024 or paramMap.addRank2024 eq ''}">selected</c:if>>선택없음</option>
								<option value="5" <c:if test="${paramMap.addRank2024 eq '5'}">selected</c:if>> 5위이내</option>
								<option value="4" <c:if test="${paramMap.addRank2024 eq '4'}">selected</c:if>> 4위이내</option>
								<option value="3" <c:if test="${paramMap.addRank2024 eq '3'}">selected</c:if>> 3위이내</option>
								<option value="2" <c:if test="${paramMap.addRank2024 eq '2'}">selected</c:if>> 2위이내</option>
								<option value="1" <c:if test="${paramMap.addRank2024 eq '1'}">selected</c:if>> 1위이내</option>
								<option value="-1" <c:if test="${paramMap.addRank2024 eq '-1'}">selected</c:if>> -1위이상</option>
								<option value="-2" <c:if test="${paramMap.addRank2024 eq '-2'}">selected</c:if>> -2위이상</option>
								<option value="-3" <c:if test="${paramMap.addRank2024 eq '-3'}">selected</c:if>> -3위이상</option>
								<option value="-4" <c:if test="${paramMap.addRank2024 eq '-4'}">selected</c:if>> -4위이상</option>
								<option value="-5" <c:if test="${paramMap.addRank2024 eq '-5'}">selected</c:if>> -5위이상</option>
							</select> --%>
							
							<c:if test="${paramMap.vipTest eq 'vipTest' or adminStaff.idNum eq '0854'}">
							<label for="">금액기준 : </label>
							<select name="searchLimit">
			 				    <option value="" <c:if test="${empty paramMap.searchLimit or paramMap.searchLimit eq ''}">selected</c:if>>전체</option>
			 				    <option value="1" <c:if test="${paramMap.searchLimit eq '1'}">selected</c:if>> 기초금액 1억미만</option>
			 				    <option value="2" <c:if test="${paramMap.searchLimit eq '2'}">selected</c:if>> 기초금액 1억이상</option>
			 				    <option value="3" <c:if test="${paramMap.searchLimit eq '3'}">selected</c:if>> 추정가격 1억미만</option>
			 				    <option value="4" <c:if test="${paramMap.searchLimit eq '4'}">selected</c:if>> 추정가격 1억이상</option>
								<option value="0" <c:if test="${paramMap.searchLimit eq '0'}">selected</c:if>> 기초금액 5억미만</option>
			 				    <option value="5" <c:if test="${paramMap.searchLimit eq '5'}">selected</c:if>> 기초금액 5억이상</option>
								<option value="9" <c:if test="${paramMap.searchLimit eq '9'}">selected</c:if>>추정가격 10억미만</option>
								<option value="10" <c:if test="${paramMap.searchLimit eq '10'}">selected</c:if>>추정가격 10억이상</option>
							</select>
							</c:if>
							<label for="serverSeq"> 사용사이트:</label>
		                    <select name="serverSeq" id="serverSeq" onchange="firstApproxList(1);">
		                        <option value="" label="-전체-" />
		                        <option value="1" ${paramMap.serverSeq eq '1' ? "selected":""}>미래입찰연구소</option>
								<option value="4" ${paramMap.serverSeq eq '4' ? "selected":""}>비드컨트롤</option>
		                    </select>
						</div>
	
						<div>
							<label for="">기간 : </label>
							<%-- <webcmm:combo items="${searchTimeList }" type="select" id="searchTime"  name="searchTime" selected="${paramMap.searchTime }"/> --%>
							
							<input name="startTimeInfo" type="text" id="startTimeInfo" style="width:80px;" value="${paramMap.startTimeInfo }" />
							<span><a href="#" class="btn_open_start_calendar"><img src="${resourcePrefix}/images/common/an_btn_cal.gif" align="absmiddle" alt="달력" /></a></span>
							<%-- ~
							<input name="endTimeInfo" type="text" id="endTimeInfo" style="width:80px;" value="${paramMap.endTimeInfo }" />
							<span><a href="#" class="btn_open_end_calendar"><img src="${resourcePrefix}/images/common/an_btn_cal.gif" align="absmiddle" alt="달력" /></a></span>--%>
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
						<c:if test="${paramMap.vipTest eq 'vipTest'}">
						<!--[Tab]-->
						<div class="tabs01">
							<ul>
								<li <c:if test="${paramMap.testType eq 'R'}">class="current"</c:if>>
									<a href="#" class="btn_go_type_search" asm-data="testType=R"><span>자동처리(Real)</span></a>
								</li>
								<li <c:if test="${paramMap.testType eq 'AO'}">class="current"</c:if>>
									<a href="#" class="btn_go_type_search" asm-data="testType=AO"><span>알파원</span></a>
								</li>
								<li <c:if test="${paramMap.testType eq 'AB'}">class="current"</c:if>>
									<a href="#" class="btn_go_type_search" asm-data="testType=AB"><span>알파비</span></a>
								</li>
								<%--
								 <li <c:if test="${paramMap.testType eq 'PP'}">class="current"</c:if>>
									<a href="#" class="btn_go_type_search" asm-data="testType=PP"><span>예가</span></a>
								</li> 
								
								<li <c:if test="${paramMap.testType eq 'L5'}">class="current"</c:if>>
									<a href="#" class="btn_go_type_search" asm-data="testType=L5"><span>(NEW)고액세이버</span></a>
								</li>--%>
								<li <c:if test="${paramMap.testType eq 'CN'}">class="current"</c:if>>
									<a href="#" class="btn_go_type_search" asm-data="testType=CN"><span>(NEW 지역)최다낙찰업체</span></a>
								</li>
								<%-- <li <c:if test="${paramMap.testType eq 'A1'}">class="current"</c:if>>
									<a href="#" class="btn_go_type_search" asm-data="testType=A1"><span>예가A1(테스트)</span></a>
								</li> --%>
							</ul>
						</div>
						<div class="clear"></div>
						<!--[Tab end]-->
						</c:if>
	
						<!--[Table content area]-->
						<div class="table_box">
	
							<div class="fb fl" style="margin-bottom:10px; padding-left:10px;">
								총 : <fmt:formatNumber value="${paginationInfo.totalRecordCount }" pattern="#,###" /> 건
								<c:if test="${paramMap.vipTest eq 'vipTest' or adminStaff.idNum eq '0854'}">		
								<c:if test="${adminStaff.idNum eq '0854'}">${myboxTestCount}</c:if>			
								<c:choose>
									<c:when test="${paramMap.testType eq 'R'}">
									(<font color="black">처리공고수:${myboxTotalCount.priceCount}</font>/<font color="blue">처리업체수:${myboxTotalCount.okCount}</font>/<font color="green">자동건:${myboxTotalCount.autoCount}</font>/<font color="green">수동건:${myboxTotalCount.okCount-myboxTotalCount.autoCount}</font>)
									</c:when>
									<c:when test="${paramMap.testType eq 'AO'}">
									(<font color="blue">처리업체수:${myboxTestCount.aoCount}</font>)
									</c:when>
									<c:when test="${paramMap.testType eq 'AB'}">
									(<font color="blue">처리업체수:${myboxTestCount.abCount}</font>)
									</c:when>
									<c:when test="${paramMap.testType eq 'CN'}">
									(<font color="blue">처리업체수:${myboxTestCount.ppCount}</font>)
									</c:when>
									<c:when test="${paramMap.testType eq 'V3'}">
									(<font color="blue">처리업체수:${myboxTestCount.v3Count}</font>)
									</c:when>
									<c:when test="${paramMap.testType eq 'A1'}">
									(<font color="blue">처리업체수:${myboxTestCount.a1Count}</font>)
									</c:when>
								</c:choose>
								</c:if>	
							</div>
							
							<div class="fr" style="margin-bottom:10px; padding-right:10px;">
								<%-- <webcmm:combo items="${recordCountPerPageList }" type="select" name="recordCountPerPage" selected="${paramMap.recordCountPerPage }" /> --%>
								<c:if test="${paramMap.vipTest eq 'vipTest'}">
								<a href="#" class="btn27 btnRed27 search_excel"><span>Excel저장</span></a>
								</c:if>
							</div>
							<div class="clear"></div>
							
							<table class="table01" width="100%">
	
								<colgroup>
									<col width="4%"/>
									<col width="8%"/>
									<col width="8%"/>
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
									<c:if test="${paramMap.vipTest eq 'vipTest'}">
									<col width="7%"/>
									</c:if>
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
										<th scope="col">도내</th>
										<th scope="col">입찰일시</th>
										<th scope="col">공고번호</th>
										<th scope="col">낙찰하한가</th>
										<th scope="col">낙찰가</th>
										<th scope="col"><c:if test="${paramMap.vipTest eq 'vipTest'}">자동<br/></c:if>제시가격
										<c:if test="${paramMap.vipTest eq 'vipTest'}"><br/>/<br/>자동<br/>변경전가격
										<br/>/<br/>등록기준
										</c:if>
										</th>
										<th scope="col">가격편차</th>
										<th scope="col">담당분석관</th>
										<c:if test="${paramMap.vipTest eq 'vipTest'}">
										<th scope="col">(Real)<br/>분석금액<br/>실낙찰순위<br/>투찰금액</th>
										</c:if>
										<th scope="col" class="bg">순위
										<c:if test="${paramMap.vipTest eq 'vipTest'}"><br/>/<br/>(차감전)<br/>제시가순위</c:if>
										</th>
									</tr>
								</thead>
								
								<c:if test="${adminStaff.idNum eq '0854'}">
								<c:set var="A1_cnt" value="0"/>
								<c:set var="Ab_cnt" value="0"/>
								<c:forEach var="firstApprox" items="${firstApproxList }" varStatus="status">
								<c:choose>
								<c:when test="${firstApprox.caseCode eq 'A2' or firstApprox.caseCode eq 'AL'}">
								<c:set var="A1_cnt" value="${A1_cnt+1}"/>
								</c:when>
								<c:when test="${firstApprox.caseCode eq 'A' or firstApprox.caseCode eq 'L2' or firstApprox.caseCode eq 'BP' or firstApprox.caseCode eq 'O' or firstApprox.caseCode eq 'L'}">
								<c:set var="Ab_cnt" value="${Ab_cnt+1}"/>
								</c:when>
								</c:choose>
								</c:forEach>
								알파원신규:${A1_cnt}
								알파비:${Ab_cnt}
								</c:if>
								<tbody>
									<c:choose>
										<c:when test="${!empty firstApproxList }">
											<c:forEach var="firstApprox" items="${firstApproxList }" varStatus="status">
												<tr>
													<td class="txt_pad" <c:if test="${firstApprox.serverSeq eq '4'}">style="background-color: #FFB2D9"</c:if>><asm.egov:pageItemNumber paginationInfo="${paginationInfo }" index="${status.index }" /></td>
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
													<td class="txt_pad"><fmt:formatNumber value="${firstApprox.limitPrice }" pattern="#,###.##" />
													<c:if test="${adminStaff.idNum eq '0854' and paramMap.vipTest eq 'vipTest'}"><br/><font color="red">A:<fmt:formatNumber value="${firstApprox.aPrice }" pattern="#,###.##" /></font></c:if></td>
													<td class="txt_pad"><fmt:formatNumber value="${firstApprox.resultPrice }" pattern="#,###.##" /></td>
													<td class="txt_pad">
													<c:choose>
													<c:when test="${paramMap.vipTest eq 'vipTest'}">
													<fmt:formatNumber value="${firstApprox.mbTprice }" pattern="#,###" />
													<br/>/<br/>
													<font color="blue"><fmt:formatNumber value="${firstApprox.mbOrgPrice}" pattern="#,###" /></font>
													<c:set var="totalPrice" value="${totalPrice+firstApprox.mbTprice}"/>
													<div style="border:1px solid green">
													등록순서:${firstApprox.vipIdx+1}
													<br/>기준:${firstApprox.weekStr}/${firstApprox.confirmRate}/${firstApprox.caseCode}/${firstApprox.vipDetail}
													</div>
													</c:when>
													<c:otherwise>
													<fmt:formatNumber value="${firstApprox.mbPrice }" pattern="#,###" />
													</c:otherwise>
													</c:choose>
													</td>
													<td class="txt_pad">
														<c:choose>
														<c:when test="${paramMap.vipTest eq 'vipTest'}">
														<fmt:formatNumber var="priceInterval" value="${firstApprox.resultPrice - firstApprox.mbTprice }" pattern="#,###.##" />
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
														<fmt:formatNumber var="priceInterval" value="${firstApprox.resultPrice - firstApprox.mbPrice }" pattern="#,###.##" />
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
													
													<c:if test="${paramMap.vipTest eq 'vipTest'}">
													<td class="txt_pad"><fmt:formatNumber value="${firstApprox.mbPrice }" pattern="#,###.##" />
													<br/>${firstApprox.bidGradeReal}
													<br/><fmt:formatNumber value="${firstApprox.bidPriceReal}" pattern="#,###.##" />
													</td>
													</c:if>
													
													<c:choose>
													<c:when test="${paramMap.vipTest eq 'vipTest'}">
													<td class="txt_pad" style="cursor:pointer" title="등록기준:${firstApprox.stepDt}/${firstApprox.weekStr}/${firstApprox.stepIdx}/${firstApprox.confirmRate}/${firstApprox.caseCode}/${firstApprox.vipDetail}">
													<c:if test="${firstApprox.caseCode eq 'BPN'}">(주력)기본관내<br/></c:if>
													<c:if test="${firstApprox.caseCode eq 'CN'}">(낙찰업체)<br/></c:if>
													<c:if test="${firstApprox.caseCode eq 'L5'}">(고액세이버)<br/></c:if>
													<c:if test="${firstApprox.caseCode eq 'A1'}">(예가)<br/></c:if>
													<c:if test="${firstApprox.caseCode eq 'A2' or firstApprox.caseCode eq 'AL'}">(알파원신규)<br/></c:if>
													<c:if test="${firstApprox.caseCode eq 'A' or firstApprox.caseCode eq 'L2' or firstApprox.caseCode eq 'BP' or firstApprox.caseCode eq 'O' or firstApprox.caseCode eq 'L' or firstApprox.caseCode eq 'V3'}">(알파비)<br/></c:if>
													<br/>
													</c:when>
													<c:otherwise>
													<td class="txt_pad"><%--<font color="red">순위:${firstApprox.bidGrade}<br/>제시가순위:${firstApprox.myRank}<br/></font>--%>
													</c:otherwise>
													</c:choose>
													<%-- <c:choose>
														<c:when test="${firstApprox.myRank ne 0}">${firstApprox.myRank}</c:when>
														<c:otherwise>-</c:otherwise>
													</c:choose> --%>
													${firstApprox.renewRank }
													<c:if test="${paramMap.vipTest eq 'vipTest'}">
													<c:choose>
														<c:when test="${firstApprox.amyRank ne 0}"><br/>/<br/><font color="blue">${firstApprox.amyRank}</font></c:when>
														<c:otherwise><br/>/<br/>-</c:otherwise>
													</c:choose>
													</c:if>
													</td>
												</tr>
											</c:forEach>
										</c:when>
										<c:otherwise>
											<tr>
												<td class="txt_pad" colspan="${paramMap.vipTest eq 'vipTest' ? "15":"14"}">데이터가 없습니다.</td>
											</tr>
										</c:otherwise>
									</c:choose>
								</tbody>
								<c:if test="${paramMap.vipTest eq 'vipTest' or adminStaff.idNum eq '0854'}">
								<tfoot>
									<tr>
										<td colspan="10" class="txt_pad txt_r" style="font-weight: bold;">총 계 :</td>
										<td class="txt_pad txt_r" style="font-weight: bold;" <c:if test="${paramMap.vipTest eq 'vipTest'}">colspan="2"</c:if>>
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
							<%-- <div style="width:300px; padding-top:10px; margin:auto;">
								<ui:pagination paginationInfo = "${paginationInfo}" type="admin" jsFunction="firstApproxList"/>
								<div class="clear"></div>
							</div> --%>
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
		//$('#endTimeInfo').val('');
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
		
		var rank_min = $("addRank2024_1").val();
		var rank_max = $("addRank2024_2").val();
		
		if(rank_min > rank_max){
			alert("최소값이 최대값을 넘을수 없습니다.");
			return;
		}
		
		$('#excelYn').val();
		firstApproxList(1);
	});
	
	// Test 탭 검색 버튼 바인딩
	$('.btn_go_type_search').bind('click', function(e) {
		e.preventDefault();
		var data = $(this).attr('asm-data');
		$('#testType').val(ASM.getParameter('testType', data));
		$('#excelYn').val();
		firstApproxList(1);
	});
	
	// 검색 키워드 바인딩
	$('input[name=searchKeyword]').bind('keydown', function(e) {
		if (e.keyCode == 13) {
			$('#excelYn').val();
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
	
	//excel download
    $('.search_excel').bind('click', function(e) {
    	e.preventDefault();
    	
    	$('#excelYn').val('Y');
    	
    	firstApproxList(1);
	});
});

function firstApproxList(pageIndex) {
	$('.input_price').each(function() {
		var value = ASM.util.replaceAll($(this).val(), ',', '');
		$(this).val(value);
 	});
	$('#pageIndex').val(pageIndex);
	
	if("${paramMap.vipTest}"=="vipTest"){
		$('#searchForm').attr("action","${requestScope['javax.servlet.forward.request_uri']}");
	}else{
		$('#searchForm').attr("action","/admin/analysis/approx/first.do");
	}
	
	$('#searchForm').submit();
}
</script>

</body>
</html>