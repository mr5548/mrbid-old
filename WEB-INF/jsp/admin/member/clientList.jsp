<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/WEB-INF/jsp/common/layout/includeCommon.jsp" %>
<%--
/**
 * 관리자 회원승인된 고객관리 목록 & 회원신청관리 목록
 * 조회조건 mp_pay에 데이터 분기.
 * 종료일 구간별로 표현방법 다름 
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
<jsp:useBean id="now" class="java.util.Date" />
<fmt:formatDate value="${now}" pattern="yyyy-MM-dd" var="today" />  
<%--
' oncontextmenu="return false"  ==>  마우스 오른쪽 기능 - 메뉴창 막기
' onselectstart="return false" ==>  왼쪽 마우스 문자 드래그 막기
' ondragstart="return false"  ==>  왼쪽 마우스로 이미지 드래그복사 막기
' onkeydown="return false"  == >  키보드 단축키 복사(Ctrl + C) 막기
--%>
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

			<form name="searchForm" id="searchForm" action="/admin/member/${approved}/clientList.do" method="post">
			<input type="hidden" name="pageIndex" id="pageIndex" value="${paginationInfo.currentPageNo}" />
			<input type="hidden" name="pageIndexMax" id="pageIndexMax" value="${paginationInfo.totalPageCount }" />
			<input type="hidden" name="isStaff" id="isStaff" value="Y" />
			<input type="hidden" name="mpNum" id="mpNum"/>
			<input type="hidden" name="searchMpPay" id="searchMpPay" value="${search.searchMpPay}"/>
			<input type="hidden" name="excelYn" id="excelYn"/>
			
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
                        <c:forEach var="analysisManager" items="${staffList}" varStatus="status">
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

                   	<label for="searchMpLevel">가입목적(요금제):</label>
                    <select id="searchMpLevel" name="searchMpLevel" onchange="fnGoPage(1);">
                    	<option value="" label="-선택-" />
                        <c:forEach var="list" items="${clientLevelList}" varStatus="status">
                        <option value="${list.code }" label="${adminStaff.serverSeq eq '4' and list.name eq '분석서비스'? '프리미엄': list.name}" <c:if test="${list.code == search.searchMpLevel}"> selected</c:if> />
                        </c:forEach>
                        <option value="낙찰서비스" label="낙찰서비스" <c:if test="${'낙찰서비스' == search.searchMpLevel}"> selected</c:if> />
                    </select>
                   	<label for="searchMpStat">상태:</label>
                    <select id="searchMpStat" name="searchMpStat" onchange="fnGoPage(1);">
                       <option value="" label="-선택-" />
                        <c:forEach var="list" items="${clientStatusList}" varStatus="status">
                            <option value="${list.code }" label="${list.name }" <c:if test="${list.code == search.searchMpStat}"> selected</c:if> />
                        </c:forEach>
                       </select>
                       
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
                    <label for="serverSeq"> 사용사이트:</label>
                    <select name="serverSeq" id="serverSeq" style="width:80px" onchange="fnGoPage(1);">
                        <option value="" label="-선택-" />
                        <option value="1" ${search.serverSeq eq '1' ? "selected":""}>미래입찰연구소</option>
						<option value="4" ${search.serverSeq eq '4' ? "selected":""}>비드컨트롤</option>
                    </select>
                </div>

                <div style="margin-bottom:10px;">
					 관리자 (정지)업체 : <input type="checkbox" name="adminCheck" id="adminCheck" value="Y" <c:if test="${search.adminCheck eq 'Y'}">checked</c:if> onchange="fnGoPage(1);" <c:if test="${adminStaff.partNum ne '12'}">disabled="disabled"</c:if>> ]&nbsp;&nbsp;[ 재가입 업체 : <input type="checkbox" name="reCheck" id="reCheck" value="Y" <c:if test="${search.reCheck eq 'Y'}">checked</c:if> /> ]
                    &nbsp;&nbsp;마지막 로그인:<c:set var = "now" value = "<%=new java.util.Date() %>" />
					<fmt:formatDate pattern = "yyyy" value="${now}" var="preYear"/>
					<select name="lastYear">
					<option value="">선택</option>
					<option value="${preYear}" ${search.lastYear eq preYear ? "selected":""}>${preYear}</option>
					<c:forEach var="yearIndex" begin="1" end="10" step="1">
						<option value="<c:out value='${preYear-yearIndex}'/>" ${search.lastYear eq preYear-yearIndex ? "selected":""}>${preYear-yearIndex}</option>
					</c:forEach>
					</select>
                  	[<label for="">무정전 : </label>
					<input type="checkbox" name="check1_yn" value="Y" <c:if test="${search.check1_yn eq 'Y'}">checked="checked"</c:if>/>]
					[<label for="">지중배전 : </label>
					<input type="checkbox" name="check3_yn" value="Y" <c:if test="${search.check3_yn eq 'Y'}">checked="checked"</c:if>/>]
					[<label for="">고압가능 : </label>
					<input type="checkbox" name="check2_yn" value="Y" <c:if test="${search.check2_yn eq 'Y'}">checked="checked"</c:if>/>]
					[<label for="">지중가능 : </label>
					<input type="checkbox" name="check4_yn" value="Y" <c:if test="${search.check4_yn eq 'Y'}">checked="checked"</c:if>/>]
					<label for="">도내/관내 : </label>
					<select name="check56">
					<option value="">선택</option>
					<option value="56" ${search.check56 eq '56' ? "selected":""} >모두</option>
					<option value="5" ${search.check56 eq '5' ? "selected":""}>도내만</option>
					<option value="6" ${search.check56 eq '6' ? "selected":""}>관내만</option>
					</select>
                </div>
                <div>
              		 가입일 :<input name="searchStartDay" id="searchStartDay" type="text" style="width:80px;" readonly="readonly" class="clendar" value="${search.searchStartDay }"/>
						~
						<input name="searchEndDay" id="searchEndDay" type="text" style="width:80px;" readonly="readonly" class="clendar" value="${search.searchEndDay }"/>
					&nbsp; 
              		  검색어:<select name="searchType" id="searchType" style="width:100px">
                    	<option value="">-선택-</option>
                        <option value="mp_id" <c:if test="${search.searchType == 'mp_id' }"> selected</c:if> >아이디</option>
                        <option value="mp_c_name" <c:if test="${empty search.searchType or search.searchType == 'mp_c_name' }"> selected</c:if> >업체명</option>
                        <option value="mp_president" <c:if test="${search.searchType == 'mp_president' }"> selected</c:if> >대표자명</option>
                        <option value="mp_president_hp" <c:if test="${search.searchType == 'mp_president_hp' }"> selected</c:if> >대표자HP</option>
                        <option value="mp_busy_num" <c:if test="${search.searchType == 'mp_busy_num' }"> selected</c:if> >사업자번호</option>
                        <option value="mp_c_kind_type" <c:if test="${search.searchType == 'mp_c_kind_type' }"> selected</c:if> >업태</option>
                        <option value="mp_manager_tel" <c:if test="${search.searchType == 'mp_manager_tel' }"> selected</c:if> >전화번호</option>
                        <option value="mp_manager_fax" <c:if test="${search.searchType == 'mp_manager_fax' }"> selected</c:if> >fax</option>
                        <option value="mp_manager_hp" <c:if test="${search.searchType == 'mp_manager_hp' }"> selected</c:if> >담당자HP</option>
                    </select>
                    <input name="searchKeyword" id="searchKeyword" style="width:80;ime-mode:active;" value="${search.searchKeyword}"/>

                    <span><a href="#" id="search_btn"><img src="${resourcePrefix}/images/common/an_btn_search.gif" align="absmiddle" alt="검색"/></a></span>
                </div>
            </div>
            <!--[Search area end]-->
			            
			<!--[Content area]-->
			<c:choose>
			<c:when test="${adminStaff.idx eq '210'}">
			<div class="cont_box">
				권한이 없습니다.
			</div>
			</c:when>
			<c:otherwise>
			
			<div class="cont_box">
					<!--[Table content area]-->
					<div class="table_box">

						<div class="fb fl" style="margin-bottom:10px; padding-left:10px;">
	                    <span>총 ${paginationInfo.totalRecordCount} 건</span>
						</div>
						
						<div class="fr" style="margin-bottom:10px; padding-right:10px;">
		                  	 <span class="fb">  종료예정일:   </span>
		                     <select id="searchSoon" name="searchSoon" onchange="fnGoPage(1);">
		                     	<option value="" label="-선택-" />
		                     	<option value="1" <c:if test="${search.searchSoon == 1}">selected="selected"</c:if>>1일전</option>
		                     	<option value="7" <c:if test="${search.searchSoon == 7}">selected="selected"</c:if>>7일전</option>
		                     	<option value="20" <c:if test="${search.searchSoon == 20}">selected="selected"</c:if>>20일전</option>
		                     </select>
							<webcmm:combo items="${recordCountPerPageList }" type="select" name="recordCountPerPage" selected="${search.recordCountPerPage }" onchange="fnGoPage(1);"/>
						
							<a href="#" class="btn27 btnGray27" id="search_clear"><span>초기화</span></a>
							<a href="#" class="btn27 btnGray27 front_login2"><span>회원가입</span></a>
							<c:if test="${adminStaff.idx eq '227' or adminStaff.partNum eq 2 or adminStaff.partNum eq 13}">
							<a href="#" class="btn27 btnRed27 search_excel"><span>Excel저장</span></a>
							</c:if>
							<%--
							<c:if test="${approved eq 'approved'}">
							<a href="#" class="btn27 btnGray27" id="search_end_client"><span>종료예정업체</span></a>
							</c:if>
							 --%>
						</div>
						<div class="clear"></div>
						<table class="table01" width="100%">
							<colgroup>
								<col style="width:50px;"/>
								<col style="width:auto;"/>
								<col style="width:auto;"/>
								<col style="width:30px;"/>
								<col style="width:30px;"/>
								<col style="width:50px;"/>
								<col style="width:50px;"/>
								<col style="width:auto;"/>
								<col style="width:auto;"/>
								<col style="width:auto;"/>
								<col style="width:95px;"/>
								<col style="width:auto;"/>
								<col style="width:85px;"/>
								<col style="width:85px;"/>
								<col style="width:50px;"/>
								<col style="width:85px;"/>
								<col style="width:40px;"/>
							</colgroup>
							<caption> 고객목록 </caption>
							<thead>
								<tr>
									<th scope="col">번호</th>
									<th scope="col">아이디<br/>/비밀번호</th>
									<th scope="col">업체명</th>
									<!-- <th scope="col">진행</th> -->
									<th scope="col">도내</th>
									<th scope="col">관내</th>
									<th scope="col">재진행</th>
									<th scope="col" title="최근한달전부터 전일까지"><!-- 로그인 -->투찰율</th>
									<th scope="col">대표자명</th>
									<th scope="col">면허</th>
									<th scope="col">지역</th>
									<th scope="col">담당자<br/>(영/분)</th>
<!-- 									<th scope="col">업태</th> -->
									<th scope="col">전화</th>
									<th scope="col">FAX</th>
									<th scope="col">가입일</th>
									<th scope="col">종료일</th>
									<th scope="col">마지막</th>
									<th scope="col" class="bg">상태</th>
								</tr>
							</thead>

							<tbody>
							<c:forEach items="${resultList}" var="result" varStatus="status">
								<c:if test ="${result.mpId != '1'}">
								<tr <c:if test="${result.serverSeq eq '4' and result.mpLevel eq '낙찰서비스'}">style="background-color: #FFB2D9"</c:if> <c:if test="${result.serverSeq eq '4' and result.mpLevel eq '분석서비스'}">style="background-color: lightgreen"</c:if> <c:if test="${result.serverSeq eq '4' and result.mpLevel eq '유료'}">style="background-color: #ABF200"</c:if>>
									<td class="txt_pad"><asm.egov:pageItemNumber paginationInfo="${paginationInfo }" index="${status.index }" /></td>
									<td class="txt_pad" title="상세보기이동"><a href="javascript:fnDetailView(${result.mpNum})" class='fb' title="상세보기이동">${result.mpId}<br/>(${result.mpPw})</a></td>
									<td class="txt_pad txt_l fb">
									<%-- <c:choose>
										<c:when test="${adminStaff.serverSeq eq result.serverSeq}">
										<a href="#" class="front_login" asm-data="mpNum=${result.mpNum}">${result.mpCName}</a>
										</c:when>
										<c:otherwise>${result.mpCName}</c:otherwise>
									</c:choose> --%>
									<a href="#" class="front_login" asm-data="mpNum=${result.mpNum}&serverSeq=${result.serverSeq}">${result.mpCName}</a>
									</td>
									<%-- <td class="txt_pad fb"><c:if test="${result.mpStat ne 'Prog' and result.mpBusyNumCnt>0}"><font color="red">O</font></c:if></td> --%>
									<td class="txt_pad fb"><c:if test="${result.check5Yn eq 'Y'}"><font color="red">O</font></c:if></td>
									<td class="txt_pad fb"><c:if test="${result.check6Yn eq 'Y'}"><font color="red">O</font></c:if></td>
									<td class="txt_pad">${result.countR}</td>
									<td class="txt_pad"><%-- ${result.mpLoginNum } --%>${result.tRate}</td>
									<td class="txt_pad txt_l">${result.mpPresident }</td>
									<td class="txt_pad">${result.licenseInfo}</td>
									<td class="txt_pad">${result.sido }</td>
									<td class="txt_pad">${result.salesManager }<br/>${result.bidinManager }</td>
<%-- 									<td class="txt_pad">${result.mpCKindType }</td> --%>
									<td class="txt_pad">${result.telephone }</td>
									<td class="txt_pad">${result.fax }</td>
									<td class="txt_pad">${fn:split(result.fDate,' ')[0]}</td>
									<td class="txt_pad">
										<c:choose>
											<c:when test="${result.dday >= 0 }">
												<c:choose>
													<c:when test="${result.dday < 31 }"><span class="red">${result.dday}</span></c:when>
													<c:when test="${result.dday >365 }"><span class="green">${result.dday}</span></c:when>
													<c:when test="${result.dday > 30 }"><span class="fb">${result.dday}</span></c:when>
													<c:otherwise>${result.dday}</c:otherwise>
												</c:choose>
											</c:when>
											<c:otherwise>${result.mpEndTime }</c:otherwise>
										</c:choose>
									</td>
									<td class="txt_pad <c:if test="${today <= result.mpLLogin }">blue</c:if>">${result.mpLLogin }</td>
									<td class="bg">
										<c:choose>
											<c:when test="${result.mpStat eq 'Prog' }">진행</c:when>
											<c:when test="${result.mpStat eq 'Stop' }">정지</c:when>
											<c:when test="${result.mpStat eq 'Fire' }">해지</c:when>
											<c:when test="${result.mpStat eq 'End' }">종료</c:when>
											<c:when test="${result.mpStat eq 'Out' }">탈퇴</c:when>
											<c:when test="${result.mpStat eq 'SP' }">특수회원</c:when>
											<c:otherwise></c:otherwise>
										</c:choose>
										<c:if test="${result.closure eq 'Y'}">
										<br/><font color="red">(폐업)</font>
										</c:if>
									</td>
								</tr>
								</c:if>
							</c:forEach>
							<c:if test="${empty  resultList}">
								<tr><td colspan="14" class="txt_pad">해당 데이터가 없습니다.</td></tr>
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
                    <div id="selectPaging" style="width:350px; margin:auto;">
	                    	<input type="number" min="1" max="${paginationInfo.totalPageCount}" style="width:50px;text-align:center" id="selectPagingInput" value="${paginationInfo.currentPageNo}"/>/${paginationInfo.totalPageCount}
	                    	<button type="button" id="selectPagingButton">이동</button>
                    </div>            
                    <!--[Paging end]-->
                </c:if>

            </div>
            </c:otherwise>
			</c:choose>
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
	    //종료예정업체조회
	    $('#search_end_client').bind('click', function(e) {
	    	e.preventDefault();
	    	location.href="/admin/member/${approved}/soonClosingClientList";
		});
	    //초기화
	    $('#search_clear').bind('click', function(e) {
	    	e.preventDefault();
	    	location.href="/admin/member/${approved}/clientList.do";
		});
	    
	    //excel download
	    $('.search_excel').bind('click', function(e) {
	    	e.preventDefault();
	    	
	    	$('#excelYn').val('Y');
	    	
	    	fnGoPage(1);
		});
	    
	    $('.front_login').bind('click', function(e) {
	    	e.preventDefault();

	    	var data = $(this).attr('asm-data');
			var mpNum = ASM.getParameter('mpNum', data);
			var serverSeq = ASM.getParameter('serverSeq', data);
			
			//main
			AdminFrontLink.loginServer('/main.do',mpNum,serverSeq);
	    });
	    
	    $('.front_login2').bind('click', function(e) {
	    	e.preventDefault();

	    	var data = $(this).attr('asm-data');
	    	var mpNum = ASM.getParameter('mpNum', data);
	    	
			//main
			AdminFrontLink.login('/join/intro.do',mpNum);
	    });
	});
	
	//page이동
	function fnGoPage(pageIndex){
		$('#pageIndex').val(pageIndex);
		$('#searchForm').submit();
	}
	
	//상세보기화면 이동
	function fnDetailView(mpNum){
		$("#mpNum").val(mpNum);
		$('#searchForm').attr("action","/admin/member/${approved}/clientDetail.do");
		$('#searchForm').submit();
	}
	
</script>

</body>
</html>
