<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/WEB-INF/jsp/common/layout/includeCommon.jsp" %>
<%--
/**
 * 관리자 회원승인된 고객관리 목록 & 회원신청관리 목록
 * 조회조건 mp_pay에 데이터 분기.
 * /MR_Manager/Client_manage/client_list_analyze.php
 * @author yeomisuk
 * @since 2014. 8. 13.
 * @version 1.0
 * @see
 * <pre>
 *  == 개정이력(Modification Information) ==
 *   
 *   수정일      		수정자           수정내용
 *  -------    		--------    ---------------------------
 *   2014. 8. 13.  yeomisuk          최초 생성
 *   2014. 8. 18   yeomisuk		회원신청관리 목록 & 고객관리 목록 동일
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
            <div class="body_ico_title body_cont_title body_cont_line">${menuInfo.name}</div>
            <div class="body_cont_line2"></div>
            <!--[Title End]-->

			<!--[Search area]-->
			<form name="searchForm" id="searchForm" method="post" action="/admin/member/licenseList.do">
			<div class="search_box">
				<div style="margin-bottom:10px;">
				<input type="radio" name="idx" value="${adminStaff.idx}" id="rdo_my" <c:if test="${paramMap.idx eq adminStaff.idx}">checked="checked"</c:if>/>
				<label for="rdo_my">내 업체보기(${adminStaff.name})</label>
				<input type="radio" name="idx" value="" id="rdo_all" <c:if test="${empty paramMap.idx}">checked="checked"</c:if>/>
				<label for="rdo_all">전체업체</label>
				</div>
				<div>
					 <label for="searchSalesManagerIdx">기간검색:</label>
                     <input type="radio" value="W" name="report_cd" <c:if test="${empty paramMap.report_cd or paramMap.report_cd eq 'W'}">checked</c:if>>주간</input>
                     <input type="radio" value="M" name="report_cd" <c:if test="${paramMap.report_cd eq 'M'}">checked</c:if>>월간</input>
                     <input type="radio" value="Y" name="report_cd" <c:if test="${paramMap.report_cd eq 'Y'}">checked</c:if>>연간</input>
					 &nbsp;&nbsp;	
						<span id="spanDay">
						<input name="searchStartDay" id="searchStartDay" type="text" style="width:80px;" readonly="readonly" class="clendar" value="${paramMap.searchStartDay }"/>
						~
						<input name="searchEndDay" id="searchEndDay" type="text" style="width:80px;" readonly="readonly" class="clendar" value="${paramMap.searchEndDay }"/>
						</span>
						<span id="spanMonth">
						<input type="text" name="searchMonth" id="searchMonth" value="${paramMap.searchMonth}" style="width: 100px;"/>
						</span>
						<span id="spanYear">
						<select name="searchYear" id="searchYear">
	                        <option value="" label="-선택-" />
	                        <option value="2016" label="2016" <c:if test="${paramMap.searchYear eq '2016'}"> selected</c:if> />
	                        <option value="2017" label="2017" <c:if test="${paramMap.searchYear eq '2017'}"> selected</c:if> />
	                        <option value="2018" label="2018" <c:if test="${paramMap.searchYear eq '2018'}"> selected</c:if> />
	                        <option value="2019" label="2019" <c:if test="${paramMap.searchYear eq '2019'}"> selected</c:if> />
	                        <option value="2020" label="2020" <c:if test="${paramMap.searchYear eq '2020'}"> selected</c:if> />
	                        <option value="2021" label="2021" <c:if test="${paramMap.searchYear eq '2021'}"> selected</c:if> />
	                    </select>
                    	</span>
                    <span><a href="#" id="search_btn"><img src="${resourcePrefix}/images/common/an_btn_search.gif" align="absmiddle" alt="검색"/></a></span>
                </div>
			</div>
			
			</form>
			<!--[Search area]-->
			            
			<!--[Content area]-->
			<div class="cont_box">
					<!--[Table content area]-->
					<div class="table_box">
					<div class="fb fl" style="margin-bottom:10px; padding-left:10px;">
						<c:set var="sumCnt" value="0"/>
						<c:forEach items="${resultList}" var="row" varStatus="index">
						<c:set var="sumCnt" value="${sumCnt+row.cnt}"/>
						</c:forEach>
	                    <span>총 공고수 <fmt:formatNumber value="${sumCnt}" pattern="#,###" />건</span>
					</div>
					<div class="clear"></div>
					<c:forEach items="${resultList}" var="row" varStatus="index">
							<div class="txt_c local_result_main">
								<div class="local_result_sub local_result_bgt local_result_border">${row.category}</div>
								<div class="local_result_sub local_result_bgc local_result_border_notop;" style="height:40px;font-size:12px">
								<span style="display:inline-block; width:50px;">업체수:</span><span style="display:inline-block; width:60px;"><a href="#" class="search_detail" asm-data="category=${row.category}">${row.memberCount}</a></span>
								<br/><span style="display:inline-block; width:50px;">공고수:</span><span style="display:inline-block; width:60px;"><c:out value="${row.cnt}" default="0"/></span>
								<br/><span style="display:inline-block; width:50px;">공고%:</span><span style="display:inline-block; width:60px;">
								<c:choose>
									<c:when test="${empty row.rate}">0</c:when>
									<c:otherwise><fmt:formatNumber value="${row.rate}" pattern="#.##"/></c:otherwise>
								</c:choose>
								</span>
								</div>
							</div>
					</c:forEach>
					</div>
					<!--[Table content area end]-->

     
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
		//기간검색 초기값
		setDiv('<c:out value="${paramMap.report_cd}"/>');

		options = {
		    pattern: 'yyyy-mm', // Default is 'mm/yyyy' and separator char is not mandatory
		    //selectedYear: 2014,
		    startYear: 2014,
		    finalYear: 2020,
		    monthNames: ['1월', '2월','3월','4월','5월','6월','7월','8월','9월','10월','11월','12월'] 
		};

		$('#searchMonth').monthpicker(options);
		
		//달력
		ASM.comp.calendar($("#searchStartDay, #searchEndDay"),{showOn: "both"});
	    $("img.ui-datepicker-trigger").attr("style","margin-left:5px; vertical-align:middle; cursor:pointer;"); //이미지버튼 style적용
	    
	    //기간검색
	    $('input[name=report_cd]').bind('click',function(e){
	    	setDiv($(this).val());
	    	if($(this).val()=='W'){
    			var date = new Date();
    			date.setDate(date.getDate() - (7+date.getDay()-1));
    			var preDate1 = date.getFullYear()+"-"+(("00"+(date.getMonth()+1)).slice(-2))+"-"+(("00"+(date.getDate())).slice(-2));
    			
    			var date2 = new Date();
    			date2.setDate(date2.getDate() - date2.getDay());
    			var preDate2 = date2.getFullYear()+"-"+(("00"+(date2.getMonth()+1)).slice(-2))+"-"+(("00"+(date2.getDate())).slice(-2));
    			$("#searchStartDay").val(preDate1);
				$("#searchEndDay").val(preDate2);
	    	}else if($(this).val()=='M'){
	    		var date = new Date();
	    		//date.setMonth(date.getMonth()-1);
	    		var setMonth = date.getFullYear()+"-"+(("00"+(date.getMonth()+1)).slice(-2));
	    		$("#searchMonth").val(setMonth);
	    	}else if($(this).val()=='Y'){
	    		var date = new Date();
	    		//date.setYear(date.getFullYear()-1);
	    		var setYear = date.getFullYear();
	    		$("#searchYear").val(setYear);
	    	}
	    });
		
	    //조회
	    $('#search_btn').bind('click', function(e) {
	    	e.preventDefault();
	    	$('#searchForm').submit();
		});
		
		// 면허별 상세 회원목록
		$('.search_detail').bind('click', function(e) {
			e.preventDefault();
			
			var data = $(this).attr('asm-data');
			var category = ASM.getParameter('category', data);
			var idx = '${paramMap.idx}';
			ASM.ajax.layer({
				url : '/admin/member/license/detail.do',
				data : {
					searchCategery : category , idx : idx
				}
			});
		});
		//라디오버튼 클릭시 바인딩
		 $('input[type=radio]').bind('click', function(e) {
			e.preventDefault();
			
			$('#searchForm').submit();
		});
	
	});
	
	function setDiv(index){
		if(index=='D'){
    		$('#spanDay').show();
    		$('#spanYear').hide();
    		$('#spanMonth').hide();
    	}else if(index=='W'){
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

</script>

</body>
</html>
