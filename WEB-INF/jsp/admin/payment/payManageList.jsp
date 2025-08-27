<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/WEB-INF/jsp/common/layout/includeCommon.jsp" %>
<%--
/**
 * 
 * 결제관리목록
 * 낙찰현황의 데이터를 기본으로 한다. 
 * @author yeomisuk
 * @since 2014. 9. 15.
 * @version 1.0
 * @see
 * <pre>
 *  == 개정이력(Modification Information) ==
 *   
 *   수정일      수정자           수정내용
 *  -------    --------    ---------------------------
 *   2014. 9. 15.  yeomisuk          최초 생성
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

			<form name="searchForm" id="searchForm" action="/admin/payment/payManageList.do" method="post">
			<input type="hidden" name="pageIndex" id="pageIndex" value="${paginationInfo.currentPageNo}" />
			<input type="hidden" name="seq" id="seq" />
			<input type="hidden" name="statusVal" id="statusVal"/>
			<input type="hidden" name="excelYn" id="excelYn" />
			
            <!--[Search area]-->
            <div class="search_box">

                <div style="margin-bottom:10px;">
                	<label for="searchLocal1">지역:</label>
                   <select name="searchLocal1" id="searchLocal1" onchange="fnGoPage(1);">
                        <option value="" label="-전체-" />
                        <c:forEach var="local1" items="${local1List}" varStatus="status">
                            <option value="${local1.local1}" label="${local1.local1}" <c:if test="${local1.local1 == search.searchLocal1}"> selected</c:if> />
                        </c:forEach>
                    </select>
                   <select name="searchLocal2" id="searchLocal2" onchange="fnGoPage(1);">
                        <option value="" label="-관내선택-"/>
                        <c:forEach var="local2" items="${local2List}" varStatus="status">
                            <option value="${local2.local2}" label="${local2.local2}" <c:if test="${local2.local2 == search.searchLocal2}"> selected</c:if> />
                        </c:forEach>
                    </select>
					
                  	<label for="searchSalesManagerIdx">영업담당자:</label>
                    <select name="searchSalesManagerIdx" id="searchSalesManagerIdx" onchange="fnGoPage(1);" <c:if test="${adminStaff.partNum eq '12' && adminStaff.idNum ne '0809'}">disabled="disabled"</c:if>>
                        <option value="" label="-선택-" />
                        <c:forEach var="analysisManager" items="${businessManagerList}" varStatus="status">
                            <option value="${analysisManager.idx}" label="${analysisManager.name}" <c:if test="${analysisManager.idx == search.searchSalesManagerIdx}"> selected</c:if> />
                        </c:forEach>
                    </select>
                    
                   	<label for="searchBidinManagerIdx">분석담당자:</label>
                    <select name="searchBidinManagerIdx" id="searchBidinManagerIdx" onchange="fnGoPage(1);">
                        <option value="" label="-선택-" />
                        <c:forEach var="analysisManager" items="${analysisManagerList}" varStatus="status">
                            <option value="${analysisManager.idx}" label="${analysisManager.name}" <c:if test="${analysisManager.idx == search.searchBidinManagerIdx}"> selected</c:if> />
                        </c:forEach>
                    </select>
                    <c:set var="searchNaStatusList" value=""/>
                    <c:forEach var="result" items="${search.searchNaStatus}" varStatus="status">
                        <c:set var="searchNaStatusList" value="${searchNaStatusList} ${result}"/>
                    </c:forEach>
                    
                    [
                    <label for="searchNaStatus">완료여부:</label>
                    <input type="checkbox" name="searchNaStatus" ${fn:contains(searchNaStatusList,'0') ? "checked":""} value="0" />미완료
                    <input type="checkbox" name="searchNaStatus" ${fn:contains(searchNaStatusList,'1') ? "checked":""} value="1" />입금완료
					<input type="checkbox" name="searchNaStatus" ${fn:contains(searchNaStatusList,'2') ? "checked":""} value="2" />법)입금완료
					<input type="checkbox" name="searchNaStatus" ${fn:contains(searchNaStatusList,'3') ? "checked":""} value="3" />법조치
					<input type="checkbox" name="searchNaStatus" ${fn:contains(searchNaStatusList,'4') ? "checked":""} value="4" />공사포기
					<input type="checkbox" name="searchNaStatus" ${fn:contains(searchNaStatusList,'5') ? "checked":""} value="5" />수금불가						
                    ]                                                                             
                    <label for="searchMpKindType"> 업태:</label>
                    <select id="searchMpKindType" name="searchMpKindType" onchange="fnGoPage(1);">
                       <option value="" label="-선택-" />
                        <c:forEach var="list" items="${clientKindTypelList}" varStatus="status">
                            <option value="${list.code }" label="${list.name }" <c:if test="${list.code == search.searchMpKindType}"> selected</c:if> />
                        </c:forEach>
                    </select>
                    <select name="license" id="license" style="width:80px" onchange="fnGoPage(1);">
                        <option value="" label="=업종=" />
                        <c:forEach var="license" items="${licenseList}" varStatus="status">
                            <option value="${license.code}" label="${license.category}" <c:if test="${license.code == search.license}"> selected</c:if> ${(4999>=license.code and license.code >= 4989) or (6203>=license.code and license.code >=6201) ? 'style="color:red"':''}/>
                        </c:forEach>
                    </select>
                    </div>
                    <div>

                   	<%-- <label for="searchMpStat">상태:</label>
                    <select id="searchMpStat" name="searchMpStat" onchange="fnGoPage(1);">
                       <option value="" label="-선택-" />
                        <c:forEach var="list" items="${clientStatusList}" varStatus="status">
                            <option value="${list.code }" label="${list.name }" <c:if test="${list.code == search.searchMpStat}"> selected</c:if> />
                        </c:forEach>
                    </select> --%>
                    <label for="serverSeq"> 사용사이트:</label>
                    <select name="serverSeq" id="serverSeq" style="width:80px" onchange="fnGoPage(1);">
                        <option value="" label="-선택-" />
                        <option value="1" ${search.serverSeq eq '1' ? "selected":""}>미래입찰연구소</option>
						<option value="4" ${search.serverSeq eq '4' ? "selected":""}>비드컨트롤</option>
                    </select>
                    <label for="searchStartDay">낙찰일:</label>
                    <input name="searchStartDay" id="searchStartDay" type="text" style="width:80px;" class="clendar" value="${search.searchStartDay }"/>
                    ~<input name="searchEndDay" id="searchEndDay" type="text" style="width:80px;" class="clendar" value="${search.searchEndDay }"/>
                    &nbsp;&nbsp;[ 재가입 업체 : <input type="checkbox" name="reCheck" id="reCheck" value="Y" <c:if test="${search.reCheck eq 'Y'}">checked</c:if> /> ]&nbsp;&nbsp;
                    검색어:<select name="searchType" id="searchType" style="width:100px">
                    	<option value="">-선택-</option>
                        <option value="mp_c_name" <c:if test="${empty search.searchType or search.searchType == 'mp_c_name' }"> selected</c:if> >업체명</option>
                        <option value="mp_president" <c:if test="${search.searchType == 'mp_president' }"> selected</c:if> >대표자명</option>
                        <option value="mp_busy_num" <c:if test="${search.searchType == 'mp_busy_num' }"> selected</c:if> >사업자번호</option>
                        <option value="notice_number" <c:if test="${search.searchType == 'notice_number' }"> selected</c:if> >낙찰공고번호</option>
                    </select>
                    <input name="searchKeyword" id="searchKeyword" style="width:80;ime-mode:active;" value="${search.searchKeyword}"/> 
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
	                    <span>
	                    <c:set var="totalReceiveAmt" value="0"/>
	                    <c:forEach items="${list2}" var="result" varStatus="status">
	                    <c:set var="receiveAmt" value="${empty result.receiveAmt ? result.successBidAmt+result.successBidAmtVat:result.receiveAmt}"/>
	                    <c:set var="totalReceiveAmt" value="${totalReceiveAmt+receiveAmt}"/>
	                    </c:forEach>
	                    (총 미수금 : <fmt:formatNumber value="${totalReceiveAmt}" type="number"/>)
	                    </span>
						</div>
						<div class="fr" style="margin-bottom:10px; padding-right:10px;">
							<webcmm:combo items="${recordCountPerPageList }" type="select" name="recordCountPerPage" selected="${search.recordCountPerPage }" onchange="fnGoPage(1);"/>
							<a href="#" class="btn27 btnGray27 btn_excel_download"><span>엑셀저장</span></a>
						</div>
						
						<div class="clear"></div>
						<table class="table01" style="width:100%;" id="result_list">
							<colgroup>
								<col style="width:40px;"/>
								
								<col style="width:110px;"/>
								<col style="width:60px;"/>
								<col style="width:60px;"/>
								<col style="width:70px;"/>
								
								<col style="width:62px;"/>
								<col style="width:auto;"/>
								<col style="width:90px;"/>
								
								<col style="width:40px;;"/>
								<col style="width:80px;"/>
								
								<col style="width:62px;"/>
								<col style="width:auto;"/>
								
								<col style="width:62px;"/>
								<col style="width:62px;"/>
								<col style="width:62px;"/>
								
								<col style="width:auto;"/>
								<col style="width:65px;"/>
								<col style="width:70px;"/>
							</colgroup>
						
							<caption>
								고객목록
							</caption>
							<thead>
						
								<tr>
									<th rowspan="2">번호</th>
									<th colspan="4">업체업무담당자</th>
									<th colspan="3">공고현황 및 낙찰결과</th>
									<th colspan="2">성공보수<br/>(VAT포함)</th>
									<th colspan="2">결제관리</th>
									<th colspan="3">공문발송 및 계산서발송</th>
									<th rowspan="2">미수금</th>
									<th rowspan="2">수금<br/>담당자</th>
									<th rowspan="2">완료<br/>여부</th>
								</tr>
							  
								<tr>
									<th>업체명</th>
									<th>대표자</th>
									<th>영업자</th>
									<th>분석자</th>
									
									<th>접수일자<br/>(낙찰일)</th>
									<th>공고번호</th>
									<th>낙찰금액</th>
									
									<th>요율</th>
									<th>금액</th>
									
									<th>수금일</th>
									<th>수금액</th>
									<th>낙찰공문</th>
									<th>성공보수</th>
									<th>계산서발송</th>
								</tr>
							</thead>

							<tbody>
							<c:forEach items="${resultList}" var="result" varStatus="status">
								<tr <c:if test="${result.percentYn eq 'Y'}">style="background-color: #FFBB00"</c:if>>
									<td class="txt_pad" data="${result.seq}" <c:if test="${result.serverSeq eq '4'}">style="background-color: #FFB2D9"</c:if>><asm.egov:pageItemNumber paginationInfo="${paginationInfo }" index="${status.index }" /></td>
									
									<td class="txt_pad txt_l fb link_company_name" data="${result.seq}" style="cursor: pointer;" >${result.companyName }</td>
									<td class="txt_pad txt_l" data="${result.seq}">${result.mpPresident}</td>
									<td class="txt_pad txt_l" data="${result.seq}">${result.mpBidinManager}</td>
									<td class="txt_pad" data="${result.seq}">${result.bidManager }
									<c:if test="${(adminStaff.idNum eq '0927' or adminStaff.idNum eq '0879' or adminStaff.idNum eq '0873') and (!empty result.myboxNum)}">
									<font color="red">√</font>
									<c:if test="${adminStaff.idNum eq '0927'}">${result.caseCode}</c:if>
									</c:if>
									</td>
									
									<td class="txt_pad" data="${result.seq}"><fmt:formatDate pattern="yy/MM/dd"  value="${result.nakchalDate}" /></td>
									<td class="txt_pad fb link_notice" data="${result.keyBaseTable}" style="cursor: pointer;">${result.noticeNumber}</td>
									<td class="txt_pad txt_r" data="${result.seq}"><fmt:formatNumber value="${result.nakchalPrice}" type="number"/></td>
									
									<td class="txt_pad" data="${result.seq}" title="${result.pstatus}">${result.bidper}%<c:if test="${!empty result.pstatus}"><br/>(${result.pstatus})</c:if></td>
									<td class="txt_pad txt_r" data="${result.seq}"><fmt:formatNumber value="${result.successBidAmt+result.successBidAmtVat}" pattern="#,##0" type="number"/></td>
									
									<td class="txt_pad" data="${result.seq}">
									<c:forTokens items="${result.accountDateStr}" delims="|" var="dateStr">
										<p>${dateStr}</p>									
									</c:forTokens>
									</td>
									<td class="txt_pad" data="${result.seq}">
									<c:forTokens items="${result.accountAmtStr}" delims="|" var="amtStr">
										<p><fmt:formatNumber value="${amtStr}" type="number"/></p>									
									</c:forTokens>
									</td>
									<td class="txt_pad" data="${result.seq}"><fmt:formatDate pattern="yy/MM/dd"  value="${result.noticeDate}" /></td>
									<td class="txt_pad" data="${result.seq}"><fmt:formatDate pattern="yy/MM/dd"  value="${result.payDate}" /></td>
									<td class="txt_pad" data="${result.seq}"><fmt:formatDate pattern="yy/MM/dd"  value="${result.billDate}" /></td>
									<td class="txt_pad" data="${result.seq}"><fmt:formatNumber value="${empty result.receiveAmt ? result.successBidAmt+result.successBidAmtVat:result.receiveAmt}" type="number"/></td>
									<td class="txt_pad" data="${result.seq}">
									<c:forTokens items="${result.receiveAdminStr}" delims="|" var="adminStr">
										<p>${adminStr}</p>									
									</c:forTokens>
									</td>
									<td class="txt_pad" data="${result.seq}">
										<select name="status${result.seq}" style="width:60px" onchange="fnStatesUpdate('${result.seq}')">
										    <option value="0" ${result.status eq '0' ? "selected":"" }>미완료</option>
											<option value="1" ${result.status eq '1' ? "selected":"" }>입금완료</option>
											<option value="2" ${result.status eq '2' ? "selected":"" }>법)입금완료</option>
											<option value="3" ${result.status eq '3' ? "selected":"" }>법조치</option>
											<option value="4" ${result.status eq '4' ? "selected":"" }>공사포기</option>
											<option value="5" ${result.status eq '5' ? "selected":"" }>수금불가</option>							
										</select>
									</td>
								</tr>
							</c:forEach>
							<c:if test="${empty resultList}">
								<tr><td colspan="18" class="txt_pad">해당 데이터가 없습니다.</td></tr>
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

<script type="text/javascript">
	$(document).ready( function() {
		//달력
		ASM.comp.calendar($("#searchStartDay, #searchEndDay"),{showOn: "both"});
	    $("img.ui-datepicker-trigger").attr("style","margin-left:5px; vertical-align:middle; cursor:pointer;"); //이미지버튼 style적용
		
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
		
		//업체명 클릭시 상세보기화면 이동
		$('.link_company_name').bind('click', function(e) {
			$("#seq").val( $(this).attr('data'));
			$('#searchForm').attr("action","/admin/payment/payManageDetail.do");
			$('#searchForm').submit();
		});
		
		// 엑셀 다운로드 버튼 바인딩
		$('.btn_excel_download').bind('click', function(e) {
			e.preventDefault();
			$('#excelYn').val('Y');
			$('#searchForm').submit();
		});
		
		//공고명 클릭시 상세보기화면 이동
		$('.link_notice').bind('click', function(e) {

			// 공고 상세 이동
			AdminLink.announcementBiddingDetail($(this).attr('data'));
			
		});
		
	});

	//page이동
	function fnGoPage(pageIndex){
		$('#excelYn').val('N');
		$('#pageIndex').val(pageIndex);
		$('#searchForm').submit();
	}
	
	function fnStatesUpdate(index){
		$("#statusVal").val($("select[name=status"+index+"]").val());
		$("#seq").val(index);

		ASM.ajax.post('/admin/payment/payManageUpdate.json', {
			formSelector : '#searchForm',
			before : function() {
				return confirm('저장하시겠습니까?');
			},
			success : function(data, processResult) {
				$("#seq").val("");
			},
			fail : function(data, processResult) {
				$("#seq").val("");
				console.log(data);
			}
		});
	}

	
</script>

</body>
</html>
