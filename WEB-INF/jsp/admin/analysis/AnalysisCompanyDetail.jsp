<%@page import="java.util.Date"%>
<%@page import="java.util.Calendar"%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/WEB-INF/jsp/common/layout/includeCommon.jsp" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
	<jsp:include page="/WEB-INF/jsp/common/layout/includeAdminHead.jsp" />
<link rel="stylesheet" href="/resources/admin/css/Popup_ad.css" type="text/css" />	
	
	
<style type="text/css">
.table100 {
	padding: 5px;
	border-width: 1px;
	border-style: outset;
	border-color: #75b3f2;
	border-collapse: collapse;
	background-color: transparent;
}
.table100 th {
	padding: 5px;
	border-width: 1px;
	border-style: inset;
	border-color: #75b3f2;
	background-color: #ecf6ff;
}
.table100 td {
	padding: 5px;
	border-width: 1px;
	border-style: inset;
	border-color: #75b3f2;
	background-color: white;
}
.table100 tbody .tbg {
	color:#0f79aa;
	background:#ecf6ff;
	text-align:center;
	font-weight:bold;
}
.table100 tbody .thb {
	border-right:none;
}
</style>
	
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
				
				<!--[Left]-->
				<jsp:include page="/WEB-INF/jsp/common/layout/includeAdminNavi.jsp" />
				<!--[Left End]-->

				<!--[Title]-->
				<div class="body_ico_title body_cont_title body_cont_line">${menuInfo.name }</div>
				<div class="body_cont_line2"></div>
				<!--[Title End]-->

					<!--[Content area]-->
					<div class="cont_box">
	
						<!--[Table content area]-->
						<div class="table_box">
	
							<div style="margin-bottom:10px;">
	                        
							
								<div class="fl fb">[업체정보]</div>
								
	                        	<form id="companyInfoForm" method="post">
	                        		<input type="hidden" name="mpNum" value="${member.mpNum }" />
	                        		<input type="hidden" name="mpId" value="${member.mpId }" />
	                        	
									<div class="fr">
									    <input type="checkbox" name="etcYn" id="etcYn" value="Y" <c:if test="${member.etcYn eq 'Y'}"> checked</c:if> /> <label for="etcYn">특이</label>&nbsp;&nbsp;
										<input type="radio" name="mpFlag" id="mpFlag0" value="0" <c:if test="${member.mpFlag eq '0'}"> checked</c:if> /> <label for="mpFlag0"><span class="gray">정상업체</span></label>
										<input type="radio" name="mpFlag" id="mpFlag1" value="1" <c:if test="${member.mpFlag eq '1'}"> checked</c:if> /> <label for="mpFlag1"><span class="blue">신규업체</span></label>
										<input type="radio" name="mpFlag" id="mpFlag2" value="2" <c:if test="${member.mpFlag eq '2'}"> checked</c:if> /> <label for="mpFlag2"><span class="brown">정지대기업체</span></label>
										<input type="radio" name="mpFlag" id="mpFlag3" value="3" <c:if test="${member.mpFlag eq '3'}"> checked</c:if> /> <label for="mpFlag3"><span class="red">임의투찰업체</span></label>
										<input type="radio" name="mpFlag" id="mpFlag4" value="4" <c:if test="${member.mpFlag eq '4'}"> checked</c:if> /> <label for="mpFlag4"><span class="green">경영상태감점업체</span></label>
										<input type="radio" name="mpFlag" id="mpFlag5" value="5" <c:if test="${member.mpFlag eq '5'}"> checked</c:if> /> <label for="mpFlag5"><span class="bora2">진행(관리)업체</span></label>
									</div>
									
									<div class="clear" style="margin-bottom:10px;"></div>
		
									<table width="100%" class="table100">
										<caption>
										목록
										</caption>
		
										<tbody>
											<tr>
												<td class="tbg" width="10%">업체명</td>
												<td width="40%">
													<a href="#" class="blue btn_go_member_detail" asm-data="mpNum=${member.mpNum }">${member.mpCName}</a>
													(ID : ${member.mpId} / PW : ${member.mpPw})
													<input type="button" class="btn_go_bidding_manage_list" asm-data="mpCName=${member.mpCName}" asm-data1="analysisManagerIdx=${member.analysisManagerIdx}" value="투찰관리" />
												</td>
												<td class="tbg" width="10%">사업자번호</td>
												<td class="thb">${member.mpBusyNum}</td>
											</tr>
											<tr>
												<td class="tbg" width="10%">업태</td>
												<td>${member.mpCKindType}</td>
												<td class="tbg" width="10%">대표자</td>
												<td class="thb">${member.mpPresident}</td>
											</tr>
											<tr>
												<td class="tbg" width="10%">팩스</td>
												<td>
												${member.mpManagerFax}
												</td>
												<td class="tbg" width="10%">전화</td>
												<td class="thb">${member.mpManagerTel}</td>
											</tr>
											<tr>
											    <td class="tbg" width="10%">담당자</td>
												<td>
												<c:if test="${!empty member.mpManagerName}"><p>${member.mpManagerName}&nbsp;[${member.mpManagerHp}]</p></c:if>
												<c:if test="${!empty member.mpManagerName1}"><p>${member.mpManagerName1}&nbsp;[${member.mpManagerHp1}]</p></c:if>
												<c:if test="${!empty member.mpManagerName2}"><p>${member.mpManagerName2}&nbsp;[${member.mpManagerHp2}]</p></c:if>
												<c:if test="${!empty member.mpManagerName3}"><p>${member.mpManagerName3}&nbsp;[${member.mpManagerHp3}]</p></c:if>
												<c:if test="${!empty member.mpManagerName4}"><p>${member.mpManagerName4}&nbsp;[${member.mpManagerHp4}]</p></c:if>
												</td>
												<td class="tbg" width="10%">휴대폰</td>
												<td class="thb">
													<select name="smsTimeType">
														<option value="">선택</option>
														<option value="AM1" <c:if test="${member.smsTimeType eq 'AM1' }">selected</c:if>>오전1</option>
														<option value="AM2" <c:if test="${member.smsTimeType eq 'AM2' }">selected</c:if>>오전2</option>
														<option value="PM1" <c:if test="${member.smsTimeType eq 'PM1' }">selected</c:if>>오후1</option>
														<option value="PM2" <c:if test="${member.smsTimeType eq 'PM2' }">selected</c:if>>오후2</option>
													</select>
													<font color="red">※ SMS 발송 시간을 설정</font>
													<a href="#" class="btn27 btnBase27 btn_sms_popup"><span>SMS</span></a>
													
													</td>
											</tr>
											<tr>
												<td class="tbg" width="10%">종합업체</td>
												<td><input type="radio" name="construction_company_type" value="2" id="construction_company_type_2" <c:if test="${member.constructionCompanyType eq '2'}"> checked="checked"</c:if>/><label for="construction_company_type_2">종합건설사</label>
												 	<input type="radio" name="construction_company_type" value="1" id="construction_company_type_1" <c:if test="${member.constructionCompanyType eq '1'}"> checked="checked"</c:if>/><label for="construction_company_type_1">일반</label>
												</td>
												<td class="tbg" width="10%">기타 연락처</td>
												<td class="thb">
													<table width="100%" class="table06">
														<caption>
															목록
														</caption>
						
														<tbody>
															<tr>
																<td >
																	<div id="phoneList">
																		<c:forEach items="${phoneList}" var="row">
																			<div id="phone${row.mpPhoneIdx}">
																				<%-- <div style="margin-bottom:10px; padding-right:10px;width:180px;float: left;" class="txt_l">
																					${row.registDate} ${row.name} 
																				</div> --%>
																				<div>
																					${row.phoneNumber} : ${row.phoneDesc }
																					<a href="javascript:fnPhoneUpdate(${row.mpPhoneIdx }, '${row.phoneNumber}', '${row.phoneDesc }')">[수정]</a>
																					<a href="javascript:fnPhoneDelete(${row.mpPhoneIdx })">[삭제]</a>
																				</div>
																			</div>
																		</c:forEach>
																	</div>
																</td>
															</tr>
														</tbody>
													</table>
												</td>
											</tr>
											<tr>
												<td class="tbg" width="10%">전자우편</td>
												<td>${member.mpManagerEmail}</td>
												<td class="tbg" width="10%">나의입찰실 지점</td>
												<td class="thb">
												    <input type="radio" name="view_yn" value="Y" <c:if test="${member.viewYn eq 'Y'}"> checked="checked"</c:if>/><label for="viewYn">표시</label>
												 	<input type="radio" name="view_yn" value="N" <c:if test="${empty member.viewYn or member.viewYn eq 'N'}"> checked="checked"</c:if>/><label for="viewYn">미표시</label>
												</td>
											</tr>
											<tr>
												<td class="tbg" width="10%">사업장 주소</td>
												<td>${member.mpBusAddr1} ${member.mpBusAddr2}</td>
												<td class="tbg" width="10%">우편물 주소</td>
												<td class="thb">${member.mpPerAddr1} ${member.mpPerAddr2}</td>
											</tr>
											<tr>
												<td class="tbg" width="10%">지역</td>
												<td><input name="sido" type="text" value="${analysisService.sido}" /></td>
												<td class="tbg" width="10%">관내</td>
												<td class="thb"><input name="gugun" type="text" value="${analysisService.gugun}" /></td>
											</tr>
											<tr>
												<td class="tbg" width="10%">의뢰일자</td>
												<td>
													<mr:formatDate var="analysisServiceRegDate" type="integer" value="${analysisService.regDate }" pattern="yyyy-MM-dd" />
													<input name="regDate" type="text" value="${analysisServiceRegDate}" class="text_half datepicker" />
													<span><a href="#" class="btn_open_datepicker"><img src="${resourcePrefix}/images/common/an_btn_cal.gif" align="absmiddle" alt="달력" /></a></span>
													<label for="">제시일자</label>
													<select name="presentedDay">
														<c:forEach begin="1" end="7" var="num">
															<option value="${num }" <c:if test="${member.presentedDay eq num }">selected</c:if>>${num }</option>
														</c:forEach>
													</select>
													일전
												</td>
												<td class="tbg" width="10%">종류</td>
												<td class="thb">
													<webcmm:combo items="${productList }" type="select" name="item" selected="${analysisPayInfo.item }" />
													
													<webcmm:combo items="${productPerList }" type="select" name="bidper" selected="${analysisPayInfo.bidper }" />%
													
													<webcmm:combo items="${productStatusList }" type="select" name="pstatus" selected="${analysisPayInfo.pstatus }" />
												</td>
											</tr>
											<tr>
												<td class="tbg" width="10%">면허</td>
												<td>
													<webcmm:combo items="${licenseServiceList }" type="radio" name="licenseCount" selected="${analysisService.licenseCount }" />
												</td>
												<td class="tbg" width="10%">종료일</td>
												<td class="thb">${member.mpEndTimeStr }</td>
											</tr>
											<tr>
												<td class="tbg" width="10%">협회가입여부</td>
												<td>
													<input name="mpStat3" type="radio" value="YES" <c:if test="${member.mpStat3 eq 'YES'}"> checked</c:if> /> 가입
													<input name="mpStat3" type="radio" value="NO" <c:if test="${member.mpStat3 eq 'NO'}"> checked</c:if> /> <span class="fb">미가입</span>
												</td>
												<td class="tbg" width="10%">정보이용등록</td>
												<td class="thb">
													<input name="mpStat4" type="radio" value="YES" <c:if test="${member.mpStat4 eq 'YES'}"> checked</c:if> /> <span class="fb">등록</span>
													<input name="mpStat4" type="radio" value="NO" <c:if test="${member.mpStat4 eq 'NO'}"> checked</c:if> /> 미등록
												</td>
											</tr>
											<tr>
												<td class="tbg" width="10%">내림설정</td>
												<td>
													<webcmm:combo items="${cutConfigList }"
													              type="radio"
													              name="cutConfigType"
													              id="cutConfigType"
													              selected="${!empty member.cutConfigType ? member.cutConfigType : 3 }" />
													<input type="radio" name="cutConfigType" id="cutConfigType_5" value="5" ${member.cutConfigType eq '5' ? "selected":""}/>
													<label for="cutConfigType_5">절삭없음</label>
												</td>
												<td class="tbg" width="10%">사용자설정</td>
												<td class="thb">
													<webcmm:combo items="${myBoxConfigList }" type="radio" name="myboxConfigType" id="myboxConfigType" selected="${member.myboxConfigType }" />
												</td>
											</tr>
											<tr>
												<td class="tbg" width="10%">낙찰현황표시</td>
												<td colspan="3" class="thb">
													<input type="radio" name="nakchal_yn" value="Y" <c:if test="${member.nakchalYn eq 'Y'}"> checked="checked"</c:if>/><label for="nakchal_yn">표시</label>
												 	<input type="radio" name="nakchal_yn" value="N" <c:if test="${empty member.nakchalYn or member.nakchalYn eq 'N'}"> checked="checked"</c:if>/><label for="nakchal_yn">미표시</label>
												</td>
											</tr>
											<tr>
												<td class="tbg" width="10%">무정전/지중</td>
												<td class="thb">
													<input type="checkbox" name="check1_yn" value="Y" <c:if test="${member.check1Yn eq 'Y'}"> checked="checked"</c:if>/><label for="check1_yn">무정전</label>
												 	<input type="checkbox" name="check3_yn" value="Y" <c:if test="${member.check3Yn eq 'Y'}"> checked="checked"</c:if>/><label for="check3_yn">지중배전</label>
												</td>
												<td class="tbg" width="10%">한전단가</td>
												<td class="thb">
													<input type="checkbox" name="check2_yn" value="Y" <c:if test="${member.check2Yn eq 'Y'}"> checked="checked"</c:if>/><label for="check2_yn">고압 가능</label>
												 	<input type="checkbox" name="check4_yn" value="Y" <c:if test="${member.check4Yn eq 'Y'}"> checked="checked"</c:if>/><label for="check4_yn">지중 가능</label>
												</td>
											</tr>
											<tr>
												<td class="tbg" width="10%">도내/관내</td>
												<td class="thb" colsapn="3">
													<input type="checkbox" name="check5_yn" value="Y" <c:if test="${member.check5Yn eq 'Y'}"> checked="checked"</c:if>/><label for="check5_yn">도내</label>
												 	<input type="checkbox" name="check6_yn" value="Y" <c:if test="${member.check6Yn eq 'Y'}"> checked="checked"</c:if>/><label for="check6_yn">관내</label>
												</td>
											</tr>
											<tr>
												<td class="tbg" width="10%">특이사항</td>
												<td colspan="3" class="thb">
													<textarea name="mpAdminMemo" style="width:98%; height:100px;">${member.mpAdminMemo}</textarea>
