<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/WEB-INF/jsp/common/layout/includeCommon.jsp" %>
<%--
/**
 * 포인트누적현황
 * @since 2015.12.07.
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
			
            <!--[Search area]-->
            <div class="search_box">
                <div style="margin-bottom:10px;">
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
						<c:set var="sumTplPoint" value="${sumTplPoint+result.tmiSpoint}"/><!-- 사용포인트 -->
						<c:set var="sumtmiTpoint" value="${sumtmiTpoint+result.tmiTpoint}"/><!-- 누적포인트 -->
						<c:set var="sumTmiPoint" value="${sumTmiPoint+result.tmiPoint}"/><!-- 사용가능포인트 -->
						</c:forEach>
						<div class="fr" style="margin-bottom:10px; padding-right:10px;">
							<span class="fb">총 누적포인트 : </span><span style="color:blue;"><fmt:formatNumber value="${sumtmiTpoint}" pattern="#,###" /> P</span>
						     &nbsp;&nbsp;<span class="fb">사용가능 포인트 : </span><span style="color:red;"><fmt:formatNumber value="${sumTmiPoint}" pattern="#,###" /> P</span>
						     &nbsp;&nbsp;<span class="fb">사용 포인트 : </span><span style="color:green;"><fmt:formatNumber value="${sumTplPoint}" pattern="#,###" /> P</span>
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
							<caption> 포인트누적현황 </caption>
							<thead>
								<tr>
									<th scope="col">순위</th>
									<th scope="col">업체명</th>
									<th scope="col">대표자</th>
									<th scope="col">현재포인트</th>
									<th scope="col">사용포인트</th>
									<th scope="col" class="bg">총누적포인트</th>
								</tr>
							</thead>

							<tbody>
							<c:forEach items="${resultList}" var="result" varStatus="status">
								<tr>
									<td class="txt_pad">${status.count+paginationInfo.firstRecordIndex}</td>
									<td class="txt_pad" title="상세보기이동"><a href="javascript:fnDetailView(${result.fkTmiMpNum})" class='fb'>${result.tmiName}</a></td>
									<td class="txt_pad">${result.mpPresident}</td>
									<td class="txt_pad"><a href="javascript:fnPoint('1','${result.tmiName}')" class='fb'><fmt:formatNumber value="${result.tmiPoint}" pattern="#,###" /></a></td>
									<td class="txt_pad"><a href="javascript:fnPoint('2','${result.tmiName}')" class='fb'><fmt:formatNumber value="${result.tmiSpoint}" pattern="#,###" /></a></td>
									<td class="bg"><fmt:formatNumber value="${result.tmiTpoint}" pattern="#,###" /></td>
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
<form name="sendForm" id="sendForm" action="" method="post">
<input type="hidden" name="searchTmi_name" value="" />
<input type="hidden" name="mpNum" id="mpNum" value=""/>
</form>
<!-- Script Defined -->
<jsp:include page="/WEB-INF/jsp/common/layout/includeScript.jsp" />

<script type="text/javascript">
	$(document).ready( function() {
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
		$('#sendForm').attr("action","/admin/member/approved/clientDetail.do");
		$('#sendForm').submit();
	}
	
	function fnPoint(idx, name){
		var f = document.sendForm;
		f.searchTmi_name.value=name;
		
		if(idx=="1"){
			f.action = "/admin/point/pointListFull.do";
		}else if(idx=="2"){
			f.action = "/admin/point/pointCategory4.do?cd=4";
		}
		
		f.submit();
	}
</script>

</body>
</html>
