<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/WEB-INF/jsp/common/layout/includeCommon.jsp" %>
<%--
/**
 * 이행율현황
 * @since 2015.10.12.
 * @version 1.0
 * @see
 * <pre>
 *  == 개정이력(Modification Information) ==
 *   수정일      		수정자           수정내용
 *  -------    		--------    ---------------------------
 * </pre>
 */
--%>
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

			<!--[navi]-->
			<jsp:include page="/WEB-INF/jsp/common/layout/includeAdminNavi.jsp" />
			<!--[navi End]-->

            <!--[Title]-->
            <div class="body_ico_title body_cont_title body_cont_line">이행율현황</div>
            <div class="body_cont_line2"></div>
            <!--[Title End]-->

			<form name="fulForm" id="fulForm" action="/admin/point/fulfillList.do" method="post">
			<input type="hidden" name="pageIndex" id="pageIndex" value="${paginationInfo.currentPageNo}" />
			<input type="hidden" name="isStaff" id="isStaff" value="Y" />
			<input type="hidden" name="mpNum" id="mpNum"/>
			<input type="hidden" name="excelYn" id="excelYn"/>
			<input type="hidden" name="searchKeyword" value=""/>
			<input type="hidden" name="searchYearMonth1" value=""/>
			<input type="hidden" name="searchYearMonth2" value=""/>
			
            <!--[Search area]-->
            <div class="search_box">
                <div style="margin-bottom:10px;">
                   	<label for="searchBidinManagerIdx">일자(검색):</label>
                    <input name="fullstartTimeInfo" type="text" id="fullstartTimeInfo" style="width:80px;" value="${search.fullstartTimeInfo }" />
					<span><a href="#" class="btn_open_start_calendar"><img src="${resourcePrefix}/images/common/an_btn_cal.gif" align="absmiddle" alt="달력" /></a></span>
					~
					<input name="fullendTimeInfo" type="text" id="fullendTimeInfo" style="width:80px;" value="${search.fullendTimeInfo }" />
					<span><a href="#" class="btn_open_end_calendar"><img src="${resourcePrefix}/images/common/an_btn_cal.gif" align="absmiddle" alt="달력" /></a></span>
                	&nbsp;&nbsp;<label for="searchBidinManagerIdx">업체명 검색:</label>
                	<input id="searchTmi_name" name="searchTmi_name" style="width:80" value="${search.searchTmi_name}" />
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
						
						<c:forEach items="${resultListTotal}" var="result" varStatus="status">
						<c:set var="sumTplPoint" value="${sumTplPoint+result.tplPoint}"/><!-- 사용포인트 -->
						<c:set var="sumtmiTpoint" value="${sumtmiTpoint+result.tmiTpoint}"/><!-- 누적포인트 -->
						<c:set var="sumTmiPoint" value="${sumTmiPoint+result.tmiPoint}"/><!-- 사용가능포인트 -->
						</c:forEach>
						
						<div class="fr" style="margin-bottom:10px; padding-right:10px;">
							<span class="fb">총 누적포인트 : </span><span style="color:blue;"><fmt:formatNumber value="${sumtmiTpoint}" pattern="#,###" /> P</span>
						     &nbsp;&nbsp;<span class="fb">사용가능 포인트 : </span><span style="color:red;"><fmt:formatNumber value="${sumTmiPoint}" pattern="#,###" /> P</span>
						     &nbsp;&nbsp;<span class="fb">이행율 포인트 : </span><span style="color:green;"><fmt:formatNumber value="${sumTplPoint}" pattern="#,###" /> P</span>
							&nbsp;&nbsp;
							<webcmm:combo items="${recordCountPerPageList }" type="select" name="recordCountPerPage" selected="${search.recordCountPerPage }" onchange="fnGoPage(1);"/>
						
							<a href="#" class="btn27 btnGray27" id="search_clear"><span>초기화</span></a>
							<!-- <a href="#" class="btn27 btnRed27 search_excel"><span>Excel저장</span></a>-->
						</div>
						<div class="clear"></div>
						<table class="table01" width="100%">
							<colgroup>
								<col style="width:50px;"/>
								<col style="width:auto;"/>
								<col style="width:auto;"/>
								<col style="width:auto;"/>
								<col style="width:auto;"/>
								<col style="width:auto;"/>
								<col style="width:auto;"/>
							</colgroup>
							<caption> 이행율목록 </caption>
							<thead>
								<tr>
									<th scope="col">번호</th>
									<th scope="col">업체명</th>
									<th scope="col">대표자</th>
									<th scope="col">이행율포인트</th>
									<th scope="col">총누적포인트</th>
									<th scope="col">처리일시</th>
									<th scope="col" class="bg">상세조회</th>
								</tr>
							</thead>

							<tbody>
							<c:forEach items="${resultList}" var="result" varStatus="status">
								<c:set var="sum_fillchk" value="${(result.fillChk0+result.fillChk1+result.fillChk2)}"/>
								<tr>
									<td class="txt_pad"><asm.egov:pageItemNumber paginationInfo="${paginationInfo }" index="${status.index }" /></td>
									<td class="txt_pad">${result.tmiName}</td>
									<td class="txt_pad">${result.mpPresident}</td>
									<td class="txt_pad"><fmt:formatNumber value="${result.tplPoint}" pattern="#,###" /></td>
									<td class="txt_pad"><fmt:formatNumber value="${result.tmiTpoint}" pattern="#,###" /></td>
									<td class="txt_pad">${result.tplRegdateStr}</td>
									<td class="bg"><a href="javascript:goBiddingManageDiv('${status.index}','${result.tmiName}','${fn:substring(result.tplCategory,4,10)}');" class="btn18 btnBase27"id="divBtn1${status.index}" ><span>조회</span></a>
									<a href="javascript:goCloseDiv('${status.index}');" id="divBtn2${status.index}" class="btn18 btnGray27" style="display:none"><span>닫기</span></a>
									</td>
								</tr>
								<tr>
								<td id="listDiv${status.index}" colspan="7" style="display:none">
								<!-- 포인트관련 작업 시작 -->
								<div style="clear:both;margin:0px;padding:0px;" id="listDiv" >      
									<%--<iframe src="http://www.mrbid1.com/point/admin_com_point?fk_tmi_mpNum=${search.mpNum}&name=${adminStaff.name}" frameborder='no' scrolling='no' marginwidth='0' marginheight='0' width='285' height='40' style="position:relative;z-index:0"></iframe>--%>
								</div>
								<!-- 포인트관련 작업 끝 -->
								</td>
								</tr>
							</c:forEach>
							<c:if test="${empty resultList}">
								<tr><td colspan="7" class="txt_pad">해당 데이터가 없습니다.</td></tr>
							</c:if>
							</tbody>

						</table>

					</div>
					<!--[Table content area end]-->

                <c:if test="${not empty resultList}">
                    <!--[Paging]-->
                    <div id="paging" style="width:350px; padding-top:10px; margin:auto;">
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