<%-- 													<input name="mpAdminMemo" type="text" style="width:98%;" value="${member.mpAdminMemo}" /> --%>
												</td>
											</tr>
											<tr>
												<td class="tbg" width="10%">분석부 메모</td>
												<td colspan="3" class="thb">
													<table width="100%" class="table06">
														<caption>
															목록
														</caption>
						
														<tbody>
															<tr>
																<td >
																	<div id="analysisMemoList" style="overflow-y: scroll; height:300px;">
																	<c:forEach items="${analysisMemoList}" var="row">
																		<div id="memo${row.seq}">
																			<div style="margin-top:5px; padding-right:10px;width:180px;float: left;" class="txt_l">
																			${row.registDate} ${row.name} <br/>
																			<c:if test="${adminStaff.idx eq row.idx}">
																			<a href="javascript:fnMemoDelete(${row.seq})">[삭제]</a>
																			<a href="javascript:fnMemoUpdate(${row.seq})">[수정]</a>
																			</c:if>
																			</div>
																			<div style='float: left;width:60%;'>
																			<textarea id="memosub${row.seq}" rows="3" style="border:none;width:130%;">${row.memo}</textarea>
																			</div>
																			<div style="clear: both;"></div>
																		</div>
																	</c:forEach>
																	</div>
																	
																</td>
															</tr>
														</tbody>
													</table>
												</td>
											</tr>
											<tr>
												<td class="tbg" width="10%">영업부 메모</td>
												<td colspan="3" class="thb">
													<table width="100%" class="table06">
														<caption>
															목록
														</caption>
						
														<tbody>
															<tr>
																<td >
																	<div id="businessMemoList" style="overflow-y: scroll; height:100px;">
																	<c:forEach items="${businessMemoList}" var="row">
																		<div id="memo${row.seq}">
																			<div style="margin-top:5px; padding-right:10px;width:180px;float: left;" class="txt_l">
																			${row.registDate} ${row.name} 
																			<c:if test="${adminStaff.idx eq row.idx}">
																			<a href="javascript:fnMemoDelete(${row.seq })">[삭제]</a>
																			<a href="javascript:fnMemoUpdate(${row.seq})">[수정]</a>																			
																			</c:if>
																			</div>
																			<div style='float: left;width:60%;'>
																			<textarea id="memosub${row.seq}" style="border:none;width:130%">${row.memo}</textarea>
																			</div>
																			<div style="clear: both;"></div>
																		</div>
																	</c:forEach>
																	</div>
																</td>
															</tr>
														</tbody>
													</table>
												</td>
											</tr>
											<tr>
												<td class="tbg" width="10%">업체 메모</td>
												<td colspan="3" class="thb">
													<table width="100%" class="table06">
														<caption>
															목록
														</caption>
						
														<tbody>
															<tr>
																<td >
																	<div id="exeMemoList" style="overflow-y: scroll; height:100px;">
																	<c:forEach items="${exeMemoList}" var="row">
																		<div id="memo${row.seq}">
																			<div style="margin-bottom:10px; padding-right:10px;width:180px;float: left;" class="txt_l">
																			${row.registDate} ${row.name} 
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
												</td>
											</tr>
											<tr>
												<td class="tbg" width="10%">기존 메모</td>
												<td colspan="3" class="thb">
													<textarea name="mpLevelDetail" style="width:98%; height:80px;" disabled="disabled">${member.mpLevelDetail}</textarea>
												</td>
											</tr>
										</tbody>
		
									</table>
	
	                        	</form>
	                        	
								<!--[Button]-->
								<div style="padding-top:10px; margin-right:10px; text-align:right;">
									<a href="#" class="btn27 btnGreen27" id="phone_btn"><span>기타 전화번호 추가</span></a>
									<a href="#" class="btn27 btnGreen27" id="memo_btn"><span>메모달기</span></a>
									<a href="#" class="btn27 btnGray27 btn_go_front_custom_config" asm-data="mpNum=${member.mpNum }&serverSeq=${member.serverSeq}"><span>맞춤정보 환경설정</span></a>
									<a href="#" class="btn27 btnGray27 btn_go_front_mybox_bidroom" asm-data="mpNum=${member.mpNum }&serverSeq=${member.serverSeq}"><span>나의입찰실 바로가기</span></a>
									<!-- <a href="#" class="btn27 btnGray27 btn_call_company"><span>통화</span></a> -->
									<a href="#" class="btn27 btnGray27 btn_update_company_info"><span>완료</span></a>
								</div>
								<!--[Button end]-->
							</div>

							<div class="fl fb">[계약]</div>
							<div class="clear" style="margin-bottom:10px;"></div>
	                        <div class="Board_viewDIV">
		
								<div style="margin-bottom:10px;">
									<table width="100%" class="table100" style="border:#2077bc 2px solid;">
										<caption>
											목록
										</caption>
	
										<colgroup>
											<col width="12%" />
											<col width="12%" />
											<col width="15" />
											<col width="15%" />
											<col width="31%" />
											<col width="15%" />
										</colgroup>
		
										<tbody>
											<tr>
												<th class="tbg">계약 번호</th>
												<th class="tbg">계약 금액</th>
												<th class="tbg">시작일</th>
												<th class="tbg">마감일</th>
												<th class="tbg">메모</th>
												<th class="tbg"></th>
											</tr>
											<c:choose>
												<c:when test="${!empty contractList }">
													<c:forEach var="contract" items="${contractList}" varStatus="status">
														<tr>
															<td class="txt_c">
																<input type="hidden" name="idx" value="${contract.idx }" />
																<input name="contractNumber" type="text" value="${contract.contractNumber }" class="text" />
															</td>
															<td class="txt_c"><input name="contractPrice" type="text" value="${contract.contractPrice }" class="text" /></td>
															<td class="txt_c">
																<input name="contractStartDd" type="text" value="${contract.contractStartDdStr }" class="datepicker" style="width:60%" />
																<span><a href="#" class="btn_open_datepicker"><img src="${resourcePrefix}/images/common/an_btn_cal.gif" align="absmiddle" alt="달력" /></a></span>
															</td>
															<td class="txt_c">
																<input name="contractEndDd" type="text" value="${contract.contractEndDdStr }" class="datepicker" style="width:60%" />
																<span><a href="#" class="btn_open_datepicker"><img src="${resourcePrefix}/images/common/an_btn_cal.gif" align="absmiddle" alt="달력" /></a></span>
															</td>
															<td class="txt_c"><input name="contractMemo" type="text" value="${contract.contractMemo }" class="text" /></td>
															<td class="txt_c thb" style="width:10%;">
																<span><a href="#" class="btn27 btnGray27 btn_update_contract"><span>수정</span></a></span>
																<span><a href="#" class="btn27 btnGray27 btn_delete_contract"><span>삭제</span></a></span>
															</td>
														</tr>
													</c:forEach>
												</c:when>
											</c:choose>
										</tbody>
										<tfoot style="border-top:#2077bc 2px solid;background-color:#0f79aa">
											<tr>
												<td class="txt_c"><input name="contractNumber" type="text" value="" class="text" /></td>
												<td class="txt_c"><input name="contractPrice" type="text" value="" class="text" /></td>
												<td class="txt_c">
													<input name="contractStartDd" type="text" value="" class="datepicker" style="width:60%" />
													<span><a href="#" class="btn_open_datepicker"><img src="${resourcePrefix}/images/common/an_btn_cal.gif" align="absmiddle" alt="달력" /></a></span>
												</td>
												<td class="txt_c">
													<input name="contractEndDd" type="text" value="" class="datepicker" style="width:60%" />
													<span><a href="#" class="btn_open_datepicker"><img src="${resourcePrefix}/images/common/an_btn_cal.gif" align="absmiddle" alt="달력" /></a></span>
												</td>
												<td class="txt_c"><input name="contractMemo" type="text" value="" class="text" /></td>
												<td class="txt_c thb" style="width:10%;">
													<span><a href="#" class="btn27 btnBase27 btn_insert_contract"><span>추가</span></a></span>
												</td>
											</tr>
										</tfoot>
		
									</table>
								</div>
	
	                        </div>
							<div class="fl fb" style="margin-top:30px;">[경영상태 및 년도별실적]</div>
							<div class="clear" style="margin-bottom:10px;"></div>
	                        <div class="Board_viewDIV">
	                        
	                        	<form id="companyAssetForm" method="post">
	                        		<input type="hidden" name="mpNum" value="${member.mpNum }" />
	                        		<input type="hidden" name="mpId" value="${member.mpId }" />
		
									<div style="margin-bottom:10px;">
			
										<table width="100%" class="table100">
											<caption>
												목록
											</caption>
			
											<tbody>
												<tr>
													<th colspan="8" class="tbg thb">경영상태</th>
												</tr>
												<tr>
													<th colspan="4" class="tbg">경영상태</th>
													<th colspan="2" class="tbg">평균비율</th>
													<th colspan="2" class="tbg thb">진단비율</th>
												</tr>
												<tr>
													<th class="txt_c">유동자산</th>
													<th class="txt_c">유동부채</th>
													<th class="txt_c">부채총계</th>
													<th class="txt_c">자본총계</th>
													<th class="txt_c">유동</th>
													<th class="txt_c">부채</th>
													<th class="txt_c">유동비율(%)</th>
													<th class="txt_c thb">부채비율(%)</th>
												</tr>
												<tr>
													<td class="txt_c">
														<input type="text"  name="currentAssets" id="CurrentAssets" onblur="Sum('MoveRate')" value="${companyAsset.currentAssets }" class="text" />
													</td>
													<td class="txt_c">
														<input name="floatingLiabilities" id="FloatingLiabilities" type="text" onblur="Sum('MoveRate')" value="${companyAsset.floatingLiabilities }" class="text" />
													</td>
													<td class="txt_c">
														<input name="totalLiabilities" id="TotalLiabilities" type="text" onblur="Sum('LiabilitiesRate')" value="${companyAsset.totalLiabilities }" class="text" />
													</td>
													<td class="txt_c">
														<input name="totalAssets" id="TotalAssets" type="text" onblur="Sum('LiabilitiesRate')" value="${companyAsset.totalAssets }" class="text" />
													</td>
													
													<td class="txt_c">
														<input name="tMoveRate" id="tMoveRate" type="text" onblur="Sum('MoveRate')" value="${companyAsset.tMoveRate }" class="text" />
													</td>
													<td class="txt_c">
														<input type="text" name="tLiabilitiesRate" id="tLiabilitiesRate" onblur="Sum('LiabilitiesRate')" value="${companyAsset.tLiabilitiesRate }" class="text" />
													</td>
													
													<td class="txt_c">
														<input type="text" name="moveRate" id="MoveRate" value="${companyAsset.moveRate }" class="text" />
													</td>
													<td class="txt_c thb">
														<input name="liabilitiesRate" id="LiabilitiesRate" type="text" value="${companyAsset.liabilitiesRate }" class="text" />
													</td>
												</tr>
											</tbody>
			
										</table>
									</div>
			
									<div style="margin-bottom:10px;">
										<table width="100%" class="table100" style="border:#2077bc 2px solid;">
											<caption>
												목록
											</caption>
			
											<tbody>
												<tr>
													<th colspan="7" class="tbg thb">연도별실적</th>
												</tr>
												<tr>
													<fmt:formatDate value="<%=new Date() %>" pattern="yyyy" var="year"/>
													<c:forEach begin="0" end="4" var="minus" step="1">
													<c:set var="setYear" value="${year - 5 + minus}"/>
													<th class="txt_c">${setYear}</th>
													</c:forEach>
													<th class="txt_c">3년간실적합계</th>
													<th class="txt_c thb">5년간실적합계</th>
												</tr>
												<tr>
												
													<c:set var="result3Year" value="0"/>
													<c:set var="result5Year" value="0"/>
													<c:forEach begin="0" end="4" var="minus" step="1">
													<c:set var="setYear" value="${year - 5 + minus}"/>
													<td class="txt_c">
														<c:set var="result" value="0"/>
														 
														<c:forEach items="${companyResult}" var="row">
														<c:if test="${setYear == row.year}">
														<c:set var="result" value="${row.result}" />
														</c:if>
														</c:forEach>
														<c:if test="${minus < 3}">
														<c:set var="result3Year" value="${result3Year + result}"/>
														</c:if>
														<c:set var="result5Year" value="${result5Year + result}"/>
														<input name="year_${setYear}" type="text" value="${result}" class="text result_money" />
													</td>
													</c:forEach>
													
													<td class="txt_c">
														<span class="money3"><fmt:formatNumber value="${result3Year }" pattern="#,###" /></span>
													</td>
													<td class="txt_c thb">
														<span class="money5"><fmt:formatNumber value="${result5Year }" pattern="#,###" /></span>
													</td>
												</tr>
											</tbody>
			
										</table>
			
										<!--[Button]-->
										<div style="padding-top:10px; margin-right:10px; text-align:right;">
											<a href="#" class="btn27 btnGray27 btn_update_company_asset"><span>수정</span></a>
										</div>
										<!--[Button end]-->
									</div>
								</form>
	
	                        </div>
							<div class="fl fb" style="margin-top:30px;">[종목]</div>
							<div class="clear" style="margin-bottom:10px;"></div>
	                        <div class="Board_viewDIV">
		
								<div style="margin-bottom:10px;" style="border:#2077bc 2px solid;">
									<table width="100%" class="table100" style="border:#2077bc 2px solid;">
										<caption>
											목록
										</caption>
		
										<tbody>
											<tr>
												<th class="tbg">구분</th>
												<th class="tbg">면허</th>
												<th class="tbg">3년실적</th>
												<th class="tbg">5년실적</th>
												<th class="tbg">조달(구매:신용평가)</th>
												<th class="tbg">지방(구매:신인도)</th>
												<th class="tbg">시공능력(구매:기타)</th>
												<th class="tbg">면허취득일</th>
												<th class="tbg">기준연도</th>
												<th class="tbg"></th>
											</tr>
											<c:choose>
												<c:when test="${!empty licenseInfoList }">
													<c:forEach var="licenseInfo" items="${licenseInfoList}" varStatus="status">
														<tr>
															<td class="txt_c">
																<input type="hidden" name="idx" value="${licenseInfo.idx }" />
																<input type="hidden" name="ltype" value="0" />
																<%-- <webcmm:combo items="${partCodeList }" type="select" name="ltype" selected="${licenseInfo.ltype }" /> --%>
																<c:if test="${licenseInfo.webView eq 'Y'}"><b style="color:red">주력</b></c:if>
																<c:if test="${(4999>=licenseInfo.code and licenseInfo.code >= 4989) or (6203>=licenseInfo.code and licenseInfo.code >=6201)}"><b style="color:red">대</b></c:if>
															</td>
															<td class="txt_c">
																<%-- <webcmm:combo items="${licenseCodeList }" type="select" name="lname" selected="${licenseInfo.lname }" style="width: 100px;" /> --%>
																<select name="lname" style="width: 100px;">
																<c:forEach var="licenseCode" items="${licenseCodeList}" varStatus="status">
																<option value="${licenseCode.code}" ${licenseCode.code eq licenseInfo.lname ? "selected":""} ${(4999>=licenseCode.code and licenseCode.code >= 4989) or (6203>=licenseCode.code and licenseCode.code >=6201) ? 'style="color:red"':''}>${licenseCode.name}(${licenseCode.code})</option>
																</c:forEach>
																</select>
															</td>
															<td class="txt_c"><input name="siljuk" type="text" value="<fmt:formatNumber value="${licenseInfo.siljuk}" pattern="#,###" />" onblur="getNumber(this);" class="text" /></td>
															<td class="txt_c"><input name="siljuk5" type="text" value="<fmt:formatNumber value="${licenseInfo.siljuk5}" pattern="#,###" />" onblur="getNumber(this);" class="text" /></td>
															<td class="txt_c"><input name="jodal" type="text" value="<fmt:formatNumber value="${licenseInfo.jodal}" pattern="#,###" />" onblur="getNumber(this);"" class="text" /></td>
															<td class="txt_c"><input name="jibang" type="text" value="<fmt:formatNumber value="${licenseInfo.jibang}" pattern="#,###" />" onblur="getNumber(this);" class="text" /></td>
															<td class="txt_c"><input name="sigongNungRuk" type="text" value="<fmt:formatNumber value="${licenseInfo.sigongNungRuk}" pattern="#,###" />" onblur="getNumber(this);" class="text" /></td>
															<td class="txt_c">
																<input name="licenseDate" type="text" value="${licenseInfo.licenseDate}" class="text datepicker" style="width:60%"  />
																<span><a href="#" class="btn_open_datepicker"><img src="${resourcePrefix}/images/common/an_btn_cal.gif" align="absmiddle" alt="달력" /></a></span>
															</td>
															<td class="txt_c">
																<!--<webcmm:combo items="${licenseStandardYearList }" type="select" name="standardYear" selected="${licenseInfo.standardYear }" />-->
																<c:set var = "now" value = "<%=new java.util.Date() %>" />
																<fmt:formatDate pattern = "yyyy" value="${now}" var="preYear"/>
																<select name="standardYear">
																<option value="">선택</option>
																<option value="${preYear}" ${licenseInfo.standardYear eq preYear ? "selected":""}>${preYear}</option>
																<option value="${preYear-1}" ${licenseInfo.standardYear eq preYear-1 ? "selected":""}>${preYear-1}</option>
																<option value="${preYear-2}" ${licenseInfo.standardYear eq preYear-2 ? "selected":""}>${preYear-2}</option>
																<option value="${preYear-3}" ${licenseInfo.standardYear eq preYear-3 ? "selected":""}>${preYear-3}</option>
																<option value="${preYear-4}" ${licenseInfo.standardYear eq preYear-4 ? "selected":""}>${preYear-4}</option>
																<option value="2017" ${licenseInfo.standardYear eq '2017' ? "selected":""}>2017</option>
																<option value="2016" ${licenseInfo.standardYear eq '2016' ? "selected":""}>2016</option>
																<option value="2015" ${licenseInfo.standardYear eq '2015' ? "selected":""}>2015</option>
																<option value="2014" ${licenseInfo.standardYear eq '2014' ? "selected":""}>2014</option>
																<option value="2013" ${licenseInfo.standardYear eq '2013' ? "selected":""}>2013</option>
																</select>
															</td>
															<td class="txt_c thb" style="width:10%;">
																<span><a href="#" class="btn27 btnGray27 btn_update_license_info"><span>수정</span></a></span>
																<span><a href="#" class="btn27 btnGray27 btn_delete_license_info"><span>삭제</span></a></span>
															</td>
														</tr>
													</c:forEach>
												</c:when>
											</c:choose>
										</tbody>
										<tfoot style="border-top:#2077bc 2px solid;background-color:#0f79aa">
											<tr>
												<td class="txt_c">
												    <input type="hidden" name="ltype" value="0" />
													<%-- <webcmm:combo items="${partCodeList }" type="select" name="ltype" selected="${licenseInfo.ltype }" /> --%>
												</td>
												<td class="txt_c">
													<%-- <webcmm:combo items="${licenseCodeList }" type="select" name="lname" style="width: 100px;" /> --%>
													<select name="lname" style="width: 100px;">
													<c:forEach var="licenseCode" items="${licenseCodeList}" varStatus="status">
													<option value="${licenseCode.code}" ${(4999>=licenseCode.code and licenseCode.code >= 4989) or (6203>=licenseCode.code and licenseCode.code >=6201) ? 'style="color:red"':''}>${licenseCode.name} (${licenseCode.code})</option>
													</c:forEach>
													</select>
												</td>
												<td class="txt_c"><input name="siljuk" type="text" value="" onblur="getNumber(this);" class="text" /></td>
												<td class="txt_c"><input name="siljuk5" type="text" value="" onblur="getNumber(this);" class="text" /></td>
												<td class="txt_c"><input name="jodal" type="text" value="" onblur="getNumber(this);" class="text" /></td>
												<td class="txt_c"><input name="jibang" type="text" value="" onblur="getNumber(this);" class="text" /></td>
												<td class="txt_c"><input name="sigongNungRuk" type="text" value="" onblur="getNumber(this);" class="text" /></td>
												<td class="txt_c">
													<input name="licenseDate" type="text" value="0000-00-00" class="text datepicker" style="width:60%"  />
													<span><a href="#" class="btn_open_datepicker"><img src="${resourcePrefix}/images/common/an_btn_cal.gif" align="absmiddle" alt="달력" /></a></span>
												</td>
												<td class="txt_c">
													<webcmm:combo items="${licenseStandardYearList }" type="select" name="standardYear" />
												</td>
												<td class="txt_c thb" style="width:10%;">
													<span><a href="#" class="btn27 btnBase27 btn_insert_license_info"><span>추가</span></a></span>
												</td>
											</tr>
										</tfoot>
		
									</table>
								</div>
	
	                        </div>
	
							<div class="fl fb" style="margin-top:30px;">[면허]</div>
							<div class="clear" style="margin-bottom:10px;"></div>
	                        <div class="Board_viewDIV">
		
								<div style="margin-bottom:10px;">
									<table width="100%" class="table100" style="border:#2077bc 2px solid;">
										<caption>
											목록
										</caption>
		
										<tbody>
											<tr>
												<th class="tbg">면허</th>
												<th class="tbg">구분</th>
												<th class="tbg">투찰율</th>
												<th class="tbg">금액</th>
												<th class="tbg"></th>
											</tr>
											<c:choose>
												<c:when test="${!empty licenseList }">
													<c:forEach var="license" items="${licenseList}" varStatus="status">
														<tr>
															<td class="txt_c">
																<input type="hidden" name="idx" value="${license.idx }" />
																<input name="license" type="text" value="${license.license}" class="text" />
															</td>
															<td class="txt_c">
																<webcmm:combo items="${licenseTypeList }" type="select" name="licenseType" selected="${license.licenseType }" />
															</td>
															<td class="txt_c"><input name="percent" type="text" value="${license.percent}" class="text" /></td>
															<td class="txt_c"><input name="price" type="text" value="${license.price}" class="text" /></td>
															<td class="txt_c thb" style="width:10%;">
																<span><a href="#" class="btn27 btnGray27 btn_update_license"><span>수정</span></a></span>
																<span><a href="#" class="btn27 btnGray27 btn_delete_license"><span>삭제</span></a></span>
															</td>
														</tr>
													</c:forEach>
												</c:when>
											</c:choose>
										</tbody>
										<tfoot style="border-top:#2077bc 2px solid;background-color:#0f79aa">
											<tr>
												<td class="txt_c"><input name="license" type="text" value="" class="text" /></td>
												<td class="txt_c">
													<webcmm:combo items="${licenseTypeList }" type="select" name="licenseType" selected="${license.licenseType }" />
												</td>
												<td class="txt_c"><input name="percent" type="text" value="" class="text" /></td>
												<td class="txt_c"><input name="price" type="text" value="" class="text" /></td>
												<td class="txt_c thb" style="width:10%;">
													<span><a href="#" class="btn27 btnBase27 btn_insert_license"><span>추가</span></a></span>
												</td>
											</tr>
										</tfoot>
		
									</table>
								</div>
	
	                        </div>
	
							<div class="fl fb" style="margin-top:30px;">[미낙찰]&nbsp:총미낙찰 수 :<fmt:formatNumber value="${fn:length(bidNotList)}" pattern="###,###,###,##0"/>건, 총 미낙찰 금액 : <fmt:formatNumber value="${paramMap.bidNotTotalPrice}" pattern="###,###,###,##0"/></div>
							<div class="clear" style="margin-bottom:10px;"></div>
	                        <div class="Board_viewDIV">
	
								<div style="margin-bottom:10px;">
									<table width="100%" class="table100" style="border:#2077bc 2px solid;">
										<caption>
											목록
										</caption>
	
										<colgroup>
											<col width="15%" />
											<col width="30%" />
											<col width="15" />
											<col width="30%" />
											<col width="10%" />
										</colgroup>
	
										<tbody>
											<tr>
												<th class="tbg">날짜</th>
												<th class="tbg">발주처</th>
												<th class="tbg">금액</th>
												<th class="tbg">메모</th>
												<th class="tbg"></th>
											</tr>
											<c:choose>
												<c:when test="${!empty bidNotList }">
													<c:forEach var="bidNot" items="${bidNotList}" varStatus="status">
														<tr>
															<td class="txt_c">
																<input type="hidden" name="idx" value="${bidNot.idx }" />
																<mr:formatDate var="regDate" type="integer" value="${bidNot.regDate}" pattern="yyyy-MM-dd" default=""/>
																<input name="regDate" type="text" value="${regDate }" class="text datepicker" style="width:60%" />
																<span><a href="#" class="btn_open_datepicker"><img src="${resourcePrefix}/images/common/an_btn_cal.gif" align="absmiddle" alt="달력" /></a></span>
															</td>
															<td class="txt_c"><input name="orderingName" type="text" value="${bidNot.orderingName}" class="text" /></td>
															<td class="txt_c"><input name="bidPrice" type="text" value="<fmt:formatNumber value="${bidNot.bidPrice}" pattern="#,###" />" class="text" /></td>
															<td class="txt_c"><textarea name="memo" rows="3" class="text" >${bidNot.memo}</textarea></td>
															<td class="txt_c thb" style="width:10%;">
																<span><a href="#" class="btn27 btnGray27 btn_update_bid_not"><span>수정</span></a></span>
																<span><a href="#" class="btn27 btnGray27 btn_delete_bid_not"><span>삭제</span></a></span>
															</td>
														</tr>
													</c:forEach>
												</c:when>
											</c:choose>
										</tbody>
										<tfoot style="border-top:#2077bc 2px solid;background-color:#0f79aa">
											<tr>
												<td class="txt_c">
													<input name="regDate" type="text" value="" class="text datepicker" style="width:60%" />
													<span><a href="#" class="btn_open_datepicker"><img src="${resourcePrefix}/images/common/an_btn_cal.gif" align="absmiddle" alt="달력" /></a></span>
												</td>
												<td class="txt_c"><input name="orderingName" type="text" value="" class="text" /></td>
												<td class="txt_c"><input name="bidPrice" type="text" value="" class="text" /></td>
												<td class="txt_c"><textarea name="memo" rows="3" class="text"></textarea></td>
												<td class="txt_c thb" style="width:10%;">
													<span><a href="#" class="btn27 btnBase27 btn_insert_bid_not"><span>추가</span></a></span>
												</td>
											</tr>
										</tfoot>
									</table>
								</div>
	
	                        </div>
							
							<div class="fl fb" style="margin-top:30px;">
							<font color="red">[낙찰]</font> 총낙찰 수 :<fmt:formatNumber value="${fn:length(bidList)}" pattern="###,###,###,##0"/>건, 총 낙찰 금액 : <fmt:formatNumber value="${paramMap.bidTotalPrice}" pattern="###,###,###,##0"/>
							<%-- / 총낙찰금액 : <fmt:formatNumber value="${detail.nakchalPriceSum}" pattern="###,###,###,##0"/>--%>
							</div>
							<div class="clear" style="margin-bottom:10px;"></div>
	                        <div class="Board_viewDIV">
	
								<div style="margin-bottom:10px;">
									<table width="100%" class="table100" style="border:#2077bc 2px solid;">
										<caption>
											목록
										</caption>
	
										<colgroup>
											<col width="30px;" />
											<col width="auto;" />
											<col width="auto;" />
											<col width="auto;" />
											<col width="auto;" />
											<col width="auto;" />
											<col width="auto;" />
											<col width="70px;" />
										</colgroup>
	
										<tbody>
											<tr style="border-bottom:#2077bc 2px solid;">
												<th class="tbg">번호</th>
												<th class="tbg">낙찰일</th>
												<th class="tbg">공고번호</th>
												<th class="tbg">공고명</th>
												<th class="tbg">면허</th>
												<th class="tbg">지역</th>
												<th class="tbg">낙찰가</th>
												<th class="tbg"></th>
											</tr>
											<c:choose>
												<c:when test="${!empty bidList }">
													<c:forEach var="bid" items="${bidList}" varStatus="status">													
														<tr>
															<td class="txt_c">${status.count}</td>
															<td class="txt_c">${bid.nakchalDate}</td>
															<td class="txt_c">${bid.noticeNumber}</td>
															<td class="txt_c">${bid.noticeName}</td>
															<td class="txt_c">${bid.license}</td>
															<td class="txt_c">${bid.local}</td>
															<td class="txt_c"><fmt:formatNumber value="${bid.nakchalPrice}" pattern="#,###" /></td>
															<td class="txt_c thb"><span><a href="#" class="btn27 btnGray27 btn_delete_bid" asm-data="seq=${bid.seq}"><span>삭제</span></a></span></td>
														</tr>
													</c:forEach>
												</c:when>
											</c:choose>
										</tbody>
										<tfoot style="border-top:#2077bc 2px solid;background-color:#0f79aa">
											<tr>
												<td class="txt_c" colspan="2">
													<input type="text" name="nakchalDate" id="nakchalDate" class="text datepicker" style="width:80px;" />
													<span><a href="#" class="btn_open_datepicker"><img src="${resourcePrefix}/images/common/an_btn_cal.gif" align="absmiddle" alt="달력" /></a></span>
												</td>
												<td class="txt_c">
													<input type="hidden" name="keyBaseTable" id="keyBaseTable" />
													<input type="text" name="noticeNumber" id="noticeNumber" />
													<a href="#" class="btn27 btnGray27 btn_search_noticeNumber" ><span>공고찾기</span></a>
												</td>
												<td class="txt_c"><input type="text" name="noticeName" style="width:80%" readonly="readonly"/></td>
												<td class="txt_c"><input type="text" name="license" readonly="readonly"/></td>
												<td class="txt_c"><input type="text" name="local"  readonly="readonly"/></td>
												<td class="txt_c"><input type="text" name="nakchalPrice"  style="text-align: right;" readonly="readonly"/></td>
												<td class="txt_c thb">
													<span><a href="#" class="btn27 btnBase27 btn_insert_bid"><span>추가</span></a></span>
												</td>
											</tr>
										</tfoot>
									</table>
								</div>
	
	                        </div>
	
						</div>
						<!--[Table content area end]-->
	
	
						<!--[Button]-->
						<div style="margin:auto; padding-top:10px; widtd:100px; text-align:center;">
							<a href="#" class="btn27 btnBase27 btn_cancel"><span>목록으로</span></a>
						</div>
						<!--[Button end]-->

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

