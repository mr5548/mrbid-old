<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/WEB-INF/jsp/common/layout/includeCommon.jsp" %>
<%--
/**
 * 고객정보수정
 * 우편번호 팝업 DAUM API이용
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

			<form name="searchForm" id="searchForm" action="/admin/member/${approved}/clientUpdate.do" method="post">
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
				<input type="hidden" id="mpIdCheckYn" value="Y" />
				<input type="hidden" name="phoneStr" value="01072076424,01027536652,01022759587"/>
				<input type="hidden" id="salesManagerNm" name="salesManagerNm" value="" />
				
			<!--[Content area]-->
			<div class="cont_box">
				<!--[Table content area]-->
					<div class="table_box">
						<div class="fr" style="margin-bottom:10px; padding-right:10px;">
							<a href="#" class="btn27 btnRed27" id="modify_btn"><span>저장</span></a>
							<a href="#" class="btn27 btnBase27" id="view_btn"><span>취소</span></a>
							<a href="#" class="btn27 btnGray27" id="list_btn"><span>목록</span></a>
						</div>
						<div style="margin-bottom:10px;">
							<table width="100%" class="table06">
								<caption>
									목록
								</caption>

								<tbody>
									<tr>
										<td class="tbg" style="width:90px;">아이디</td>
										<td colspan="3">
											<input type="text" name="mp_id" id="mpId" value="${result.mpId}"/>
											<!-- 포인트관련 작업 시작 -->
											<input type="hidden" name="mp_id_bak" id="mp_id_bak" value="${result.mpId}"/>
											<!-- 포인트관련 작업 끝 -->
											<a href="#" class='idCheck'><img src="${resourcePrefix }/images/common/an_btn_searchid_s.gif" align="absmiddle" alt="아이디검색" /></a>
											비밀번호 : <input type="text" id="mp_pw" name="mp_pw" value="${result.mpPw}" style="width:80px;"/>
											<br/>(4자이상~12자이하 영문자/숫자)
										</td>
										<td class="tbg" style="width:90px;">가입일</td>
										<td><input type="text" name="mp_f_date" id="mp_f_date" value="${result.fDate}" style="width:70px;"/></td>
										<td class="tbg" style="width:90px;">서비스종료일</td>
										<td><input type="text" name="mp_end_time" id="mp_end_time" value="${result.mpEndTime}" style="width:70px;"/></td>
									</tr>
								</tbody>
							</table>
						</div>
						<div style="margin-bottom:10px;">
							<table width="100%" class="table06">
								<caption>
									목록
								</caption>

								<tbody>
									<tr>
										<td class="tbg" style="width:90px;">회원사명</td>
										<td colspan="3">
											<input type="text" name="mp_c_name" value="${result.mpCName}" style="width:230px;"/>
											<!-- 포인트관련 작업 시작 -->
											<input type="hidden" name="mp_c_name_bak" id="mp_c_name_bak" value="${result.mpCName}"/>
											<!-- 포인트관련 작업 끝 -->
										</td>
										<td class="tbg" style="width:90px;">사업자번호</td>
										<td><input type="text" name="mp_busy_num" id="mp_busy_num" value="${result.mpBusyNum}" style="width:100px;"/></td>
										<td class="tbg"  style="width:90px;">대표자</td>
										<td><input type="text" name="mp_president" id="mp_president" value="${result.mpPresident}" style="width:100px;"/></td>
									</tr>
									<tr>
										<td class="tbg" style="width:100px;">대표자핸드폰</td>
										<td><input type="text" name="mp_president_hp" id="mp_president_hp" value="${result.mpPresidentHp}" style="width:100px;"/></td>
										<td class="tbg" style="width:90px;">전화</td>
										<td><input type="text" name="mp_p_tel" value="${result.mpPTel}" style="width:100px;"/></td>
										<td class="tbg" style="width:90px;">팩스</td>
										<td colspan="3"><input type="text" name="mp_manager_fax" id="mp_manager_fax" value="${result.mpManagerFax}" style="width:100px;"/></td>
										</td>
									</tr>
									<tr>
										<td class="tbg" style="width:100px;">사업장주소</td>
										<td colspan="7">
											<input type="text" name="mp_bus_zipcode" id="mp_bus_zipcode" type="text" value="${result.mpBusZipcode }" style="width:70px;" />
											<span><a href="#" class="btn_open_bus_zip_code"><img src="${resourcePrefix}/images/common/an_btn_search_s.gif" align="absmiddle" alt="우편번호검색" /></a></span>
											<input type="text" name="mp_bus_addr1" id="mp_bus_addr1" type="text" value="${result.mpBusAddr1 }" style="width:250px;" />
											<input type="text" name="mp_bus_addr2" id="mp_bus_addr2" type="text" value="${result.mpBusAddr2 }" style="width:250px;" />
										</td>
									</tr>
									<tr>
										<td class="tbg">우편물주소</td>
										<td colspan="7">
											<input name="mp_per_zipcode" type="text" value="${result.mpPerZipcode }" style="width:70px;"/>
											<span><a href="#" class="btn_open_per_zip_code"><img src="${resourcePrefix}/images/common/an_btn_search_s.gif" align="absmiddle" alt="우편번호검색" /></a></span>
											<input name="mp_per_addr1" id="mp_per_addr1" type="text" value="${result.mpPerAddr1 }" style="width:250px;" />
											<input name="mp_per_addr2" id="mp_per_addr2" type="text" value="${result.mpPerAddr2 }" style="width:250px;" />
										
										</td>
									</tr>
									<tr>
										<td class="tbg" style="width:90px;">담당자</td>
										<td><input type="text" name="mp_manager_name" id="mp_manager_name" value="${result.mpManagerName}" style="width:100px;"/></td>
										<td class="tbg" style="width:90px;">담당자전화</td>
										<td><input type="text" name="mp_manager_tel" id="mp_manager_tel" value="${result.telephone}" style="width:100px;"/></td>
										<td class="tbg" style="width:90px;">담당자이메일</td>
										<td colspan="3"><input type="text" name="mp_manager_email" id="mp_manager_email" value="${result.mpManagerEmail}" style="width:100px;"/></td>
									</tr>
									<tr>
										<td class="tbg" style="width:90px;">담당자핸드폰</td>
										<td><input type="text" name="mp_manager_hp" id="mp_manager_hp" value="${result.mpManagerHp}" style="width:100px;"/></td>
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
										<td class="tbg" style="width:90px;">사용사이트</td>
										<td>
											<select name="server_seq">
												<option value="1" ${result.serverSeq eq '1' ? "selected":""}>미래입찰연구소</option>
												<option value="4" ${result.serverSeq eq '4' ? "selected":""}>비드컨트롤</option>
											</select>
										</td>
										<td class="tbg" style="width:90px;">유료시작일</td>
										<td><input type="text" name="mp_pay_start_dt" id="mp_pay_start_dt" value="${result.mpPayStartDt}" style="width:70px;"/></td>
										<td class="tbg" style="width:90px;">유료종료일</td>
										<td><input type="text" name="mp_pay_end_dt" id="mp_pay_end_dt" value="${result.mpPayEndDt}" style="width:70px;"/></td>
										<td class="tbg" style="width:90px;">폐업상태</td>
										<td><input type="checkbox" name="closure" value="Y" ${result.closure eq 'Y'? 'checked':''}>폐업</input></td>
									</tr>
								</tbody>
							</table>
						</div>
						<div style="margin-bottom:10px;">
							<table width="100%" class="table06">
								<caption>
									목록
								</caption>

								<tbody>
									<tr>
										<td class="tbg" style="width:90px;">지역</td>
										<td><input type="text" name="sido" id="sido" value="${result.sido}" style="width:100px;"/></td>
										<td class="tbg" >관내</td>
										<td><input type="text" name="gugun" id="gugun" value="${result.gugun}" style="width:100px;"/></td>
										<td class="tbg" style="width:90px;">업태</td>
										<td>
											<select id="mp_c_kind_type" name="mp_c_kind_type">
												<option value="" label="-선택-" />
						                        <c:forEach var="list" items="${clientKindTypelList}" varStatus="status">
						                        <option value="${list.code }" label="${list.name }" <c:if test="${list.code == result.mpCKindType}"> selected</c:if> />
						                        </c:forEach>
						                    </select>
										</td>
										<td class="tbg" style="width:90px;">종목</td>
										<td><input type="text" name="mp_c_kind" id="mp_c_kind" value="${result.mpCKind}"/></td>
									</tr>
									<tr>
										<td class="tbg">가입목적</td>
										<td colspan="3">
				                        <c:forEach var="list" items="${clientLevelList}" varStatus="status">
				                            <input type="radio" name="mp_level" value="${list.code }" <c:if test="${list.code eq result.mpLevel}">checked="checked"</c:if> />${list.name }
				                        </c:forEach>
				                        <input type="radio" name="mp_level" value="낙찰서비스" <c:if test="${'낙찰서비스' eq result.mpLevel}">checked="checked"</c:if> />낙찰서비스
										</td>
										<td class="tbg">회원상태</td>
										<td>
											<select name="mp_stat" style="width:50">
											<option value="">=선택=</option>
					                        <c:forEach var="list" items="${clientStatusList}" varStatus="status">
					                            <option value="${list.code }" label="${list.name }" <c:if test="${list.code == result.mpStat}"> selected</c:if> />
					                        </c:forEach>
											</select>
											<input type="checkbox" name="hstYn" value="Y"/>이력등록안함
										</td>
										<td class="tbg">영업담당자</td>
										<td>
											<select name="mp_bidin_manager_idx" id="mp_bidin_manager_idx">
												<option value="" label="-미정-" />
												<c:forEach var="analysisManager" items="${staffList}" varStatus="status">
												<option value="${analysisManager.idx}" label="${analysisManager.name}" <c:if test="${analysisManager.idx == result.mpBidinManagerIdx}"> selected</c:if> />
												</c:forEach>
											</select>
										</td>
									</tr>
									<tr>
										<td class="tbg">회원승인</td>
										<td>
											<!--포인트 부분추가 시작-->
											<input type="hidden" name="mp_pay_bak" value="N" />  
											<!--포인트 부분추가 끝-->
											<input type="radio" name="mp_pay" value="N" <c:if test="${result.mpPay eq 'N' }">checked="checked"</c:if>/>미승인
											<input type="radio" name="mp_pay" value="Y" <c:if test="${result.mpPay eq 'Y' }">checked="checked"</c:if>/>승인
										</td>
										<td class="tbg">분석서비스</td>
										<td>
											<select name="mp_ask_ser" style="width:50">
											<option value="">=선택=</option>
					                        <c:forEach var="list" items="${mpAskSerList}" varStatus="status">
					                            <option value="${list.code }" label="${list.name }" <c:if test="${list.code == result.mpAskSer}"> selected</c:if> />
					                        </c:forEach>
											</select>
											<input type="checkbox" name="smsYn" value="Y"/>문자전송
										</td>
										<td class="tbg">대표자SMS</td>
										<td>
											<select name="president_sms">
												<option value="">=수신여부=</option>
												<option value="Y" <c:if test="${result.presidentSms eq 'Y' }">selected="selected"</c:if>>수신</option>
												<option value="N" <c:if test="${result.presidentSms eq 'N' }">selected="selected"</c:if>>수신안함</option>
											</select>
										</td>
										<td class="tbg">담당자SMS</td>
										<td>
											<select name="mp_receive_sms">
												<option value="">=수신여부=</option>
												<option value="Y" <c:if test="${result.mpReceiveSms eq 'Y' }">selected="selected"</c:if>>수신</option>
												<option value="N" <c:if test="${result.mpReceiveSms eq 'N' }">selected="selected"</c:if>>수신안함</option>
											</select>
										</td>
									</tr>
									<tr>
										<td class="tbg">담당자1</td>
										<td>
										    <p>담당자명:<input type="text" name="mp_manager_name1" id="mp_manager_name1" value="${result.mpManagerName1}" style="width:100px;"/></p>
										    <p>휴대전화:<input type="text" name="mp_manager_hp1" id="mp_manager_hp1" value="${result.mpManagerHp1}" style="width:100px;"/></p>
											<p>SMS:&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
											<select name="mp_receive_sms1">
												<option value="">=수신여부=</option>
												<option value="Y" <c:if test="${result.mpReceiveSms1 eq 'Y' }">selected="selected"</c:if>>수신</option>
												<option value="N" <c:if test="${result.mpReceiveSms1 eq 'N' }">selected="selected"</c:if>>수신안함</option>
											</select>
											</p>
										</td>
										<td class="tbg">담당자2</td>
										<td>
										    <p>담당자명:<input type="text" name="mp_manager_name2" id="mp_manager_name2" value="${result.mpManagerName2}" style="width:100px;"/></p>
										    <p>휴대전화:<input type="text" name="mp_manager_hp2" id="mp_manager_hp2" value="${result.mpManagerHp2}" style="width:100px;"/>
											<p>SMS:&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
											<select name="mp_receive_sms2">
												<option value="">=수신여부=</option>
												<option value="Y" <c:if test="${result.mpReceiveSms2 eq 'Y' }">selected="selected"</c:if>>수신</option>
												<option value="N" <c:if test="${result.mpReceiveSms2 eq 'N' }">selected="selected"</c:if>>수신안함</option>
											</select>
											</p>
										</td>
										<td class="tbg">담당자3</td>
										<td>
										    <p>담당자명:<input type="text" name="mp_manager_name3" id="mp_manager_name3" value="${result.mpManagerName3}" style="width:100px;"/></p>
										    <p>휴대전화:<input type="text" name="mp_manager_hp3" id="mp_manager_hp3" value="${result.mpManagerHp3}" style="width:100px;"/></p>
											<p>SMS:&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
											<select name="mp_receive_sms3">
												<option value="">=수신여부=</option>
												<option value="Y" <c:if test="${result.mpReceiveSms3 eq 'Y' }">selected="selected"</c:if>>수신</option>
												<option value="N" <c:if test="${result.mpReceiveSms3 eq 'N' }">selected="selected"</c:if>>수신안함</option>
											</select>
											</p>
										</td>
										<td class="tbg">담당자4</td>
										<td>
										    <p>담당자명:<input type="text" name="mp_manager_name4" id="mp_manager_name4" value="${result.mpManagerName4}" style="width:100px;"/></p>
										    <p>휴대전화:<input type="text" name="mp_manager_hp4" id="mp_manager_hp4" value="${result.mpManagerHp4}" style="width:100px;"/></p>
											<p>SMS:&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
											<select name="mp_receive_sms4">
												<option value="">=수신여부=</option>
												<option value="Y" <c:if test="${result.mpReceiveSms4 eq 'Y' }">selected="selected"</c:if>>수신</option>
												<option value="N" <c:if test="${result.mpReceiveSms4 eq 'N' }">selected="selected"</c:if>>수신안함</option>
											</select>
											</p>
										</td>
									</tr>
									<tr>
										<td class="tbg" style="width:90px;">기존메모</td>
										<td colspan="7">
											<input type="hidden" name="mp_level_detail" value="${result.mpLevelDetail}" />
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

						<div style="margin-bottom:10px;">
							<table width="100%" class="table06">
								<caption>
									목록
								</caption>

								<tbody>
									<tr>
										<td class="tbg" style="width:90px;">업체메모</td>
										<td colspan="7">
											<div id="memoList">
											<c:forEach items="${memoList}" var="row">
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
						<div class="fr" style="margin-bottom:10px; padding-right:10px;">
							<a href="#" class="btn27 btnGreen27" id="phone_btn"><span>기타 전화번호 추가</span></a>
							<a href="#" class="btn27 btnGreen27" id="memo_btn"><span>메모달기</span></a>
							<a href="#" class="btn27 btnRed27" id="memo_del_btn"><span>메모전체삭제</span></a>
						</div>
						<%-- 
						<div style="margin-bottom:10px;">
						<br/><br/><span class="fb">[면허별실적]</span>
							<table width="100%" class="table01" id="license_table">
								<colgroup>
									<col style="width:auto;"/>
									<col style="width:auto;"/>
									<col style="width:auto;"/>
									<col style="width:auto;"/>
									<col style="width:auto;"/>
									<col style="width:auto;"/>
									<col style="width:auto;"/>
									<col style="width:auto;"/>
									<col style="width:130px;"/>
									<col style="width:40px;;"/>
								</colgroup>

								<caption>
									면허별실적 목록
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
										<th scope="col">면허등록일<br/>법인설립일</th>
										<th scope="col">선택</th>
									</tr>
								</thead>

								<tbody>
									<c:forEach items="${licenseSiljukList}" var="row">
									<tr class="licenseItem">
										<td class="txt_pad">
										${row.license}
										<input type="hidden" name="licensecode" value="${row.licensecode}"/>
										</td>
										<td class="txt_pad"><input type="text" name="result2004" value="${row.result2004}" style="width:80px;"/></td>
										<td class="txt_pad"><input type="text" name="result2005" value="${row.result2005}" style="width:80px;"/></td>
										<td class="txt_pad"><input type="text" name="result2006" value="${row.result2006}" style="width:80px;"/></td>
										<td class="txt_pad"><input type="text" name="result2007" value="${row.result2007}" style="width:80px;"/></td>
										<td class="txt_pad"><input type="text" name="result2008" value="${row.result2008}" style="width:80px;"/></td>
										<td class="txt_pad"><input type="text" name="jodal" value="${row.jodal}" style="width:80px;"/></td>
										<td class="txt_pad"><input type="text" name="hangja" value="${row.hangja}" style="width:80px;"/></td>
										<td class="txt_pad">
											<div><input type="text" name="licenseDate" value="${row.licenseDate}" style="width:65px;"/></div>
											<div><input type="text" name="corpDate" value="${row.corpDate}" style="width:65px;"/></div>
										</td>
										<td class="txt_pad"><input type="checkbox" name="delLicense" value="${row.companyNumber}-${row.ltype}-${row.licensecode}"/></td>
									</tr>
									</c:forEach>
									<c:if test="${empty licenseSiljukList }">
									<tr class="licenseItem">
										<td class="txt_pad">
										<select name="licensecode" style="width:90px;">
										<option value="">-면허선택-</option>
										<c:forEach items="${licenseList}" var="license">
											<option value="${license.code}">${license.licenseName}</option>
										</c:forEach>
										</select>
										</td>
										<td class="txt_pad"><input type="text" name="result2004" style="width:80px;"/></td>
										<td class="txt_pad"><input type="text" name="result2005" style="width:80px;"/></td>
										<td class="txt_pad"><input type="text" name="result2006" style="width:80px;"/></td>
										<td class="txt_pad"><input type="text" name="result2007" style="width:80px;"/></td>
										<td class="txt_pad"><input type="text" name="result2008" style="width:80px;"/></td>
										<td class="txt_pad"><input type="text" name="jodal" style="width:80px;"/></td>
										<td class="txt_pad"><input type="text" name="hangja" style="width:80px;"/></td>
										<td class="txt_pad">
											<div><input type="text" name="licenseDate" style="width:65px;"/></div>
											<div><input type="text" name="corpDate" style="width:65px;"/></div>
										</td>
										<td class="txt_pad"><input type="checkbox" name="delLicense"/></td>
									</tr>
									</c:if>
								</tbody>
							</table>
						</div>
						--%>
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

<div id="dialog" title="업체메모등록">
  <textarea rows="10" cols="35" id="memo"></textarea>
</div>

<div id="phone_dialog" title="전화번호 추가">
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
<!-- Script Defined -->
<jsp:include page="/WEB-INF/jsp/common/layout/includeScript.jsp" />
<script src="http://dmaps.daum.net/map_js_init/postcode.v2.js"></script>
<script src="/resources/js/jquery.maskedinput.js" type="text/javascript"></script> 

<script type="text/javascript">

 
	$(document).ready( function() {
		//2024.05.27 특문적용으로 인한 pw변경 yn
		var pwChangeYN = false;
		
		$('#mp_pw').bind('change',function(e){
			pwChangeYN = true;
		});
		
		// 아이디 변경 바인딩
		$('#mpId').bind('keydown', function(e) {
			if ($('#mpIdCheckYn').val() == "Y") {
				$('#mpIdCheckYn').val('N');
			}
		});
		// 아이디 체크 버튼 바인딩
		$('.idCheck').bind('click', function(e) {
			e.preventDefault();
			
			var mpId = $('#mpId').val();
			
			if (ASM.util.isEmpty(mpId)) {
				alert('아이디를 입력해 주세요.');
				$('#mpId').focus();
				return false;
			}
			
			if (!validId(mpId)) {
				alert('아이디는 4자이상~12자이하 영문/숫자만 가능합니다.');
				$('#mpId').focus();
				return false;
			}
			
			// 아이디 검증 요청
			ASM.ajax.post('/join/idCheck.json', {
				enableMessage : false,
				data : {
					mpId : mpId
				},
				success : function(data, processResult) {
					alert('사용 가능한 아이디 입니다.');
					$('#mpIdCheckYn').val('Y');
				},
				fail : function(data, processResult) {
					alert('이미 사용중인 아이디 입니다.');
					$('#mpIdCheckYn').val('N');
					$('#mpId').focus();
				}
			});
		});
		

		//사업자번호 마스킹
		$("#mp_busy_num").mask("999-99-99999");
		//가입일 마스킹
		$("#mp_f_date").mask("9999-99-99");
		//가입일 마스킹
		$("#mp_end_time").mask("9999-99-99");
		
		//면허등록일 마스킹
		//$("input[name='licenseDate']").mask("9999-99-99");
		//법인설립일 마스킹
		//$("input[name='corpDate']").mask("9999-99-99");

		ASM.comp.calendar($("#mp_f_date, #mp_end_time"),{showOn: "both"});
		ASM.comp.calendar($("#vip_end_time"),{showOn: "both"});
		ASM.comp.calendar($("#mp_pay_start_dt, #mp_pay_end_dt"),{showOn: "both"});
		//ASM.comp.calendar($("#mp_f_date, #mp_end_time, input[name='licenseDate'],input[name='corpDate'] "),{showOn: "both"});
		//면허등록일
		//ASM.comp.calendar($("input[name='licenseDate']"),{showOn: "both"});
		//법인설립일
		//ASM.comp.calendar($("input[name='corpDate']"),{showOn: "both"});

		$("img.ui-datepicker-trigger").attr("style","margin-left:5px; vertical-align:middle; cursor:pointer;"); //이미지버튼 style적용
 
	    $( "#dialog" ).dialog({
		      autoOpen: false,
		      resizable: false,
		      height:300,
		      modal: true,
		      buttons: {
		        "등록": function() {
		        	fnMemoSubmit();
		            $( this ).dialog( "close" );
		        },
		         "취소": function() {
		          $( this ).dialog( "close" );
		        }
		      }		     
		    });
		 
		// 메모등록 바인딩
	      $( "#memo_btn" ).bind('click', function(e) {
	    	  e.preventDefault();
	       	 $( "#dialog" ).dialog( "open" );
	      });
			 
		// 전화번호 등록 바인딩
	    $( "#phone_dialog" ).dialog({
		      autoOpen: false,
		      resizable: false,
		      height:180,
		      modal: true,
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
		
		$( "#phone_btn" ).bind('click', function(e) {
			e.preventDefault();
			$('#mpPhoneIdx').val('');
			$('#phoneNumber').val('');
			$('#phoneDesc').val('');
			$( "#phone_dialog" ).dialog( "open" );
		});
	      
	  	// 목록버튼 바인딩
	  	$('#list_btn').bind('click', function(e) {
	  		e.preventDefault();
			$('#searchForm').attr("action","/admin/member/${approved}/clientList.do");
			$('#searchForm').submit();
	  	});
	  	
	  	// 자장버튼 바인딩
	  	$('#modify_btn').bind('click', function(e) {

			e.preventDefault();

			if ($('#mpIdCheckYn').val() != 'Y' && '${result.mpId}' != $('#mpId').val()) {
				alert('아이디 체크를 해주세요.');
				$('.idCheck').focus();
				return false;
			}
			
			if($('#mp_pay_start_dt').val()==''){
				$('#mp_pay_start_dt').val('0000-00-00');
			}
			
			if($('#mp_pay_end_dt').val()==''){
				$('#mp_pay_end_dt').val('0000-00-00');
			}
			
			/* if($('[name="mp_level"]:checked').val() == '분석서비스'){
				$('[name="mp_ask_ser"]').val('ser_bidin');
			} */
			
			$('#salesManagerNm').val($('#mp_bidin_manager_idx option:selected').attr('label'));
			
			var data = $(this).attr('data');
			
			// 변경 요청
			ASM.ajax.post('/admin/member/${approved}/clientUpdate.json', {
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
						mp_id : { required : true},
						mp_pw : { required : true, validPassword : pwChangeYN },
						mp_bidin_manager_idx : {required : true}
					}
				}				
			});
	  	});
	  	
	  	// 취소버튼 바인딩
	  	$('#view_btn').bind('click', function(e) {
	  		e.preventDefault();
			$('#searchForm').attr("action","/admin/member/${approved}/clientDetail.do");
			$('#searchForm').submit();
	  	});


	  	
		// 사업장 주소 찾기 버튼 바인딩
		$('.btn_open_bus_zip_code').bind('click', function(e) {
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
		
		// 우편물수령지 주소 찾기 버튼 바인딩
		$('.btn_open_per_zip_code').bind('click', function(e) {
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
	                
					$("#mp_per_zipcode").val(data.zonecode);
					$("#mp_per_addr1").val(fullAddr);
					$("#mp_per_addr2").val(extraAddr);
				}
			});
		});
		
		
		//메모전체삭제
		$('#memo_del_btn').bind('click', function(e) {
			e.preventDefault();
			
			var mp_num = '${search.mpNum}';
			ASM.ajax.post('/admin/member/memo/allDelete.json', {
				data : {mpNum:mp_num },
				before : function() {
					return confirm('메모를 전체 삭제 하시겠습니까?');
				},
				success : function(data, processResult) {
					document.location.reload();
				} 			
			});
		});
	  	/*
		// 면허별실적 추가 버튼 바인딩
		$('.btn_add_license').bind('click', function(e) {
			e.preventDefault();

			var html ="<tr>";
			html += "<td><select name='licensecode' style='width:90px;'><option value=''>-면허선택-</option><c:forEach items='${licenseList}' var='license'><option value='${license.code}'>${license.licenseName}</option></c:forEach></select></td>";
			html += "<td class='txt_pad'><input type='text' name='result2004' style='width:80px;'/></td>";
			html += "<td class='txt_pad'><input type='text' name='result2005' style='width:80px;'/></td>";
			html += "<td class='txt_pad'><input type='text' name='result2006' style='width:80px;'/></td>";
			html += "<td class='txt_pad'><input type='text' name='result2007' style='width:80px;'/></td>";
			html += "<td class='txt_pad'><input type='text' name='result2008' style='width:80px;'/></td>";
			html += "<td class='txt_pad'><input type='text' name='jodal' style='width:80px;'/></td>";
			html += "<td class='txt_pad'><input type='text' name='hangja' style='width:80px;'/></td>";
			html += "<td class='txt_pad'><div><input type='text' name='licenseDate' style='width:65px;'/></div><div><input type='text' name='corpDate' style='width:65px;'/></div></td>";
			html += "<td class='txt_pad'><input type='checkbox' name='delLicense'/></td>";
			html += "</tr>";
			$("#license_table").append(html);
			

			//면허등록일 datepicker 초기화
			if($("input[name='licenseDate']:last").hasClass('hasDatepicker') == true) {
				 $("input[name='licenseDate']:last").siblings('.ui-datepicker-trigger,.ui-datepicker-apply').remove();
				 $("input[name='licenseDate']:last")
		            .removeAttr('id')
		            .removeClass('hasDatepicker')
		            .removeData('datepicker')
		            .unbind();
				 $("input[name='licenseDate']:last").val('');
		    }
			ASM.comp.calendar($("input[name='licenseDate']:last"),{showOn: "both"});
			$("img.ui-datepicker-trigger:last").attr("style","margin-left:5px; vertical-align:middle; cursor:pointer;"); //이미지버튼 style적용

			//법인설립일 datepicker 초기화
			if($("input[name='corpDate']:last").hasClass('hasDatepicker') == true) {
				 $("input[name='corpDate']:last").siblings('.ui-datepicker-trigger,.ui-datepicker-apply').remove();
				 $("input[name='corpDate']:last")
		            .removeAttr('id')
		            .removeClass('hasDatepicker')
		            .removeData('datepicker')
		            .unbind();
				 $("input[name='corpDate']:last").val('');
		    }
			ASM.comp.calendar($("input[name='corpDate']:last"),{showOn: "both"});
			$("img.ui-datepicker-trigger").attr("style","margin-left:5px; vertical-align:middle; cursor:pointer;"); //이미지버튼 style적용


			
			//면허등록일 마스킹
			$("input[name='licenseDate']").mask("9999-99-99");
			//법인설립일 마스킹
			$("input[name='corpDate']").mask("9999-99-99");
			
		});
		
		
		// 면허별실적 삭제 버튼 바인딩
		$('.btn_del_license').bind('click', function(e) {
			e.preventDefault();
			
			if($("input[name=delLicense]:checked").length < 1){
				alert('삭제할 항목을 선택하세요');
				return false;
			}
			
			//DB에 존재하지 않고 화면상에만 존재할 경우 바로 삭제 시키기
			$("input[name=delLicense]:checked").each(function() {
				//alert($(this).val());
				if($(this).val() == 'on'){
					$(this).parent().parent().remove();
				}
			});
			
			//화면에만 존재하는 데이터 삭제인 경우 DB삭제 필요없음.
			if($("input[name=delLicense]:checked").length < 1){
				return false;
			}
			
			//면허별실적 정보삭제
			ASM.ajax.post('/admin/member/licenseDelete.json', {
				formSelector : '#searchForm',
				before : function() {
					return confirm('면허별실적을 삭제 하시겠습니까?')	;
				},
				success : function(data, processResult) {
					$("input[name=delLicense]:checked").each(function() {
						$(this).parent().parent().remove();
						
					});
					
				} 			
			});
			
		});
		*/
		
	});


	function fnMemoSubmit(){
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
  				$("#memoList").html("");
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
  							
  							$("#memoList").append(html);
  			    });
   			}
  		});
	}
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

</script>
<!-- //* 포인트 부분추가 시작 */ -->
<iframe name="_proc" src="about:blank" width="0" height="0"  style="" ></iframe> <!-- 추가 -->
<!-- //* 포인트 부분추가 끝 */ -->
</body>
</html>
