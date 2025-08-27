<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/WEB-INF/jsp/common/layout/includeCommon.jsp" %>
<%--
/**
 * 경쟁사목록2
 * 영업담당자는 자신의 업체 or 담당자미지정 업체만 볼수 있다.
 * @since 2023.04.01
 * @version 1.0
 * @see
 */
--%>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
<jsp:include page="/WEB-INF/jsp/common/layout/includeAdminHead.jsp" />
<script type="text/javascript" src="/resources/js/XmlScript.js"></script>
</head>
<jsp:useBean id="now" class="java.util.Date" />
<body leftmargin="0" topmargin="0" oncontextmenu="return false" onselectstart="return false" ondragstart="return false">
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
        <jsp:include page="/WEB-INF/jsp/common/layout/includeAdminLnb4.jsp" />
        <!--[Left End]-->
    </td>


    <td class="lay_td03" valign="top">

        <!--[body]-->
        <div class="body">

			<!--[navi]-->
			<jsp:include page="/WEB-INF/jsp/common/layout/includeAdminNavi4.jsp" />
			<!--[navi End]-->

            <!--[Title]-->
            <div class="body_ico_title body_cont_title body_cont_line">경쟁사관리(NEW)</div>
            <div class="body_cont_line2"></div>
            <!--[Title End]-->

			<form name="searchForm" id="searchForm" action="/admin/member/rivalList2.do" method="post">
			<input type="hidden" name="pageIndex" id="pageIndex" value="${paginationInfo.currentPageNo }" />
			<input type="hidden" name="pageIndexMax" id="pageIndexMax" value="${paginationInfo.totalPageCount }" />
			<input type="hidden" name="mpNum" id="mpNum"/>
			
			
			
            <!--[Search area]-->
            <div class="search_box">
                <div style="margin-bottom:10px;">
                   지역: <select name="searchLocal1" id="searchLocal1" onchange="fnGoPage(1);">
                        <option value="" label="-지역선택-" />
                        <c:forEach var="local1" items="${local1List}" varStatus="status">
                            <option value="${local1.code}" label="${local1.local1}" <c:if test="${local1.code == search.searchLocal1}"> selected</c:if> />
                        </c:forEach>
                    </select>

                    <select name="searchLocal2" id="searchLocal2" onchange="fnGoPage(1);">
                        <option value="" label="-관내선택-"/>
                        <c:forEach var="local2" items="${local2List}" varStatus="status">
                            <option value="${local2.code}" label="${local2.local2}" <c:if test="${local2.code == search.searchLocal2}"> selected</c:if> />
                        </c:forEach>
                    </select>
			<label for="">면허 : </label>
							<select name="searchLicense">
							<option value="" label="-면허선택-"/>
							<c:forEach var="licenseCode" items="${licenseList}" varStatus="status">
							<option value="${licenseCode.category}" ${licenseCode.category eq search.searchLicense ? "selected":""} ${(4999>=licenseCode.code and licenseCode.code >= 4989) or (6203>=licenseCode.code and licenseCode.code >=6201) ? 'style="color:red"':''}>${licenseCode.category}</option>
							</c:forEach>
							</select>		
                     영업담당자:
					<!-- 영업관리자는 자기업체만 보여야 한다. -->
					<c:if test="${not empty search.loginIdx }">
					<input type="hidden" name="loginIdx" id="loginIdx" value="${adminStaff.idx}"/>${adminStaff.name}
					</c:if>
                    <c:if test="${empty search.loginIdx }">
                    <select name="searchSalesManagerIdx2" id="searchSalesManagerIdx2" onchange="fnGoPage(1);">
                        <option value="" label="-선택-" />
                        <c:forEach var="analysisManager" items="${staffList}" varStatus="status">
                            <option value="${analysisManager.idx}" label="${analysisManager.name}" <c:if test="${analysisManager.idx == search.searchSalesManagerIdx2}"> selected</c:if> />
                        </c:forEach>
                    </select>
                    </c:if>
                    <%-- 면허 :<select name="searchLicense" id="searchLicense" style="width:80px" onchange="fnGoPage(1);">
                        <option value="" label="-선택-" />
                        <c:forEach var="license" items="${licenseList}" varStatus="status">
                            <option value="${license.category}" label="${license.category}" <c:if test="${license.category == search.searchLicense}"> selected</c:if> />
                        </c:forEach>
                    </select> --%>
                   건설사구분:
                   <select id="searchCompanyType" name="searchCompanyType" onchange="fnGoPage(1);">
	                   <option value="" label="-선택-" />
	                   <c:forEach items="${companyType}" var="row">
	                   <option value="${row.code}" label="${row.name}" <c:if test="${search.searchCompanyType eq row.code}"> selected</c:if>/>
	                   </c:forEach>
                   </select>
                   
                    상태:
                    <select id="searchStatus" name="searchStatus" onchange="fnGoPage(1);">
	                    <option value="" label="-선택-" />
	                   <c:forEach items="${rivalStatus}" var="row">
	                   <option value="${row.code}" label="${row.name}" <c:if test="${search.searchStatus eq row.code}"> selected</c:if>/>
	                   </c:forEach>
                    </select>
                </div>

                <div>

                    검색어:<select name="searchType" id="searchType" style="width:100px">
                    	<option value="">-선택-</option>
                        <option value="mp_c_name" <c:if test="${empty search.searchType or search.searchType == 'mp_c_name' }"> selected</c:if> >업체명</option>
                        <option value="mp_president" <c:if test="${search.searchType == 'mp_president' }"> selected</c:if> >대표자명</option>
                        <option value="mp_busy_num" <c:if test="${search.searchType == 'mp_busy_num' }"> selected</c:if> >사업자번호</option>
                        <option value="searchLicense" <c:if test="${search.searchType == 'searchLicense' }"> selected</c:if> >면허명</option>
                        <option value="mp_manager_tel" <c:if test="${search.searchType == 'mp_manager_tel' }"> selected</c:if> >전화번호</option>
                        <option value="mp_manager_fax" <c:if test="${search.searchType == 'mp_manager_fax' }"> selected</c:if> >fax</option>
                    </select>
                    <input name="searchKeyword" id="searchKeyword" style="width:80" value="${search.searchKeyword}" />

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
							<webcmm:combo items="${recordCountPerPageList }" type="select" name="recordCountPerPage" selected="${search.recordCountPerPage }" />
						    <a href="#" class="btn27 btnGray27" id="goSave"><span>경쟁사추가</span></a>
							<a href="#" class="btn27 btnGray27" id="search_clear"><span>초기화</span></a>
						</div>
						<div class="clear"></div>
						<table class="table01" width="100%">

							<colgroup>
								<col style="width:60px;"/>
								<col style="width:120px;"/>
								<col style="width:auto;"/>
								<col style="width:100px;"/>
								<col style="width:50px;"/>
								<col style="width:60px;"/>
								<col style="width:auto;"/>
								<col style="width:90px;"/>
								<col style="width:90px;"/>
								<col style="width:80px;"/>
								<col style="width:90px"/>
							</colgroup>

							<caption>
								고객목록
							</caption>
							<thead>
								<tr>
									<th scope="col">번호</th>
									<th scope="col">사업자번호</th>
									<th scope="col">업체명</th>
									<th scope="col">대표자명</th>
									<th scope="col">지역</th>
									<th scope="col">관내</th>
									<th scope="col">면허</th>
									<th scope="col">전화</th>
									<th scope="col">FAX</th>
									<th scope="col">담당자</th>
									<th scope="col" class="bg">상태</th>
								</tr>
							</thead>

							<tbody>
							<c:forEach items="${resultList}" var="result" varStatus="status">
							    <fmt:formatDate value="${now}" pattern="yyyy-MM-dd" var="nyear1"/> 
								<fmt:formatDate value="${result.modifyDate}" pattern="yyyy-MM-dd" var="nyear2"/>
								<%-- <tr onclick="javascript:fnDetailView('${result.mpNum }');" style="cursor: pointer;"> --%>
								<c:set var="trcolor" value=""/> 
								<c:if test="${not empty result.mpBusyNum2 && search.searchStatus ne 'm' }"><c:set var="trcolor" value="style='background-color:#fff4cb'"/></c:if>
								<tr ${trcolor}> 
									<td class="txt_pad"><asm.egov:pageItemNumber paginationInfo="${paginationInfo }" index="${status.index }" /></td>
									<td class="txt_pad fb"><a href="#" asm-data='bizNum=${fn:replace(result.mpBusyNum,"-","")}&mpNum=${result.mpNum}' class="btn_go_popup" title="투찰성향보기">
									${fn:substring(result.mpBusyNum, "0", "3")}-${fn:substring(result.mpBusyNum, "3", "5")}-${fn:substring(result.mpBusyNum, "5", "10")}</a>
									<a href="#" class="2024_toochal_report" asm-data='bizNum=${fn:replace(result.mpBusyNum,"-","")}&mpNum=${result.mpNum}'><img src="/resources/front/images/common/mr_analysisCompetitor3.gif" alt="report Button Image" width="90" height="20"></a>
									</td>
									<td class="txt_pad txt_l fb"><a href="#" asm-data='${result.mpNum }' class="search_detail" title="상세보기">${result.mpCName}</a></td>
									<td class="txt_pad">${result.mpPresident }</td>
									<td class="txt_pad txt_l">${result.local1 }</td>
									<td class="txt_pad txt_l">${result.local2}</td>
									<td class="txt_pad txt_l"><%-- ${fn:replace(fn:replace(result.categoryNm,'[',''),']','')}
										<c:set var="license" value="${fn:split(fn:replace(result.mpCKind,'[',''),']')}"/>
										<c:if test="${empty search.searchLicense}">${license[0]}</c:if>
										<c:if test="${not empty search.searchLicense}">
										<c:forEach items="${license}" var="row" varStatus="index">
											<c:if test="${fn:contains(row,search.searchLicense)}">${row}</c:if>
										</c:forEach>
										</c:if> --%>
										${result.mpCKind2}
									</td>
									<td class="txt_pad">${result.mpManagerTel }</td>
									<td class="txt_pad">${result.mpManagerFax }</td>
									<td class="bg txt_c">${result.salesManager2}</td><!-- 2023.07.07 영업팀요청, 회원정보 영업담당자로 표시 -->
									<td class="bg txt_c">
										<c:if test="${not empty result.mpBusyNum2 }">${result.serverSeq eq '4' ? '비드':''}회원
											<c:choose>
												<c:when test="${result.mpStat eq 'Stop'}"><font color="red">(정지)</font></c:when>
												<c:when test="${result.mpStat eq 'Out'}">(탈퇴)</c:when>
												<c:when test="${result.mpStat eq 'Prog'}">(진행)</c:when>
												<c:otherwise>(${result.mpStat})</c:otherwise>
											</c:choose>
										</c:if>
										<c:if test="${empty result.mpStat }">비회원</c:if>
									</td>
								</tr>
							</c:forEach>
							<c:if test="${empty  resultList}">
								<tr><td colspan="11" class="txt_pad">해당 데이터가 없습니다.</td></tr>
							</c:if>
							</tbody>

						</table>

					</div>
					<!--[Table content area end]-->

                <c:if test="${not empty resultList}">
                    <!--[Paging]-->
                    <div id="paging" style="width:500px; padding-top:10px; margin:auto;">
                        <ui:pagination paginationInfo = "${paginationInfo}" type="text" jsFunction="fnGoPage" />
                    </div>
                    <div id="selectPaging" style="width:500px; margin:auto;">
	                    	<input type="number" min="1" max="${paginationInfo.totalPageCount}" style="width:50px;text-align:center" id="selectPagingInput" value="${paginationInfo.currentPageNo}"/>/${paginationInfo.totalPageCount}
	                    	<button type="button" id="selectPagingButton">이동</button>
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
		

		// 선택페이지로 이동
		$('#selectPagingButton').bind('click', function() {
			var maxPage = "${paginationInfo.totalPageCount}";
			var selPage = $("#selectPagingInput").val();
			maxPage = parseInt(maxPage);
			selPage = parseInt(selPage);
			console.log("maxPage,selPage"+maxPage+"/"+selPage);
			if(selPage >= 1 && selPage <= maxPage){
				fnGoPage(selPage);	
			}else{
				alert("페이지 범위를 벗어났습니다.");
			}
			
		});
		
		// 노출 개수 변경
		$('#tempRecordCountPerPage').bind('change', function() {
			
			$('#recordCountPerPage').val($(this).val());
			//alert($('#recordCountPerPage').val());
		});
		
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
		
	    //초기화 버튼 바이딩
	    $('#search_clear').bind('click', function(e) {
	    	e.preventDefault();
	    	
	    	location.href="/admin/member/rivalList2.do";
		});
	    
	    //사업자번호 클릭시 투찰성향 팝업호출
	    
	    $('.btn_go_popup').bind('click', function(e) {
	    	e.preventDefault();
	    	$(this).parent().css("background-color","gray");
			
			var data = $(this).attr('asm-data');
			//var bizNum = ASM.getParameter('bizNum', data);

			//ASM.send('/admin/member/popup/analysisCompetitor.do?bizNum='+bizNum,'post','_blank');
			
			// 권한 관리 팝업 호출
			ASM.open('/admin/member/popup/analysisCompetitor2.do?tabType=btn_all_search&'+data, {
				width : 1100,
				height : 800
			});


		}); 
	    
		// 상세 회원목록
		$('.search_detail').bind('click', function(e) {
			e.preventDefault();
			
			var data = $(this).attr('asm-data');
			
			ASM.ajax.layer({
				url : '/admin/member/rivalModifyView2.do',
				data : {
					mpNum : data,
					pageIndex : $('#pageIndex').val()
				}
			});
		});
		
		// 경쟁사 추가
		$('#goSave').bind('click', function(e) {
			
			e.preventDefault();
			
			ASM.ajax.layer({
				url : '/admin/member/rivalForm2.do',
			});
		});
	    
		
		// 사업장 주소 찾기 버튼 바인딩
		$('.btn_open_bus_zip_code ').bind('click', function(e) {
			e.preventDefault();
			
			ASM.comp.addressPopup({
				oncomplete : function(data) {
					var fullAddr = ''; // 최종 주소 변수
	                var extraAddr = ''; // 조합형 주소 변수

	                // 사용자가 선택한 주소 타입에 따라 해당 주소 값을 가져온다.
	                if (data.userSelectedType === 'R') { // 사용자가 도로명 주소를 선택했을 경우
	                    fullAddr = data.roadAddress;

	                } else { // 사용자가 지번 주소를 선택했을 경우(J)
	                    fullAddr = data.jibunAddress;
	                }

	                // 사용자가 선택한 주소가 도로명 타입일때 조합한다.
	                if(data.userSelectedType === 'R'){
	                    //법정동명이 있을 경우 추가한다.
	                    if(data.bname !== ''){
	                        extraAddr += data.bname;
	                    }
	                    // 건물명이 있을 경우 추가한다.
	                    if(data.buildingName !== ''){
	                        extraAddr += (extraAddr !== '' ? ', ' + data.buildingName : data.buildingName);
	                    }
	                    // 조합형주소의 유무에 따라 양쪽에 괄호를 추가하여 최종 주소를 만든다.
	                    //fullAddr += (extraAddr !== '' ? ' ('+ extraAddr +')' : '');
	                }
	                
					$("#mp_bus_zipcode").val(data.zonecode);
					$("#mp_bus_addr1").val(fullAddr);
					$("#mp_bus_addr2").val(extraAddr);
				}
			});
		});
		
			//2024.03.20 투찰 분석 보고서 기능 추가
	    
	    $('.2024_toochal_report').bind('click', function(e) {
	    	e.preventDefault();
	    	$(this).parent().css("background-color","gray");
			
			var data = $(this).attr('asm-data');
			//var bizNum = ASM.getParameter('bizNum', data);

			//ASM.send('/admin/member/popup/analysisCompetitor.do?bizNum='+bizNum,'post','_blank');
			
			// 투찰 분석 보고서
			ASM.open('/admin/member/popup/analysisCompetitor3.do?'+data, {
				width : 1040,
				height : 800
			}); 
			
			/* var toochalUrl = '/admin/member/popup/analysisCompetitor3.do?'+data;
			
			window.open(toochalUrl,'_popup','width=800,height=800');
 */

		}); 

	}); 

	//page이동
	function fnGoPage(pageIndex){
	//alert($('select[name=recordCountPerPage]').val());
		$('#pageIndex').val(pageIndex);
		$('#searchForm').submit();
	}
	
	
	//상세보기화면 이동
	function fnDetailView(mpNum){
		$("#mpNum").val(mpNum);
		$('#searchForm').attr("action","/admin/member/rivalModifyView.do");
		$('#searchForm').submit();
	}
	
	
</script>

</body>
</html>
