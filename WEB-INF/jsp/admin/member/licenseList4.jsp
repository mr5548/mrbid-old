<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/WEB-INF/jsp/common/layout/includeCommon.jsp" %>
<%--
/**
 세이버매트릭스>영업자 개별지표
 */
--%>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
<jsp:include page="/WEB-INF/jsp/common/layout/includeAdminHead.jsp" />
<style>
	.wrapper {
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
	  min-width: 100px;
	  left: 0px;
	}
	
	.second-col {
	  min-width: 100px;
	}
	</style>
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

			<!--[navi]-->
			<jsp:include page="/WEB-INF/jsp/common/layout/includeAdminNavi.jsp" />
			<!--[navi End]-->

            <!--[Title]-->
            <div class="body_ico_title body_cont_title body_cont_line">${menuInfo.name}</div>
            <div class="body_cont_line2"></div>
            <!--[Title End]-->
			
			<!--[Search area]-->
			<form name="searchForm" id="searchForm" method="post" action="/admin/member/licenseList4.do">
			<div class="search_box">
				<div>
					<label for="">영업 담당자 : </label>
					<webcmm:combo items="${businessManagerList}" type="select" name="businessManagerIdx" selected="${paramMap.businessManagerIdx }" />
					<label for="searchLocal1">지역:</label>
	                <select name="searchLocal1" id="searchLocal1" onchange="fnGoPage(1);">
	                     <option value="" label="-전체-" />
	                     <c:forEach var="local1" items="${local1List}" varStatus="status">
	                         <option value="${local1.local1}" label="${local1.local1}" <c:if test="${local1.local1 == paramMap.searchLocal1}"> selected</c:if> />
	                     </c:forEach>
	                 </select>
	                 <label for="searchSalesManagerIdx">기간검색:</label>
					 <select id="interval" name="interval">
						<option value="3" <c:if test="${paramMap.interval eq '3'}">selected</c:if>>3개월</option>
						<option value="6" <c:if test="${paramMap.interval eq '6'}">selected</c:if>>6개월</option>
						<option value="9" <c:if test="${paramMap.interval eq '9'}">selected</c:if>>9개월</option>
						<option value="12" <c:if test="${paramMap.interval eq '12'}">selected</c:if>>12개월</option>
					</select>
					 시작월:
					 <input name="startTimeInfo" type="text" id="startTimeInfo" style="width:80px;" value="${paramMap.startTimeInfo }" readonly/>
					~
					종료월:
					<input name="endTimeInfo" type="text" id="endTimeInfo" style="width:80px;cursor:pointer" value="${paramMap.endTimeInfo }" />
                    <span><a href="#" id="search_btn"><img src="${resourcePrefix}/images/common/an_btn_search.gif" align="absmiddle" alt="검색"/></a></span>	
                </div>    
			</div>
			</form>
			<!--[Search area]-->
			            
			<!--[Content area]-->
			<div class="cont_box">
				<div class="clear"></div>
				<!-- 상세현황 -->
				
					<c:set var="ProgAll" value="0"/>
					<c:set var="StopAll" value="0"/>
					<c:forEach var="list" items="${resultListAll}" varStatus="status">
					<c:if test="${list.mpStat eq 'Prog'}"><c:set var="ProgAll" value="${ProgAll+list.cnt}"/></c:if>
					<c:if test="${list.mpStat eq 'Stop'}"><c:set var="StopAll" value="${StopAll+list.cnt}"/></c:if>
					</c:forEach>
					
					<c:set var="Prog0" value=""/>
				    <c:set var="Stop0" value=""/>
				    <c:set var="Prog1" value=""/>
				    <c:set var="Stop1" value=""/>
				    <c:set var="Prog2" value=""/>
				    <c:set var="Stop2" value=""/>
				    <c:set var="Prog3" value=""/>
				    <c:set var="Stop3" value=""/>
				    <c:set var="Prog4" value=""/>
				    <c:set var="Stop4" value=""/>
				    <c:set var="Prog5" value=""/>
				    <c:set var="Stop5" value=""/>
					<c:forEach var="list" items="${resultListAll}" varStatus="status">
					<c:if test="${list.mpStat eq 'Prog'}">
					<c:if test="${list.mpFlag eq '0'}"><c:set var="Prog0" value="${list.cnt}"/></c:if>
					<c:if test="${list.mpFlag eq '1'}"><c:set var="Prog1" value="${list.cnt}"/></c:if>
					<c:if test="${list.mpFlag eq '2'}"><c:set var="Prog2" value="${list.cnt}"/></c:if>
					<c:if test="${list.mpFlag eq '3'}"><c:set var="Prog3" value="${list.cnt}"/></c:if>
					<c:if test="${list.mpFlag eq '4'}"><c:set var="Prog4" value="${list.cnt}"/></c:if>
					<c:if test="${list.mpFlag eq '5'}"><c:set var="Prog5" value="${list.cnt}"/></c:if>
					</c:if>
					<c:if test="${list.mpStat eq 'Stop'}">
					<c:if test="${list.mpFlag eq '0'}"><c:set var="Stop0" value="${list.cnt}"/></c:if>
					<c:if test="${list.mpFlag eq '1'}"><c:set var="Stop1" value="${list.cnt}"/></c:if>
					<c:if test="${list.mpFlag eq '2'}"><c:set var="Stop2" value="${list.cnt}"/></c:if>
					<c:if test="${list.mpFlag eq '3'}"><c:set var="Stop3" value="${list.cnt}"/></c:if>
					<c:if test="${list.mpFlag eq '4'}"><c:set var="Stop4" value="${list.cnt}"/></c:if>
					<c:if test="${list.mpFlag eq '5'}"><c:set var="Stop5" value="${list.cnt}"/></c:if>
					</c:if>
					</c:forEach>
				    <table class="table01" style="margin-bottom:10px">
					<thead>
							<tr>
							    <th colspan="6">진행 업체</th>
							    <th colspan="6">정지 업체</th>
							</tr>
							<tr>
							    <th scope="col" style="width:20px;color:blue;" colspan="6">${ProgAll}</th>
								<th scope="col" style="color:red;" colspan="6">${StopAll}</th>
							</tr>
							<tr>
							    <th scope="col" style="width:90px;color:gray;">정상</th>
							    <th scope="col" style="width:90px;color:blue;">3년 미만 신규</th>
							    <th scope="col" style="width:90px;color:brown;">정지대기</th>
							    <th scope="col" style="width:90px;color:red;">임의투찰</th>
							    <th scope="col" style="width:90px;color:green;">경영상태 감점</th>
							    <th scope="col" style="width:90px;color:#B51DA1;">보류 기타</th>
							    <th scope="col" style="width:90px;color:gray;">정상</th>      
							    <th scope="col" style="width:90px;color:blue;">3년 미만 신규</th>
							    <th scope="col" style="width:90px;color:brown;">정지대기</th>   
							    <th scope="col" style="width:90px;color:red;">임의투찰</th>     
							    <th scope="col" style="width:90px;color:green;">경영상태 감점</th>
							    <th scope="col" style="width:90px;color:#B51DA1;">보류 기타</th>   
							</tr>
						</thead>
						<tbody>
							<tr>
								<td><b>${Prog0}(<fmt:formatNumber value="${(Prog0/ProgAll)*100}" pattern="#.#"/>%)</b></td>
								<td><b>${Prog1}(<fmt:formatNumber value="${(Prog1/ProgAll)*100}" pattern="#.#"/>%)</b></td>
								<td><b>${Prog2}(<fmt:formatNumber value="${(Prog2/ProgAll)*100}" pattern="#.#"/>%)</b></td>
								<td><b>${Prog3}(<fmt:formatNumber value="${(Prog3/ProgAll)*100}" pattern="#.#"/>%)</b></td>
								<td><b>${Prog4}(<fmt:formatNumber value="${(Prog4/ProgAll)*100}" pattern="#.#"/>%)</b></td>
								<td style="border-right: #D5D5D5 solid 1px;"><b>${Prog5}(<fmt:formatNumber value="${(Prog5/ProgAll)*100}" pattern="#.#"/>%)</b></td>
								<td><b>${Stop0}(<fmt:formatNumber value="${(Stop0/StopAll)*100}" pattern="#.#"/>%)</b></td>
								<td><b>${Stop1}(<fmt:formatNumber value="${(Stop1/StopAll)*100}" pattern="#.#"/>%)</b></td>
								<td><b>${Stop2}(<fmt:formatNumber value="${(Stop2/StopAll)*100}" pattern="#.#"/>%)</b></td>
								<td ><b>${Stop3}(<fmt:formatNumber value="${(Stop3/StopAll)*100}" pattern="#.#"/>%)</b></td>
								<td><b>${Stop4}(<fmt:formatNumber value="${(Stop4/StopAll)*100}" pattern="#.#"/>%)</b></td>
								<td style="height:30px;border-right: #D5D5D5 solid 1px;"><b>${Stop5}(<fmt:formatNumber value="${(Stop5/StopAll)*100}" pattern="#.#"/>%)</b></td>
							</tr>
						</tbody>
					</table>

					<div class="wrapper">	
				    <table class="table01">
						<thead>
						
							<tr>
							    <th class="sticky-col first-col" rowspan="2">면허</th>
							    <c:forEach var="local1" items="${local1List}" varStatus="status">
							    <c:if test="${local1.local1 ne '전국'}">
								<th class="second-col" colspan="12">${local1.local1}</th>
								</c:if>							
								</c:forEach>
							</tr>
							<tr>
							    <c:forEach var="local1" items="${local1List}" varStatus="status">
							    <c:if test="${local1.local1 ne '전국'}">
							    <th class="second-col" colspan="6">진행 업체</th>
							    <th class="second-col" colspan="6">정지 업체</th>
							    </c:if>
							    </c:forEach>
							</tr>
							<tr>
							    <th class="sticky-col first-col" rowspan="2">합계</th>
							    <c:forEach var="local1" items="${local1List}" varStatus="status">
							        <c:set var="ProgSum" value="0"/>
								    <c:set var="StopSum" value="0"/>
							    	<c:forEach var="sublist" items="${resultListTopSum}" varStatus="status">
										<c:if test="${local1.local1 eq sublist.sido and sublist.mpStat eq 'Prog'}"><c:set var="ProgSum" value="${ProgSum+sublist.mbCount}"/></c:if>
										<c:if test="${local1.local1 eq sublist.sido and sublist.mpStat eq 'Stop'}"><c:set var="StopSum" value="${StopSum+sublist.mbCount}"/></c:if>
									</c:forEach>
									
								    <c:if test="${local1.local1 ne '전국'}">
								    <th scope="col" style="color:blue;" colspan="6">${ProgSum}</th>
								    <th scope="col" style="color:red;" colspan="6">${StopSum}</th>
								    </c:if>
							    </c:forEach>
							</tr>
							<tr>
							    <c:forEach var="local1" items="${local1List}" varStatus="status">
								    <c:if test="${local1.local1 ne '전국'}">
								    <th scope="col" style="color:gray;">정상</th>
								    <th scope="col" style="color:blue;">3년 미만 신규</th>
								    <th scope="col" style="color:brown;">정지대기</th>
								    <th scope="col" style="color:red;">임의투찰</th>
								    <th scope="col" style="color:green;">경영상태 감점</th>
								    <th scope="col" style="color:#B51DA1;">보류 기타</th>
								    <th scope="col" style="color:gray;">정상</th>      
								    <th scope="col" style="color:blue;">3년 미만 신규</th>
								    <th scope="col" style="color:brown;">정지대기</th>   
								    <th scope="col" style="color:red;">임의투찰</th>     
								    <th scope="col" style="color:green;">경영상태 감점</th>
								    <th scope="col" style="color:#B51DA1;">보류 기타</th>   
								    </c:if>
							    </c:forEach>
							</tr>
						</thead>
						<tbody>
						    <c:forEach var="list" items="${categoryList}" varStatus="status">
								<tr>
									<c:if test="${local1.local1 ne '전국'}">
									<td class="sticky-col first-col txt_pad" style="border-right: #D5D5D5 solid 1px;">${list.name}</td><%--면허명 --%>
									</c:if>
									<!-- 합계 -->
									<!-- 영업자 0:회색(정상), 1:파랑(신규), 2:갈색(정지대기), 3:빨강(임의투찰), 4:초록(경영상태 감점), 5:보라(보류,기타 특이상태)-->
									<c:forEach var="local1" items="${local1List}" varStatus="status">
										<c:if test="${local1.local1 ne '전국'}">
										    <c:set var="mpMonth" value=""/>
										    <c:set var="Prog0" value=""/>
										    <c:set var="Stop0" value=""/>
										    <c:set var="Prog1" value=""/>
										    <c:set var="Stop1" value=""/>
										    <c:set var="Prog2" value=""/>
										    <c:set var="Stop2" value=""/>
										    <c:set var="Prog3" value=""/>
										    <c:set var="Stop3" value=""/>
										    <c:set var="Prog4" value=""/>
										    <c:set var="Stop4" value=""/>
										    <c:set var="Prog5" value=""/>
										    <c:set var="Stop5" value=""/>
										    <c:set var="Prog" value=""/>
										    <c:set var="Stop" value=""/>
										    
											<c:forEach var="subList" items="${resultListTop}">
											 	<c:set var="idx" value="${subList.mpBidinManagerIdx}"/>
											 	<c:if test="${local1.local1 eq subList.sido and list.name eq fn:split(subList.category, ',')[0]}">
												 	<c:forEach items="${fn:split(subList.mbStat, '^')}" var="item" varStatus="itemcount">
													    <c:if test="${item eq 'Prog'}">
													        <c:set var="Prog" value="${fn:split(subList.mbCount, '^')[itemcount.index]}"/>
														    <c:choose>
														    	<c:when test="${fn:split(subList.mpFlag, '^')[itemcount.index] eq '0'}"><c:set var="Prog0" value="${Prog}"/></c:when>
														    	<c:when test="${fn:split(subList.mpFlag, '^')[itemcount.index] eq '1'}"><c:set var="Prog1" value="${Prog}"/></c:when>
														    	<c:when test="${fn:split(subList.mpFlag, '^')[itemcount.index] eq '2'}"><c:set var="Prog2" value="${Prog}"/></c:when>
														    	<c:when test="${fn:split(subList.mpFlag, '^')[itemcount.index] eq '3'}"><c:set var="Prog3" value="${Prog}"/></c:when>
														    	<c:when test="${fn:split(subList.mpFlag, '^')[itemcount.index] eq '4'}"><c:set var="Prog4" value="${Prog}"/></c:when>
														    	<c:when test="${fn:split(subList.mpFlag, '^')[itemcount.index] eq '5'}"><c:set var="Prog5" value="${Prog}"/></c:when>
														    </c:choose>
														</c:if>
													    <c:if test="${item eq 'Stop'}">
														    <c:set var="Stop" value="${fn:split(subList.mbCount, '^')[itemcount.index]}"/>
														    <c:choose>
														    	<c:when test="${fn:split(subList.mpFlag, '^')[itemcount.index] eq '0'}"><c:set var="Stop0" value="${Stop}"/></c:when>
														    	<c:when test="${fn:split(subList.mpFlag, '^')[itemcount.index] eq '1'}"><c:set var="Stop1" value="${Stop}"/></c:when>
														    	<c:when test="${fn:split(subList.mpFlag, '^')[itemcount.index] eq '2'}"><c:set var="Stop2" value="${Stop}"/></c:when>
														    	<c:when test="${fn:split(subList.mpFlag, '^')[itemcount.index] eq '3'}"><c:set var="Stop3" value="${Stop}"/></c:when>
														    	<c:when test="${fn:split(subList.mpFlag, '^')[itemcount.index] eq '4'}"><c:set var="Stop4" value="${Stop}"/></c:when>
														    	<c:when test="${fn:split(subList.mpFlag, '^')[itemcount.index] eq '5'}"><c:set var="Stop5" value="${Stop}"/></c:when>
														    </c:choose>
													    </c:if>
													</c:forEach>
											 	</c:if>
											</c:forEach>
											
											<c:set var="ProgSum" value="0"/>
										    <c:set var="StopSum" value="0"/>
									    	<c:forEach var="sublist" items="${resultListTopSum}" varStatus="status">
												<c:if test="${local1.local1 eq sublist.sido and sublist.mpStat eq 'Prog'}"><c:set var="ProgSum" value="${ProgSum+sublist.mbCount}"/></c:if>
												<c:if test="${local1.local1 eq sublist.sido and sublist.mpStat eq 'Stop'}"><c:set var="StopSum" value="${StopSum+sublist.mbCount}"/></c:if>
											</c:forEach>
									
											<td class="txt_pad" style="border-right: #D5D5D5 solid 1px; <c:if test="${Prog0 ne ''}">background-color:#f5f5dc;white-space:nowrap;text-align:right</c:if>"><c:if test="${Prog0 ne ''}"><a href="#" style="color:gray;" class="search_detail" asm-data="category=${list.name}&sido=${local1.local1}&mp_stat=Prog&idx=${paramMap.businessManagerIdx}&mp_flag=0">${Prog0}(<fmt:formatNumber value="${(Prog0/ProgSum)*100}" pattern="#.#"/>%)</a></c:if></td>
										    <td class="txt_pad" style="border-right: #D5D5D5 solid 1px; <c:if test="${Prog1 ne ''}">background-color:#f5f5dc;white-space:nowrap;text-align:right</c:if>"><c:if test="${Prog1 ne ''}"><a href="#" style="color:blue;" class="search_detail" asm-data="category=${list.name}&sido=${local1.local1}&mp_stat=Prog&idx=${paramMap.businessManagerIdx}&mp_flag=1">${Prog1}(<fmt:formatNumber value="${(Prog1/ProgSum)*100}" pattern="#.#"/>%)</a></c:if></td>
										    <td class="txt_pad" style="border-right: #D5D5D5 solid 1px; <c:if test="${Prog2 ne ''}">background-color:#f5f5dc;white-space:nowrap;text-align:right</c:if>"><c:if test="${Prog2 ne ''}"><a href="#" style="color:brown;" class="search_detail" asm-data="category=${list.name}&sido=${local1.local1}&mp_stat=Prog&idx=${paramMap.businessManagerIdx}&mp_flag=2">${Prog2}(<fmt:formatNumber value="${(Prog2/ProgSum)*100}" pattern="#.#"/>%)</a></c:if></td>
										    <td class="txt_pad" style="border-right: #D5D5D5 solid 1px; <c:if test="${Prog3 ne ''}">background-color:#f5f5dc;white-space:nowrap;text-align:right</c:if>"><c:if test="${Prog3 ne ''}"><a href="#" style="color:red;" class="search_detail" asm-data="category=${list.name}&sido=${local1.local1}&mp_stat=Prog&idx=${paramMap.businessManagerIdx}&mp_flag=3">${Prog3}(<fmt:formatNumber value="${(Prog3/ProgSum)*100}" pattern="#.#"/>%)</a></c:if></td>
										    <td class="txt_pad" style="border-right: #D5D5D5 solid 1px; <c:if test="${Prog4 ne ''}">background-color:#f5f5dc;white-space:nowrap;text-align:right</c:if>"><c:if test="${Prog4 ne ''}"><a href="#" style="color:green;" class="search_detail" asm-data="category=${list.name}&sido=${local1.local1}&mp_stat=Prog&idx=${paramMap.businessManagerIdx}&mp_flag=4">${Prog4}(<fmt:formatNumber value="${(Prog4/ProgSum)*100}" pattern="#.#"/>%)</a></c:if></td>
										    <td class="txt_pad" style="border-right: #75b3f2 solid 1px; <c:if test="${Prog5 ne ''}">background-color:#f5f5dc;white-space:nowrap;text-align:right</c:if>"><c:if test="${Prog5 ne ''}"><a href="#" style="color:#B51DA1;" class="search_detail" asm-data="category=${list.name}&sido=${local1.local1}&mp_stat=Prog&idx=${paramMap.businessManagerIdx}&mp_flag=5">${Prog5}(<fmt:formatNumber value="${(Prog5/ProgSum)*100}" pattern="#.#"/>%)</a></c:if></td>
									        <td class="txt_pad" style="border-right: #D5D5D5 solid 1px; <c:if test="${Stop0 ne ''}">background-color:#f5f5dc;white-space:nowrap;text-align:right</c:if>"><c:if test="${Stop0 ne ''}"><a href="#" style="color:gray;" class="search_detail" asm-data="category=${list.name}&sido=${local1.local1}&mp_stat=Stop&idx=${paramMap.businessManagerIdx}&mp_flag=0">${Stop0}(<fmt:formatNumber value="${(Stop0/StopSum)*100}" pattern="#.#"/>%)</a></c:if></td>
										    <td class="txt_pad" style="border-right: #D5D5D5 solid 1px; <c:if test="${Stop1 ne ''}">background-color:#f5f5dc;white-space:nowrap;text-align:right</c:if>"><c:if test="${Stop1 ne ''}"><a href="#" style="color:blue;" class="search_detail" asm-data="category=${list.name}&sido=${local1.local1}&mp_stat=Stop&idx=${paramMap.businessManagerIdx}&mp_flag=1">${Stop1}(<fmt:formatNumber value="${(Stop1/StopSum)*100}" pattern="#.#"/>%)</a></c:if></td>
										    <td class="txt_pad" style="border-right: #D5D5D5 solid 1px; <c:if test="${Stop2 ne ''}">background-color:#f5f5dc;white-space:nowrap;text-align:right</c:if>"><c:if test="${Stop2 ne ''}"><a href="#" style="color:brown;" class="search_detail" asm-data="category=${list.name}&sido=${local1.local1}&mp_stat=Stop&idx=${paramMap.businessManagerIdx}&mp_flag=2">${Stop2}(<fmt:formatNumber value="${(Stop2/StopSum)*100}" pattern="#.#"/>%)</a></c:if></td>
										    <td class="txt_pad" style="border-right: #D5D5D5 solid 1px; <c:if test="${Stop3 ne ''}">background-color:#f5f5dc;white-space:nowrap;text-align:right</c:if>"><c:if test="${Stop3 ne ''}"><a href="#" style="color:red;" class="search_detail" asm-data="category=${list.name}&sido=${local1.local1}&mp_stat=Stop&idx=${paramMap.businessManagerIdx}&mp_flag=3">${Stop3}(<fmt:formatNumber value="${(Stop3/StopSum)*100}" pattern="#.#"/>%)</a></c:if></td>
										    <td class="txt_pad" style="border-right: #D5D5D5 solid 1px; <c:if test="${Stop4 ne ''}">background-color:#f5f5dc;white-space:nowrap;text-align:right</c:if>"><c:if test="${Stop4 ne ''}"><a href="#" style="color:green;" class="search_detail" asm-data="category=${list.name}&sido=${local1.local1}&mp_stat=Stop&idx=${paramMap.businessManagerIdx}&mp_flag=4">${Stop4}(<fmt:formatNumber value="${(Stop4/StopSum)*100}" pattern="#.#"/>%)</a></c:if></td>
										    <td class="txt_pad" style="border-right: #75b3f2 solid 1px; <c:if test="${Stop5 ne ''}">background-color:#f5f5dc;white-space:nowrap;text-align:right</c:if>"><c:if test="${Stop5 ne ''}"><a href="#" style="color:#B51DA1;" class="search_detail" asm-data="category=${list.name}&sido=${local1.local1}&mp_stat=Stop&idx=${paramMap.businessManagerIdx}&mp_flag=5">${Stop5}(<fmt:formatNumber value="${(Stop5/StopSum)*100}" pattern="#.#"/>%)</a></c:if></td>
								        </c:if>
									</c:forEach>
									<!--// 영업자 -->
								</tr>
							</c:forEach>
						</tbody>
					</table>
				</div>
				<!-- //상세현황 -->
						
     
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

