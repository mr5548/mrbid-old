<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/WEB-INF/jsp/common/layout/includeCommon.jsp" %>
<%--
/**
 * 공고 분석 금액 입력화면
 * @author 
 * @since 2014. 8. 13.
 * @version 1.0
 * @see
 * <pre>
 *  == 개정이력(Modification Information) ==
 *   
 *   수정일      		수정자           수정내용
 *  -------    		--------    ---------------------------
 *   2014. 8. 13.  김태현          최초 생성
 *   2015. 06.23   yeomisuk		:업체 메모용 체크박스 추가(선택한 업체만 메모 적용)
 *								:절사금액이 0~200인 경우 900원으로 세팅됨어야함
 * </pre>
 */
--%>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
	<jsp:include page="/WEB-INF/jsp/common/layout/includeAdminHead.jsp" />
	<link rel="stylesheet" href="/resources/admin/css/Popup_ad.css" type="text/css" />
</head>

<body>

<div class="ad_common_popup">

	<div class="ad_common_popupcont">

		<div style="margin-bottom:20px;">
		

			<form id="noticeBaseForm">
				<input type="hidden" name="number" value="${noticeBase.number }" /> 
				<table width="100%" class="table06">
					<caption>목록</caption>
			
					<colgroup>
						<col width="8%" />
						<col width="17%" />
						<col width="8%" />
						<col width="17%" />
						<col width="8%" />
						<col width="17%" />
						<col width="8%" />
						<col width="17%" />
					</colgroup>
			
					<tbody>
						<tr>
							<td class="tbg">공고번호</td>
							<td class="thb">
								<!-- <a href="#" class="blue btn_go_front_analysis_organ_basic_list" asm-data="organRealName=${noticeBase.organReal }">-->
									${noticeBase.noticeNumber }<c:if test="${!empty noticeBase.noticeChasu }">-${noticeBase.noticeChasu }</c:if>&nbsp;
								<!--</a>-->
								<br/>
								<%-- <a href="#" class="btn27 btnBase27 btn_go_front_analysis_organ_basic_list" asm-data="organRealName=${noticeBase.organReal }"><span>미래분석실</span></a> --%>
								<a href="#" class="btn27 btnBase27 btn_go_front_analysis_organ_basic_list" asm-data="organOrder=${noticeBase.organOrder}&local1=${noticeBase.local1}&local2=${noticeBase.local2}&licenseCode=${noticeBase.licenseCode}"><span>미래분석실</span></a>
								<%-- <a href="#" class="btn27 btnBase27 btn_go_front_analysis_organ_basic_list" asm-data="organOrder=${noticeBase.organOrder}"><span>미래분석실</span></a>--%>
								<a href="#" class="btn27 btnGreen27 btn_open_multiple_example_price_popup" asm-data="organRealName=${noticeBase.organReal }"><span>예가보기</span></a>
								<c:if test="${isDuplication eq true}">
								<p style="padding-top:5px">
								<a href="#" class="btn27 btnBora27 btn_open_priceA1_popup" asm-data="organRealName=${noticeBase.organReal }"><span>알파원 예가보기</span></a></p>
								</c:if>
							</td>
							<td class="tbg">발주기관</td>
							<td class="thb">${noticeBase.organOrder }</td>
							<td class="tbg">갱신일자</td>
							<td class="thb">
								<mr:formatDate type="long" value="${noticeBase.updateTime }" view="simple" default="-"/>
							</td>
							<td class="tbg">검수자</td>
							<td class="thb">${noticeBase.adminName }</td>
						</tr>
						<tr>
							<td class="tbg">공고명</td>
							<td class="thb" colspan="3">${noticeBase.noticeName }</td>
							<td class="tbg">공고원문</td>
							<td class="thb">
								<c:set var="noticeDocumentArr" value="${fn:split(noticeBase.noticeDocument, '|') }" />
								<c:if test="${!empty noticeDocumentArr }">
									<c:forEach var="noticeDocument" items="${noticeDocumentArr }" varStatus="noticeDocumentStatus" >
										<c:choose>
											<c:when test="${fn:split(noticeDocument, '.')[1] eq 'xml' }">
												<!-- xml 요청 -->
												<c:set var="xmlPath" value="${fn:substring(noticeBase.noticeNumber, 0, 6) }" />
												<c:set var="xmlFileName" value="${noticeBase.noticeNumber }${noticeBase.noticeChasu }.xml" />
												<div class="file div_margin6">
													<a href="http://www.g2b.go.kr:8075/XlnWebServlet/STANDARD/${xmlPath }/${xmlFileName}" target="_blank;">
														${noticeDocument }
													</a>
												</div>
											</c:when>
											<c:otherwise>
												<c:choose>
													<c:when test="${fn:indexOf(noticeDocument, 'www.g2b.go.kr') gt -1 }">
														<!-- g2b 파일 다운로드 -->
														<c:set var="g2bFileArr" value="${fn:split(noticeDocument, '^') }" />
														<div class="file div_margin6">
															<a href="${g2bFileArr[0] }" target="_blank;">
																${g2bFileArr[1] }
															</a>
														</div>
													</c:when>
													<c:when test="${fn:indexOf(noticeDocument, 'www.d2b.go.kr') gt -1 }">
													    <c:set var="d2bFileArr" value="${fn:split(noticeDocument, '^') }" />
													    <div class="file div_margin6">
															<a href="${d2bFileArr[0] }" target="_blank;">
																${d2bFileArr[1] }
															</a>
														</div>
													</c:when>
													<c:when test="${fn:indexOf(noticeDocument, 'ebid.kra.co.kr') gt -1 }">
													    <c:set var="kraFileArr" value="${fn:split(noticeDocument, '^') }" />
													    <div class="file div_margin6">
															<a href="${kraFileArr[0] }" target="_blank;">
																${kraFileArr[1] }
															</a>
														</div>
													</c:when>
													<c:otherwise>
														<!-- 기타 다운로드 -->
														<div class="file div_margin6">
															<a href="${noticeDocument }" target="_blank;">
																${noticeDocument }
															</a>
														</div>
													</c:otherwise>
												</c:choose>
											</c:otherwise>
										</c:choose>
									</c:forEach>
								</c:if>
								<c:if test="${!empty noticeFileList }">
									<c:forEach var="noticeFile" items="${noticeFileList }" varStatus="noticeFileStatus">
										<div class="file">
											<a href="/common/download.do?filePath=${noticeFile.filePath }&fileName=${noticeFile.fileName}">
												${noticeFile.fileName }
											</a>
											<a href="#" class="btn_del_notice_file" asm-data="filePath=${noticeFile.filePath }">삭제</a>
										</div>
									</c:forEach>
								</c:if>
							</td>
							<td class="tbg">원문 점검</td>
							<td class="thb">
								<input type="radio" name="noticeCheckYn" value="Y" <c:if test="${noticeBase.noticeCheckYN eq 'Y' }" >checked="checked"</c:if> />검수완료
								<input type="radio" name="noticeCheckYn" value="N" <c:if test="${noticeBase.noticeCheckYN ne 'Y' }" >checked="checked"</c:if> />미검수
							</td>
						</tr>
						<tr>
							<td class="tbg">기초금액</td>
							<td class="thb">
								<fmt:formatNumber var="basePrice" value="${noticeBase.basePrice  }" pattern="#,###" />
								<input type="text" name="basePrice" class="text input_price" value="${basePrice}" />
							</td>
							<td class="tbg">투찰율</td>
							<td class="thb"><input type="text" name="noticeLowLimit" class="text" value="${noticeBase.noticeLowLimit }" /></td>
							<td class="tbg">사정율</td>
							<td class="thb">
								<input type="text" name="perLowLimit" class="text" value="${noticeBase.perLowLimit }" style="width:50px;"/>
								~ <input type="text" name="perHighLimit" class="text" value="${noticeBase.perHighLimit }" style="width:50px;"/>
							</td>
							<td class="tbg">자동금액</td>
							<td class="thb">
								<c:set var="autoCheckYnCom" value=""/>
								<c:if test="${noticeBase.autoCheck eq 'Y'}"><c:set var="autoCheckYnCom" value="Y"/></c:if>
								<p style="margin-bottom:5px">
								<input type="radio" name="runCaseCode" value="CN" <c:if test="${noticeBase.runCaseCode eq 'CN'}" >checked="checked"</c:if> />낙찰업체√&nbsp;
								<input type="radio" name="runCaseCode" value="A1" <c:if test="${noticeBase.runCaseCode eq 'A1'}" >checked="checked"</c:if> />예가통계<font color="green">√</font>
								</p>
								<%-- <p style="margin-bottom:5px">
								<input type="radio" name="runCaseCode" value="L5" <c:if test="${noticeBase.runCaseCode eq 'L5'}" >checked="checked"</c:if> />고액세이버<font color="green">√</font>
								</p> 2023.1.3 중지요청--%>
								<p style="margin-bottom:5px">
								
								</p>
								<c:if test="${noticeBase.code2Cnt>0}">
								<p style="margin-bottom:5px">
								<input type="radio" name="caseCode" value="BP" <c:if test="${noticeBase.caseCode eq 'N' or noticeBase.caseCode eq 'BP' }" >checked="checked"</c:if> />기본관내
								<input type="radio" name="caseCode" value="L2" <c:if test="${noticeBase.caseCode eq 'L2' }" >checked="checked"</c:if> />경쟁률관내
								</p>
								<p style="margin-bottom:5px">
								<input type="radio" name="caseCode" value="BPN" <c:if test="${noticeBase.caseCode eq 'BPN' }" >checked="checked"</c:if> />(주력)기본관내
								</p>
								</c:if>
								<p style="margin-bottom:5px">
								<input type="radio" name="runCaseCode" value="AOM" <c:if test="${noticeBase.runCaseCode eq 'AOM'}" >checked="checked"</c:if> />알파원(-)<font color="red">√</font>&nbsp;
								<input type="radio" name="runCaseCode" value="AOP" <c:if test="${noticeBase.runCaseCode eq 'AOP'}" >checked="checked"</c:if> />알파원(+)<font color="red">√</font>
								</p>
								<p style="margin-bottom:5px">
								<input type="radio" name="runCaseCode" value="AO" <c:if test="${noticeBase.runCaseCode eq 'AO'}" >checked="checked"</c:if> />알파원<font color="red">√</font>&nbsp;
								<input type="radio" name="runCaseCode" value="AB" <c:if test="${noticeBase.runCaseCode eq 'N' or noticeBase.runCaseCode eq 'AB'}" >checked="checked"</c:if> />알파비<font color="blue">√</font>
								</p>
								<p style="margin-bottom:5px">
								<input type="radio" name="autoCheckYnCom" value="Y" class="btn_save_auto" <c:if test="${autoCheckYnCom eq 'Y' }" >checked="checked"</c:if> />검수완료
								<input type="radio" name="autoCheckYnCom" value="N" class="btn_save_auto" <c:if test="${autoCheckYnCom ne 'Y' }" >checked="checked"</c:if> />미검수
								</p>
								<a href="#" class="btn18 btnBora27 btn_auto_price"><span title="방법 선택후 클릭">금액 저장</span></a>
							</td>
						</tr>
						<tr>
							<td class="tbg">투찰실 표시</td>
							<td class="thb">
								<c:set var="requestCheck" value=""/>
								<c:choose>
									<c:when test="${noticeBase.requestYN eq 'Y' or noticeBase.requestYN eq 'N'}">
									<c:set var="requestCheck" value="${noticeBase.requestYN}"/>
									</c:when>
									<c:otherwise>
										<c:if test="${noticeBase.noticeOrgan eq '3' or noticeBase.noticeOrgan eq '11' or noticeBase.noticeOrgan eq '12'}">
										<c:set var="requestCheck" value="Y"/>
										</c:if>
								        <c:if test="${noticeBase.noticeOrgan eq '4' and fn:length(noticeBase.noticeNumber) > 10}">
								        <c:set var="requestCheck" value="Y"/>
								        </c:if>
									</c:otherwise>
								</c:choose>
								<input type="checkbox" name="requestYN" value="Y" <c:if test="${requestCheck eq 'Y'}">checked</c:if>/>&nbsp;신청
							</td>
							<td class="tbg">A값</td>
							<td class="thb">
								<fmt:formatNumber var="APrice" value="${empty noticeBase.aPrice ? '0':noticeBase.aPrice}" pattern="#,###"/>
								<input type="text" name="APrice" class="text input_price" value="${APrice}" style="width:170px;"/>
							</td>
							<td class="tbg">순공사원가</td>
							<td class="thb">
								<fmt:formatNumber var="costPrice" value="${empty noticeBase.costPrice ? '0':noticeBase.costPrice}" pattern="#,###"/>
								<input type="text" name="costPrice" class="text input_price" value="${costPrice}" style="width:170px;"/>
							</td>
							<td class="tbg">순공사원가 반영</td>
							<td class="thb">
							<c:if test="${noticeBase.noticeCostYn eq 'Y'}">사용</c:if>
							</td>
						</tr>
						<tr>
							<td class="tbg">주력</td>
							<td class="thb" colspan="7"><%-- <input type="text" name="noticeMemo" value="${noticeBase.noticeMemo }"/> --%>
								<select name="noticeMemo">
								<option value=""></option>
								<c:forEach var="viewList" items="${viewLicense}" varStatus="status">
								<option value="${viewList.shortName}" ${noticeBase.noticeMemo eq viewList.shortName ? "selected":""}>${viewList.shortName}</option>
								</c:forEach>
								</select>
							</td>
							<%--2023.1.3 중지요청, 분석 김지현 <td class="tbg">대표면허</td>
							<td class="thb"><webcmm:combo items="${saberLicenseList}" type="select" name="saberLicense" selected="${noticeBase.saberLicense}" /></td>
							<td class="tbg">대표지역</td>
							<td class="thb"><webcmm:combo items="${saberLocalList}" type="select" name="saberLocal" selected="${noticeBase.saberLocal}" /></td>
							<td class="tbg">대표공고기관</td>
							<td class="thb"><webcmm:combo items="${saberOrgList}" type="select" name="saberOrg" selected="${noticeBase.saberOrg}" /></td> --%>
							<%-- <td class="tbg">예가통계</td>
							<td class="thb"><input type="checkbox" name="autoPriceYn" value="Y" <c:if test="${noticeBase.autoPriceYn eq 'Y'}">checked</c:if>/>&nbsp;적용</td> --%>
						</tr>
						<tr>
							<td class="tbg"  rowspan="3">내부메모</td>
							<td class="thb"  rowspan="3" colspan="3"><textarea name="internalMemo" class="text"  rows="5">${noticeBase.internalMemo }</textarea></td>
							<td class="tbg" rowspan="3">특이사항</td>
							<td class="thb" rowspan="3" colspan="3"><textarea name="noticeItemMemo" class="text" rows="5">${noticeBase.noticeItemMemo }</textarea></td>
						</tr>
						
						
						
					</tbody>
			
				</table>
			</form>
			
			<!--[Button]-->
			<div style="margin:auto; padding-top:10px; padding-bottom:10px; widtd:100px; text-align:center;">
				<a href="#" class="btn27 btnBase27 btn_save_bidding"><span>공고 정보 저장</span></a>
				<!-- <a href="#" class="btn27 btnGray27 btn_close_popup"><span>팝업 닫기</span></a> -->
			</div>
			<!--[Button end]-->
			
			<hr style="margin-bottom:10px;border:#0f79aa 1px solid;"/>
			
			<div class="fb fl" style="padding-left:10px;padding-top:10px;">
				<c:choose>
					<c:when test="${!empty myBoxList }">총 ${fn:length(myBoxList) }건</c:when>
					<c:otherwise>총 0건</c:otherwise>
				</c:choose>
				<font>* 분석지점을 넣어주셔야 투찰금액이 계산됩니다. 가격을 넣는경우 입력을 클릭해주세요.</font>
			</div>
			
			<div class="fr" style="margin-bottom:10px; padding-right:10px;">
				<a href="#" class="btn27 btnBase27 btn_sms_popup"><span>SMS</span></a>
				<input type="text" class="mbMemo" value="" maxlength="100"/>
				<input type="button" class="btn_all_copy_memo" value="업체메모 전체 적용" />
			</div>
			
			<div class="clear"></div>
			
			<div class="fr" style="margin-bottom:10px; padding-right:10px;">
				<input type="button" class="btn_cut_mb_price" asm-data="len=1" value="10원 절삭" />
				<input type="button" class="btn_cut_mb_price" asm-data="len=2" value="100원절삭" />
				<input type="button" class="btn_cut_mb_price" asm-data="len=3" value="1000원 절삭" />
				<input type="button" class="btn_mybox_del" value="업체삭제" />
			</div>
			<div class="clear"></div>
			
			
			<c:if test="${!empty correctionnAnnouncementList }">
				<div class="fb fl" style="padding-left:10px;">
					<select id="corrtNumber">
						<c:forEach var="correctionnAnnouncement" items="${correctionnAnnouncementList }" varStatus="status">
							<option value="${correctionnAnnouncement.number }" <c:if test="${correctionnAnnouncement.number eq noticeBase.number }">selected</c:if>>${correctionnAnnouncement.noticeName } : ${correctionnAnnouncement.noticeNumber }-${correctionnAnnouncement.noticeChasu }</option>
						</c:forEach>
					</select>
					<input type="button" value="복사" class="btn_copy_mybox" />
					<input type="button" value="이동" class="btn_go_correction_announcement" />
				</div>
			</c:if>
			
			<div class="fr" style="margin-bottom:10px; padding-right:10px;">
			    업체메모:<select id="memoSelect" name="memo_radio">
			    	<option value="정정공고">정정공고</option>
			    	<option value="취소공고">취소공고</option>
			    	<option value="지역의무도급">지역의무도급</option>
			    	<option value="입찰한도 초과">입찰한도 초과</option>
			    	<option value="지명입찰">지명입찰</option>
			    </select>
			   <!--  <input type="radio" name="memo_radio" value="지명입찰"/>지명입찰
				<input type="radio" name="memo_radio" value="정정공고"/>정정공고
				<input type="radio" name="memo_radio" value="취소공고"/>취소공고 -->
				<input type="button" value="전체적용" style="background-color: #4CAF50;color: white;" onclick="setMemoAll()"/>
				<a href="#" class="btn27 btnBase27 btn_all_save_mybox"><span>투찰 정보 전체 저장</span></a>
			</div>
			
			<!-- <div class="fr" style="margin-bottom:10px; padding-right:10px;">
				<input type="button" class="btn_cut_mb_price" asm-data="len=1" value="10원 절삭" />
				<input type="button" class="btn_cut_mb_price" asm-data="len=2" value="100원절삭" />
				<input type="button" class="btn_cut_mb_price" asm-data="len=3" value="1000원 절삭" />
			</div> -->
			
			<div class="clear"></div>
			
			<form id="myBoxForm">
				<input type="hidden" name="corrtKeyBaseTable" value="" /> 
				<input type="hidden" name="keyBaseTable" value="${noticeBase.number }" /> 
				<input type="hidden" name="basePrice" value="${noticeBase.basePrice }" /> 
				<input type="hidden" name="noticeLowLimit" value="${noticeBase.noticeLowLimit }" />
				<input type="hidden" name="isResult" value="${noticeBase.isResult} " />
				<input type="hidden" name="sms" value=""/>
				<input type="hidden" name="noticeNumber" value="${noticeBase.noticeNumber}" />
				<input type="hidden" name="aPrice" value="${noticeBase.aPrice}" />
				<input type="hidden" name="costPriceVal" value="${noticeBase.costPrice}" />
				<input type="hidden" name="companyName" value="${noticeBase.companyName}" />
				
				<table class="table01" width="100%">
					<colgroup>
						<col width="30px;"/>
						<col width="30px;"/>
						<col width="75px;"/>
						<col width="*"/>
						<col width="30px;"/>
						<col width="75px;"/>
						<col width="120px;"/>
						<col width="30px;"/>
						<col width="30px;"/>
						<col width="*"/>
						<col width="35px;"/>
						<col width="79px;"/>
						<col width="79px;"/>
						<col width="40px;"/>
						<col width="30px;"/>
					</colgroup>
			
					<caption>
						목록
					</caption>
			
					<thead>
						<tr>
							<th scope="col"><label for="allMbNum">절삭</label>
								<input type="checkbox" id="allMbNum" />
							</th>
							<th scope="col"><label for="allSmsCheck">SMS</label>
								<input type="checkbox" id="allSmsCheck" />
							</th>
							<th scope="col">담당자</th>
							<th scope="col">업체명</th>
							<th scope="col">직접등록</th>
							<th scope="col">분석지점<br/>사정율</th>
							<th scope="col">투찰금액</th>
							<th scope="col">고정사정율</th>
							<th scope="col">자동금액메모</th>
							<th scope="col">업체메모</th>
							<th scope="col">투찰<br/>확인</th>
							<th scope="col">제시시간</th>
							<th scope="col">확인시간</th>
							<th scope="col">입력</th>
							<th scope="col" class="bg"><label for="allMemo">메모</label>
								<input type="checkbox" id="allMemo" />
							</th>
						</tr>
					</thead>
			
					<tbody id="myboxPriceArea">
						<c:choose>
							<c:when test="${!empty myBoxList }">
							<c:set var="myBoxLen" value="${fn:length(myBoxList)}"/>
							<c:set var="myBoxLen2" value="${fn:length(myBoxList)*2}"/>
								<c:forEach var="myBox" items="${myBoxList }" varStatus="status">
									<tr>
										<td class="txt_pad" <c:if test="${myBox.serverSeq eq '4'}">style="background-color: #FFB2D9"</c:if>>
											<input type="checkbox" name="chkMbNum" class="chkMbNum1" value="${myBox.mbNum}" />
											<input type="hidden" name="mbNum" class="mbNum1" value="${myBox.mbNum}" />
											<input type="hidden" name="mpNum" class="mpNum1" value="${myBox.mpNum}" />
											<div id="company_info_${myBox.mpNum }" class="company_info_tooltip"></div>
										</td>
										<td class="txt_pad">
											<c:if test="${not empty myBox.trPhone}">
											<!--  sms 발송 우선순위는 담당자 > 대표자 순이다. 보낼 번호가 없는 경우는 체크박스 선택할 수 없다.-->
											<input type="checkbox" name="sms_check" class="sms_check1" value="${myBox.trPhone}" />
											</c:if>
										</td>
										<td class="txt_pad txt_l">${myBox.mpBidinManager}</td>
										<td class="txt_pad txt_l "  asm-data="mpNum=${myBox.mpNum }&number=${noticeBase.number }">
											<c:if test="${myBox.etcYn eq 'Y'}">
											<img src="${resourcePrefix }/images/common/icon/icon_check_on.gif" alt="" />
											</c:if>
											<a href="#" class="btn_company_info tooltip_show_company_info" target="_blank" asm-data="mpNum=${myBox.mpNum }&number=${noticeBase.number }">
											<c:choose>
												<c:when test="${myBox.mpFlag eq '0'}"><span class="gray">${myBox.mpCName}</span></c:when>
												<c:when test="${myBox.mpFlag eq '1'}"><span class="blue">${myBox.mpCName}</span></c:when>
												<c:when test="${myBox.mpFlag eq '2'}"><span class="brown">${myBox.mpCName}</span></c:when>
												<c:when test="${myBox.mpFlag eq '3'}"><span class="red">${myBox.mpCName}</span></c:when>
												<c:when test="${myBox.mpFlag eq '4'}"><span class="green">${myBox.mpCName}</span></c:when>
												<c:when test="${myBox.mpFlag eq '5'}"><span class="bora2">${myBox.mpCName}</span></c:when>
												<c:otherwise>${myBox.mpCName}</c:otherwise>
											</c:choose>
											</a>
											<%-- --% 
											<c:if test="${!empty myBox.presentedDay }">(${myBox.presentedDay })</c:if>
											<%-- --%>
											<a href="#" class="btn_del_mybox"><font color="red">X</font></a>
										</td>
										<td class="txt_pad txt_l"><c:if test="${myBox.mbMemoType eq 'user'}">O</c:if></td>
										<td class="txt_pad" title="${myBox.confirmRate}"><input type="text" name="percent" class="text percent" value="${myBox.percent}" asm-data="cutConfigType=${myBox.cutConfigType }" style="width:60px;" tabindex="${status.count}"/></td>
										<td class="txt_pad">
											<%--서버등록확인--%>
										    <c:choose>
										    <c:when test="${myBox.caseCode eq 'CN'}" >√</c:when>
										    <c:when test="${myBox.caseCode eq 'A1'}" ><font color="green">√</font></c:when>
										    <c:when test="${myBox.caseCode eq 'A2' or myBox.caseCode eq 'A3' or myBox.caseCode eq 'AL'}"><font color="red">√</font></c:when>
										    <c:when test="${!empty myBox.caseCode}"><font color="blue">√</font></c:when>
										    </c:choose>
										    <input type="hidden" name="autoNum" value="${myBox.myboxNum}"/>
										    <input type="hidden" name="orgPrice" value="${myBox.mbPrice}"/>
											<fmt:formatNumber var="mbPrice" value="${myBox.mbPrice }" pattern="#,###" />										
											<input type="text" name="mbPrice" class="text mbPrice input_price" value="${mbPrice}" asm-data="cutConfigType=${myBox.cutConfigType }" style="width:100px;" tabindex="${myBoxLen+status.count}"/>
											<input type="hidden" name="mbPrice_tmp" class="text mbPrice_tmp input_price" value="${myBox.mbPriceTmp}" style="width:100px;"/>
											<input type="hidden" name="costPrice_tmp" class="text costPrice_tmp input_price" value="${myBox.costPriceTmp}" style="width:100px;"/>
											<input type="hidden" name="costPrice_yn" class="costPrice_yn" value="${myBox.costPriceYn}" style="width:100px;"/>											
										</td>
										<!-- 고정사정율,2020-12-30 -->
										<td class="txt_pad">
										  <input type="hidden" name="prCheckValue" value=""/>
										  <input type="checkbox" name="prCheck" value="Y" ${myBox.prCheck eq 'Y' ? "checked":""}/>
										</td>
										<!--// 고정사정율,2020-12-30 -->
										<!-- 선 메모처리,2017-02-23 -->
										<td class="txt_pad">
										  <input type="hidden" name="alphaMemoValue" value=""/>
										  <input type="checkbox" name="alphaMemo" value="Y" ${myBox.alphaMemo eq 'Y' ? "checked":""}/>
										</td>
										<!--// 선 메모처리,2017-02-23 -->
										<td class="txt_pad">
											<input type="text" style="margin-bottom:5px;" name="mbMemo" class="text mbMemo" value="${myBox.mbMemo}"  maxlength="200" tabindex="${myBoxLen2+status.count}"/>
											<c:if test="${myBox.costPriceYn eq 'Y'}"><font color="blue">
											반영 전 금액 : <fmt:formatNumber value="${myBox.mbPriceTmp}" pattern="#,###" />&nbsp;/&nbsp;
											순공사원가 반영금액 : <fmt:formatNumber value="${myBox.costPriceTmp}" pattern="#,###" /></font>
											</c:if>
										</td>
										<td class="txt_pad"><c:if test="${myBox.mbResult ==1 || myBox.mbResult ==3}">√</c:if></td>
										<td class="txt_pad"><mr:formatDate type="long" value="${myBox.mbFirstInput }" view="simple" default="-"/></td>
										<td class="txt_pad"><mr:formatDate type="long" value="${myBox.mbChkprice }" view="simple" default="-"/></td>
										<td class="txt_pad">
											<input type="button" class="btn_save_mybox" value="저장" />
											<input type="button" class="btn_cancel_mybox" value="삭제" />
										</td>
										<td class="txt_pad">
											<input type="checkbox" name="memo_check" class="memo_check" />
										</td>
									</tr>
								</c:forEach>
							</c:when>
							<c:otherwise>
								<tr>
									<td class="txt_pad" colspan="13">등록된 데이터가 없습니다.</td>
								</tr>
							</c:otherwise>
						</c:choose>
					</tbody>
				</table>
			</form>

		<!--[팝업 닫기 버튼]-->
		<div class="ad_popup_close" style="border-top:0px;">
			<font style="color:red">* 마감시간이 지난 공고는 입력할 수 없습니다.</font>
			<div style="margin-top:20px;">
				<a href="#" class="btn27 btnBase27 btn_all_save_mybox"><span>투찰 정보 전체 저장</span></a>
				<!-- <a href="#" class="btn27 btnGray27 btn_close_popup"><span>팝업 닫기</span></a> -->
			</div>
		</div>
		<!--[팝업 닫기 버튼 end]-->
			
			<c:if test="${!empty othersMyBoxList }">
			<div class="fb fl" style="margin-bottom:10px;margin-top:10px; padding-left:10px;">
				<font>* 타담당자 업체 리스트</font>
			</div>
				<table class="table01" width="100%">
					<colgroup>
						<col width="50px;"/>
						<col width="auto;"/>
						<col width="auto;"/>
						<col width="90px;"/>
						<col width="auto;"/>
						<col width="auto;"/>
						<col width="auto;"/>
						<col width="auto;"/>
						<col width="auto;"/>
					</colgroup>
					<caption>
						타담당자 업체 리스트
					</caption>
					<thead>
						<tr>
							<th scope="col">번호</th>
							<th scope="col">담당자</th>
							<th scope="col">업체명</th>
							<th scope="col">분석지점<br/>사정율</th>
							<th scope="col">투찰금액</th>
							<th scope="col">업체메모</th>
							<th scope="col">투찰확인</th>
							<th scope="col">가격제시시간</th>
							<th scope="col" class="bg">가격확인시간</th>
						</tr>
					</thead>
			
					<tbody>
						<c:choose>
							<c:when test="${!empty othersMyBoxList }">
								<c:forEach var="myBox" items="${othersMyBoxList }" varStatus="status">
									<tr>
										<td class="txt_pad">
											${status.count }
											<input type="hidden" name="mbNum" class="text mbNum" value="${myBox.mbNum}" />
											<div id="company_info_${myBox.mpNum }" class="company_info_tooltip"></div>
										</td>
										<td class="txt_pad">${myBox.mpBidinManager}</td>
										<td class="txt_pad txt_l " asm-data="mpNum=${myBox.mpNum }&number=${noticeBase.number }">
											<a href="#" class="btn_company_info tooltip_show_company_info" target="_blank" asm-data="mpNum=${myBox.mpNum }&number=${noticeBase.number }">
											<c:choose>
												<c:when test="${myBox.mpFlag eq '0'}"><span class="gray">${myBox.mpCName}</span></c:when>
												<c:when test="${myBox.mpFlag eq '1'}"><span class="blue">${myBox.mpCName}</span></c:when>
												<c:when test="${myBox.mpFlag eq '2'}"><span class="brown">${myBox.mpCName}</span></c:when>
												<c:when test="${myBox.mpFlag eq '3'}"><span class="red">${myBox.mpCName}</span></c:when>
												<c:when test="${myBox.mpFlag eq '4'}"><span class="green">${myBox.mpCName}</span></c:when>
												<c:otherwise>${myBox.mpCName}</c:otherwise>
											</c:choose>
											</a>
											
											<%-- <c:if test="${!empty myBox.presentedDay }">(${myBox.presentedDay })</c:if> --%>
										</td>
										<td class="txt_pad txt_r">${myBox.percent}</td>
										<td class="txt_pad txt_r">
											<%--서버등록확인--%>
										    <c:choose>
										    <c:when test="${myBox.caseCode eq 'A2' or myBox.caseCode eq 'AL'}"><font color="red">√</font></c:when>
										    <c:when test="${!empty myBox.caseCode and myBox.caseCode ne 'A2' and myBox.caseCode ne 'AL'}"><font color="blue">√</font></c:when>
										    </c:choose>
										<fmt:formatNumber value="${myBox.mbPrice}" pattern="#,###"/></td>
										<td class="txt_pad">${myBox.mbMemo}</td>
										<td class="txt_pad"><c:if test="${myBox.mbResult ==1 || myBox.mbResult ==3}">√</c:if></td>
										<td class="txt_pad"><mr:formatDate type="long" value="${myBox.mbFirstInput }" view="simple" default="-"/></td>
										<td class="txt_pad"><mr:formatDate type="long" value="${myBox.mbChkprice }" view="simple" default="-"/></td>
									</tr>
								</c:forEach>
							</c:when>
							<c:otherwise>
								<tr>
									<td class="txt_pad" colspan="10">등록된 데이터가 없습니다.</td>
								</tr>
							</c:otherwise>
						</c:choose>
					</tbody>
				</table>
				<br/>
				<!--[팝업 닫기 버튼]-->
				<div class="ad_popup_close" style="border-top:0px;">
					<div style="margin-top:10px;">
						<a href="#" class="btn27 btnGray27 btn_close_popup"><span>팝업 닫기</span></a>
					</div>
				</div> 
				<!--[팝업 닫기 버튼 end]-->
			</c:if>
			
		</div>
