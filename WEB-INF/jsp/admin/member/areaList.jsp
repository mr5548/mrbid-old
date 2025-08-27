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
			<form name="searchForm" id="searchForm" method="post" action="/admin/member/areaList.do">
			<div class="search_box">
				<div style="margin-bottom:10px;">
				<input type="radio" name="idx" value="${adminStaff.idx}" id="rdo_my" <c:if test="${paramMap.idx eq adminStaff.idx}">checked="checked"</c:if>/>
				<label for="rdo_my">내 업체보기(${adminStaff.name})</label>
				<input type="radio" name="idx" value="" id="rdo_all" <c:if test="${empty paramMap.idx}">checked="checked"</c:if>/>
				<label for="rdo_all">전체업체</label>
				</div>
			</div>
			</form>
			<!--[Search area]-->

			<!--[Content area]-->
			<div class="cont_box">
					<!--[Table content area]-->
					<div class="table_box">
					
					
					<c:forEach items="${resultList}" var="row" varStatus="index">
							<div class="txt_c local_result_main">
								<div class="local_result_sub local_result_bgt local_result_border" >${row.sido}</div>
								<div class="local_result_sub local_result_bgc local_result_border_notop"><a href="#" class="search_detail" asm-data="sido=${row.sido}">${row.sidoCount}</a></div>
								<div class="local_result_sub local_result_bgc local_result_border_notop;" style="height:550px;font-size:11px">
								<c:forEach items="${row.tempList}" var="rowsub" varStatus="index">
								<span style="display:inline-block; text-align:left;width:80%;">${rowsub.category}:</span><span style="display:inline-block; width:20%;"><a href="#" class="search_detail2" asm-data="sido=${row.sido}&category=${rowsub.category}">${rowsub.memberCount}</a></span>
								</c:forEach>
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

<script type="text/javascript">
	$(document).ready( function() {
		 
		// 지역별 상세 회원목록
		$('.search_detail').bind('click', function(e) {
			e.preventDefault();
			
			var data = $(this).attr('asm-data');
			var searchSido = ASM.getParameter('sido', data);
			var idx = '${paramMap.idx}';
			ASM.ajax.layer({
				url : '/admin/member/area/detail.do',
				data : {
					searchSido : searchSido , idx :idx
				}
			});
		});
	
		//라디오버튼 클릭시 바인딩
		 $('input[type=radio]').bind('click', function(e) {
			e.preventDefault();
			
			$('#searchForm').submit();
		});
		
		// 지역>면허별 상세 회원목록
		$('.search_detail2').bind('click', function(e) {
			e.preventDefault();
			
			var data = $(this).attr('asm-data');
			var searchSido = ASM.getParameter('sido', data.split('&')[0]);
			var category = ASM.getParameter('category', data.split('&')[1]);
			var idx = '${paramMap.idx}';
			ASM.ajax.layer({
				url : '/admin/member/license/detail.do',
				data : {
					searchSido : searchSido ,searchCategery : category , idx : idx
				}
			});
		});
		

	});
</script>

</body>
</html>
