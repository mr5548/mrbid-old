<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/WEB-INF/jsp/common/layout/includeCommon.jsp" %>

<%--
/**
 * 관리자 회원승인된 고객관리 목록 & 회원신청관리 목록
 * 조회조건 mp_pay에 데이터 분기.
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
 *   2015.10. 05   PHJ		포인트조회 추가(기존 asp버전 참조)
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

			<form name="searchForm" id="searchForm" action="/admin/member/${approved}/clientList.do" method="post">
				<input type="hidden" name="pageIndex" id="pageIndex" value="${search.pageIndex }" />
				<input type="hidden" name="isStaff" id="isStaff" value="Y" />
				<input type="hidden" name="searchMpPay" id="searchMpPay" value="${search.searchMpPay}" />
				<input type="hidden" name="searchLocal1" id="searchLocal1" value="${search.searchLocal1}" />
				<input type="hidden" name="searchLocal2" id="searchLocal2" value="${search.searchLocal2}" />
				<input type="hidden" name="searchSalesManagerIdx" id="searchSalesManagerIdx" value="${search.searchSalesManagerIdx}" />
				<input type="hidden" name="searchBidinManagerIdx" id="searchBidinManagerIdx" value="${search.searchBidinManagerIdx}" />
				<input type="hidden" name="searchMpLevel" id="searchMpLevel" value="${search.searchMpLevel}" />
				<input type="hidden" name="searchMpStat" id="searchMpStat" value="${search.searchMpStat}" />
				<input type="hidden" name="searchMpKindType" id="searchMpKindType" value="${search.searchMpKindType}" />
				<input type="hidden" name="license" id="license" value="${search.license}" />
				<input type="hidden" name="searchStartDay" id="searchStartDay" value="${search.searchStartDay}" />
				<input type="hidden" name="searchEndDay" id="searchEndDay" value="${search.searchEndDay}" />
				<input type="hidden" name="searchType" id="searchType" value="${search.searchType}" />
				<input type="hidden" name="searchKeyword" id="searchKeyword" value="${search.searchKeyword}" />
				<input type="hidden" name="mpNum" id="mpNum" value="${search.mpNum}" />
				<input type="hidden" name="mpBusyNum" value="${result.mpBusyNum}"/>
				<input type="hidden" name="mpPresident" value="${result.mpPresident}"/>
				<input type="hidden" name="mpCName" value="${result.mpCName}"/>
				<input type="hidden" name="mpStat" value="${result.mpStat}"/>
			

			<!--[Content area]-->
			<div class="cont_box">
				<!--[Table content area]-->
					<div class="table_box">
						<div class="fr" style="margin-bottom:10px; padding-right:10px;">
						    <c:if test="${adminStaff.partNum ne 12}">
							<a href="#" class="btn27 btnRed27" id="modify_btn"><span>수정</span></a>
							</c:if>
							<a href="#" class="btn27 btnGray27" id="list_btn"><span>목록</span></a>
						</div>
						<div style="margin-bottom:10px;">
							<table width="100%" class="table06">
								<caption>
									목록
								</caption>

								<tbody>
									<tr>
										<td class="tbg"  width="100px;">아이디</td>
										<td>${result.mpId} </td>
										<td class="tbg"  width="100px;">비밀번호</td>
										<td>${result.mpPw} </td>
										<td class="tbg" width="100px;">가입일</td>
										<td>${result.fDate}</td>
										<td class="tbg" width="100px;">서비스종료일</td>
										<td>${result.mpEndTime}</td>
									</tr>
									<tr>
										<td class="tbg">회원사명</td>
										<td colspan="3">${result.mpCName}</td>
										<td class="tbg">사업자번호</td>
										<td>${result.mpBusyNum}</td>
										<td class="tbg">대표자</td>
										<td>${result.mpPresident}</td>
									</tr>
									<tr>
										<td class="tbg">대표자핸드폰</td>
										<td>${result.mpPresidentHp}</td>
										<td class="tbg">전화</td>
										<td>${result.mpPTel}</td>
										<td class="tbg">팩스</td>
										<td>${result.mpManagerFax}</td>
										<td class="tbg">VIP사용일</td>
										<td>${result.vipEndTime}</td>
									</tr>
									<c:choose>
									<c:when test="${result.serverSeq eq '4'}">
									<tr>
										<td class="tbg">사업장주소</td>
										<td colspan="3">${result.mpBusZipcode } ${result.mpBusAddr1 }&nbsp;${result.mpBusAddr2 }</td>
										<td class="tbg">동의상태</td>
										<td>${result.agreeYn eq 'Y' ? "동의":"미동의"}</td>
										<td class="tbg">동의일</td>
										<td>${result.agreeDt}</td>
									</tr>
									</c:when>
									<c:otherwise>
									<tr>
										<td class="tbg">사업장주소</td>
										<td colspan="7">${result.mpBusZipcode } ${result.mpBusAddr1 }&nbsp;${result.mpBusAddr2 }</td>
									</tr>
									</c:otherwise>
									</c:choose>
									<tr>
										<td class="tbg">우편물주소</td>
										<td colspan="7">${result.mpPerZipcode } ${result.mpPerAddr1 }&nbsp;${result.mpPerAddr2 } </td>
									</tr>
									<tr>
										<td class="tbg">담당자</td>
										<td>${result.mpManagerName}</td>
										<td class="tbg">담당자전화</td>
										<td>${result.telephone}</td>
										<td class="tbg">담당자이메일</td>
										<td colspan="3">${result.mpManagerEmail}</td>
									</tr>
									<tr>
										<td class="tbg">담당자핸드폰</td>
										<td>${result.mpManagerHp}</td>
										<td class="tbg" style="width:100px;">기타 전화번호</td>
										<td colspan="5">
											<div id="phoneList">
											<c:forEach items="${phoneList}" var="row">
												<div id="phone${row.mpPhoneIdx}">
														${row.phoneNumber} : ${row.phoneDesc }
														<a href="javascript:fnPhoneUpdate(${row.mpPhoneIdx }, '${row.phoneNumber}', '${row.phoneDesc }')">[수정]</a>
														<a href="javascript:fnPhoneDelete(${row.mpPhoneIdx })">[삭제]</a>
												</div>
											</c:forEach>
											</div>
										</td>
									</tr>
									<tr>
										<td class="tbg">지역</td>
										<td>${result.sido}</td>
										<td class="tbg">관내</td>
										<td>${result.gugun}</td>
										<td class="tbg">업태</td>
										<td>${result.mpCKindType }</td>
										<td class="tbg">종목</td>
										<td>${result.mpCKind}</td>
									</tr>
									<tr>
										<td class="tbg">회원승인</td>
										<td>
											<c:choose>
											<c:when test="${result.mpPay eq 'Y' }">승인</c:when>
											<c:when test="${result.mpPay eq 'N' }">미승인</c:when>
											</c:choose>
										</td>
										<td class="tbg">회원상태</td>
										<td>
											<c:choose>
												<c:when test="${result.mpStat eq 'Prog'}">진행</c:when>
												<c:when test="${result.mpStat eq 'Stop'}">정지</c:when>
												<c:when test="${result.mpStat eq 'Fire'}">해지</c:when>
												<c:when test="${result.mpStat eq 'Humo'}">휴면</c:when>
											</c:choose>
										</td>
										<td class="tbg">가입목적</td>
										<td>${result.mpLevel}</td>
										<td class="tbg">분석서비스</td>
										<td>
											<c:choose>
												<c:when test="${result.mpAskSer eq 'ser_bidin'}">신청완료</c:when>
												<c:when test="${result.mpAskSer eq 'ser_ok'}">대기</c:when>
												<c:when test="${result.mpAskSer eq 'ser_no'}">미신청</c:when>
											</c:choose>
										</td>
									</tr>
									<tr>
										<td class="tbg">대표자SMS수신</td>
										<td>
											<c:choose>
											<c:when test="${result.presidentSms eq 'Y' }">수신</c:when>
											<c:when test="${result.presidentSms eq 'N' }">수신안함</c:when>
											<c:otherwise>선택안함</c:otherwise>
											</c:choose>
										</td>
										<td class="tbg">담당자SMS수신</td>
										<td>
											<c:choose>
											<c:when test="${result.mpReceiveSms eq 'Y' }">수신</c:when>
											<c:when test="${result.mpReceiveSms eq 'N' }">수신안함</c:when>
											<c:otherwise>선택안함</c:otherwise>
											</c:choose>
										</td>
										<td class="tbg">영업담당자</td>
										<td>${result.salesManager}</td>
										<td class="tbg">분석담당자</td>
										<td>${result.bidinManager}</td>
									</tr>
									<tr>
										<td class="tbg">담당자SMS1</td>
										<td>
										    <p>${result.mpManagerName1}</p>
										    <p>${result.mpManagerHp1}</p>
										    <p>
											<c:choose>
											<c:when test="${result.mpReceiveSms1 eq 'Y' }">수신</c:when>
											<c:when test="${result.mpReceiveSms1 eq 'N' }">수신안함</c:when>
											<c:otherwise>선택안함</c:otherwise>
											</c:choose>
											</p>
										</td>
										<td class="tbg">담당자SMS2</td>
										<td>
										    <p>${result.mpManagerName2}</p>
											<p>${result.mpManagerHp2}</p>
											<p>
											<c:choose>
											<c:when test="${result.mpReceiveSms2 eq 'Y' }">수신</c:when>
											<c:when test="${result.mpReceiveSms2 eq 'N' }">수신안함</c:when>
											<c:otherwise>선택안함</c:otherwise>
											</c:choose>
											</p>
										</td>
										<td class="tbg">담당자SMS3</td>
										<td>
										    <p>${result.mpManagerName3}</p>
											<p>${result.mpManagerHp3}</p>
											<p>
											<c:choose>
											<c:when test="${result.mpReceiveSms3 eq 'Y' }">수신</c:when>
											<c:when test="${result.mpReceiveSms3 eq 'N' }">수신안함</c:when>
											<c:otherwise>선택안함</c:otherwise>
											</c:choose>
											</p>
										</td>
										<td class="tbg">담당자SMS4</td>
										<td>
										    <p>${result.mpManagerName4}</p>
											<p>${result.mpManagerHp4}</p>
											<p>
											<c:choose>
											<c:when test="${result.mpReceiveSms4 eq 'Y' }">수신</c:when>
											<c:when test="${result.mpReceiveSms4 eq 'N' }">수신안함</c:when>
											<c:otherwise>선택안함</c:otherwise>
											</c:choose>
											</p>
										</td>
									</tr>
									<tr>
										<td class="tbg">사용사이트</td>
										<td>
											<c:if test="${result.serverSeq eq '1'}">미래입찰연구소</c:if>
											<c:if test="${result.serverSeq eq '4'}">비드컨트롤</c:if>
									    </td>
										<td class="tbg">유료시작일</td>
										<td>${result.mpPayStartDt}</td>
										<td class="tbg">유료종료일</td>
										<td>${result.mpPayEndDt}</td>
										<td class="tbg">폐업상태</td>
										<td>${result.closure eq 'Y' ? '폐업':''}</td>
									</tr>
									<c:if test="${result.serverSeq ne '4'}">
									<tr>
										<td class="tbg">누적포인트</td>
										<td style="color:blue;height:23px;"><fmt:formatNumber value="${pointInfo.tmi_tpoint}" pattern="#,###"/> P</td>
										<td class="tbg">현재포인트</td>
										<td style="color:red;height:23px;"><fmt:formatNumber value="${pointInfo.tmi_point}" pattern="#,###" /> P</td>									
										<td class="tbg">사용포인트</td>
										<td style="color:green;height:23px;"><fmt:formatNumber value="${pointInfo.tmi_spoint}" pattern="#,###" /> P</td>
										<td colspan="2"><%--<a href="javascript:fn_point_searchpage();" class="btn27 btnGreen27" id="point_btn"><span>(구)포인트조회</span></a>--%>
										<a href="javascript:fn_point_List();" class="btn27 btnGreen27"><span>포인트조회</span></a>	
										<a href="javascript:fn_fulfill_list();" class="btn27 btnGreen27" ><span>이행률</span></a>
										</td>
									</tr>
									</c:if>
								</tbody>
							</table>
						</div>
						
						<!-- 포인트관련 작업 시작 -->
						<div style="clear:both;margin:0px;padding:0px;" id="pointDiv" >      
							<%--<iframe src="http://www.mrbid1.com/point/admin_com_point?fk_tmi_mpNum=${search.mpNum}&name=${adminStaff.name}" frameborder='no' scrolling='no' marginwidth='0' marginheight='0' width='285' height='40' style="position:relative;z-index:0"></iframe>--%>
						</div>
						<!-- 포인트관련 작업 끝 -->
						
						<c:if test="${!empty memberHstCount}">
						<div style="margin-bottom:10px;" >
							<table width="100%" class="table06">
								<caption>
									목록
								</caption>

								<tbody>
									<tr>
										<td class="tbg"  width="100px;"> 회원상태<br/>변경이력</td>
										<td>
											<table width="60%" class="table06" title="숫자를 클릭하시면 변경일자 이력을 확인하실수 있습니다.">
												<tr>
												<td class="tbg" style="border-left:#cdcdcd solid 1px">재진행</td>
												<td class="tbg">정지</td>
												</tr>
												<c:forEach items="${memberHstCount}" var="row">
												<tr>
												<td style="border-left:#cdcdcd solid 1px" align="center">
												<a href="javascript:fnMemberHst('R')">${row.countR}</a>
												</td>
												<td align="center"><a href="javascript:fnMemberHst('S')">${row.countS}
												</td>
												</tr>
												</c:forEach>
											</table>
										</td>
									</tr>
								</tbody>
							</table>
						</div>
						</c:if>
						<c:if test="${adminStaff.idNum eq '0742' or adminStaff.idNum eq '0873' or adminStaff.idNum eq '0927'}">
						<div style="margin-bottom:10px;" >
							<table width="100%" class="table06">
								<caption>
									회원상태 변경이력 저장
								</caption>

								<tbody>
									<tr>
										<td class="tbg" width="100px;"> 회원상태</td>
										<td width="100px;">
											 <select name="hstCd">
												<option value="R">재진행</option>
												<option value="S">정지</option>
											</select>
										</td>
										<td class="tbg" width="100px;"> 영업담당자</td>
										<td width="100px;">
											<select name="mp_bidin_manager_idx" id="mp_bidin_manager_idx">
												<option value="" label="-미정-" />
												<c:forEach var="analysisManager" items="${staffList}" varStatus="status">
												<option value="${analysisManager.idx}" label="${analysisManager.name}" <c:if test="${analysisManager.idx == result.mpBidinManagerIdx}"> selected</c:if> />
												</c:forEach>
											</select>
										</td>
										<td class="tbg" width="100px;">변경일</td>
										<td width="150px;">
											<input type="text" name="mp_stat_date" id="mp_stat_date" value="" style="width:70px;"/>
										</td>
										<td class="tbg" width="100px;">메모</td>
										<td width="auto;">
											<input type="text" name="mp_stat_memo" id="mp_stat_memo" value="" style="width:250px;"/>
											&nbsp;&nbsp;
											<a href="#" class="btn27 btnRed27" id="update_btn"><span>저장</span></a>
										</td>
									</tr>
									<c:if test="${adminStaff.idNum eq '0927' or adminStaff.idNum eq '0873'}">
									<tr>
										<td class="tbg" width="100px;"> 소개포인트지급</td>
										<td width="auto;" colspan="3">
											<select name="pointCategory"><option value="소개포인트">소개포인트</option><option value="포인트차액">포인트차액</option></select>
											<input type="text" name="tpl_record_memo" id="tpl_record_memo" value=""/><!-- 회원사명 -->
											&nbsp;&nbsp;
											<a href="#" class="btn27 btnRed27" id="point_update_btn"><span>저장</span></a>
										</td>
										<td class="tbg" width="100px;"> 포인트차감</td>
										<td width="auto;" colspan="3">
											<input type="text" name="minus_point" id="minus_point" value=""/><!-- 회원사명 -->
											&nbsp;&nbsp;
											<a href="#" class="btn27 btnRed27" id="minus_point_btn"><span>저장</span></a>
										</td>
									</tr>
									</c:if>
								</tbody>
							</table>
						</div>
						</c:if>
						</form>

						<div style="margin-bottom:10px;" >
							<table width="100%" class="table06">
								<caption>
									목록
								</caption>

								<tbody>
								    <tr>
										<td class="tbg"  width="100px;">특이사항</td>
										<td >${result.mpAdminMemo}</td>
									</tr>
									<tr>
										<td class="tbg"  width="100px;">분석부 메모</td>
										<td >
											<div id="analysisMemoList">
											<c:forEach items="${analysisMemoList}" var="row">
												<div id="memo${row.seq}">
													<div style="margin-bottom:10px; padding-right:10px;width:180px;float: left;" class="txt_l">
													${row.registDate} ${row.name} 
													<c:if test="${adminStaff.idx eq row.idx}">
													<a href="javascript:fnMemoDelete(${row.seq })">[삭제]</a>
													</c:if>
													</div>
													<div style='float: left;width:60%;'>${row.memo}</div>
													<div style="clear: both;"></div>
												</div>
											</c:forEach>
											</div>
										</td>
									</tr>
								</tbody>
							</table>
						</div>
						
						<div style="margin-bottom:10px;" >
							<table width="100%" class="table06">
								<caption>
									목록
								</caption>

								<tbody>
									<tr>
										<td class="tbg"  width="100px;">영업부 메모</td>
										<td >
											<div id="businessMemoList">
											<c:forEach items="${businessMemoList}" var="row">
												<div id="memo${row.seq}">
													<div style="margin-bottom:10px; padding-right:10px;width:180px;float: left;" class="txt_l">
													${row.registDate} ${row.name} 
													<c:if test="${adminStaff.idx eq row.idx}">
													<a href="javascript:fnMemoDelete(${row.seq })">[삭제]</a>
													</c:if>
													</div>
													<div style='float: left;width:60%;'>${row.memo}</div>
													<div style="clear: both;"></div>
												</div>
											</c:forEach>
											</div>
										</td>
									</tr>
								</tbody>

							</table>
						</div>
						
						<div style="margin-bottom:10px;" >
							<table width="100%" class="table06">
								<caption>
									목록
								</caption>

								<tbody>
									<tr>
										<td class="tbg"  width="100px;">업체메모</td>
										<td >
											<div id="exeMemoList">
											<c:forEach items="${exeMemoList}" var="row">
												<div id="memo${row.seq}">
													<div style="margin-bottom:10px; padding-right:10px;width:180px;float: left;" class="txt_l">
													${row.registDate} ${row.name} 
													<c:if test="${adminStaff.idx eq row.idx}">
													<a href="javascript:fnMemoDelete(${row.seq })">[삭제]</a>
													</c:if>
													</div>
													<div style='float: left;width:60%;'>${row.memo}</div>
													<div style="clear: both;"></div>
												</div>
											</c:forEach>
											</div>
										</td>
									</tr>
								</tbody>

							</table>
						</div>
						
						<c:if test="${not empty result.mpLevelDetail}">
						<div style="margin-bottom:10px;" >
							<table width="100%" class="table06">
								<caption>
									목록
								</caption>

								<tbody>
									<tr>
										<td class="tbg"  width="100px;">기존 메모</td>
										<td >
											<%
											   //치환 변수 선언
											    pageContext.setAttribute("crcn", "\r\n"); //Space, Enter
											    pageContext.setAttribute("br", "<br/>"); //br 태그
											%>
											${fn:replace(result.mpLevelDetail, crcn, br)}
										</td>
									</tr>
								</tbody>

							</table>
						</div>
						</c:if>
						
						<div class="fr" style="margin-bottom:10px; padding-right:10px;">
							<a href="#" class="btn27 btnGreen27" id="phone_btn"><span>기타 전화번호 추가</span></a>
							<a href="#" class="btn27 btnGreen27" id="memo_btn"><span>메모달기</span></a>
						</div>
						<%-- 사용안함 
						<c:if test="${not empty licenseSiljukList}">
						<div style="margin-bottom:10px;">
						<br/><br/><span class="fb">[면허별실적]</span>
							<table width="100%" class="table01">

								<colgroup>
									<col style="width:auto;"/>
									<col style="width:auto;"/>
									<col style="width:auto;"/>
									<col style="width:auto;"/>
									<col style="width:auto;"/>
									<col style="width:auto;"/>
									<col style="width:auto;"/>
									<col style="width:auto;"/>
									<col style="width:auto;"/>
									<col style="width:auto;"/>
								</colgroup>

								<caption>
									목록
								</caption>

								<thead>
									<tr>
										<th scope="col">업종</th>
										<th scope="col">2008</th>
										<th scope="col">2009</th>
										<th scope="col">2010</th>
										<th scope="col">2011</th>
										<th scope="col">2012</th>
										<th scope="col">조달청한도</th>
										<th scope="col">행안부한도</th>
										<th scope="col">면허등록일</th>
										<th scope="col">법인설립일</th>
									</tr>
								</thead>

								<tbody>
									<c:forEach items="${licenseSiljukList}" var="row">
									<tr>
										<td class="txt_pad">${row.license}</td>
										<td class="txt_pad">${row.result2004}</td>
										<td class="txt_pad">${row.result2005}</td>
										<td class="txt_pad">${row.result2006}</td>
										<td class="txt_pad">${row.result2007}</td>
										<td class="txt_pad">${row.result2008}</td>
										<td class="txt_pad">${row.jodal}</td>
										<td class="txt_pad">${row.hangja}</td>
										<td class="txt_pad">${row.licenseDate}</td>
										<td class="txt_pad">${row.corpDate}</td>
									</tr>
									</c:forEach>
								</tbody>

							</table>
						</div>
						</c:if>
						 --%>
						
						<%-- 분석관리에서 등록관리되는 데이터 --%>
						<c:if test="${not empty contractList }">
						<div style="margin-bottom:10px;">
							<table width="100%" class="table01">

								<colgroup>
									<col width="15%"/>
									<col width="15%"/>
									<col width="15%"/>
									<col width=""/>
								</colgroup>

								<caption>
									목록
								</caption>

								<thead>
									<tr>
										<th scope="col">계약번호</th>
										<th scope="col">시작일</th>
										<th scope="col">마감일</th>
										<th scope="col">메모</th>
									</tr>
								</thead>

								<tbody>
								<c:forEach items="${contractList}" var="contract">
									<tr>
										<td class="txt_pad">${contract.contractNumber}</td>
										<td class="txt_pad">${contract.contractStartDdStr }</td>
										<td class="txt_pad">${contract.contractEndDdStr }</td>
										<td class="txt_pad">${contract.contractMemo}</td>
									</tr>
								</c:forEach>
								</tbody>

							</table>
						</div>
						</c:if>
						
						<%-- 분석관리에서 등록관리되는 데이터 --%>
						<c:if test="${not empty siljukList }">
						<div style="margin-bottom:10px;">
							<table width="100%" class="table01">

								<colgroup>
									<col style="width:auto;"/>
									<col style="width:auto;"/>
									<col style="width:auto;"/>
									<col style="width:auto;"/>
									<col style="width:auto;"/>
									<col style="width:auto;"/>
									<col style="width:auto;"/>
									<col style="width:auto;"/>
								</colgroup>

								<caption>
									목록
								</caption>

								<thead>
									<tr>
										<th scope="col">종목</th>
										<th scope="col">면허</th>
										<th scope="col">3년실적</th>
										<th scope="col">5년실적</th>
										<th scope="col">조달(구매:신용평가)</th>
										<th scope="col">지방(구매:신인도)</th>
										<th scope="col">시공능력(구매:기타)</th>
										<th scope="col">면허취득일</th>
									</tr>
								</thead>

								<tbody>
								<c:forEach items="${siljukList}" var="siljuk">
									<tr>
										<td class="txt_pad">${siljuk.category}</td>
										<td class="txt_pad">${siljuk.licenseName}</td>
										<td class="txt_pad"><fmt:formatNumber value="${siljuk.siljuk}" type="number"/></td>
										<td class="txt_pad"><fmt:formatNumber value="${siljuk.siljuk5}" type="number"/></td>
										<td class="txt_pad"><fmt:formatNumber value="${siljuk.jodal}" type="number"/></td>
										<td class="txt_pad"><fmt:formatNumber value="${siljuk.jibang}" type="number"/></td>
										<td class="txt_pad"><fmt:formatNumber value="${siljuk.sigongNungRuk}" type="number"/></td>
										<td class="txt_pad">${siljuk.licenseDate}</td>
									</tr>
								</c:forEach>
								</tbody>

							</table>
						</div>
						</c:if>
						
						<div class="fl fb" style="margin-top:30px;">[미낙찰]&nbsp:총미낙찰 수 :<fmt:formatNumber value="${fn:length(bidNotList)}" pattern="###,###,###,##0"/>건, 총 미낙찰 금액 : <fmt:formatNumber value="${search.bidNotTotalPrice}" pattern="###,###,###,##0"/></div>
						<div style="margin-bottom:10px;">
							<table width="100%" class="table01">

								<colgroup>
									<col style="width:200px;"/>
									<col style="width:auto;"/>
									<col style="width:200px;"/>
									<col style="width:auto;"/>
								</colgroup>

								<caption>
									목록
								</caption>

								<thead>
									<tr>
										<th class="tbg">날짜</th>
										<th class="tbg">발주처</th>
										<th class="tbg">금액</th>
										<th class="tbg">메모</th>
									</tr>
								</thead>
								<tbody>
								<c:forEach items="${bidNotList}" var="bidNot">
									<tr>
										<td class="txt_pad">${bidNot.regDateStr}</td>
										<td class="txt_pad">${bidNot.orderingName}</td>
										<td class="txt_pad"><fmt:formatNumber value="${bidNot.bidPrice}" pattern="#,###" /></td>
										<td class="txt_pad">${bidNot.memo}</td>
									</tr>
								</c:forEach>
								<c:if test="${empty bidNotList}">
								<tr>
										<td class="txt_pad" colspan="4"> 검색결과가 없습니다. </td>
								</tr>
								</c:if>
								</tbody>

							</table>
						</div>
						
						<div class="fl fb" style="margin-top:30px;">
							<font color="red">[낙찰]</font> 총낙찰 수 :<fmt:formatNumber value="${fn:length(bidList)}" pattern="###,###,###,##0"/>건, 총 낙찰 금액 : <fmt:formatNumber value="${search.bidTotalPrice}" pattern="###,###,###,##0"/>
						</div>
						<div style="margin-bottom:10px;">
							<table width="100%" class="table01">

								<colgroup>
									<col width="auto;" />
									<col width="auto;" />
									<col width="300px" />
									<col width="auto;" />
									<col width="auto;" />
									<col width="auto;" />
								</colgroup>
								<thead>
									<tr>
										<th class="tbg">낙찰일</th>
										<th class="tbg">공고번호</th>
										<th class="tbg">공고명</th>
										<th class="tbg">면허</th>
										<th class="tbg">지역</th>
										<th class="tbg">낙찰가</th>
									</tr>
								</thead>
								<tbody>
								<c:forEach items="${bidList}" var="bid">
									<tr>
										<td class="txt_pad">${bid.nakchalDate}</td>
										<td class="txt_pad">${bid.noticeNumber}</td>
										<td class="txt_pad">${bid.noticeName}</td>
										<td class="txt_pad">${bid.license}</td>
										<td class="txt_pad">${bid.local}</td>
										<td class="txt_pad"><fmt:formatNumber value="${bid.nakchalPrice}" pattern="#,###" /></td>
									</tr>
								</c:forEach>
								<c:if test="${empty bidList}">
								<tr>
										<td class="txt_pad" colspan="6"> 검색결과가 없습니다. </td>
								</tr>
								</c:if>
								</tbody>
							</table>
						</div>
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
<div id="dialog" title="업체메모등록" style="display:none">
<!-- 	<select id="memoType" style="margin-bottom:5px;">
		<option value="1">분석부</option>
		<option value="2">영업부</option>
	</select>
 -->	<textarea rows="10" cols="35" id="memo"></textarea>
</div>

<div id="phone_dialog" title="전화번호 추가" style="display:none">
	<table style="width:100%">
		<colgroup>
			<col width="30%" />
			<col width="" />
		</colgroup>
		<tbody>
			<tr>
				<th>전화번호</th>
				<td>
					<input type="hidden" id="mpPhoneIdx" />
					<input type="text" id="phoneNumber" style="width:100%" />
				</td>
			</tr>
			<tr>
				<th>설명</th>
				<td><input type="text" id="phoneDesc" style="width:100%" /></td>
			</tr>
		</tbody>
	</table>
</div>

<div id="hst_dialog" title="회원상태 변경이력" style="display:">
	<table width="100%" class="table06">
		<tr>
		<td class="tbg" style="border-left:#cdcdcd solid 1px">변경일자</td>
		<td class="tbg" style="border-left:#cdcdcd solid 1px">메모</td>
		</tr>
	<tbody id="hstList"></tbody>
	</table>
</div>

<!-- Script Defined -->
<jsp:include page="/WEB-INF/jsp/common/layout/includeScript.jsp" />

<script type="text/javascript">
	$(document).ready( function() {
	
		ASM.comp.calendar($("#mp_stat_date"),{showOn: "both"});
		$("img.ui-datepicker-trigger").attr("style","margin-left:5px; vertical-align:middle; cursor:pointer;"); //이미지버튼 style적용
		
		// 자장버튼 바인딩
	  	$('#update_btn').bind('click', function(e) {

			e.preventDefault();

			var data = $(this).attr('data');
			
			if($("#mp_stat_date").val()==""){
				alert("변경일은 필수 항목 입니다.");
				return;
			}
			
			// 변경 요청
			ASM.ajax.post('/admin/member/${approved}/clientUpdateHst.json', {
				formSelector : '#searchForm',
				before : function() {
					return confirm('저장 하시겠습니까?');
				},
				success : function(data, processResult) {
					$('#searchForm').attr("action","/admin/member/${approved}/clientDetail.do");
					$('#searchForm').submit();
				},				
				validate : {
					rules : {
						mp_bidin_manager_idx : {required : true}
					}
				}				
			});

	  	});
		
		// 메모등록 바인딩
	      $( "#memo_btn" ).bind('click', function(e) {
	    	  e.preventDefault();
	    	  
	    	  $( "#dialog" ).dialog({
			      autoOpen: false,
			      resizable: true,
			      height:300,
			      modal: true,
			      title:"업체메모등록",
			      buttons: {
			        "등록": function() {
			        	fnMemoSubmit();
			            $( this ).dialog( "close" );
			        },
			         "취소": function() {
						// 메모 필드 초기화
						$("#memo").val("");
			        	$( this ).dialog( "close" );
			        }
			      }		     
			    });
	    	  
	    	  $( "#dialog" ).dialog( "open" );
	      });
		
	    // 소개 포인트 지급 버튼 바인딩
	  	$('#point_update_btn').bind('click', function(e) {

			e.preventDefault();
			
			console.log($('select[name=pointCategory] option:selected').val());
			let input_point_send;
			let input_record_memo;
			if("소개포인트"==$('select[name=pointCategory] option:selected').val()){
				input_point_send = "10000";
				input_record_memo = $("#tpl_record_memo").val();
			}else{
				if($("#tpl_record_memo").val()==""){
					alert("필수 항목 입니다.");
					return;
				}else{
					input_point_send = $("#tpl_record_memo").val();
				}
			}
			
			ASM.ajax.post('/admin/point/pointUpdate.json', {
				data : {
					lid: '<c:out value="${result.mpId}"/>',
					tpl_category : $('select[name=pointCategory] option:selected').val(),
					send_type :  '1',
					tpl_point_send : input_point_send,
					tpl_record_memo : input_record_memo
				},
       			success : function(data,processResult) {   		
       				ASM.reload();
      			}
      		});

	  	});
	      
	 // 2024.06.04 포인트차감 
	  	$('#minus_point_btn').bind('click', function(e) {

			e.preventDefault();
			
			var minus_point = $('#minus_point').val();
			
			if(isNaN(minus_point)){
				alert('숫자만 입력할수 있습니다.');
				return;
			}
			
			if(minus_point < 0){
				minus_point *= -1;	
			}
			
			
			ASM.ajax.post('/admin/point/pointUpdate2.json', {
				data : {
					mp_num : '<c:out value="${search.mpNum_2024}"/>',
					minus_point : minus_point
				},
       			success : function(data,processResult) {   		
       				ASM.reload();
      			}
      		});

	  	});
	    
	  	// 목록버튼 바인딩
	  	$('#list_btn').bind('click', function(e) {
	  		e.preventDefault();
			$('#searchForm').attr("action","/admin/member/${approved}/clientList.do");
			$('#searchForm').submit();
	  	});
	  	
	  	// 수정버튼 바인딩
	  	$('#modify_btn').bind('click', function(e) {
	  		e.preventDefault();
			$('#searchForm').attr("action","/admin/member/${approved}/clientModifyView.do");
			$('#searchForm').submit();
	  	});
	  	
		// 전화번호 등록 바인딩
		$( "#phone_btn" ).bind('click', function(e) {
			e.preventDefault();
			
			$( "#phone_dialog" ).dialog({
			      autoOpen: false,
			      resizable: false,
			      height:180,
			      modal: true,
			      title:"전화번호 추가",
			      buttons: {
			        "저장": function() {
			        	fnPhoneSubmit();
			            $( this ).dialog( "close" );
			        },
			         "취소": function() {
			          $( this ).dialog( "close" );
			        }
			      }		     
			    });
			
			$('#mpPhoneIdx').val('');
			$('#phoneNumber').val('');
			$('#phoneDesc').val('');
			$( "#phone_dialog" ).dialog( "open" );
		});
	});
	
	function fnMemoDelete(seq){
	
  		// 삭제 요청
  		ASM.ajax.post('/admin/member/memo/delete.json', {
  			data : {
  				seq : seq
			},
			before : function() {
  				return confirm('메모를 삭제 하시겠습니까?');
  			},
   			success : function(data, processResult) {
   				$("#memo"+seq).remove();
  			}
  		});
	}
	
	function fnHstDelete(seq){
		
  		// 삭제 요청
  		ASM.ajax.post('/admin/member/${approved}/clientDeleteHst.json', {
  			data : {
  				idx : seq
			},
			before : function() {
  				return confirm('이력을 삭제 하시겠습니까?');
  			},
   			success : function(data, processResult) {
   				$("#hst"+seq).remove();
  			}
  		});
	}

	function fnMemoSubmit(){
  		//var memoType = $("#memoType").val();
  		var memo = $("#memo").val();
  		var mpNum = ${result.mpNum};
 		
  		// 변경 요청
  		ASM.ajax.post('/admin/member/memo/insert.json', {
  			data : {
				mpNum : mpNum,
				memo : memo
			},
			//contentType: "application/x-www-form-urlencoded; charset=UTF-8",
			before : function() {
  				return confirm('메모등록 하시겠습니까?');
  			},
   			success : function(data, processResult) {
   				
   				// 메모 필드 초기화
   				$("#memo").val("");
   				
   				// 분석부 메모인 경우
   				if ('${adminStaff.partNum}' == "2") {
   	  				$("#analysisMemoList").html("");
   	  			// 영업부 메모인 경우
   				} else {
   	  				$("#businessMemoList").html("");
   				}
   				
  				$.each(data.memoList, function() {
  					
					html = "<div id='memo"+this.seq+"'>";
					html +="<div style='margin-bottom:10px; padding-right:10px;width:180px;float: left;' class='txt_l'>";
					html +=this.registDate+ this.name ;
						   
					if ("${adminStaff.idx}" == this.idx){
						html +="<a href='javascript:fnMemoDelete("+this.seq+")'>[삭제]</a>";
					}
					
					html +="</div>";
					html +="<div style='float: left;width:60%;'>"+this.memo+"</div>";
					html +="<div style='clear: both;'></div>";
					html +="</div>";

	   				// 분석부 메모인 경우
	   				//if (memoType == "1") {
	   				if ('${adminStaff.partNum}' == "2") {
						$("#analysisMemoList").append(html);
	   	  			// 영업부 메모인 경우
	   				} else {
						$("#businessMemoList").append(html);
	   				}
  			    });
   			}
  		});
	}
	function fnPhoneUpdate(mpPhoneIdx, phoneNumber, phoneDesc) {
		$('#mpPhoneIdx').val(mpPhoneIdx);
		$('#phoneNumber').val(phoneNumber);
		$('#phoneDesc').val(phoneDesc);
		$("#phone_dialog").dialog('open');
	}
	function fnPhoneSubmit(){
  		var mpPhoneIdx = $("#mpPhoneIdx").val();
  		var phoneNumber = $("#phoneNumber").val();
  		var phoneDesc = $("#phoneDesc").val();
  		var mpNum = ${result.mpNum};
  		
  		var actionUrl = '/admin/member/phone/insert.json';
  		
  		if (ASM.util.isNotEmpty(mpPhoneIdx)) {
  			actionUrl = '/admin/member/phone/update.json';
  		}
  		
  		// 변경 요청
  		ASM.ajax.post(actionUrl, {
  			data : {
  				mpPhoneIdx : mpPhoneIdx,
				mpNum : mpNum,
				phoneNumber : phoneNumber,
				phoneDesc : phoneDesc
			},
			//contentType: "application/x-www-form-urlencoded; charset=UTF-8",
			before : function() {
  				return confirm('전화번호를 저장 하시겠습니까?');
  			},
   			success : function(data, processResult) {
  				$("#phoneList").html("");
  				$.each(data.phoneList, function(idx, phone) {
  					
					html = "<div id='phone"+phone.mpPhoneIdx+"'>";

					html +="<div>" +phone.phoneNumber  + " : "+ phone.phoneDesc;
					html +="<a href=\"javascript:fnPhoneUpdate("+phone.mpPhoneIdx+", '"+phone.phoneNumber+"', '"+phone.phoneDesc+"')\">[수정]</a>";
					html +="<a href='javascript:fnPhoneDelete("+phone.mpPhoneIdx+")'>[삭제]</a>";
					html +="</div>";
					html +="</div>";
					
					//console.log(html);
					
					$("#phoneList").append(html);
  			    });
   			}
  		});
	}
	function fnPhoneDelete(mpPhoneIdx){
		
  		// 삭제 요청
  		ASM.ajax.post('/admin/member/phone/delete.json', {
  			data : {
  				mpPhoneIdx : mpPhoneIdx
			},
			before : function() {
  				return confirm('전화번호를 삭제 하시겠습니까?');
  			},
   			success : function(data, processResult) {
   				$("#phone"+mpPhoneIdx).remove();
  			}
  		});
	}
	function fn_point_searchpage() {
		if("${adminStaff.name}"=="박은광"||"${adminStaff.name}"=="이하연"||"${adminStaff.name}"=="관리자"||"${adminStaff.idNum}"=="0927"){			
			var openNewWindow = window.open("http://www.mrbid1.com/point/point_manager_searchlist?fk_tmi_mpNum=${search.mpNum}", 'point_list_a');  
		}else{
			var openNewWindow = window.open("http://www.mrbid1.com/point/point_manager_ulist?fk_tmi_mpNum=${search.mpNum}", 'point_list_a');  
		}
	}
	
	function fn_point_List() {
		var f = document.searchForm;
		
		ASM.ajax.post('/admin/point/pointList.do', {
  			data : $("#searchForm").serialize(),
   			success : function(data) {   		
   				$("#pointDiv").html(data);
   				return;
  			}
  		});
	}
	
	//이행률검색
	function fn_fulfill_list() {
        var callUrl = '/admin/point/fulfillList.do';
		//callUrl += '?mpNum=' + mpNum;
		
		ASM.send(callUrl, 'post', '_blank');
    }
	
	//회원상태변경이력
	function fnMemberHst(code){
		$( "#hst_dialog" ).dialog({
		      autoOpen: false,
		      resizable: false,
		      height:300,
		      modal: true,
		      title:"회원상태변경이력"		    	    
		    });
		
  		var actionUrl = '/admin/member/getClientHst.json';
  		
  		var mpNum = ${result.mpNum};
  		ASM.ajax.post(actionUrl, {
  			data : {
  				hstCd : code,
  				mpNum : mpNum
			},
   			success : function(data, processResult) {
  				$("#hstList").html("");
  				var html="";
  				$.each(data.memberHst, function(idx, list) {
  					var d = new Date(list.mpStatDate);
  					var memo = list.mpStatMemo;
  					if(memo == undefined){memo="";}
					html += "<tr id='hst"+list.idx+"'>";
					html +="<td style='border-left:#cdcdcd solid 1px' align='center'>" +ASM.util.formatByDate(d, 'yyyy-MM-dd');
					html +="<td style='border-left:#cdcdcd solid 1px' align='center'>" +memo;
					if("${adminStaff.name}"=="박은광"||"${adminStaff.name}"=="문성주"||"${adminStaff.name}"=="박소희"||"${adminStaff.name}"=="관리자"||"${adminStaff.idNum}"=="0927"){	
					html +="<a href='javascript:fnHstDelete("+list.idx+")'>&nbsp;[삭제]</a>";
					}
					html +="</td>";
					
					html +="</tr>";
  			    });
  				$("#hstList").append(html);
  				
  				$( "#hst_dialog" ).dialog( "open" );
   			}
  		});
	}
</script>
</body>
</html>