<!-- Script Defined -->
<jsp:include page="/WEB-INF/jsp/common/layout/includeScript.jsp" />
<script src="/resources/js/jquery.mtz.monthpicker.js" type="text/javascript"></script> 
<script type="text/javascript">
	$(document).ready( function() {
		// 시작 달력 설정
		ASM.comp.calendar('#fullstartTimeInfo', {
			showOn : 'focus'
		});

		// 종료 달력 설정
		ASM.comp.calendar('#fullendTimeInfo', {
			showOn : 'focus'
		});
		
		// 시작 날짜 버튼 바인딩
		$('.btn_open_start_calendar').bind('click', function(e) {
			e.preventDefault();
			$('#fullstartTimeInfo').focus();
		});
		
		// 종료 날짜 버튼 바인딩
		$('.btn_open_end_calendar').bind('click', function(e) {
			e.preventDefault();
			$('#fullendTimeInfo').focus();
		});
		//달력
	/*	options = {
			    pattern: 'yyyymm', // Default is 'mm/yyyy' and separator char is not mandatory
			    //selectedYear: 2014,
			    startYear: 2013,
			    finalYear: 2020,
			    monthNames: ['1월', '2월','3월','4월','5월','6월','7월','8월','9월','10월','11월','12월'] 
 			};

		$('#searchYearMonth1').monthpicker(options);
		$('#searchYearMonth2').monthpicker(options);
		*/
	    //조회
	    $('#search_btn').bind('click', function(e) {
	    	e.preventDefault();
			fnGoPage(1);
		});
	    
		//검색어입력시
		$('input[name=searchName]').bind('keydown', function(e) {
			if (e.keyCode == 13) {
				fnGoPage(1);
			}
		});
	    
	    //초기화
	    $('#search_clear').bind('click', function(e) {
	    	e.preventDefault();
	    	location.href="/admin/point/fulfillList.do";
		});
	    
	    //excel download
	    $('.search_excel').bind('click', function(e) {
	    	e.preventDefault();
	    	
	    	$('#excelYn').val('Y');
	    	
	    	fnGoPage(1);
		});
	});

	//page이동
	function fnGoPage(pageIndex){
		$('#pageIndex').val(pageIndex);
		$('#fulForm').submit();
	}
	
	//상세조회
	function goBiddingManageDiv(idx,name,gonmonth) {
		$("[id^='listDiv']").html("");
		$("[id^='listDiv']").hide();
		$("[id^='divBtn1']").show();
		$("[id^='divBtn2']").hide();
		var f = document.fulForm;
		var year1 = gonmonth.substring(0,4);
		var month1 = gonmonth.substring(4);
		
		lastDate = new Date(year1,month1,0);
		var lastDays = lastDate.getDate();
		var day1 = year1+"-"+month1+"-01";  
		var day2 = year1+"-"+month1+"-"+lastDays;  
		
		f.searchKeyword.value=name;
		f.searchYearMonth1.value=gonmonth;
		f.searchYearMonth2.value=gonmonth;
		ASM.ajax.post('/admin/point/manage.do?idx='+idx+'&startTimeInfo='+day1+"&endTimeInfo="+day2, {
  			data : $("#fulForm").serialize(),
   			success : function(data) {   		
   				$("#listDiv"+idx).html(data);
   				$("#listDiv"+idx).show();
   				$("#divBtn1"+idx).hide();
   				$("#divBtn2"+idx).show();
   				return;
  			}
  		});
	}
	
	//상세조회닫기
	function goCloseDiv(idx) {
		$("#listDiv"+idx).html("");
		$("#listDiv"+idx).hide();
		$("#divBtn1"+idx).show();
		$("#divBtn2"+idx).hide();
	}
</script>

</body>
</html>