<!-- Script Defined -->
<jsp:include page="/WEB-INF/jsp/common/layout/includeScript.jsp" />
<script src="/resources/js/jquery.mtz.monthpicker.js" type="text/javascript"></script> 
<script type="text/javascript">
$(document).ready( function() {
	$('.wrapper').css("width",screen.availWidth-250);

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
	
    // 검색 기간 변경 바인딩
	$('#startTimeInfo,#interval').bind('change', function(e) {
		
		var value = $('#interval').val();
		var seperator = '-';

		var startDateStr = '';
		var endDateStr = $('#endTimeInfo').val();
		
		if (value != '') {
			var startDate = new Date(endDateStr);
			startDate.setMonth(startDate.getMonth() - value);
			
			startDateStr += startDate.getFullYear();
			startDateStr += seperator;
			startDateStr += ASM.util.leftPad(startDate.getMonth() + 1, 2, '0');
			startDateStr += seperator;
			startDateStr += ASM.util.leftPad(startDate.getDate(), 2, '0');
		}

		$('#startTimeInfo').val(startDateStr);
		
	});
    
	goList('t1');
	
	// 검색 버튼 바인딩
	$('#search_btn').bind('click', function(e) {
		e.preventDefault();
		$('#searchForm').submit();
	});
	
	// 면허별 상세 회원목록
	$('.search_detail').bind('click', function(e) {
		e.preventDefault();
		
		var data = $(this).attr('asm-data');
		var category = ASM.getParameter('category', data);
		var sido = ASM.getParameter('sido', data);
		var mp_stat = ASM.getParameter('mp_stat', data);
		var mp_flag = ASM.getParameter('mp_flag', data);
		var idx = ASM.getParameter('idx', data);
		
		var startTimeInfo = '${paramMap.startTimeInfo}';
		var endTimeInfo = '${paramMap.endTimeInfo}';
		ASM.ajax.layer({
			url : '/admin/member/license/detail2.do',
			data : {
				category : category , sido:sido, mp_stat:mp_stat, idx : idx, startTimeInfo:startTimeInfo, endTimeInfo:endTimeInfo, mp_flag:mp_flag
			}
		});
	});
	
});

function fnGoPage() {
	$('#searchForm').submit();
}

//탭목록
function goList(index){
	$('#tab1').removeClass();
	$('#tab2').removeClass();
	$('#t1').hide();
	$('#t2').hide();
	
	if(index=='t1'){
		$('#tab1').attr("class","current first");
		$('#t1').show();
	}else if(index=='t2'){
		$('#t2Name').text('('+$('select[name=businessManagerIdx] option:selected').text()+' 담당자)');
		$('#tab2').attr("class","current");
		$('#t2').show();
	}
}
</script>

</body>
</html>