<div id="dialog" title="업체메모등록">
<!-- 	<select id="memoType" style="margin-bottom:5px;">
		<option value="1">분석부</option>
		<option value="2">영업부</option>
	</select>
 -->	<textarea rows="10" cols="35" id="memo"></textarea>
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


<div class="ad_common_popup" id="sms_write" style="display: none;">
<form id="smsForm" name="smsForm" method="post">


<div class="ad_common_popupcont">


<!--[타이틀]-->
<div class="ad_popuptitle">
	SMS전송
</div>
<!--[타이틀 end]-->

<div class="ad_div_box">
	<div class="ad_div_box2">
		<!--[Search]-->
		<div>
			<p><input type="checkbox" name="sms_check" value="${member.mpPresidentHp}" id="${member.mpPresidentHp}"/><label for="${member.mpPresidentHp}">${member.mpPresident}:${member.mpPresidentHp}</label></p>
			<p><input type="checkbox" name="sms_check" value="${member.mpManagerHp}" id="${member.mpManagerHp}"/><label for="${member.mpManagerHp}">${member.mpManagerName}:${member.mpManagerHp}</label></p>
			<c:if test="${!empty member.mpManagerHp1}"><p><input type="checkbox" name="sms_check" value="${member.mpManagerHp1}" id="${member.mpManagerHp1}"/><label for="${member.mpManagerHp1}">${member.mpManagerName1}:${member.mpManagerHp1}</label></p></c:if>
			<c:if test="${!empty member.mpManagerHp2}"><p><input type="checkbox" name="sms_check" value="${member.mpManagerHp2}" id="${member.mpManagerHp2}"/><label for="${member.mpManagerHp2}">${member.mpManagerName2}:${member.mpManagerHp2}</label></p></c:if>
			<c:if test="${!empty member.mpManagerHp3}"><p><input type="checkbox" name="sms_check" value="${member.mpManagerHp3}" id="${member.mpManagerHp3}"/><label for="${member.mpManagerHp3}">${member.mpManagerName3}:${member.mpManagerHp3}</label></p></c:if>
			<c:if test="${!empty member.mpManagerHp4}"><p><input type="checkbox" name="sms_check" value="${member.mpManagerHp4}" id="${member.mpManagerHp4}"/><label for="${member.mpManagerHp4}">${member.mpManagerName4}:${member.mpManagerHp4}</label></p></c:if>
			<div id="sms_num_list">
			<c:forEach items="${phoneList}" var="row">
				<div id="sms${row.mpPhoneIdx}"><input type="checkbox" name="sms_check" value="${row.phoneNumber}" id="sms_${row.mpPhoneIdx}"/><label for="sms_${row.mpPhoneIdx}">${row.phoneDesc }:${row.phoneNumber}</label></div>
			</c:forEach>
			</div>
		</div>
		<!--[Search end]-->
	</div>
