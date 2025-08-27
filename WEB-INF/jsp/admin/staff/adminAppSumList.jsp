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
				<div class="body_ico_title body_cont_title body_cont_line">결재이력</div>
				<div class="body_cont_line2"></div>
				<!--[Title End]-->

				<form name="searchForm" id="searchForm" method="get" action="/admin/staff/adminAppSumList.do">
				<input type="hidden" name="tabIndex" id="tabIndex" value=""/>
				
					<!--[Search area]-->
					<div class="search_box">
						<div>
						     
							 <label for="searchSalesManagerIdx">기간검색:</label>
							 <select id="interval" name="interval">
								<option value="2" <c:if test="${paramMap.interval eq '2'}">selected</c:if>>3개월</option>
								<option value="5" <c:if test="${paramMap.interval eq '5'}">selected</c:if>>6개월</option>
								<option value="8" <c:if test="${paramMap.interval eq '8'}">selected</c:if>>9개월</option>
								<option value="11" <c:if test="${paramMap.interval eq '11'}">selected</c:if>>12개월</option>
							</select>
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
							</div>
							
							<div class="fr" style="margin-bottom:10px; padding-right:10px;" id="div1">
													
							<table class="table01" width="100%">
							</table>
							</div>
							
							<!--[Tab]-->
							<!--[Tab end]-->
							<div class="clear"></div>
							<div id="t1" style="display:none">
							<div class="wrapper" style="clear:both;" id="liview1">
						    <table class="table01">
						      <thead>
						        <tr>
								    <th class="sticky-col first-col" width="250px" rowspan="3">신청자</th>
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
									<th style="white-space:nowrap;">연차</th>
									<th style="white-space:nowrap;">반차</th>
									<th style="white-space:nowrap;">경조휴가</th>
									<th style="white-space:nowrap;">병가</th>
									<th style="white-space:nowrap;">예비군</th>
									<th style="white-space:nowrap;">기타</th>
									<th style="white-space:nowrap;">지각</th>
									<th style="white-space:nowrap;">출퇴근<br/>미체크</th>
									</c:forEach>
								</tr>
								
						      </thead>
						      <tbody>
						        <c:forEach var="adminSumList" items="${adminSumList}" varStatus="status">
							        <c:set var="view" value="0"/>
							      	<c:set var="subVal1_0" value="0"/>
									<c:set var="subVal1_1" value="0"/>
									<c:set var="subVal1_2" value="0"/>
									<c:set var="subVal1_3" value="0"/>
									<c:set var="subVal1_4" value="0"/>
									<c:set var="subVal1_5" value="0"/>
									<c:set var="subVal2" value="0"/>
									<c:set var="subVal3" value="0"/>
									<tr>
										<td class="sticky-col first-col txt_pad txt_c">${adminSumList.adminName}</td>
									    <c:forEach var="adminSumList2" items="${adminSumList2}" varStatus="status">
											<c:if test="${adminSumList.adminName eq adminSumList2.adminName}">
												<c:if test="${adminSumList2.appCode eq 1}">
												<c:choose>	
													<c:when test="${adminSumList2.appCodeSub eq 0}"><c:set var="subVal1_0" value="${adminSumList2.subCnt}"/></c:when>
													<c:when test="${adminSumList2.appCodeSub eq 1 or adminSumList2.appCodeSub eq 6}"><c:set var="subVal1_1" value="${subVal1_1+adminSumList2.subCnt}"/></c:when>
													<c:when test="${adminSumList2.appCodeSub eq 2}"><c:set var="subVal1_2" value="${adminSumList2.subCnt}"/></c:when>
													<c:when test="${adminSumList2.appCodeSub eq 3}"><c:set var="subVal1_3" value="${adminSumList2.subCnt}"/></c:when>
													<c:when test="${adminSumList2.appCodeSub eq 4}"><c:set var="subVal1_4" value="${adminSumList2.subCnt}"/></c:when>
													<c:when test="${adminSumList2.appCodeSub eq 5}"><c:set var="subVal1_5" value="${adminSumList2.subCnt}"/></c:when>
												</c:choose>
												</c:if><!-- 근태신청서 확인 -->
												<c:if test="${adminSumList2.appCode eq 2}"><c:set var="subVal2" value="${adminSumList2.subCnt}"/></c:if>
												<c:if test="${adminSumList2.appCode eq 3}"><c:set var="subVal3" value="${adminSumList2.subCnt}"/></c:if>
											</c:if>
											<c:if test="${adminSumList.adminName ne adminSumList2.adminName}"><c:set var="view" value="1"/>
											</c:if>
										</c:forEach>
										<td style="white-space:nowrap;">${subVal1_0}</td>
										<td style="white-space:nowrap;">${subVal1_1}</td>
										<td style="white-space:nowrap;">${subVal1_2}</td>
										<td style="white-space:nowrap;">${subVal1_3}</td>
										<td style="white-space:nowrap;">${subVal1_4}</td>
										<td style="white-space:nowrap;">${subVal1_5}</td>
										<td style="white-space:nowrap;">${subVal2}</td>
										<td style="white-space:nowrap;">${subVal3}</td>
										
										<c:forEach var="list" items="${monList}" varStatus="status">
										<c:set var="subMon1_0" value="0"/>
										<c:set var="subMon1_1" value="0"/>
										<c:set var="subMon1_2" value="0"/>
										<c:set var="subMon1_3" value="0"/>
										<c:set var="subMon1_4" value="0"/>
										<c:set var="subMon1_5" value="0"/>
										<c:set var="subMon2" value="0"/>
										<c:set var="subMon3" value="0"/>
										<c:forEach var="appMonthList" items="${appMonthList}" varStatus="status">
											<c:if test="${adminSumList.adminName eq appMonthList.adminName and list eq appMonthList.appMonth}">
												<c:if test="${appMonthList.appCode eq 1}">
													<c:choose>	
														<c:when test="${appMonthList.appCodeSub eq 0}"><c:set var="subMon1_0" value="${appMonthList.subCnt}"/></c:when>
														<c:when test="${appMonthList.appCodeSub eq 1 or appMonthList.appCodeSub eq 6}"><c:set var="subMon1_1" value="${subMon1_1+appMonthList.subCnt}"/></c:when>
														<c:when test="${appMonthList.appCodeSub eq 2}"><c:set var="subMon1_2" value="${appMonthList.subCnt}"/></c:when>
														<c:when test="${appMonthList.appCodeSub eq 3}"><c:set var="subMon1_3" value="${appMonthList.subCnt}"/></c:when>
														<c:when test="${appMonthList.appCodeSub eq 4}"><c:set var="subMon1_4" value="${appMonthList.subCnt}"/></c:when>
														<c:when test="${appMonthList.appCodeSub eq 5}"><c:set var="subMon1_5" value="${appMonthList.subCnt}"/></c:when>
													</c:choose>
												</c:if><!-- 근태신청서 확인 -->
												<c:if test="${appMonthList.appCode eq 2}"><c:set var="subMon2" value="${appMonthList.subCnt}"/></c:if>
												<c:if test="${appMonthList.appCode eq 3}"><c:set var="subVMon3" value="${appMonthList.subCnt}"/></c:if>
											</c:if>
										</c:forEach>
										<td style="white-space:nowrap;">${subMon1_0}</td>
										<td style="white-space:nowrap;">${subMon1_1}</td>
										<td style="white-space:nowrap;">${subMon1_2}</td>
										<td style="white-space:nowrap;">${subMon1_3}</td>
										<td style="white-space:nowrap;">${subMon1_4}</td>
										<td style="white-space:nowrap;">${subMon1_5}</td>
										<td style="white-space:nowrap;">${subMon2}</td>
										<td style="white-space:nowrap;">${subMon3}</td>
										</c:forEach>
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
										</c:forEach>
									</tr>
								</c:forEach>
						      </tbody>
						    </table>
						  </div>
						  </div>
						  <!--//  면허별  -->
						 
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