<br/><br/>

	</div>

</div>
<div class="ad_common_popup" id="sms_write" style="display: none;">

	<div class="ad_common_popupcont">

		<!--[타이틀]-->
		<div class="ad_popuptitle">
			SMS전송
		</div>
		<!--[타이틀 end]-->

			<div class="ad_div_box">
				<div class="ad_div_box2">
					<!--[Search]-->
					<div style="margin-bottom:5px;">
						<span><strong>※ 기본문자</strong></span>
						<select name="sms_base" id="sms_base">
							<option value="">-선택-</option>
							<option value="0월 00일 00시까지 등록 신청건이 0건 있습니다. 미리 등록  신청하세요.<미래입찰연구소>">등록문자</option>
							<option value="투찰하실 공고가 0건 있습니다. 투찰 부탁 드립니다<미래입찰연구소>">투찰독려</option>
						</select>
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

</div>
<!-- Script Defined -->
<jsp:include page="/WEB-INF/jsp/common/layout/includeScript.jsp" />

<script type="text/javascript">
$(document).ready(function() {

	//parent.document.getElementById('iframe_${noticeBase.number }').contentWindow.document.getElementById('myboxPriceArea').scrollIntoView();
	//금액 컴마 바인딩
	$('.input_price').formatter({
		type : 'number',
		after : function(e) {
		}
	});
	
	//사용자 > 예가보기
	$('.btn_open_multiple_example_price_popup').bind('click', function(e) {
		e.preventDefault();
		
		var callUrl = '/admin/frontLoginAction.do';
		callUrl += '?returnUrl=' + encodeURIComponent('/bidding/calculate.do?number=${noticeBase.number}');
		
		ASM.open(callUrl, {
			width : 1200,
			scrollbars : 'yes'
		});
	});
	
	//알파원 예가보기
	$('.btn_open_priceA1_popup').bind('click', function(e) {
		e.preventDefault();
		
		var callUrl = '/admin/analysis/calculate.do?number=${noticeBase.number}';
		
		ASM.open(callUrl, {
			target : '_popup2',
			width : 1200,
			scrollbars : 'yes'
		});
	});

	// 업체 메모 전체 적용 바인딩
	$('.btn_all_copy_memo').bind('click', function(e) {
		e.preventDefault();

		if($('input:checkbox[name="memo_check"]:checked').length < 1){
			alert('메모를 입력할 업체를 선택하세요');
			return false;
		}

		var memo = $('.mbMemo').val();
		$('.mbMemo').each(function(idx) {
			var $tr = $(this).parents('tr');
			if ($tr.find('input[name=memo_check]').is(':checked')) {
				$tr.find('input[name=mbMemo]').val(memo);
			}
		});
	});
	

	// 메모 전체 선택 바인딩
	$('#allMemo').bind('click', function(e) {
		if ($(this).is(':checked')) {
			$('.memo_check').prop('checked', true);
		} else {
			$('.memo_check').prop('checked', false);
		}
	});

	// 투찰 금액 자동 절삭 기능 바인딩
	// - 직접 입력한 경우 자동 내림 기능 동작 되면 안됨. 분석지점/사정율 입력을 통한 자동 계산 일때만 적용
// 	$('.mbPrice').bind('blur', function(e) {
		
// 		var data = $(this).attr('asm-data');
// 		var cutConfigType = ASM.getParameter('cutConfigType', data);
// 		var len = 0;
		
// 		if (cutConfigType == 1) {
// 			len = 1;
// 		} else if (cutConfigType == 2) {
// 			len = 2;
// 		}
		
// 		if (len > 0) {
// 			var mbPrice = $(this).val();
			
// 			if (ASM.util.isNotEmpty(mbPrice)) {
// 				var tempPrice = mbPrice.substring(0, mbPrice.length - len);
// 				tempPrice = ASM.util.rightPad(tempPrice, mbPrice.length, '0');
				
// 				$(this).val(tempPrice);
// 			}
// 		}
// 	});
	
	//자동금액 검수여부 저장
	$('.btn_save_auto').bind('click', function(e) {
		e.preventDefault();
		var $form = $('#noticeBaseForm');
		
		// ajax 전송
		ASM.ajax.post('/admin/analysis/announcement/update2.json', {
			formSelector : '#noticeBaseForm',
			success : function(data, processResult) {
				ASM.reload();
			},
			fail : function(data, processResult) {
				console.log(data);
			}
		});
	});
	
	//2019-4-8 자동금액 검수여부 저장후 자동금액 입력
	$('.btn_auto_price').bind('click', function(e) {
		e.preventDefault();
		var $form = $('#noticeBaseForm');

		$form.find('input[name=autoCheckYnCom]').val("Y");

		// ajax 전송
		ASM.ajax.post('/admin/analysis/announcement/updateAutoPrice.json', {
			formSelector : '#noticeBaseForm',
			success : function(data, processResult) {
				ASM.reload();
			},
			fail : function(data, processResult) {
				console.log(data);
			}
		});
	});
	
	// 공고 정보 저장 버튼 바인딩
	$('.btn_save_bidding').bind('click', function(e) {
		e.preventDefault();
		var $form = $('#noticeBaseForm');
        var basePrice = ASM.util.replaceAll($form.find('input[name=basePrice]').val(), ',', ''); // 기초금액
        $form.find('input[name=basePrice]').val(basePrice);// 기초금액 컴마제거
        
        var APrice = ASM.util.replaceAll($form.find('input[name=APrice]').val(), ',', ''); // A값
        if(APrice == ""){
			APrice=0;
		}
        
        $form.find('input[name=APrice]').val(APrice);// A값 컴마제거
        
        var costPrice = ASM.util.replaceAll($form.find('input[name=costPrice]').val(), ',', ''); // 순공사원가
        if(costPrice == ""){
        	costPrice=0;
		}
        
        $form.find('input[name=costPrice]').val(costPrice);// 순공사원가 컴마제거
        

		// ajax 전송
		ASM.ajax.post('/admin/analysis/announcement/update.json', {
			formSelector : '#noticeBaseForm',
			before : function() {
				return confirm('저장하시겠습니까?');
			},
			success : function(data, processResult) {
				ASM.reload();
			},
			fail : function(data, processResult) {
				console.log(data);
			}
		});
	});
	/*
	// 투찰 정보 전체 저장 버튼 바인딩
	$('.btn_save_all_mybox').bind('click', function(e) {
		e.preventDefault();

		// ajax 전송
		ASM.ajax.post('/admin/analysis/announcement/mybox/update.json', {
			formSelector : '#noticeBaseForm',
			before : function() {
				return confirm('저장하시겠습니까?');
			},
			success : function(data, processResult) {
				console.log(data);
			},
			fail : function(data, processResult) {
				console.log(data);
			}
		});
		
	});*/

	// 미래분석실 발주처 낙찰 분석 기본분석 바로가기 버튼 바인딩
	// 발주공고기관으로 변경 요청,2016-10-13
	$('.btn_go_front_analysis_organ_basic_list').bind('click', function(e) {
		e.preventDefault();
		
		var data = $(this).attr('asm-data');
		//var organOrder = ASM.getParameter('organOrder', data);
		
		// 미래분석실 발주처 낙찰 분석 기본분석 이동
		//AdminFrontLink.analysisOrganBasicList(organOrder);
		AdminFrontLink.analysisOrganBasicListNew(data);
	});
	
	// 투찰금액 절삭 버튼 바인딩
	$('.btn_cut_mb_price').bind('click', function(e) {
		e.preventDefault();
		
		if ($('input[name=chkMbNum]:checked').length == 0) {
			alert('업체를 선택해 주세요.');
			return false;
		}
		
		var data = $(this).attr('asm-data');
		var len = ASM.getParameter('len', data);
		
		$('.mbPrice').each(function(idx) {
			
			var $tr = $(this).parents('tr');
			if ($tr.find('input[name=chkMbNum]').is(':checked')) {
				var mbPrice = ASM.util.replaceAll($(this).val(), ',', '');
				
				if (ASM.util.isNotEmpty(mbPrice)) {
					var tempPrice = mbPrice.substring(0, mbPrice.length - len);
					tempPrice = ASM.util.rightPad(tempPrice, mbPrice.length, '0');
					
					//var comma_value = mbPrice+ '';
					tempPrice = tempPrice.replace(/\B(?=(\d{3})+(?!\d))/g, ",");

					//익스플로러에서 toLocaleString()안됨...
					//$(this).val(tempPrice.toLocaleString());
					$(this).val(tempPrice);
				}
			}
			
		});
	});
	
	//선택 업체 삭제
	$('.btn_mybox_del').bind('click', function(e) {
		e.preventDefault();
		
		if ($('input[name=chkMbNum]:checked').length == 0) {
			alert('업체를 선택해 주세요.');
			return false;
		}
		
		if (!confirm('업체 삭제 하시겠습니까?')) return false;
		
		var data = $(this).attr('asm-data');
		
		// ajax 전송
		ASM.ajax.post('/admin/analysis/announcement/mybox/deleteList.json', {
			formSelector : '#myBoxForm',
			success : function(data, processResult) {
				ASM.reload();
			}
		});
	});
/* 
  	// 업체정보 툴팁 바인딩
	$('.tooltip_show_company_info').tooltipster({
		theme: 'tooltipster-noir',
		contentAsHTML: true,
		position : 'top-left',
	    functionBefore: function(origin, continueTooltip) {
	    	
			var data = origin.attr('asm-data');
			var mpNum = ASM.getParameter('mpNum', data);
			var number = ASM.getParameter('number', data);
			
	        if (origin.data('ajax') !== 'cached') {
	        	ASM.ajax.post('/admin/analysis/company/tooltip.do', {
	        		data : {
	        			mpNum : mpNum,
	        			number : number
	        		},
	        		success : function(data) {
	                    origin.tooltipster('content', data).data('ajax', 'cached');
	        	        continueTooltip();
	        		}
	        	});
	        } else {
       	        continueTooltip();
	        }
	    }
	});  
 */	
  	// 업체정보 툴팁 바인딩
	$('.tooltip_show_company_info').bind('mouseenter', function(e) {
		$('.company_info_tooltip').hide();
		var data = $(this).attr('asm-data');
		var mpNum = ASM.getParameter('mpNum', data);
		var number = ASM.getParameter('number', data);
		
		//console.log($('#company_info_'+mpNum).html());
		var offset = $(this).offset();
		if($('#company_info_'+mpNum).html()  == ''){
			ASM.ajax.post('/admin/analysis/company/tooltip.do', {
	    		data : {
	    			mpNum : mpNum,
	    			number : number
	    		},
	    		success : function(data) {
	    		
	    			$('#company_info_'+mpNum).append(data);
	    			$('#company_info_'+mpNum).show();
		    		// console.log("높이1:"+$('#layer_company_info_toolip_'+mpNum).height());
		    			$('#company_info_'+mpNum).offset({ top: offset.top-$('#layer_company_info_toolip_'+mpNum).height()-20 , left: offset.left-120 });
	    			}
	    	});
		}else{
			$('#company_info_'+mpNum).show();
   			// console.log("높이2:"+$('#layer_company_info_toolip_'+mpNum).height());
   			$('#company_info_'+mpNum).offset({ top: offset.top-$('#layer_company_info_toolip_'+mpNum).height()-20 , left: offset.left-120 });
		}
		
	
	});
 	// 분석업체 상세 바로가기 버튼 바인딩
	$('.tooltip_show_company_info').bind('mouseleave', function(e) {
		//var data = $(this).attr('asm-data');
		//var mpNum = ASM.getParameter('mpNum', data);
		//$('#company_info_'+mpNum).hide();
		$('.company_info_tooltip').hide();
		
	});
 
	// 분석업체 상세 바로가기 버튼 바인딩
	$('.tooltip_show_company_info').bind('click', function(e) {
		e.preventDefault();
		
		var data = $(this).attr('asm-data');
		var mpNum = ASM.getParameter('mpNum', data);
		
		// 분석업체 상세 이동
		AdminLink.analysisCompanyDetail(mpNum);
	});
	
	// 투찰 정보 전체 저장 버튼 바인딩
	$('.btn_all_save_mybox').bind('click', function(e) {
		e.preventDefault();

		if (!confirm('전체 저장 하시겠습니까?')) return false;
		
		// 금액 콤마 제거
		$('.mbPrice').each(function(idx) {
			$(this).val(ASM.util.replaceAll($(this).val(), ',', ''));
			
		});
		
		//선 메모 체크확인
	    $(":checkbox[name='alphaMemo']").each(function(i,e){
	       if(this.checked){
	    	   $("input[name='alphaMemoValue']").eq(i).val("Y");
	       }else{
	    	   $("input[name='alphaMemoValue']").eq(i).val("N");
	       }
	    });
		
	    //고정사정율 체크확인
	    $(":checkbox[name='prCheck']").each(function(i,e){
	       if(this.checked){
	    	   $("input[name='prCheckValue']").eq(i).val("Y");
	       }else{
	    	   $("input[name='prCheckValue']").eq(i).val("N");
	       }
	    });
	    
		
		// ajax 전송
		ASM.ajax.post('/admin/analysis/announcement/mybox/update.json', {
			formSelector : '#myBoxForm',
			success : function(data, processResult) {
				ASM.reload();
			},
			validate : {
				rules : {
					mbPrice : { number : true}
				}
			}		
		
		});
	});
	
	// 제시금액 저장 버튼 바인딩
	$('.btn_save_mybox').bind('click', function(e) {
		e.preventDefault();

		if (!confirm('저장 하시겠습니까?')) return false;
		
		var $tr = $(this).parents('tr:first');
		var basePrice = $('#myBoxForm input[name=basePrice]').val();
		var noticeLowLimit = $('#myBoxForm input[name=noticeLowLimit]').val();
		var keyBaseTable = $('#myBoxForm input[name=keyBaseTable]').val();
		var isResult = $('#myBoxForm input[name=isResult]').val();

        var mbNum = $tr.find('input[name=mbNum]').val(); // 마이박스 번호
        var percent = $tr.find('input[name=percent]').val(); //사정률
        
        var mbPrice = ASM.util.replaceAll(ASM.util.replaceAll($tr.find('input[name=mbPrice]').val(), ',', ''),' ',''); // 제시 금액
                
        var mbMemo = ASM.util.replaceAll($tr.find('input[name=mbMemo]').val(),'\'','`'); // 메모
        var autoNum = $tr.find('input[name=autoNum]').val(); //자동금액제시 key
        var orgPrice = $tr.find('input[name=orgPrice]').val(); //db등록금액
        var prCheck = $tr.find(':checkbox[name=prCheck]').is(":checked"); //고정사정율
        if(prCheck) $tr.find('input[name=prCheckValue]').val("Y");
        var alphaMemo = $tr.find(':checkbox[name=alphaMemo]').is(":checked"); //선 메모처리
        if(alphaMemo) $tr.find('input[name=alphaMemoValue]').val("Y");
        else $tr.find('input[name=alphaMemoValue]').val("N");
        var alphaMemoValue = $tr.find('input[name=alphaMemoValue]').val();
        var prCheckValue = $tr.find('input[name=prCheckValue]').val();
        var noticeNumber = $('#myBoxForm input[name=noticeNumber]').val();
        var aPrice = $('#myBoxForm input[name=aPrice]').val();
        var costPriceVal = $('#myBoxForm input[name=costPriceVal]').val();
        var companyName = $('#myBoxForm input[name=companyName]').val();
        var mbPrice_tmp = $tr.find('input[name=mbPrice_tmp]').val(); //비교값 대상1
        var costPrice_tmp = $tr.find('input[name=costPrice_tmp]').val(); //비교값 대상2(순공사원가 적용)
        var costPrice_yn = $tr.find('input[name=costPrice_yn]').val(); //순공사원가 분석금액 사용:Y
        
        if(mbPrice){
           	if(!ASM.util.isNumeric(mbPrice)) {alert("투찰금액은 숫자만 입력 가능합니다."); return false;}
        }
        
		// ajax 전송
		ASM.ajax.post('/admin/analysis/announcement/mybox/update.json', {
			data : {
				mbNum : mbNum,
				percent : percent,
				mbPrice : mbPrice,
				mbMemo : mbMemo,
				basePrice :basePrice,
				noticeLowLimit :noticeLowLimit,
				keyBaseTable :keyBaseTable,
				autoNum : autoNum,
				orgPrice : orgPrice,
				isResult : isResult,
				alphaMemoValue : alphaMemoValue,
				prCheckValue : prCheckValue,
				noticeNumber : noticeNumber,
				aPrice : aPrice,
				costPriceVal : costPriceVal,
				mbPrice_tmp : mbPrice_tmp,
				costPrice_tmp : costPrice_tmp,
				costPrice_yn : costPrice_yn,
				companyName : companyName
			},
			fail : function(data, processResult) {
			},
			success : function(data, processResult) {
				ASM.reload();
			},
			validate : {
				rules : {
					mbPrice : { digits : true}
				}
			}		
		});
	});
	
	// 삭제 버튼 바인딩
	$('.btn_del_mybox').bind('click', function(e) {
		e.preventDefault();
		
		if (!confirm('삭제 하시겠습니까?')) return false;

		var $tr = $(this).parents('tr:first');
		
        var mbNum = $tr.find('input[name=mbNum]').val(); // 마이박스 번호
		
		// ajax 전송
		ASM.ajax.post('/admin/analysis/announcement/mybox/delete.json', {
			data : {
				mbNum : mbNum
			},
			success : function(data, processResult) {
				ASM.reload();
			}
		});
	});
	
	// 삭제(취소) 버튼 바인딩
	$('.btn_cancel_mybox').bind('click', function(e) {
		e.preventDefault();
		
		var $tr = $(this).parents('tr:first');
		
		$tr.find('.percent').val('');
		$tr.find('.mbPrice').val(0);
		$tr.find('.mbMemo').val('');
		$tr.find('.mbPrice_tmp').val('');
		$tr.find('.costPrice_tmp').val('');
		$tr.find('.costPrice_yn').val('');
		
	});
	
	// 분석지점/사정율 입력 바인딩
	$(document).on('keyup', '.percent', function() {
		
		var $tr = $(this).parents('tr:first');
		var percent = $(this).val();
		var basePrice = ASM.util.replaceAll($('#noticeBaseForm input[name=basePrice]').val(), ',', ''); // 기초금액
		var noticeLowLimit = $('#noticeBaseForm input[name=noticeLowLimit]').val();
		var APrice = ASM.util.replaceAll($('#noticeBaseForm input[name=APrice]').val(), ',', ''); //A값(2019-8-8추가)
		var costPrice = ASM.util.replaceAll($('#noticeBaseForm input[name=costPrice]').val(), ',', ''); //순공사원가(2020-06-10)
		
		if(APrice == ""){
			APrice=0;
		}
		
		if(costPrice == ""){
			costPrice=0;
		}
		
		// 값이 없으면 제시금액을 0으로 설정
		if (percent == 0 || percent == "") {
			$tr.find('.mbPrice').val(0);
			return false;
		} else if ((percent + "").length > 8) {
			alert('입력길이를 초과하였습니다.');
			$(this).focus();
			return false;
		}
		
		// 기초 금액 확인
		if (ASM.util.isEmpty(basePrice)) {
			alert('기초금액을 입력하셔야 합니다.');
			$('#noticeBaseForm input[name=basePrice]').val('${noticeBase.basePrice}').focus();
			return false;
		} else if (basePrice == 0) {
			alert('기초금액을 입력하셔야 합니다.');
			$('#noticeBaseForm input[name=basePrice]').focus();
			return false;
		} else if ((basePrice + "").length > 15) {
			alert('입력길이를 초과하였습니다.');
			$('#noticeBaseForm input[name=basePrice]').focus();
			return false;
		}
		
		// 투찰율 확인
		if (ASM.util.isEmpty(noticeLowLimit)) {
			alert('투찰율을 입력하셔야 합니다.');
			$('#noticeBaseForm input[name=noticeLowLimit]').val('${noticeBase.noticeLowLimit}').focus();
			return false;
		} else if (noticeLowLimit == 0) {
			alert('투찰율을 입력하셔야 합니다.');
			$('#noticeBaseForm input[name=noticeLowLimit]').val('${noticeBase.noticeLowLimit}').focus();
			return false;
		} else if ((noticeLowLimit + "").length > 7) {
			alert('입력길이를 초과하였습니다.');
			$('#noticeBaseForm input[name=noticeLowLimit]').focus();
			return false;
		}
		
		var mbPrice = parseFloat(basePrice) * (parseFloat(noticeLowLimit) * 0.01 * parseFloat(percent) * 0.01);
		var costPrice_tmp = 0;//순공사원가 분석금액
		
		//A값 있으면 최종산식 적용(2019-08-08)
		if(APrice>0){
			mbPrice = ((parseFloat(basePrice) * (parseFloat(percent) * 0.01)) - parseFloat(APrice) ) * (parseFloat(noticeLowLimit) * 0.01);
			mbPrice += parseFloat(APrice);
			console.log("A값 적용:"+mbPrice);
		}
		
		
		$tr.find('.mbPrice_tmp').val(Math.round(mbPrice)); //비교대상값1
		
		//순공사원가 산식 적용 - 산식:순공사원가*(현재 사정율)*98%   (2020-06-10)
		//비교해서 큰 금액 사용함.
		console.log("costPrice:"+costPrice);
		if(costPrice>0){
			costPrice_tmp = ((parseFloat(costPrice) * (parseFloat(percent) * 0.01))  * 0.98);
			$tr.find('.costPrice_tmp').val(Math.round(costPrice_tmp)); //비교대상값2
			
			console.log("costPrice_tmp:"+costPrice_tmp);
			
			if(mbPrice < costPrice_tmp) {
				mbPrice = costPrice_tmp; //큰값사용
				$tr.find('.costPrice_yn').val("Y"); 
			}
		}
		
		if (mbPrice > basePrice) {
			alert( '기초금액보다 계산금액이 클수 없습니다' );
			$(this).focus();
			return false;
		} else {
			
			// 내림설정에 따른 재정의
			var data = $(this).attr('asm-data');
			var cutConfigType = ASM.getParameter('cutConfigType', data);
			var len = 0;
			
			if (cutConfigType == 1) {
				len = 1;
			} else if (cutConfigType == 2) {
				len = 2;
			} else if (cutConfigType == 4) {
				len = 3;
			}
			
			console.log('cutConfigType : ' + cutConfigType);
			
			if (len > 0) {
				if (ASM.util.isNotEmpty(mbPrice)) {
					var mbPriceStr = Math.round(mbPrice) + '';
					console.log('mbPriceStr : ' + mbPriceStr);
					var tempPrice = mbPriceStr.substring(0, mbPriceStr.length - len);
					
					//console.log('tempPrice1 : ' + tempPrice.substr(tempPrice.length-1));
					// 0~200원 사이의 금액은 내림 900원으로
					var lastValue = tempPrice.substr(tempPrice.length-1);
					if(lastValue < 3 && cutConfigType == 2){
						tempPrice = ( tempPrice.substr(0,tempPrice.length-1) - 1 ) + "9";
						//console.log('0~200원 사이의 금액은 900원으로');
						//console.log('tempPrice : ' + tempPrice);
					}
					tempPrice = ASM.util.rightPad(tempPrice, mbPriceStr.length, '0');
						
					mbPrice = tempPrice;
				}
			}
			
			mbPrice = Math.round(mbPrice);
			console.log('Math.round(mbPrice) : ' + mbPrice);
			
			var comma_value = mbPrice+ '';
			comma_value = comma_value.replace(/\B(?=(\d{3})+(?!\d))/g, ",");

			//익스플로러에서 toLocaleString()안됨...
			//$tr.find('.mbPrice').val(Math.round(mbPrice).toLocaleString());
			$tr.find('.mbPrice').val(comma_value);
		 } 
		
	});
	
	// 닫기 버튼 바인딩
	$('.btn_close_popup').bind('click', function(e) {
		e.preventDefault();
		
		//self.close();
		$(top.document).find("iframe").attr('src','');
		$(top.document).find("iframe").hide();
	});
	
	//sms popup 버튼 바인딩
	$('.btn_sms_popup').bind('click', function(e) {
		e.preventDefault();
		
		if($('input:checkbox[name="sms_check"]:checked').length < 1){
			alert('sms를 전송할 업체를 선택하세요');
			return false;
		}
		
		$('#sms_write').bPopup( {position: [350, 250]} );
	});

	//기본문자 변경시
	$('#sms_base').bind('change', function(e){
		$('#sms').val($('#sms_base').val());
	});
	
	//SMS전송 버튼 바인딩
	$('.btn_sms_send').bind('click', function(e){
		if (!confirm('SMS를 발송 하시겠습니까?')) return false;
		
		$('#myBoxForm input[name=sms]').val($('#sms').val());

		// ajax 전송
		ASM.ajax.post('/admin/analysis/announcement/mybox/sms.json', {
			formSelector : '#myBoxForm',
			success : function(data, processResult) {
				//ASM.reload();
				$('#sms_close').trigger('click');
			}
		});
		
	});
	
	// 공고 전체 선택 바인딩
	$('#allMbNum').bind('click', function(e) {
		if ($(this).is(':checked')) {
			$('.chkMbNum1').prop('checked', true);
		} else {
			$('.chkMbNum1').prop('checked', false);
		}
	});
	
	// SMS 전체 선택 바인딩
	$('#allSmsCheck').bind('click', function(e) {
		if ($(this).is(':checked')) {
			$('.sms_check1').prop('checked', true);
		} else {
			$('.sms_check1').prop('checked', false);
		}
	});
	
	// 마이박스 복사 버튼 바인딩
	$('.btn_copy_mybox').bind('click' ,function(e) {

		if ($('input[name=chkMbNum]:checked').length == 0) {
			alert('업체를 선택해 주세요.');
			return false;
		}
		
		if (!confirm($('#corrtNumber option:selected').text() + '로\n복사 하시겠습니까?\n기존에 동일한 업체가 있는 경우 삭제 처리 됩니다.')) return false;
		
		var keyBaseTable = $('#corrtNumber').val();
		
		if (keyBaseTable == $('#myBoxForm input[name=keyBaseTable]').val()) {
			alert('동일한 차수로 복사할 수 없습니다.');
			return false;
		}
		
		// 정정공고 공고키번호 세팅
		$('#myBoxForm input[name=corrtKeyBaseTable]').val(keyBaseTable);
		
		// ajax 전송
		ASM.ajax.post('/admin/analysis/announcement/mybox/copy.json', {
			formSelector : '#myBoxForm',
			success : function(data, processResult) {
				var master = ASM.getParameter('master');
				ASM.send('/admin/analysis/announcement/detail.do?number=' + keyBaseTable + '&master=' + master);
			}
		});
	});
	
	// 정정공고 조회 버튼 바인딩
	$('.btn_go_correction_announcement').bind('click' ,function(e) {
		
		if (!confirm($('#corrtNumber option:selected').text() + '로\n이동 하시겠습니까?')) return false;
		
		var number = $('#corrtNumber').val();
		var master = ASM.getParameter('master');
		
		ASM.send('/admin/analysis/announcement/detail.do?number=' + number + '&master=' + master);
	});
	
});

function setMemoAll(){
	/*if($('input:radio[name="memo_radio"]:checked').length==0){
		alert("정정공고 또는 취소공고를 선택하세요.");
		return false;
	}*/
	
	if($("#memoSelect option:selected").length==0){
		alert("업체메모를 선택하세요.");
		return false;
	}
	
	var memo = $("#memoSelect option:selected").text();
	//var memo = $('input:radio[name="memo_radio"]:checked').val();
	$('input:text[name="percent"]').val("");
	$('input:text[name="mbPrice"]').val("");
	$('input:text[name="mbMemo"]').val(memo);
	$('input:text[name="mbPrice_tmp"]').val("");
	$('input:text[name="costPrice_tmp"]').val("");
	$('input:text[name="costPrice_yn"]').val("");
}
</script>
</body>
</html>
