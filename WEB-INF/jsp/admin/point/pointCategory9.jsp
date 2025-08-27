<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/WEB-INF/jsp/common/layout/includeCommon.jsp" %>
<%--
/**
 * 룰렛당첨현황
 * @since 2021.10.08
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

			<form name="divForm" id="divForm" action="/admin/point/pointListR.do" method="post">
			<input type="hidden" name="pageIndex" id="pageIndex" value="${paginationInfo.currentPageNo}" />
			<input type="hidden" name="isStaff" id="isStaff" value="Y" />
			<input type="hidden" name="mpNum" id="mpNum" value="${search.mpNum}"/>
			<input type="hidden" name="ing_chk" id="ing_chk" value="" />
			<input type="hidden" name="tpl_idx" id="tpl_idx" value="" />
    		<input type="hidden" name="lid" id="lid" value="" />
    		<input type="hidden" name="send_type" id="send_type" value="" />
    		<input type="hidden" name="tpl_state" id="tpl_state" value="" />
    		<input type="hidden" name="cd" id="cd" value="${search.cd}"/>
			
            <!--[Search area]-->
            <div class="search_box">
                <div style="margin-bottom:10px;">
                   	<label for="searchBidinManagerIdx">일자(검색):</label>
                    <input name="startTimeInfo" type="text" id="startTimeInfo" style="width:80px;" value="${search.startTimeInfo }" />
					<span><a href="#" class="btn_open_start_calendar"><img src="${resourcePrefix}/images/common/an_btn_cal.gif" align="absmiddle" alt="달력" /></a></span>
					~
					<input name="endTimeInfo" type="text" id="endTimeInfo" style="width:80px;" value="${search.endTimeInfo }" />
					<span><a href="#" class="btn_open_end_calendar"><img src="${resourcePrefix}/images/common/an_btn_cal.gif" align="absmiddle" alt="달력" /></a></span>
					&nbsp;&nbsp;구분:
					<select name="searchTpl_category" id="searchTpl_category" onchange="fnGoPage(1);">
                        <option value="" label="-전체-" />
                        <option value="룰렛" label="룰렛" <c:if test="${'룰렛' == search.searchTpl_category}"> selected</c:if> />
                        <option value="주식" label="주식" <c:if test="${'주식' == search.searchTpl_category}"> selected</c:if> />
                    </select>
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
						
						<div class="fr" style="margin-bottom:10px; padding-right:10px;">
							<webcmm:combo items="${recordCountPerPageList }" type="select" name="recordCountPerPage" selected="${search.recordCountPerPage }" onchange="fnGoPage(1);"/>
						</div>
						<div class="clear"></div>
						<table class="table01" width="100%">
							<colgroup>
								<col style="width:50px;"/>
								<col style="width:50px;"/>
								<col style="width:auto;"/>
								<col style="width:auto;"/>
								<col style="width:auto;"/>
								<col style="width:auto;"/>
								<col style="width:auto;"/>
								<col style="width:auto;"/>
							</colgroup>
							<caption> 룰렛현황 </caption>
							<thead>
								<tr>
									<th scope="col">번호</th>
									<th scope="col">구분</th>
									<th scope="col">실행일자</th>
									<th scope="col">업체명</th>
									<th scope="col">상품명</th>
									<th scope="col">신청자명</th>
									<th scope="col">핸드폰번호</th>
									<th scope="col">배송주소</th>
								</tr>
							</thead>

							<tbody>
							<c:forEach items="${resultList}" var="result" varStatus="status">
								<tr>
									<td class="txt_pad"><asm.egov:pageItemNumber paginationInfo="${paginationInfo }" index="${status.index }" /></td>
									<td class="txt_pad">${result.category}</td>
									<td class="txt_pad">${result.winDt}</td>
									<td class="txt_pad">${result.mpCName}</td>
									<td class="txt_pad">${result.giveaway}</td>
									<td class="txt_pad">${result.recordName}</td>
									<td class="txt_pad"><c:if test="${!empty result.recordHp1}">${result.recordHp1}-${result.recordHp2}-${result.recordHp3}</c:if></td>
									<td class="bg"><c:if test="${!empty result.recordZip}">(${result.recordZip})${result.recordAddress1}&nbsp;${result.recordAddress2}</c:if></td>
								</tr>
							</c:forEach>
							<c:if test="${empty resultList}">
								<tr><td colspan="8" class="txt_pad">해당 데이터가 없습니다.</td></tr>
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
</script>

</body>
</html>
