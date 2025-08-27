<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/WEB-INF/jsp/common/layout/includeCommon.jsp" %>
<%--
/**
 * 면허목록
 * @author yeomisuk
 * @since 2014. 12. 19
 * @version 1.0
 * @see
 * <pre>
 *  == 개정이력(Modification Information) ==
 *   
 *   수정일      		수정자           수정내용
 *  -------    		--------    ---------------------------
 *   2014. 12. 19.  yeomisuk          최초 생성
 * </pre>
 */
--%>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
<jsp:include page="/WEB-INF/jsp/common/layout/includeAdminHead.jsp" />
<script type="text/javascript" src="/resources/js/XmlScript.js"></script>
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

			<form name="searchForm" id="searchForm" action="/admin/code/license/list.do" method="post">
			<input type="hidden" name="pageIndex" id="pageIndex" value="${paginationInfo.currentPageNo }" />
		
			
            <!--[Search area]-->
            <div class="search_box">
                <div style="margin-bottom:10px;">

                    검색어:<select name="searchKey" id="searchKey" style="width:100px">
                    	<option value="">-선택-</option>
                        <option value="category" <c:if test="${paramMap.searchKey eq 'category'}"> selected</c:if> >그룹명</option>
                        <option value="shortName" <c:if test="${paramMap.searchKey eq 'shortName'}"> selected</c:if> >면허약어</option>
                        <option value="licenseName" <c:if test="${paramMap.searchKey eq 'licenseName'}"> selected</c:if> >면허명</option>
                        <option value="code" <c:if test="${paramMap.searchKey eq 'code'}"> selected</c:if> >면허코드</option>
                   </select>
                    <input type="text" name="searchKeyword" id="searchKeyword" style="width:80" value="${paramMap.searchKeyword}" />

                    <span><a href="#" id="search_btn"><img src="${resourcePrefix}/images/common/an_btn_search.gif" align="absmiddle" alt="검색"/></a></span>
                </div>
				<div> 
				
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
							<webcmm:combo items="${recordCountPerPageList }" type="select" name="recordCountPerPage" selected="${paramMap.recordCountPerPage }" onchange="fnGoPage(1);"/>
							<c:if test="${adminStaff.mod_yn eq 'Y'}"><a href="#" class="btn27 btnGray27 btn_write"><span>신규등록</span></a></c:if>
						</div>
						<div class="clear"></div>
						<table class="table01" width="100%">

							<colgroup>
								<col style="width:90px;"/>
								<col style="width:auto;"/>
								<col style="width:auto;"/>
								<col style="width:auto;"/>
								<col style="width:auto;"/>
								<col style="width:auto;"/>
								<col style="width:auto;"/>
							</colgroup>

							<caption>
								고객목록
							</caption>
							<thead>
								<tr>
									<th scope="col">번호</th>
									<th scope="col">상위그룹명</th>
									<th scope="col">면허명</th>
									<th scope="col">면허약어</th>
									<th scope="col">면허코드</th>
									<th scope="col">주력표시</th>
									<th scope="col" class="bg">관리</th>
								</tr>
							</thead>

							<tbody>
							<c:forEach items="${resultList}" var="result" varStatus="status">
								<tr>
									<td class="txt_pad"><asm.egov:pageItemNumber paginationInfo="${paginationInfo }" index="${status.index }" /></td>
									<td class="txt_pad " >${result.category }</td>
									<td class="txt_pad ">${result.licenseName }</td>
									<td class="txt_pad">${result.shortName}</td>
									<td class="txt_pad">${result.code}</td>
									<td class="txt_pad">${result.webView=="Y"? "주력":""}</td>
			                        <td class="bg">
			                            <span><a href="#" class="go_modify" asm-data="${result.number}"><img src="${resourcePrefix}/images/common/btn_modify_s.gif" align="absmiddle" alt="수정" /></a></span>
			                            <span><a href="#" class="btn_delete" asm-data="${result.number}"><img src="${resourcePrefix}/images/common/btn_del_s.gif" align="absmiddle" alt="삭제" /></a></span>
			                        </td>
								</tr>
							</c:forEach>
							<c:if test="${empty  resultList}">
								<tr><td colspan="5" class="txt_pad">해당 데이터가 없습니다.</td></tr>
							</c:if>
							</tbody>

						</table>

					</div>
					<!--[Table content area end]-->

                <c:if test="${not empty resultList}">
                    <!--[Paging]-->
                    <div id="paging" style="padding-top:10px; margin:auto;text-align: center;">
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
<!-- Script Defined -->
<script src="http://dmaps.daum.net/map_js_init/postcode.v2.js"></script>
<script src="/resources/js/jquery.maskedinput.js" type="text/javascript"></script> 

<script type="text/javascript">
	$(document).ready( function() {
		
	    //조회
	    $('#search_btn').bind('click', function(e) {
	    	e.preventDefault();
			fnGoPage(1);
		});
	    
		//검색어입력시
		$('input[name=searchKeyword]').bind('keydown', function(e) {
			if (e.keyCode == 13) {
				fnGoPage(1);
			}
		});
		
		//수정화면이동
		$('.go_modify').bind('click', function(e) {
			if("${adminStaff.mod_yn}"!="Y"){
				alert("권한이 없습니다.");
				return;
			}
			
			e.preventDefault();
			
			var data = $(this).attr('asm-data');
			
			ASM.ajax.layer({
				url : '/admin/code/license/form.do',
				data : {
					number : data
				}
			});
		});
		
		//신규화면이동
		$('.btn_write').bind('click', function(e) {
			e.preventDefault();
			
			ASM.ajax.layer({
				url : '/admin/code/license/form.do'
			});
		});
		
		//삭제 바인딩
		$('.btn_delete').bind('click', function(e) {
			if("${adminStaff.mod_yn}"!="Y"){
				alert("권한이 없습니다.");
				return;
			}
			
			e.preventDefault();
			var data = $(this).attr('asm-data');


			// 변경 요청
			ASM.ajax.post('/admin/code/license/delete.json', {
					data : {
						number : data
					},
					before : function() {
						return confirm('삭제 하시겠습니까?')	;
					},
				success : function(data, processResult) {

					ASM.reload();
					
				} 
			});
		
		});
		
		
	}); 

	//page이동
	function fnGoPage(pageIndex){
		$('#pageIndex').val(pageIndex);
		$('#searchForm').submit();
	}

	
</script>

</body>
</html>
