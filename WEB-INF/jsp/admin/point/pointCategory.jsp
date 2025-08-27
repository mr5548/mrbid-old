<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/WEB-INF/jsp/common/layout/includeCommon.jsp" %>
<%--
/**
 * 포인트현황
 * @since 2015.11.25.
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
            <div class="body_ico_title body_cont_title body_cont_line">${menuInfo.name}</div>
            <div class="body_cont_line2"></div>
            <!--[Title End]-->

			<form name="divForm" id="divForm" action="" method="post">
			<input type="hidden" name="pageIndex" id="pageIndex" value="${paginationInfo.currentPageNo}" />
			<input type="hidden" name="isStaff" id="isStaff" value="Y" />
			<input type="hidden" name="mpNum" id="mpNum" value="${search.mpNum}"/>
			<input type="hidden" name="ing_chk" id="ing_chk" value="" />
			<input type="hidden" name="tpl_idx" id="tpl_idx" value="" />
    		<input type="hidden" name="lid" id="lid" value="" />
    		<input type="hidden" name="send_type" id="send_type" value="" />
    		<input type="hidden" name="tpl_state" id="tpl_state" value="" />
    		<input type="hidden" name="cd" id="cd" value="${search.cd}"/>
    		<input type="hidden" name="seq" id="seq" value=""/>
			
            <!--[Search area]-->
            <div class="search_box">
                <div style="margin-bottom:10px;">
                   	<label for="searchBidinManagerIdx">일자(검색):</label>
                    <input name="startTimeInfo" type="text" id="startTimeInfo" style="width:80px;" value="${search.startTimeInfo }" />
					<span><a href="#" class="btn_open_start_calendar"><img src="${resourcePrefix}/images/common/an_btn_cal.gif" align="absmiddle" alt="달력" /></a></span>
					~
					<input name="endTimeInfo" type="text" id="endTimeInfo" style="width:80px;" value="${search.endTimeInfo }" />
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
						     &nbsp;&nbsp;<span class="fb"><c:choose>
										<c:when test="${search.cd eq '1'}">신규포인트</c:when>
										<c:when test="${search.cd eq '2'}">수금포인트</c:when>
										<c:when test="${search.cd eq '5'}">댓글포인트</c:when>
									</c:choose> : </span><span style="color:green;"><fmt:formatNumber value="${sumTplPoint}" pattern="#,###" /> P</span>
							&nbsp;&nbsp;
							<webcmm:combo items="${recordCountPerPageList }" type="select" name="recordCountPerPage" selected="${search.recordCountPerPage }" onchange="fnGoPage(1);"/>
							<a href="#" class="btn27 btnGray27" id="search_clear"><span>초기화</span></a>
						</div>
						<div class="clear"></div>
						<table class="table01" width="100%">
							<colgroup>
								<col style="width:50px;"/>
								<col style="width:auto;"/>
								<col style="width:auto;"/>
								<col style="width:auto;"/>
								<col style="width:120px;"/>
							</colgroup>
							<caption> 포인트현황 </caption>
							<thead>
								<tr>
									<th scope="col">번호</th>
									<th scope="col">업체명</th>
									<th scope="col">대표자</th>
									<th scope="col">
									<c:choose>
										<c:when test="${search.cd eq '1'}">신규포인트</c:when>
										<c:when test="${search.cd eq '2'}">수금포인트</c:when>
										<c:when test="${search.cd eq '3'}">이행율포인트</c:when>
										<c:when test="${search.cd eq '4'}">사용포인트</c:when>
										<c:when test="${search.cd eq '5'}">댓글포인트</c:when>
									</c:choose>
									</th>
									<th scope="col">총누적포인트</th>
									<th scope="col" class="bg">처리일시</th>
								</tr>
							</thead>

							<tbody>
							<c:forEach items="${resultList}" var="result" varStatus="status">
								<tr>
									<td class="txt_pad"><asm.egov:pageItemNumber paginationInfo="${paginationInfo }" index="${status.index }" /></td>
									<c:choose>
										<c:when test="${search.cd eq '1'}">
										<td class="txt_pad" title="상세보기이동"><a href="javascript:fnDetailView(${result.fkTplMpNum})" class='fb'>${result.tmiName}</a></td>
										</c:when>
										<c:when test="${search.cd eq '2'}">
										<td class="txt_pad" title="결제관리"><a href="javascript:payManageDetail('${result.tplPaySeq}')" class='fb'>${result.tmiName}</a></td>
										</c:when>
										<c:when test="${search.cd eq '5'}">
										<td class="txt_pad" title="칭찬합시다"><a href="/admin/board/point.do" class='fb'>${result.tmiName}</a></td>
										</c:when>
									</c:choose>
									<td class="txt_pad">${result.mpPresident}</td>
									<td class="txt_pad"><fmt:formatNumber value="${result.tplPoint}" pattern="#,###" /></td>
									<td class="txt_pad"><fmt:formatNumber value="${result.tmiTpoint}" pattern="#,###" /></td>
									<td class="bg">${result.tplRegdateStr}</td>
								</tr>
							</c:forEach>
							<c:if test="${empty  resultList}">
								<tr><td colspan="6" class="txt_pad">해당 데이터가 없습니다.</td></tr>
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

</table>
<!-- Script Defined -->
<jsp:include page="/WEB-INF/jsp/common/layout/includeScript.jsp" />

<script type="text/javascript">
	$(document).ready( function() {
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
		
	    //조회
	    $('#search_btn').bind('click', function(e) {
	    	e.preventDefault();
			fnGoPage(1);
		});
	    
	  //조회
	    $('#search_clear').bind('click', function(e) {
	    	e.preventDefault();
	    	$('#divForm').attr('action','${resultUrl}');
			$('#divForm').submit();
		});
	    
		//검색어입력시
		$('input[name=searchTmi_name]').bind('keydown', function(e) {
			if (e.keyCode == 13) {
				fnGoPage(1);
			}
		});
	});

	//page이동
	function fnGoPage(pageIndex){
		$('#pageIndex').val(pageIndex);
		$('#divForm').attr('action','${resultUrl}');
		$('#divForm').submit();
	}
	
	//상세보기화면 이동
	function fnDetailView(mpNum){
		$("#mpNum").val(mpNum);
		$('#divForm').attr("action","/admin/member/approved/clientDetail.do");
		$('#divForm').submit();
	}
	
	//수금포인트현황 업체명
	function payManageDetail(seq){
		$("#seq").val(seq);
		$('#divForm').attr("action","/admin/payment/payManageDetail.do");
		$('#divForm').submit();
	}
</script>

</body>
</html>