</div>


<!--[내용]-->
<div class="ad_popcont_div">

<table  class="table04">
	<caption>
		목록
	</caption>

	<tbody>
		<tr>
			<td class="tbg" style="width:300px;">
			<textarea cols="50" rows="8" name="sms" id="sms"></textarea>
			</td>
		</tr>
	</tbody>
</table>

</div>
<!--[내용 end]-->

<!--[팝업 닫기 버튼]-->
<div class="ad_popup_close">
	<a href="#" class="btn31 btnBase31 bClose" id="sms_close"><span>닫기</span></a>
	<a href="#" class="btn31 btnBase31 btn_sms_send"><span>전송</span></a>
</div>
<!--[팝업 닫기 버튼 end]-->

	</div>
</form>

</div>

<!-- Script Defined -->
<jsp:include page="/WEB-INF/jsp/common/layout/includeScript.jsp" />

<script type="text/javascript">

$(document).ready(function() {
	var noticeFlag = false;
	// 메모 다이얼로그 박스 세팅
	$( "#dialog" ).dialog({
		autoOpen: false,
		resizable: true,
		height:300,
		modal: true,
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
 
	// 메모등록 바인딩
	$( "#memo_btn" ).bind('click', function(e) {
		e.preventDefault();
		$( "#dialog" ).dialog( "open" );
	});
	
	// 달력 세팅
	ASM.comp.calendar('.datepicker', {
		showOn : 'focus'
	});
	
	// 달력 버튼 바인딩
	$('.btn_open_datepicker').bind('click', function(e) {
		e.preventDefault();
		
		$(this).parent().prev().focus();
	});
	
	// 통화 버튼 바인딩
	$('.btn_call_company').bind('click', function(e) {
		e.preventDefault();

		if (!confirm('통화 이력을 등록 하시겠습니까?')) return false;
		
		var mpNum = $('input[name=mpNum]').val();
		
		// ajax 전송
		ASM.ajax.post('/admin/analysis/company/call/insert.json', {
			data : {
				mpNum : mpNum
			}
		});
		
	});
	
	// 업체 기본 정보 수정 버튼 바인딩
	$('.btn_update_company_info').bind('click', function(e) {
		e.preventDefault();

		if (!confirm('업체 기본 정보를\n수정 하시겠습니까?')) return false;
		
		// ajax 전송
		ASM.ajax.post('/admin/analysis/company/companyinfo/update.json', {
			formSelector : '#companyInfoForm',
			success : function(data, processResult) {
				ASM.reload();
			}
		});
	});
	
	// 계약 등록 버튼 바인딩
	$('.btn_insert_contract').bind('click', function(e) {
		e.preventDefault();

		if (!confirm('계약을 추가 하시겠습니까?')) return false;
		
		var $tr = $(this).parents('tr:first');
		
        var contractNumber = $tr.find('input[name=contractNumber]').val(); // 계약번호
        var contractPrice = $tr.find('input[name=contractPrice]').val(); // 계약 금액
        var contractStartDd = $tr.find('input[name=contractStartDd]').val(); // 시작일
        var contractEndDd = $tr.find('input[name=contractEndDd]').val(); // 마감일
        var contractMemo = $tr.find('input[name=contractMemo]').val(); // 메모
        var mpNum = $('#companyInfoForm input[name=mpNum]').val(); // 회원 일련번호
		
		// ajax 전송
		ASM.ajax.post('/admin/analysis/company/contract/insert.json', {
			data : {
				mpNum : mpNum,
				contractNumber : contractNumber,
				contractPrice : contractPrice,
				contractStartDd : contractStartDd,
				contractEndDd : contractEndDd,
				contractMemo : contractMemo
			},
			success : function(data, processResult) {
				ASM.reload();
			}
		});
	});
	
	// 계약 수정 버튼 바인딩
	$('.btn_update_contract').bind('click', function(e) {
		e.preventDefault();

		if (!confirm('계약을 수정 하시겠습니까?')) return false;

		var $tr = $(this).parents('tr:first');
		
        var idx = $tr.find('input[name=idx]').val(); // 계약 일련번호
        var contractNumber = $tr.find('input[name=contractNumber]').val(); // 계약번호
        var contractPrice = $tr.find('input[name=contractPrice]').val(); // 계약 금액
        var contractStartDd = $tr.find('input[name=contractStartDd]').val(); // 시작일
        var contractEndDd = $tr.find('input[name=contractEndDd]').val(); // 마감일
        var contractMemo = $tr.find('input[name=contractMemo]').val(); // 메모
		
		// ajax 전송
		ASM.ajax.post('/admin/analysis/company/contract/update.json', {
			data : {
				idx : idx,
				contractNumber : contractNumber,
				contractPrice : contractPrice,
				contractStartDd : contractStartDd,
				contractEndDd : contractEndDd,
				contractMemo : contractMemo
			},
			success : function(data, processResult) {
				ASM.reload();
			}
		});
	});

	// 계약  삭제 버튼 바인딩
	$('.btn_delete_contract').bind('click', function(e) {
		e.preventDefault();

		if (!confirm('계약을 삭제 하시겠습니까?')) return false;

		var $tr = $(this).parents('tr:first');
		
        var idx = $tr.find('input[name=idx]').val(); // 계약 일련번호
        
		// ajax 전송
		ASM.ajax.post('/admin/analysis/company/contract/delete.json', {
			data : {
				idx : idx
			},
			success : function(data, processResult) {
				ASM.reload();
			}
		});
	});
	
	// 경영상태 및 년도별 실적 수정 버튼 바인딩
	$('.btn_update_company_asset').bind('click', function(e) {
		e.preventDefault();

		if (!confirm('경영상태 및 년도별 실적을\n 수정 하시겠습니까?')) return false;
		
		// ajax 전송
		ASM.ajax.post('/admin/analysis/company/companyasset/update.json', {
			formSelector : '#companyAssetForm',
			data : {
				
			},
			success : function(data, processResult) {
				ASM.reload();
			}
		});
	});
	
	// 종목 추가 버튼 바인딩
	$('.btn_insert_license_info').bind('click', function(e) {
		e.preventDefault();

		if (!confirm('종목을 추가 하시겠습니까?')) return false;
		
		var $tr = $(this).parents('tr:first');
		
        //var ltype = $tr.find('select[name=ltype]').val(); // 종목
        var ltype = $tr.find('input[name=ltype]').val(); // 종목
        var lname = $tr.find('select[name=lname]').val(); // 면허
        var siljuk = $tr.find('input[name=siljuk]').val().replace(/\D/g,""); // 실적
        var siljuk5 = $tr.find('input[name=siljuk5]').val().replace(/\D/g,""); // 5년 실적
        var jodal = $tr.find('input[name=jodal]').val().replace(/\D/g,""); // 조달 (구매 : 신용평가)
        var jibang = $tr.find('input[name=jibang]').val().replace(/\D/g,""); // 지방 (구매 : 신인도)
        var sigongNungRuk = $tr.find('input[name=sigongNungRuk]').val().replace(/\D/g,""); // 시공능력 (구매 : 기타)
        var licenseDate = $tr.find('input[name=licenseDate]').val(); // 면허취득일
        var standardYear = $tr.find('select[name=standardYear]').val(); // 기준연도
        var mpIdx = $('#companyInfoForm input[name=mpNum]').val(); // 회원 일련번호
        
        if(siljuk.length==0) {
        	alert('실적을 입력하세요.');
        	return false;
        }
		
		// ajax 전송
		ASM.ajax.post('/admin/analysis/company/licenseinfo/insert.json', {
			data : {
				ltype : ltype,
				lname : lname,
				siljuk : siljuk,
				siljuk5 : siljuk5,
				jodal : jodal,
				jibang : jibang,
				sigongNungRuk : sigongNungRuk,
				licenseDate : licenseDate,
				standardYear : standardYear,
				mpIdx : mpIdx
			},
			success : function(data, processResult) {
				ASM.reload();
			}
		});
	});
	
	// 종목 수정 버튼 바인딩
	$('.btn_update_license_info').bind('click', function(e) {
		e.preventDefault();

		if (!confirm('종목을 수정 하시겠습니까?')) return false;

		var $tr = $(this).parents('tr:first');
		
        var idx = $tr.find('input[name=idx]').val(); // 종목 일련번호
        //var ltype = $tr.find('select[name=ltype]').val(); // 종목
        var ltype = $tr.find('input[name=ltype]').val(); // 종목
        var lname = $tr.find('select[name=lname]').val(); // 면허
        var siljuk = $tr.find('input[name=siljuk]').val().replace(/\D/g,""); // 실적
        var siljuk5 = $tr.find('input[name=siljuk5]').val().replace(/\D/g,""); // 5년 실적
        var jodal = $tr.find('input[name=jodal]').val().replace(/\D/g,""); // 조달 (구매 : 신용평가)
        var jibang = $tr.find('input[name=jibang]').val().replace(/\D/g,""); // 지방 (구매 : 신인도)
        var sigongNungRuk = $tr.find('input[name=sigongNungRuk]').val().replace(/\D/g,""); // 시공능력 (구매 : 기타)
        var licenseDate = $tr.find('input[name=licenseDate]').val(); // 면허취득일
        var standardYear = $tr.find('select[name=standardYear]').val(); // 기준연도
        
		// ajax 전송
		ASM.ajax.post('/admin/analysis/company/licenseinfo/update.json', {
			data : {
				idx : idx,
				ltype : ltype,
				lname : lname,
				siljuk : siljuk,
				siljuk5 : siljuk5,
				jodal : jodal,
				jibang : jibang,
				sigongNungRuk : sigongNungRuk,
				licenseDate : licenseDate,
				standardYear : standardYear
			},
			success : function(data, processResult) {
				ASM.reload();
			}
		});
	});
	
	// 종목 삭제 버튼 바인딩
	$('.btn_delete_license_info').bind('click', function(e) {
		e.preventDefault();

		if (!confirm('종목을 삭제 하시겠습니까?')) return false;

		var $tr = $(this).parents('tr:first');
		
        var idx = $tr.find('input[name=idx]').val(); // 종목 일련번호
        
		// ajax 전송
		ASM.ajax.post('/admin/analysis/company/licenseinfo/delete.json', {
			data : {
				idx : idx
			},
			success : function(data, processResult) {
				ASM.reload();
			}
		});
	});
	
	// 면허 추가 버튼 바인딩
	$('.btn_insert_license').bind('click', function(e) {
		e.preventDefault();

		if (!confirm('면허를 추가 하시겠습니까?')) return false;

		var $tr = $(this).parents('tr:first');
		
        var license = $tr.find('input[name=license]').val(); // 면허
        var licenseType = $tr.find('select[name=licenseType]').val(); // 구분
        var percent = $tr.find('input[name=percent]').val(); // 투찰율
        var price = $tr.find('input[name=price]').val(); // 금액
        var memberIdx = $('#companyInfoForm input[name=mpId]').val(); // 회원 아이디
		
		// ajax 전송
		ASM.ajax.post('/admin/analysis/company/license/insert.json', {
			data : {
				license : license,
				licenseType : licenseType,
				percent : percent,
				price : price,
				memberIdx : memberIdx
			},
			success : function(data, processResult) {
				ASM.reload();
			}
		});
	});
	
	// 면허 수정 버튼 바인딩
	$('.btn_update_license').bind('click', function(e) {
		e.preventDefault();

		if (!confirm('면허를 수정 하시겠습니까?')) return false;

		var $tr = $(this).parents('tr:first');
		
        var idx = $tr.find('input[name=idx]').val(); // 면허 일련번호
        var license = $tr.find('input[name=license]').val(); // 면허
        var licenseType = $tr.find('select[name=licenseType]').val(); // 구분
        var percent = $tr.find('input[name=percent]').val(); // 투찰율
        var price = $tr.find('input[name=price]').val(); // 금액
		
		// ajax 전송
		ASM.ajax.post('/admin/analysis/company/license/update.json', {
			data : {
				idx : idx,
				license : license,
				licenseType : licenseType,
				percent : percent,
				price : price
			},
			success : function(data, processResult) {
				ASM.reload();
			}
		});
	});
	
	// 면허 삭제 버튼 바인딩
	$('.btn_delete_license').bind('click', function(e) {
		e.preventDefault();

		if (!confirm('면허를 삭제 하시겠습니까?')) return false;

		var $tr = $(this).parents('tr:first');
		
        var idx = $tr.find('input[name=idx]').val(); // 면허 일련번호
		
		// ajax 전송
		ASM.ajax.post('/admin/analysis/company/license/delete.json', {
			data : {
				idx : idx
			},
			success : function(data, processResult) {
				ASM.reload();
			}
		});
	});
	
	// 미낙찰 추가 버튼 바인딩
	$('.btn_insert_bid_not').bind('click', function(e) {
		e.preventDefault();

		if (!confirm('미낙찰을 추가 하시겠습니까?')) return false;

		var $tr = $(this).parents('tr:first');

        var regDate = $tr.find('input[name=regDate]').val(); // 날짜
        var orderingName = $tr.find('input[name=orderingName]').val(); // 발주처
        var bidPrice = $tr.find('input[name=bidPrice]').val().replace(/\,/gi,""); // 금액
        var memo = $tr.find('textarea[name=memo]').val(); // 메모
        var memberIdx = $('#companyInfoForm input[name=mpId]').val(); // 회원 아이디
        
		// ajax 전송
		ASM.ajax.post('/admin/analysis/company/bidnot/insert.json', {
			data : {
				regDate : regDate,
				orderingName : orderingName,
				bidPrice : bidPrice,
				memo : memo,
				memberIdx : memberIdx
			},
			success : function(data, processResult) {
				ASM.reload();
			}
		});
	});
	
	// 미낙찰 수정 버튼 바인딩
	$('.btn_update_bid_not').bind('click', function(e) {
		e.preventDefault();

		if (!confirm('미낙찰을 수정 하시겠습니까?')) return false;

		var $tr = $(this).parents('tr:first');
		
        var idx = $tr.find('input[name=idx]').val(); // 미낙찰 일련번호
        var regDate = $tr.find('input[name=regDate]').val(); // 날짜
        var orderingName = $tr.find('input[name=orderingName]').val(); // 발주처
        var bidPrice = $tr.find('input[name=bidPrice]').val().replace(/\,/gi,""); // 금액
        var memo = $tr.find('textarea[name=memo]').val(); // 메모
		
		// ajax 전송
		ASM.ajax.post('/admin/analysis/company/bidnot/update.json', {
			data : {
				idx : idx,
				regDate : regDate,
				orderingName : orderingName,
				bidPrice : bidPrice,
				memo : memo
			},
			success : function(data, processResult) {
				ASM.reload();
			}
		});
	});
	
	// 미낙찰 삭제 버튼 바인딩
	$('.btn_delete_bid_not').bind('click', function(e) {
		e.preventDefault();

		if (!confirm('미낙찰을 삭제 하시겠습니까?')) return false;

		var $tr = $(this).parents('tr:first');
		
        var idx = $tr.find('input[name=idx]').val(); // 미낙찰 일련번호
		
		// ajax 전송
		ASM.ajax.post('/admin/analysis/company/bidnot/delete.json', {
			data : {
				idx : idx
			},
			success : function(data, processResult) {
				ASM.reload();
			}
		});
	});
	
	$('#noticeNumber').bind('keyup',function(e){
		e.preventDefault();
		noticeFlag = false;
		
	})
		
	
	
	
	// 낙찰 추가 버튼 바인딩
	$('.btn_insert_bid').bind('click', function(e) {
		e.preventDefault();
		var noticeNumber = $('#noticeNumber').val();
		if(!noticeFlag){
			alert("공고 찾기를 먼저 진행해 주세요.");
			return ;
		}
		if (!confirm('낙찰을 추가 하시겠습니까?')) return false;

		var $tr = $(this).parents('tr:first');

		var license = $("input[name='license']").val();
		var local = $("input[name='local']").val();
		var keyBaseTable = $("input[name='keyBaseTable']").val();
		var nakchalPrice = $("input[name='nakchalPrice']").val();
		var nakchalDate = $("input[name='nakchalDate']").val();
		var mpNum = '${member.mpNum}';
		var companyName = '${member.mpCName}';
		var bidManager = '${member.bidManagerNm}';//분석담당자명
		var mpBidinManager = '${member.salesManagerNm}';//영업담당자명
		var noticeNumber = $("input[name='noticeNumber']").val();
		
		
		// ajax 전송
		ASM.ajax.post('/admin/analysis/successbid/status/insert.json', {
			data : {
				license : license,
				local : local,
				keyBaseTable : keyBaseTable,
				nakchalPrice : nakchalPrice,
				nakchalDate : nakchalDate,
				mpNum : mpNum,
				companyName : companyName,
				bidManager :bidManager,
				mpBidinManager : mpBidinManager,
				noticeNumber : noticeNumber
			},
			success : function(data, processResult) {
				ASM.reload();
			}
		});
	});
	
	// 낙찰 수정 버튼 바인딩
	$('.btn_update_bid').bind('click', function(e) {
		e.preventDefault();

		if (!confirm('낙찰을 수정 하시겠습니까?')) return false;

		var $tr = $(this).parents('tr:first');
		
        var idx = $tr.find('input[name=idx]').val(); // 낙찰 일련번호
        var regDate = $tr.find('input[name=regDate]').val(); // 날짜
        var orderingName = $tr.find('input[name=orderingName]').val(); // 발주처
        var bidPrice = $tr.find('input[name=bidPrice]').val().replace(/\,/gi,""); // 금액
        var memo = $tr.find('textarea[name=memo]').val(); // 메모
		
		// ajax 전송
		ASM.ajax.post('/admin/analysis/company/bid/update.json', {
			data : {
				idx : idx,
				regDate : regDate,
				orderingName : orderingName,
				bidPrice : bidPrice,
				memo : memo
			},
			success : function(data, processResult) {
				ASM.reload();
			}
		});
	});
	
	// 낙찰 삭제 버튼 바인딩
	$('.btn_delete_bid').bind('click', function(e) {
		e.preventDefault();

		e.preventDefault();

		var data = $(this).attr('asm-data');
		var seq = ASM.getParameter('seq', data);

		ASM.ajax.post('/admin/analysis/successbid/status/delete.json', {
			data : {
				seq : seq
			},
			before : function() {
				return confirm('낙찰을 삭제 하시겠습니까?');
			},
			success : function(data, process) {
				ASM.reload();
			}
		});
	});

	// 취소 버튼 바인딩
	$('.btn_cancel').bind('click', function(e) {
		e.preventDefault();
		
		if (!confirm('저장하지 않은 내용이 사라집니다.\n정말 취소하시겠습니까?')) {
			return false;
		}
		
		history.back();
	});

	// 회원관리 상세 바로가기 버튼 바인딩
	$('.btn_go_member_detail').bind('click', function(e) {
		e.preventDefault();
		
		var data = $(this).attr('asm-data');
		var mpNum = ASM.getParameter('mpNum', data);
		
		// 회원관리 상세 이동
		AdminLink.memberClientDetail(mpNum);
	});

	// 나의 입찰실 > 투찰실 바로가기 버튼 바인딩
	$('.btn_go_front_mybox_bidroom').bind('click', function(e) {
		e.preventDefault();
		
		var data = $(this).attr('asm-data');
		var mpNum = ASM.getParameter('mpNum', data);
		var serverSeq = ASM.getParameter('serverSeq', data);
		
		// 나의 입찰실 > 투찰실 이동
		AdminFrontLink.myBoxBidRoomList(mpNum,serverSeq);
	});

	// 맞춤정보 > 환경설정 바로가기 버튼 바인딩
	$('.btn_go_front_custom_config').bind('click', function(e) {
		e.preventDefault();
		
		var data = $(this).attr('asm-data');
		var mpNum = ASM.getParameter('mpNum', data);
		var serverSeq = ASM.getParameter('serverSeq', data);
		
		// 맞춤정보 > 환경설정 이동
		AdminFrontLink.customAnnouncementConfig(mpNum,serverSeq);
	});
	
	// 투찰관리 버튼 바인딩
	$('.btn_go_bidding_manage_list').bind('click', function(e) {
		e.preventDefault();
		
		var data = $(this).attr('asm-data');
		var mpCName = ASM.getParameter('mpCName', data);
		
		var analysisManagerIdx = ASM.getParameter('analysisManagerIdx', $(this).attr('asm-data1'));
		
		var date = new Date();
		
		// 종료일 설정
		var endTimeInfo = ASM.util.formatByDate(date, 'yyyy-MM-dd');
		
		// 시작일 설정
		date.setDate(date.getDate() - 30);
		var startTimeInfo = ASM.util.formatByDate(date, 'yyyy-MM-dd');
		
		var callUrl = '/admin/analysis/bidding/manage.do';
		callUrl += '?searchType=companyName';
		callUrl += '&searchKeyword=' + mpCName;
		callUrl += '&startTimeInfo=' + startTimeInfo;
		callUrl += '&endTimeInfo=' + endTimeInfo;
		callUrl += '&analysisManagerIdx=' + analysisManagerIdx;
		
		ASM.send(callUrl, 'get', '_blank');
	});
	
	//공고정보 찾기버튼 바인딩
	$('.btn_search_noticeNumber').bind('click', function(e) {
		e.preventDefault();
		
		var noticeNumber = $('#noticeNumber').val();
		
		if(noticeNumber == ''){
			alert('차수를 제외한 공고번호를 입력하세요.');
			return false;
		}

		ASM.ajax.post('/admin/analysis/successbid/status/notice.json', {
			data : {noticeNumber : noticeNumber},
			before : function() {
				return confirm('차수를 제외한 공고번호로만 조회됩니다. 조회하시겠습니까?');
			},
			success : function(data, process) {
				//console.log(data.result);
				var noticeNumber = data.result.noticeNumber;
				if(data.result.noticeChasu != ''){
					noticeNumber += "-" + data.result.noticeChasu ;
				}
				$("input[name='license']").val(data.result.licenseName);
				$("input[name='local']").val(data.result.localName);
				$("input[name='noticeNumber']").val(noticeNumber);
				$("input[name='noticeName']").val(data.result.noticeName);
				$("input[name='keyBaseTable']").val(data.result.number);
				$("input[name='nakchalPrice']").val(data.result.resultPrice);
				$("input[name='nakchalDate']").val(data.result.nakchalDate);
				noticeFlag = true;
			}
		});

	});
	
	//공고번호 변경시 연결필드 클리어
	$('#noticeNumber').bind('keydown', function(e) {
		$("input[name='license']").val('');
		$("input[name='local']").val('');
		$("input[name='keyBaseTable']").val('');
		$("input[name='nakchalPrice']").val('');
		$("input[name='nakchalDate']").val('');
	});
	
	//실적변경시 합계금액 가변적으로 보이기
	$('.result_money').bind('keyup', function(e) {
		var result5value=0 ;
		var result3value =0;
		$( '.result_money' ).each(function( index ) {
			  console.log( index + ": " + $( this ).val() );
			  if(index < 3){
				  result3value = eval(result3value) + eval($( this ).val()) ;
			  }
			  result5value = eval(result5value) + eval($( this ).val()) ;
		});
		$('.money3').html(result3value);
		$('.money5').html(result5value);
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
	
	//sms popup 버튼 바인딩
	$('.btn_sms_popup').bind('click', function(e) {
		e.preventDefault();
		
		
		$('#sms_write').bPopup( {position: [350, 250]} );
	});
	
/* 	//기본문자 변경시
	$('#sms_base').bind('change', function(e){
		$('#sms').val($('#sms_base').val());
	});
 */	
	//SMS전송 버튼 바인딩
	$('.btn_sms_send').bind('click', function(e){
		
		if($('input:checkbox[name="sms_check"]:checked').length < 1){
			alert('sms를 전송할 업체를 선택하세요');
			return false;
		}

		if (!confirm('SMS를 발송 하시겠습니까?')) return false;
 
		
		// ajax 전송
		ASM.ajax.post('/admin/analysis/announcement/mybox/sms.json', {
			formSelector : '#smsForm',
			success : function(data, processResult) {
				//ASM.reload();
				$('#sms_close').trigger('click');
			}
		});
		
	});

});
function getNumber(obj){
    
    var num01;
    var num02;
    num01 = obj.value;
    num02 = num01.replace(/\D/g,"");
                                     
    num01 = setComma(num02); 
    obj.value =  num01;

}

function setComma(n) {
    var reg = /(^[+-]?\d+)(\d{3})/;   
    n += '';                          
    while (reg.test(n)) {
       n = n.replace(reg, '$1' + ',' + '$2');
    }         
    return n;
}


function goSuccessBidList(pageIndex) {
	$('#pageIndex').val(pageIndex);
	$('#searchForm').submit();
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

function fnMemoUpdate(seq){
	
	var memo = $("#memosub"+seq).val();
	var mpNum = $('input[name=mpNum]').val();
	
	// 변경 요청
	ASM.ajax.post('/admin/member/memo/update.json', {
		data : {
		seq : seq,
		mpNum : mpNum,
		memo : memo
	},
	before : function() {
			return confirm('메모를 수정 하시겠습니까?');
		},
		success : function(data, processResult) {
			memoView(data);
		}
	});
}

function fnMemoSubmit(){
	//var memoType = $("#memoType").val();
	var memo = $("#memo").val();
	var mpNum = $('input[name=mpNum]').val();
	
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
			memoView(data);
			/*
			// 메모 필드 초기화
			$("#memo").val("");
			
			// 분석부 메모인 경우
			if ('${adminStaff.partNum}' == "2") {
  				$("#analysisMemoList").html("");
  			// 영업부 메모인 경우
			} else if('${adminStaff.partNum}' == "12"){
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
  				if ('${adminStaff.partNum}' == "2") {
				$("#analysisMemoList").append(html);
  	  			// 영업부 메모인 경우
  				} else if('${adminStaff.partNum}' == "12"){
				$("#businessMemoList").append(html);
  				}
		    });*/
		}
	});
}

function memoView(data){
	// 메모 필드 초기화
	$("#memo").val("");
	
	// 분석부 메모인 경우
	if ('${adminStaff.partNum}' == "2") {
			$("#analysisMemoList").html("");
		// 영업부 메모인 경우
	} else if('${adminStaff.partNum}' == "12"){
			$("#businessMemoList").html("");
	}
	
	$.each(data.memoList, function() {
		
	html = "<div id='memo"+this.seq+"'>";
	html +="<div style='margin-top:5px; padding-right:10px;width:180px;float: left;' class='txt_l'>";
	html +=this.registDate+ this.name ;
		   
	if ("${adminStaff.idx}" == this.idx){
		html +="<a href='javascript:fnMemoDelete("+this.seq+")'>[삭제]</a>";
		html +="<a href='javascript:fnMemoUpdate("+this.seq+")'>[수정]</a>";
	}
	
	html +="</div>";
	//html +="<div style='float: left;width:60%;'>"+this.memo+"</div>";
	html +="<div style='float: left;width:60%;'><textarea id='memosub"+this.seq+"' style='border:none;width:130%''>"+this.memo+"</textarea></div>";
	html +="<div style='clear: both;'></div>";
	html +="</div>";

			// 분석부 메모인 경우
			if ('${adminStaff.partNum}' == "2") {
		$("#analysisMemoList").append(html);
			// 영업부 메모인 경우
			} else if('${adminStaff.partNum}' == "12"){
		$("#businessMemoList").append(html);
			}
    });
}

function Sum(Type)
{
    var num = 0;
	if(Type == "MoveRate")
	{
        var a = $("#CurrentAssets").val().replace(/\,/gi,""); //유동자산
        var b = $("#FloatingLiabilities").val().replace(/\,/gi,""); //유동부채
        var c = $("#tMoveRate").val().replace(/\,/gi,""); //평균비율 유동
		if(a >0 && b>0 && c>0)
			num =a / b;
			$("#MoveRate").val((Math.round(((((Math.round(num*10000))/10000)*100)/c)*10000)/10000)*100); //진단비율 유동비율
			//$("#MoveRate").val() =Math.round(((a / b)*100)/100);
	}
	else if(Type == "LiabilitiesRate")
	{
        var a = $("#TotalLiabilities").val().replace(/\,/gi,""); //부채총계
        var b = $("#TotalAssets").val().replace(/\,/gi,""); //자본총계
        var c = $("#tLiabilitiesRate").val().replace(/\,/gi,"");//평균비율 부채
		if(a>0 && b >0 && c >0)
		num=a / b;
        $("#LiabilitiesRate").val((Math.round(((((Math.round(num*10000))/10000)*100)/c)*10000)/10000)*100) ; //진단비율 부채비율
		//$("#LiabilitiesRate").val() = (Math.round(num*10000))/10000;
	}
	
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
	var mpNum = $('input[name=mpNum]').val();
	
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
			$("#sms_num_list").html("");
			$.each(data.phoneList, function(idx, phone) {
				
						html = "<div id='phone"+phone.mpPhoneIdx+"'>";

						html +="<div>" +phone.phoneNumber  + " : "+ phone.phoneDesc;
						html +="<a href=\"javascript:fnPhoneUpdate("+phone.mpPhoneIdx+", '"+phone.phoneNumber+"', '"+phone.phoneDesc+"')\">[수정]</a>";
						html +="<a href='javascript:fnPhoneDelete("+phone.mpPhoneIdx+")'>[삭제]</a>";
						html +="</div>";
						html +="</div>";
						
						$("#phoneList").append(html);
						
						sms_html =  "<div id='sms"+phone.mpPhoneIdx+"'><input type='checkbox' name='sms_check' value='"+phone.phoneNumber+"' id='sms_"+phone.mpPhoneIdx+"'/>";
						sms_html += "<label for='sms_"+phone.mpPhoneIdx+"'>"+phone.phoneDesc+":"+phone.phoneNumber+"</label><br/>";
						$("#sms_num_list").append(sms_html);
						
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
			$("#sms"+mpPhoneIdx).remove();
		}
	});
}
</script>

</body>
</html>