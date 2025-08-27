
<%@page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@include file="/WEB-INF/jsp/common/layout/includeCommon.jsp" %>
<%@ page import="anselm.core.collection.ResultDataMap" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
<jsp:include page="/WEB-INF/jsp/common/layout/includeAdminHead.jsp" />
<script type="text/javascript" src="/resources/js/XmlScript.js"></script>
<style>
.calendar_table {
 	/*table-layout:fixed;*/ 
	border-collapse:collapse;
	border-spacing:0px;
	font:nomal 12px Dotum,"돋움", tahoma,sans-serif,arial,verdana;
}
.calendar_table td {	
	color:#676767;
	border:#cdcdcd solid 1px;
	padding:9px 5px 5px 5px;
}
.calendar_table tbody td {
	border:#cdcdcd solid 1px;
	text-align:center;
	padding:9px 5px 5px 5px;
}
/*.calendar_table tbody td:hover {
	background:#f6f6f6;
}*/
.calendar_table .topbg	{
	background:#f6f6f6;
}
.calendar_table .tred {
	color:#ff0000;
}
.calendar_table .tblue {
	color:#0000ff;
}
.calendar_table .currentday {
	color:#006c00;
	font-weight:bold;
	background:#a8e4ff;
}
.bid_box							{ margin-bottom:40px; }
.bid_box .calendar_btn				{ margin:20px 40% 10px; }
.bid_box .calendar_btn:after		{ clear:both; display:block; content:""; }
.bid_box .calendar_btn div			{ float:left; }
.bid_box .calendar_btn .txt			{ margin:0 auto; padding-top:2px; width:100px; font:bold 13px "Nanum Gothic"; }
.bid_box .left_td					{ width:120px; vertical-align:top; }
.bid_box .left_td div				{ margin-right:5px; width:120px; }
.bod_box .calendar_tb				{  }
.calendar_tb tbody th				{ padding:9px 5px 5px 5px; font-weight:bold; border-bottom:1px solid #fff; background-color:#e7e7e7; }
.calendar_tb tbody td				{ padding:9px 5px 5px 5px; text-align:center; border-left:none; border-right:none; border-top:none; border-bottom:1px solid #e2e3e3; /*background-color:#f9f9f9;*/ }
.calendar_tb tbody td:hover			{ background-color:#e7e7e7; }
.calendar_tb tbody .selected:hover	{ background-color:#bdc1d1; }
.calendar_tb tbody .tblue			{ color:#fff; background-color:#858ee4; }
.calendar_tb tbody .tred			{ color:#fff; background-color:#e97070; }
.tb_style tbody td					{ font-weight:bold; height:15px; }
.tb_style tbody td.selected			{ background-color:#e7e7e7; }
.right_tb 							{ width:auto; }
.line_tb tbody th					{ border-right:1px solid #fff; }
.line_tb tbody .txt th				{ font-weight:normal; }
.line_tb tbody td					{ border-right:1px solid #e2e3e3; }
.line_tb tbody td.selected			{ background-color:#e7e7e7; }
</style>
</head>
<div id="dialog" title="반려사유" style="display:none">
	<textarea rows="10" cols="35" id="memo"></textarea>
</div>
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

	        <form name="listForm" id="listForm" method="post" action="/admin/staff/adminAppList.do" >
			<input type="hidden" name="pageIndex" id="pageIndex" value="${paginationInfo.currentPageNo }" />
			<input type="hidden" name="idx" value="" />
			<input type="hidden" id="memoVal" value="" />
			<input type="hidden" name="printYn" id="printYn" value="" />
			<input type="hidden" name="excelYn" id="excelYn" value="" />
			<input type="hidden" name="subTab" id="subTab" value="" />
			
            <!--[Search area]-->
            <div class="search_box">

                <div style="margin-bottom:10px;">
                                       문서구분:
                    <webcmm:combo items="${appCodeList}" type="select" name="appCode" selected="${searchVO.appCode}" />
                    
                   	신청자:
                    <select name="adminIdx" id="adminIdx" onchange="fnGoPage(1);">
                        <option value="" label="-선택-" />
                        <c:forEach var="staffIdx" items="${staffList}" varStatus="status">
                            <option value="${staffIdx.idx}" label="${staffIdx.name}" <c:if test="${staffIdx.idx == searchVO.adminIdx}"> selected</c:if> />
                        </c:forEach>
                    </select>
                    
                    <label for="adminPart"/> 처리현황:
                    <select name="confirmYn" id="confirmYn" onchange="fnGoPage(1);">
                        <option value="" label="-선택-" />
                        <option value="N" label="미완료" <c:if test="${'N' eq searchVO.confirmYn}"> selected</c:if>/>
                        <option value="Y" label="처리완료" <c:if test="${'Y' eq searchVO.confirmYn}"> selected</c:if>/>
                        <option value="R" label="반려" <c:if test="${'R' eq searchVO.confirmYn}"> selected</c:if>/>
                        <option value="C" label="취소" <c:if test="${'C' eq searchVO.confirmYn}"> selected</c:if>/>
                    </select>

                    <label for="adminExist"/> 작성일/신청일 :<input name="startDt" id="startDt" type="text" style="width:80px;" readonly="readonly" class="clendar" value="${searchVO.startDt }"/>
						~
					<input name="endDt" id="endDt" type="text" style="width:80px;" readonly="readonly" class="clendar" value="${searchVO.endDt }"/>
                  	<span><a href="#" id="search_btn"><img src="${resourcePrefix}/images/common/an_btn_search.gif" align="absmiddle" alt="검색"/></a></span>
                </div>
            </div>
            <!--[Search area end]-->
 
            <!--[Content area]-->
            <div class="cont_box">
 
                <!--[Table content area]-->
                <div class="table_box">
						<div class="fb fl" style="margin-bottom:10px; padding-left:10px;">
	                    <span>총 ${paginationInfo.totalRecordCount} 건</span>
						</div>
						
						<div class="fr" style="margin-bottom:10px; padding-right:10px;">
							<webcmm:combo items="${recordCountPerPageList }" type="select" name="recordCountPerPage" selected="${searchVO.recordCountPerPage }" onchange="fnGoPage(1);"/>
							<a href="javascript: detail ('');" class="btn27 btnGray27"><span>등록</span></a>
							<c:if test="${adminStaff.idx eq '199' or adminStaff.idx eq '233'}">
							<!-- <a href="#" class="btn27 btnBase27 btn_check"><span>인수</span></a> -->
							<a href="#" class="btn27 btnGreen27 search_excel2"><span>엑셀 저장</span></a>
							<a href="#" class="btn27 btnBora27 search_excel"><span>Word 저장</span></a>
							<a href="#" class="btn27 btnRed27 btn_page_print"><span>인쇄</span></a>
							</c:if>
						</div>
						<div class="clear"></div>
						
						<table width="100%" class="bid_box" style="display:">
								<tbody>
									<tr>
										<td colspan="2" align="center">

											<!--[달력버튼]-->
											<div class="calendar_btn">
												<!-- <div class="fl"> -->
												<div>
													<a href="/admin/staff/adminAppList.do?year=${dailyInfo.prevYear }&month=${dailyInfo.prevMonth }" class="btn_calendar_navi"><img src="/resources/front/images/common/mr_previous_month.gif" alt="지난달" /></a>
												</div>
												<!-- <div class="fl fb txt_pad2" style="width:100px; margin:auto;"> -->
												<div class="txt">
													${dailyInfo.year }년 ${dailyInfo.month }월
												</div>
												<!-- <div class="fl"> -->
												<div>
													<a href="/admin/staff/adminAppList.do?year=${dailyInfo.nextYear }&month=${dailyInfo.nextMonth }" class="btn_calendar_navi"><img src="/resources/front/images/common/mr_next_month.gif" alt="다음달" /></a>
												</div>
												<div class="clear"></div>
											</div>
											<!--[달력버튼 end]-->

										</td>
									</tr>
									<tr>
										<td valign="top" class="calendar_tb right_tb">
											
											<!--[달력]-->
											<div >
												<table width="100%" class="calendar_table line_tb">

													<tbody>
														<tr>
															<th width="10%" class="tred">일</th>
															<th width="16%">월</th>
															<th width="16%">화</th>
															<th width="16%">수</th>
															<th width="16%">목</th>
															<th width="16%">금</th>
															<th width="10%" class="tblue">토</th>
														</tr>
														
														<c:forEach var="daily" items="${dailyInfo.dailyList }" varStatus="dailyStatus">
														<c:if test="${dailyStatus.index eq 0 and daily.dayOfWeek eq '일'}"><tr></c:if>
														<c:if test="${dailyStatus.index eq 0}">
															<c:if test="${daily.dayOfWeek eq '월'}"><td>&nbsp;</td></c:if>
															<c:if test="${daily.dayOfWeek eq '화'}"><td>&nbsp;</td><td>&nbsp;</td></c:if>
															<c:if test="${daily.dayOfWeek eq '수'}"><td>&nbsp;</td><td>&nbsp;</td><td>&nbsp;</td></c:if>
															<c:if test="${daily.dayOfWeek eq '목'}"><td>&nbsp;</td><td>&nbsp;</td><td>&nbsp;</td><td>&nbsp;</td></c:if>
															<c:if test="${daily.dayOfWeek eq '금'}"><td>&nbsp;</td><td>&nbsp;</td><td>&nbsp;</td><td>&nbsp;</td><td>&nbsp;</td></c:if>
															<c:if test="${daily.dayOfWeek eq '토'}"><td>&nbsp;</td><td>&nbsp;</td><td>&nbsp;</td><td>&nbsp;</td><td>&nbsp;</td><td>&nbsp;</td></c:if>
														</c:if>
														<td style="vertical-align: top" <c:if test="${daily.current eq 'Y'}">class="currentday"</c:if>>${daily.date}<br/>
														
																	<c:if test="${!empty daily.appCode1_0}">
																	<b>[연차]</b><br/>
																	</c:if>
																	<c:choose>
																		<c:when test="${!empty daily.appCode1_0}">
																			 ${fn:replace(daily.appCode1_0, ",", " <br> ")}
																		</c:when>
																		<c:otherwise></c:otherwise>
																	</c:choose>
																	<!-- 날짜 최대 2개만 설정, 예외처리 하드코딩 -->
																	<%-- <c:if test="${daily.month eq '7' and (daily.date == 13)}">
																	<c:if test="${empty daily.appCode1_0}"><b>[연차]</b><br/></c:if>박향정<br/></c:if>
																	<c:if test="${daily.month eq '7' and (daily.date == 31)}">
																	<c:if test="${empty daily.appCode1_0}"><b>[연차]</b><br/></c:if>조효성<br/></c:if>
																	<c:if test="${daily.month eq '8' and (daily.date == 1)}">
																	<c:if test="${empty daily.appCode1_0}"><b>[연차]</b><br/></c:if>조효성<br/></c:if>
																	<c:if test="${daily.month eq '8' and (daily.date == 2)}">
																	<c:if test="${empty daily.appCode1_0}"><b>[연차]</b><br/></c:if>조효성<br/></c:if>
																	<c:if test="${daily.month eq '8' and (daily.date == 3)}">
																	<c:if test="${empty daily.appCode1_0}"><b>[연차]</b><br/></c:if>장윤정<br/></c:if>
																	<c:if test="${daily.month eq '8' and (daily.date == 14)}">
																	<c:if test="${empty daily.appCode1_0}"><b>[연차]</b><br/></c:if>정재훈<br/></c:if>
																	<c:if test="${daily.month eq '8' and (daily.date == 17)}">
																	<c:if test="${empty daily.appCode1_0}"><b>[연차]</b><br/></c:if>김소영<br/></c:if>
																	<c:if test="${daily.month eq '8' and (daily.date == 17)}">
																	<c:if test="${empty daily.appCode1_0}"><b>[연차]</b><br/></c:if>이하연<br/></c:if>
																	<c:if test="${daily.month eq '8' and (daily.date == 24)}">
																	<c:if test="${empty daily.appCode1_0}"><b>[연차]</b><br/></c:if>최승희<br/></c:if>
																	<c:if test="${daily.month eq '8' and (daily.date == 29)}">
																	<c:if test="${empty daily.appCode1_0}"><b>[연차]</b><br/></c:if>박은광<br/></c:if>
																	<c:if test="${daily.month eq '8' and (daily.date >= 29 and daily.date <= 31) and (daily.dayOfWeek ne '토' and daily.dayOfWeek ne '일')}">
																	<c:if test="${empty daily.appCode1_2}"><b>[경조휴가]</b><br/></c:if>김지현<br/></c:if>
																	<c:if test="${daily.month eq '9' and (daily.date >= 5 and daily.date <= 7) and (daily.dayOfWeek ne '토' and daily.dayOfWeek ne '일')}">
																	<c:if test="${empty daily.appCode1_0}"><b>[연차]</b><br/></c:if>장윤정<br/></c:if>
																	<c:if test="${daily.month eq '1' and (daily.date == 8)}">
																	<c:if test="${empty daily.appCode1_0}"><b>[연차]</b><br/></c:if>김소영<br/></c:if> --%>
																	
<%--																	<c:if test="${daily.month eq '7' and (daily.date == 30)}">--%>
<%--																	<c:if test="${empty daily.appCode1_0}"><b>[연차]</b><br/></c:if>김소영<br/></c:if>--%>
<%--																	<c:if test="${daily.month eq '8' and (daily.date == 1)}">--%>
<%--																	<c:if test="${empty daily.appCode1_0}"><b>[연차]</b><br/></c:if>조효성<br/></c:if>--%>
<%--																	<c:if test="${daily.month eq '8' and (daily.date == 13)}">--%>
<%--																	<c:if test="${empty daily.appCode1_0}"><b>[연차]</b><br/></c:if>선나명<br/></c:if>--%>
<%--																	<c:if test="${daily.month eq '8' and (daily.date == 13)}">--%>
<%--																	정재훈<br/></c:if>															--%>
<%--																	<c:if test="${daily.month eq '8' and (daily.date == 13)}">--%>
<%--																	김미연<br/></c:if>--%>
<%--																	<c:if test="${daily.month eq '8' and (daily.date == 23)}">--%>
<%--																	<c:if test="${empty daily.appCode1_0}"><b>[연차]</b><br/></c:if>조화영<br/></c:if>--%>
<%--																	<c:if test="${daily.month eq '8' and (daily.date == 27)}">--%>
<%--																	<c:if test="${empty daily.appCode1_0}"><b>[연차]</b><br/></c:if>이하연<br/></c:if>--%>
<%--																	&lt;%&ndash; <c:if test="${daily.month eq '8' and (daily.date == 29)}">--%>
<%--																	<c:if test="${empty daily.appCode1_0}"><b>[연차]</b><br/></c:if>최승희<br/></c:if> &ndash;%&gt;--%>
<%--																	<c:if test="${daily.month eq '11' and (daily.date >= 12 and daily.date <= 14) and (daily.dayOfWeek ne '토' and daily.dayOfWeek ne '일')}">--%>
<%--																	<c:if test="${empty daily.appCode1_2}"><b>[경조휴가]</b><br/></c:if>문우희<br/></c:if>--%>
																	<c:if test="${!empty daily.appCode1_2}">
																			<b>[경조휴가]</b><br/>${fn:replace(daily.appCode1_2, ",", " <br> ")}
																	</c:if>
																	
																	<c:if test="${!empty daily.appCode1_1}">
																		<b>[오전반차]</b><br/>${fn:replace(daily.appCode1_1, ",", " <br> ")}
																	</c:if>
																	
																	<c:if test="${!empty daily.appCode1_6}">
																		<b>[오후반차]</b><br/>${fn:replace(daily.appCode1_6, ",", " <br> ")}
																	</c:if>
																	
																	<c:if test="${!empty daily.appCode1_3}">
																		<b>[병가]</b><br/>${fn:replace(daily.appCode1_3, ",", " <br> ")}
																	</c:if>
														</td>
														<c:if test="${daily.dayOfWeek eq '토'}"></tr></c:if>
														
														<c:if test="${dailyStatus.last}">
															<c:if test="${daily.dayOfWeek eq '금'}"><td>&nbsp;</td></c:if>
															<c:if test="${daily.dayOfWeek eq '목'}"><td>&nbsp;</td><td>&nbsp;</td></c:if>
															<c:if test="${daily.dayOfWeek eq '수'}"><td>&nbsp;</td><td>&nbsp;</td><td>&nbsp;</td></c:if>
															<c:if test="${daily.dayOfWeek eq '화'}"><td>&nbsp;</td><td>&nbsp;</td><td>&nbsp;</td><td>&nbsp;</td></c:if>
															<c:if test="${daily.dayOfWeek eq '월'}"><td>&nbsp;</td><td>&nbsp;</td><td>&nbsp;</td><td>&nbsp;</td><td>&nbsp;</td></c:if>
															<c:if test="${daily.dayOfWeek eq '일'}"><td>&nbsp;</td><td>&nbsp;</td><td>&nbsp;</td><td>&nbsp;</td><td>&nbsp;</td><td>&nbsp;</td></c:if>
														</c:if>
														</c:forEach>
														<!-- <tr class="topbg fb"> -->
														<%-- <tr>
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
																<th${dailyCss }>${daily.date }</th>
															</c:forEach>
														</tr> --%>
														<!-- <tr class="topbg"> -->
														<%-- <tr class="txt">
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
																<td ${dailyCss}>${daily.dayOfWeek }</td>
															</c:forEach>
														</tr>
														<tr>
															<c:forEach var="daily" items="${dailyInfo.dailyList }" varStatus="dailyStatus">
																<c:set var="dailyCss" value="" />
																<c:if test="${daily.current eq 'Y' }">
																<c:set var="dailyCss" value=" class=\"currentday\"" />
																</c:if>
																<td style="vertical-align: top" ${dailyCss}>
																	<c:if test="${!empty daily.appCode1_0}">
																	<b>[연차]</b><br/>
																	</c:if>
																	<c:choose>
																		<c:when test="${!empty daily.appCode1_0}">
																			 ${fn:replace(daily.appCode1_0, ",", " <br> ")}
																		</c:when>
																		<c:otherwise></c:otherwise>
																	</c:choose>
																	<c:if test="${daily.month eq '3' and (daily.date >= 7 and daily.date < 14) and (daily.dayOfWeek ne '토' and daily.dayOfWeek ne '일')}">
																	<c:if test="${empty daily.appCode1_0}"><b>[연차]</b><br/></c:if>선나명</c:if>
																	<c:if test="${daily.month eq '3' and (daily.date >= 22 and daily.date < 31) and (daily.dayOfWeek ne '토' and daily.dayOfWeek ne '일')}">
																	<c:if test="${empty daily.appCode1_0}"><b>[연차]</b><br/></c:if>정재훈</c:if>
																	<c:if test="${!empty daily.appCode1_2}">
																			<b>[경조휴가]</b><br/>${fn:replace(daily.appCode1_2, ",", " <br> ")}
																	</c:if>
																</td>
															</c:forEach>
														</tr>
														<tr>
															<c:forEach var="daily" items="${dailyInfo.dailyList }" varStatus="dailyStatus">
																<c:set var="dailyCss" value="" />
																<c:if test="${daily.current eq 'Y' }">
																<c:set var="dailyCss" value=" class=\"currentday\"" />
																</c:if>
																<td style="vertical-align: top" ${dailyCss}>
																	<c:choose>
																		<c:when test="${!empty daily.appCode1_1}">
																			<b>[오전<br/>반차]</b><br/>${fn:replace(daily.appCode1_1, ",", " <br> ")}
																		</c:when>
																		<c:otherwise>&nbsp;</c:otherwise>
																	</c:choose>
																</td>
															</c:forEach>
														</tr>
														<tr>
															<c:forEach var="daily" items="${dailyInfo.dailyList }" varStatus="dailyStatus">
																<c:set var="dailyCss" value="" />
																<c:if test="${daily.current eq 'Y' }">
																<c:set var="dailyCss" value=" class=\"currentday\"" />
																</c:if>
																<td style="vertical-align: top" ${dailyCss}>
																	<c:choose>
																		<c:when test="${!empty daily.appCode1_6}">
																			<b>[오후<br/>반차]</b><br/>${fn:replace(daily.appCode1_6, ",", " <br> ")}
																		</c:when>
																		<c:otherwise>&nbsp;</c:otherwise>
																	</c:choose>
																</td>
															</c:forEach>
														</tr> --%>
													</tbody>

												</table>
											</div>
											<!--[달력 end]-->

										</td>
									</tr>
								</tbody>

							</table>
							<!--[달력 테이블 end]-->
							

                    <table class="table01" width="100%">

                    <colgroup>
                    <col style="width:5%;"/>
                    <col style="width:6%;"/>
                    <col style="width:auto;"/>
                    <col style="width:auto;"/>
                    <col style="width:6%;"/>
                    <col style="width:auto;"/>
                    <col style="width:auto;"/>
                    <col style="width:auto;"/>
                    <col style="width:auto;"/>
                    </colgroup>
                    <caption> 결재진행 </caption>
                    <thead>
                    <tr>
                        <th scope="col">번호</th>
                        <th scope="col">신청자</th>
                        <th scope="col">작성일</th>
                        <th scope="col">신청희망일</th>
                        <th scope="col">사용일수</th>
                        <th scope="col">구분</th>
                        <th scope="col" colspan="4">승인</th>
                        <th scope="col" class="bg">처리현황</th>
                    </tr>
                    </thead>

                    <tbody>
                    <c:forEach var="result" items="${resultList}" varStatus="status">
                    <tr>
                        <td class="txt_pad "><asm.egov:pageItemNumber paginationInfo="${paginationInfo }" index="${status.index }" />
                        <c:if test="${result.subTake ne 'Y'}"><br/><input name="chkReload" type="checkbox" value="${result.idx}"/></c:if>
                        </td>
                        <td class="txt_pad">${result.adminName}</td>
                        <td class="txt_pad"><fmt:formatDate value="${result.regdate}" pattern="yyyy-MM-dd"/></td>
                        <td class="txt_pad">${result.appDate}<c:if test="${result.appCodeSub eq '0' and result.appDate3>1}"><br/>~${result.appDate2}</c:if></td>
                        <td class="txt_pad">${result.appDate3}</td>
                        <td class="txt_pad txt_l fb">
	                        <a href="javascript: detail('${result.idx}');">${result.subject}
	                        	<c:choose>
	                             	<c:when test="${result.appCodeSub eq '0'}">[연차]</c:when>
	                             	<c:when test="${result.appCodeSub eq '1'}">[오전반차]</c:when>
	                             	<c:when test="${result.appCodeSub eq '6'}">[오후반차]</c:when>
	                             	<c:when test="${result.appCodeSub eq '2'}">[경조휴가]</c:when>
	                             	<c:when test="${result.appCodeSub eq '3'}">[병가]</c:when>
	                             	<c:when test="${result.appCodeSub eq '4'}">[예비군]</c:when>
	                             	<c:when test="${result.appCodeSub eq '5'}">[기타]</c:when>
	                            </c:choose>
	                        </a>
	                    </td>
                        <td class="txt_pad">${result.confirm0}<p>
                        <c:choose>
                        	<c:when test="${empty result.confirm0}">-</c:when>
                        	<c:when test="${empty result.confirm0Date and adminStaff.name eq result.confirm0 and result.confirmYn eq '0'}">
                        	<a href="javascript:confirmUpdate('${result.idx}','confirm0','1')" class="btn18 btnBase27"><span>미승인</span></a>
                        	</c:when>
                        	<c:otherwise>
                        	<fmt:formatDate value="${result.confirm0Date}" pattern="yyyy-MM-dd HH:mm"/>
                        	</c:otherwise>
                        </c:choose>
                        <td class="txt_pad">${result.confirm1}<input type="hidden" name="confirm1${result.idx}" value="${result.confirm1}"/><p>
                        <c:choose>
                            <c:when test="${empty result.confirm1}">-</c:when>
                        	<c:when test="${empty result.confirm1Date and adminStaff.name eq result.confirm1 and result.confirmYn eq '1' and result.confirmYn ne 'R'}">
                        	<a href="javascript:confirmUpdate('${result.idx}','confirm1','2')" class="btn18 btnBase27"><span>미승인</span></a>
                        	<a href="#" class="btn18 btnGreen27 memo_btn" id="memo_btn" asm-data="idx=${result.idx}&key=1"}"><span>반려</span></a>
                        	</c:when>
                        	<c:when test="${empty result.confirm1Date}">
                        	<a href="#" class="btn18 btnNot31"><span>미승인</span></a> 
                        	</c:when>
                        	<c:otherwise>
                        	<c:if test="${result.returnKey eq '1'}"><p><a href="#" class="btn18 btnNot31"><span>반려완료</span></a></p> </c:if>
                        	<fmt:formatDate value="${result.confirm1Date}" pattern="yyyy-MM-dd HH:mm"/>
                        	<%-- <a href="#" class="btn18 btnGreen27 memo_btn" id="memo_btn" asm-data="idx=${result.idx}&key=1"}"><span>반려</span></a> --%>
                        	</c:otherwise>
                        </c:choose>
                        </p></td>                
                        <td class="txt_pad">${result.confirm2}<input type="hidden" name="confirm2${result.idx}" value="${result.confirm2}"/><p>
                        <c:choose>
                        	<c:when test="${empty result.confirm2}">-</c:when>
                        	<c:when test="${empty result.confirm2Date and adminStaff.name eq result.confirm2 and result.confirmYn eq '2' and result.confirmYn ne 'R'}">
                        	<a href="javascript:confirmUpdate('${result.idx}','confirm2','3')" class="btn18 btnBase27"><span>미승인</span></a>
                        	<a href="#" class="btn18 btnGreen27 memo_btn" asm-data="idx=${result.idx}&key=2"}"><span>반려</span></a>
                        	</c:when>
                        	<c:when test="${empty result.confirm2Date}">
                        	<a href="#" class="btn18 btnNot31"><span>미승인</span></a> 
                        	</c:when>
                        	<c:otherwise>
                        	<c:if test="${result.returnKey eq '2'}"><p><a href="#" class="btn18 btnNot31"><span>반려완료</span></a></p> </c:if>
                        	<fmt:formatDate value="${result.confirm2Date}" pattern="yyyy-MM-dd HH:mm"/>
                        	</c:otherwise>
                        </c:choose>
                        </p></td>
                        <td class="txt_pad">${result.confirm3}<input type="hidden" name="confirm3${result.idx}" value="${result.confirm3}"/><p>
                        <c:choose>
                        	<c:when test="${empty result.confirm3}">-</c:when>
                        	<c:when test="${empty result.confirm3Date and adminStaff.name eq result.confirm3 and result.confirmYn eq '3' and result.confirmYn ne 'R'}">
                        	<a href="javascript:confirmUpdate('${result.idx}','confirm3','4')" class="btn18 btnBase27"><span>미승인</span></a>
                        	<a href="#" class="btn18 btnGreen27 memo_btn" asm-data="idx=${result.idx}&key=3"}"><span>반려</span></a>
                        	</c:when>
                        	<c:when test="${empty result.confirm3Date}">
                        	<a href="#" class="btn18 btnNot31"><span>미승인</span></a> 
                        	</c:when>
                        	<c:otherwise>
                        	<c:if test="${result.returnKey eq '3'}"><p><a href="#" class="btn18 btnNot31"><span>반려완료</span></a></p> </c:if>
                        	<fmt:formatDate value="${result.confirm3Date}" pattern="yyyy-MM-dd HH:mm"/>
                        	</c:otherwise>
                        </c:choose>
						</p></td>
                        <td class="bg" ${result.confirmYn ne 'Y' ? "style='color:red'":""}>
                        <c:choose>
                        	<c:when test="${result.confirmYn eq 'Y'}">처리완료</c:when>
                        	<c:when test="${result.confirmYn eq 'R'}">반려</c:when>
                        	<c:when test="${result.confirmYn eq 'C'}">취소</c:when>
                        	<c:otherwise>미완료</c:otherwise>
                        </c:choose>
                        <input type="hidden" name="confirm4${result.idx}" value="${result.confirm4}"/>
                        </td>
                    </tr>
                    </c:forEach>
                    <c:if test="${empty resultList}">
                    <tr><td class="txt_pad" colspan="10">해당 데이터가 없습니다.</td></tr>
                    </c:if>
                    </tbody>
                    </table>

                </div>
                <!--[Table content area end]-->

                <c:if test="${not empty resultList}">
                    <!--[Paging]-->
                    <div id="paging" style="width:300px; padding-top:10px; margin:auto;">
                        <ui:pagination paginationInfo = "${paginationInfo}" type="text" jsFunction="fnGoPage" />
                    </div>
                    <!--[Paging end]-->
                </c:if>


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

<!-- 프린트영역 -->
<div id="print_area"></div>
<!-- Script Defined -->
<jsp:include page="/WEB-INF/jsp/common/layout/includeScript.jsp" />

<script type="text/javascript">

$(document).ready( function() {
	//달력
	ASM.comp.calendar($("#startDt, #endDt"),{showOn: "both"});
    $("img.ui-datepicker-trigger").attr("style","margin-left:5px; vertical-align:middle; cursor:pointer;"); //이미지버튼 style적용
    
	//조회
	$('#search_btn').bind('click', function(e) {
		e.preventDefault();
		$('#printYn').val('');
		$('#excelYn').val('');
		fnGoPage(1);
	});
    
	// 다이얼로그 박스 세팅
	$( "#dialog" ).dialog({
		autoOpen: false,
		resizable: true,
		height:300,
		modal: true,
		buttons: {
			"등록": function() {
				var idx = ASM.getParameter('idx', $("#memoVal").val());
				var key = ASM.getParameter('key', $("#memoVal").val());
				fnReturnSubmit(idx, key);
				$( this ).dialog( "close" );
			},
			"취소": function() {
				// 메모 필드 초기화
				$("#memo").val("");
				$( this ).dialog( "close" );
			}
		}		     
	});
    
	// 반려 바인딩
	$( ".memo_btn" ).bind('click', function(e) {
		e.preventDefault();
		var data = $(this).attr('asm-data');
		$("#memoVal").val(data);
		
		$( "#dialog" ).dialog( "open" );
		
	});
    
	$('.btn_page_print').bind('click', function(e) {
		e.preventDefault();
		
		if($("input[name='chkReload']:checked" ).length==0){
			alert("1개 이상 선택해주세요.");
			return;
		};
		
		$('#printYn').val('Y');
		$('#excelYn').val('');
		$('#listForm').attr("target","_blank");
		$('#listForm').submit();
		
		/* ASM.ajax.post('/admin/staff/adminAppList.do', {
			enableMessage : false, // 메시지 노출 여부
			process : false,
			formSelector : '#listForm',
			success : function(data, processResult) {
				$('#print_area').html(data);
				
				var $printContainer = $('<div/>');
				$printContainer.append($("#print_area").find('.print_target').clone().wrapAll("<div/>").parent().html());
				// body 영역을 숨기고 복사 영역 등록
				$('body > *').hide();
				$('body').append($printContainer);
				
                window.print();
                								
				// 복사할 영역 삭제 후 body 영역을 노출
				$printContainer.remove();
				$('#print_area').html('');
				
				$('body > *').show();
				$("#print_area").hide();
				fnGoPage(1);
			}
		}); */
	});
	
	//근태양식 워드
	$('.search_excel').bind('click', function(e) {
    	e.preventDefault();
    	
    	if($("input[name='chkReload']:checked" ).length==0){
			alert("1개 이상 선택해주세요.");
			return;
		};
    	
    	$('#excelYn').val('Y');
    	$('#printYn').val('');
    	$('#listForm').submit();
	});
	
	//인수
	$('.btn_check').bind('click', function(e) {
    	e.preventDefault();
    	
    	if($("input[name='chkReload']:checked" ).length==0){
			alert("1개 이상 선택해주세요.");
			return;
		};
    	
    	$('#excelYn').val('');
    	$('#printYn').val('');
    	$('#subTab').val('2');
    	
    	ASM.ajax.post('/admin/staff/updateAppSubTake.json', {
    		formSelector : '#listForm',
    		success : function(data, processResult) {
    	    	$('#listForm').submit();
    		}
    	});
	});
	
	//목록엑셀
	$('.search_excel2').bind('click', function(e) {
    	e.preventDefault();
    	
    	$('#excelYn').val('L');
    	$('#printYn').val('');
    	$('#listForm').submit();
	});
});
 
 //반려처리
 function fnReturnSubmit(idx,key) {
		
	ASM.ajax.get('/admin/staff/adminAppConfirm.json', {
		data   :{idx : idx, returnKey : key, confirmYn:"R",returnMemo:$("#memo").val(),startDt:$("#startDt").val()},
		before : function() {
			return confirm('반려 하시겠습니까?');
		},
		success : function(data, processResult) {
			fnGoPage(1);
		}
	});
	
}

//page이동
function fnGoPage(pageIndex){
	$('#printYn').val('');
	$('#pageIndex').val(pageIndex);
	$('#listForm').submit();
}

function detail (idx) {
	window.name = 'selfWin';
	document.listForm.target = 'selfWin';
	document.listForm.idx.value = idx;
	document.listForm.action = "<c:url value='/admin/staff/adminAppDetail.do'/>";
	document.listForm.submit();
}

function confirmUpdate(idx,key, nextKey) {
	var confirm4 = $('input[name="confirm4'+idx+'"]').val();
	var confirm3 = $('input[name="confirm3'+idx+'"]').val();
	var confirm2 = $('input[name="confirm2'+idx+'"]').val(); //부장
	var confirm1 = $('input[name="confirm1'+idx+'"]').val(); //주임~차장
	var confirmYn = "";
	
	//처리현황 확인
	confirmYn =  nextKey;
	
	if(key=='confirm0' && confirm2=='' && confirm3==''){
		confirmYn = "1";
	}else if(key=='confirm0' && confirm2==''){
		confirmYn = "3";
	}else if(key=='confirm0' && confirm1==''){
		confirmYn = "2";
	}else if(key=='confirm1' && confirm2=='' && confirm3==''){
		confirmYn = "Y";
	}else if(key=='confirm2' && confirm3==''){
		confirmYn = "Y";
	}else if(key=='confirm3' && confirm4==''){
		confirmYn = "Y";
	}
	
	
	ASM.ajax.get('/admin/staff/adminAppConfirm.json', {
		data   :{idx : idx, confirmKey : key, confirmYn:confirmYn,startDt:$("#startDt").val()},
		before : function() {
			return confirm('승인처리 하시겠습니까?');
		},
		success : function(data, processResult) {
			ASM.send(processResult.returnUrl);
		}

	});
	
}
</script>

</body>
</html>
