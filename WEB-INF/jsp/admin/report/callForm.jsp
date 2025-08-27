<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/WEB-INF/jsp/common/layout/includeCommon.jsp" %>
<%--
/**
 * 영업부 콜 통계
 * @author PHJ
 * @since 2022. 2. 21.
 * @version 1.0
 * @see
 */
--%>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
<jsp:include page="/WEB-INF/jsp/common/layout/includeAdminHead.jsp" />
</head>
<jsp:useBean id="now" class="java.util.Date" />
<fmt:formatDate value="${now}" pattern="yyyy-MM-dd" var="today" />  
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
		<jsp:useBean id="toDay" class="java.util.Date" />
        <fmt:formatDate var="toDayStr" value="${toDay}" pattern="yyyy-MM-dd" />	
			<!--[navi]-->
			<jsp:include page="/WEB-INF/jsp/common/layout/includeAdminNavi.jsp" />
			<!--[navi End]-->

            <!--[Title]-->
            <div class="body_ico_title body_cont_title body_cont_line">영업부 콜현황</div>
            <div class="body_cont_line2"></div>
            <!--[Title End]-->

			<form name="searchForm" id="searchForm" action="/admin/report/member/callList.do" method="post">
			<input type="hidden" name="excelYn" id="excelYn"/>
			<input type="hidden" name="searchStartDay" id="searchStartDay" value="${search.searchStartDay}"/>
			<input type="hidden" name="searchEndDay" id="searchEndDay" value="${search.searchEndDay}"/>
			
			<!--[Content area]-->
			<div class="cont_box">
					<!--[Table content area]-->
					<div class="table_box">
						<div class="fb fl" style="margin-bottom:10px; padding-left:10px;">
	                    <span> 등록일 : <input name="saveDay" id="saveDay" type="text" style="width:80px;" readonly="readonly" class="clendar" value="${search.saveDay}"/></span>
						</div>
						
						<div class="fr" style="margin-bottom:10px; padding-right:10px;">
						<a href="#" class="btn27 btnRed27" id="save_btn"><span>저장</span></a>
							<a href="#" class="btn27 btnGray27" id="list_btn"><span>목록</span></a>
						</div>
						
						<table class="table01" width="100%">
							<colgroup>
								<col style="width:120px;"/>
								<col style="width:auto;"/>
								<col style="width:auto;"/>
								<col style="width:auto;"/>
								<col style="width:auto;"/>
								<col style="width:auto;"/>
								<col style="width:auto;"/>
							</colgroup>
							<caption> 고객목록 </caption>
							<thead>
								<tr>
									<th scope="col" rowspan="2">영업자</th>
									<th scope="col" colspan="6">발신</th>
								</tr>
								<tr>
									<th scope="col" style="border-top:0px;">전화번호</th>
									<th scope="col" style="border-top:0px;">총건수</th>
									<th scope="col" style="border-top:0px;">통화성공</th>
									<th scope="col" style="border-top:0px;">부재중</th>
									<th scope="col" style="border-top:0px;">통화중</th>
									<th scope="col" style="border-top:0px;">기타</th>
								</tr>
							</thead>

							<tbody>
								<c:forEach var="result" items="${businessManagerList}" varStatus="status">
									<c:set var="cnt1" value="0"/>
									<c:set var="cnt2" value="0"/>
									<c:set var="cnt3" value="0"/>
									<c:set var="cnt4" value="0"/>
									<c:set var="cnt5" value="0"/>
									<c:forEach var="result2" items="${resultList}" varStatus="status2">
										<c:if test="${result.name eq result2.name}">
											<c:set var="cnt1" value="${result2.count1}"/>
											<c:set var="cnt2" value="${result2.count2}"/>
											<c:set var="cnt3" value="${result2.count3}"/>
											<c:set var="cnt4" value="${result2.count4}"/>
											<c:set var="cnt5" value="${result2.count5}"/>
										</c:if>
									</c:forEach>
								<input type="hidden" name="member_idx" value="${result.idx}"/>
								<tr>
									<td class="txt_pad fb">${result.name}</td>
									<td class="txt_pad ">${result.tel}</td>
									<td class="txt_pad"><input type="text" name="${result.idx}_count1" style="width:100px;text-align:center" value="${cnt1}"/></td>
									<td class="txt_pad"><input type="text" name="${result.idx}_count2" style="width:100px;text-align:center" value="${cnt2}"/></td>
									<td class="txt_pad"><input type="text" name="${result.idx}_count3" style="width:100px;text-align:center" value="${cnt3}"/></td>
									<td class="txt_pad"><input type="text" name="${result.idx}_count4" style="width:100px;text-align:center" value="${cnt4}"/></td>
									<td class="bg"><input type="text" name="${result.idx}_count5" style="width:100px;text-align:center" value="${cnt5}"/></td>
								</tr>
								</c:forEach>
							</tbody>

						</table>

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

<!-- Script Defined -->
<jsp:include page="/WEB-INF/jsp/common/layout/includeScript.jsp" />
<script src="/resources/js/jquery.mtz.monthpicker.js" type="text/javascript"></script> 
<script type="text/javascript">
	$(document).ready( function() {
		//달력
		ASM.comp.calendar($("#saveDay"),{showOn: "both"});
	    $("img.ui-datepicker-trigger").attr("style","margin-left:5px; vertical-align:middle; cursor:pointer;"); //이미지버튼 style적용
		
	    //목록
	    $('#list_btn').bind('click', function(e) {
	    	e.preventDefault();
	    	$('#saveDay').val('');
	    	$('#searchForm').attr("action","/admin/report/member/callList.do");
	    	$('#searchForm').submit();
		});
	    
	    $('#save_btn').bind('click', function(e) {
	    	e.preventDefault();

			var data = $(this).attr('data');
			
			// 변경 요청
			ASM.ajax.post('/admin/report/member/callUpdate.do', {
				formSelector : '#searchForm',
				before : function() {
					return confirm('저장 하시겠습니까?');
				},
				success : function(data, processResult) {
					$('#saveDay').val('');
					$('#searchForm').attr("action","/admin/report/member/callList.do");
					$('#searchForm').submit();
				}
			});
	    });
	});
</script>

</body>
</html>
