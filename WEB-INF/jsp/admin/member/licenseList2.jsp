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
			<jsp:useBean id="toDay" class="java.util.Date" />
			<jsp:useBean id="ourDate" class="java.util.Date"/>
			<jsp:setProperty name="ourDate" property="time" value="${ourDate.time + (14*24*60*60*1000)}"/>

			<!--[Search area]-->
			<form name="searchForm" id="searchForm" method="post" action="/admin/member/licenseList2.do">
			<div class="search_box">
				<div>
					<label for="searchLocal1">지역:</label>
	                <select name="searchLocal1" id="searchLocal1" onchange="fnGoPage(1);">
	                     <option value="" label="-전체-" />
	                     <c:forEach var="local1" items="${local1List}" varStatus="status">
	                         <option value="${local1.local1}" label="${local1.local1}" <c:if test="${local1.local1 == paramMap.searchLocal1}"> selected</c:if> />
	                     </c:forEach>
	                 </select>
	                 <span> * 투찰마감일 기준: <fmt:formatDate value="${toDay}" pattern="yyyy-MM-dd" /> ~ <fmt:formatDate value="${ourDate}" pattern="yyyy-MM-dd"/></span>	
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
});

function fnGoPage() {
	$('#searchForm').submit();
}
</script>

</body>
</html>
