<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/WEB-INF/jsp/common/layout/includeCommon.jsp" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
	<jsp:include page="/WEB-INF/jsp/common/layout/includeFrontHead.jsp" />
</head>
<body>

<div id="index" class="Layout02">
	
	<div id="wrap">

	<!--[Top]-->
	<jsp:include page="/WEB-INF/jsp/common/layout/includeFrontTopNew.jsp" />
	<!--[Top End]-->

	<!--[Content]-->
	<div id="content" class="Middle">
	
		<div class="sub_visual">
        	<div>
                <p class="tit">입찰정보</p>
        	</div>
            <p class="left_bg"></p>
        	<p class="right_bg"></p>
        </div> <!-- //sub_visual -->

		<div class="navi">
        	<div class="navi_box">
            	<p>Home&nbsp;&nbsp;>&nbsp;&nbsp;입찰정보</p>
            </div>

		</div> <!-- //navi -->
	
		<div class="content_box">
			<table width="100%">

				<tbody>
					<!-- <tr>
						<td class="Sub_body04"></td>
						<td class="Sub_body06"></td>
						<td class="Sub_body05"></td>
					</tr> -->
					<tr>
						<!-- <td class="Sub_body010"></td> -->
						<td class="Sub_body012" valign="top">
							<div class="txt_pad4">
								<a href="#" class="btn_go_list"><img src="${resourcePrefix}/images/common/mr_btn_list3.gif" align="absmiddle" alt="목록" /></a>
								<a href="#" class="btn_open_multiple_example_price_popup"><img src="${resourcePrefix}/images/common/mr_btn_calculation.gif" align="absmiddle" alt="복수예가산출" /></a>
								<a href="#" class="btn_insert_mybox"><img src="${resourcePrefix}/images/common/mr_btn_tuchal2.gif" align="absmiddle" alt="투찰실가기" /></a>
								<a href="#" class="btn_analysis_system"><img src="${resourcePrefix}/images/common/mr_btn_analysis.gif" align="absmiddle" alt="분석시스템" /></a>
							</div>

							<!--[목록]-->
							<div class="txt_pad4 div_margin7">
								<table width="100%" class="table09 tb_09">

									<tbody>
										<tr>
											<!-- <td class="tbg txt_c fb" width="15%">공고번호</td> -->
											<th width="15%">공고번호</th>
											<td class="txt_c">
												${noticeBase.noticeNumber }<c:if test="${!empty noticeBase.noticeChasu }">-${noticeBase.noticeChasu }</c:if>
												<c:set var="currentDate" value="<%= System.currentTimeMillis() / 1000%>"/>
												<c:if test="${noticeBase.closeBidTime > currentDate}">
												<a href="#" class="btn_go_bid"><img src="${resourcePrefix}/images/common/mr_btn_tuchal3.gif" align="absmiddle" alt="투찰" /></a>
												</c:if>
											</td>
											<!-- <td class="tbg txt_c fb" width="15%">공고명</td> -->
											<th width="15%">공고명</th>
											<td class="txt_l" colspan="3">${noticeBase.noticeName }</td>
										</tr>
										<tr>
											<!-- <td class="tbg txt_c fb" width="15%">추정가격</td> -->
											<th width="15%">추정가격</th>
											<td class="txt_c"><fmt:formatNumber value="${noticeBase.assumPrice }" pattern="#,###" /> 원</td>
											<!-- <td class="tbg txt_c fb" width="15%">계약방법</td> -->
											<%-- <th width="15%">계약방법</th>
											<td class="txt_c">${contractMethod.method }</td> --%>
											<th width="15%">적격심사기준</th>
											<td class="txt_c">${noticeBase.evaluationStandard }</td>
											<!-- <td class="tbg txt_c fb" width="15%">등록마감일시</td> -->
											<th width="15%">등록마감일시</th>
											<td class="txt_c"><mr:formatDate type="long" value="${noticeBase.bidJoinFinishTime }" default="-"/></td>
										</tr>
										<tr>
											<!-- <td class="tbg txt_c fb" width="15%">기초금액</td> -->
											<th width="15%">기초금액</th>
											<td class="txt_c"><fmt:formatNumber value="${noticeBase.basePrice }" pattern="#,###" /> 원</td>
											<!-- <td class="tbg txt_c fb" width="15%">발주공고기관</td> -->
											<th width="15%">발주공고기관</th>
											<td class="txt_c">${noticeBase.organOrder }</td>
											<!-- <td class="tbg txt_c fb" width="15%">현장설명일시</td> -->
											<th width="15%">현장설명일시</th>
											<td class="txt_c"><mr:formatDate type="long" value="${noticeBase.explainTime }" default="-"/></td>
										</tr>
										<tr>
											<!-- <td class="tbg txt_c fb" width="15%">지역제한</td> -->
											<th width="15%">지역제한</th>
											<td class="txt_c">
												<c:choose>
													<c:when test="${!empty noticeLimitLocalList }">
														<c:forEach var="noticeLimitLocal" items="${noticeLimitLocalList }" varStatus="noticeLimitLocalStatus">
															<c:if test="${noticeLimitLocalStatus.index gt 0 }">/</c:if>
															${noticeLimitLocal.local1 }<c:if test="${!empty noticeLimitLocal.local2 }">(${noticeLimitLocal.local2 })</c:if>
														</c:forEach>
													</c:when>
													<c:otherwise>-</c:otherwise>
												</c:choose>
											</td>
											<!-- <td class="tbg txt_c fb" width="15%">입회관[담당자]</td> -->
											<th width="15%">입회관[담당자]</th>
											<td class="txt_c">${noticeBase.charger }</td>
											<!-- <td class="tbg txt_c fb" width="15%">협정마감일시</td> -->
											<th width="15%">협정마감일시</th>
											<td class="txt_c"><mr:formatDate type="long" value="${noticeBase.coWorkAcceptClose }" default="-"/></td>
										</tr>
										<tr>
											<!-- <td class="tbg txt_c fb" width="15%">업종제한</td> -->
											<th width="15%">업종제한</th>
											<td class="txt_c" width="25%">
												<c:choose>
													<c:when test="${!empty noticeLimitLicenseList }">
														<c:forEach var="noticeLimitLicense" items="${noticeLimitLicenseList }" varStatus="noticeLimitLicenseStatus">
															<c:if test="${noticeLimitLicenseStatus.index gt 0 }">/</c:if>
															${noticeLimitLicense.licenseName }(${noticeLimitLicense.code })
														</c:forEach>
													</c:when>
													<c:otherwise>-</c:otherwise>
												</c:choose>
											</td>
											<!-- <td class="tbg txt_c fb" width="15%">공동도급</td> -->
											<th width="15%">공동도급</th>
											<td class="txt_c" width="20%">
												<c:choose>
													<c:when test="${!empty noticeBase.coWorkAccept }">${noticeBase.coWorkAccept }</c:when>
													<c:otherwise>없음</c:otherwise>
												</c:choose>
											</td>
											<!-- <td class="tbg txt_c fb" width="15%">투찰마감일시</td> -->
											<th width="15%">투찰마감일시</th>
											<td class="txt_c" width="20%"><mr:formatDate type="long" value="${noticeBase.closeBidTime }" default="-"/></td>
										</tr>
										<tr>
											<!-- <td class="tbg txt_c fb" width="15%">적격심사기준</td> -->
											<%-- <th width="15%">적격심사기준</th>
											<td class="txt_c">${noticeBase.evaluationStandard }</td> --%>
											<!-- <td class="tbg txt_c fb" width="15%">하한율</td> -->
											<th width="15%">하한율</th>
											<td class="txt_c">${noticeBase.noticeLowLimit }%</td>
											<th width="15%">A값</th>
											<td class="txt_c"><fmt:formatNumber value="${noticeBase.aPrice }" pattern="#,###" /> 원</td>
											
											<!-- <td class="tbg txt_c fb" width="15%">입찰일</td> -->
											<th width="15%">입찰일</th>
											<td class="txt_c"><mr:formatDate type="long" value="${noticeBase.bidJoinFinishTime }" default="-"/></td>
										</tr>
										<tr>
											<!-- <td class="tbg txt_c fb" width="15%">첨부서류</td> -->
											<th width="15%">첨부서류</th>
											<td class="txt_l" colspan="3" style="padding:10px;">
												<c:set var="noticeDocumentArr" value="${fn:split(noticeBase.noticeDocument, '|') }" />
												<c:if test="${!empty noticeDocumentArr }">
													<c:forEach var="noticeDocument" items="${noticeDocumentArr }" varStatus="noticeDocumentStatus" >
														<c:choose>
															<c:when test="${fn:split(noticeDocument, '.')[1] eq 'xml' }">
																<!-- xml 요청 -->
																<c:set var="xmlPath" value="${fn:substring(noticeBase.noticeNumber, 0, 6) }" />
																<c:set var="xmlFileName" value="${noticeBase.noticeNumber }${noticeBase.noticeChasu }.xml" />
																<!-- <div class="file div_margin6"> -->
																<div class="file">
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
																		<!-- <div class="file div_margin6"> -->
																		<div class="file">
																			<a href="${g2bFileArr[0] }" target="_blank;">
																				${g2bFileArr[1] }
																			</a>
																		</div>
																	</c:when>
																	<c:when test="${fn:indexOf(noticeDocument, 'www.d2b.go.kr') gt -1 }">
																	    <c:set var="d2bFileArr" value="${fn:split(noticeDocument, '^') }" />
																	    <!-- <div class="file div_margin6"> -->
																	    <div class="file">
																			<a href="${d2bFileArr[0] }" target="_blank;">
																				${d2bFileArr[1] }
																			</a>
																		</div>
																	</c:when>
																	<c:otherwise>
																		<!-- 기타 다운로드 -->
																		<!-- <div class="file div_margin6"> -->
																		<div class="file">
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
														<!-- <div class="file div_margin6"> --><div class="file"><a href="/common/download.do?filePath=${noticeFile.filePath }&fileName=${noticeFile.fileName}">${noticeFile.fileName }</a></div>
													</c:forEach>
												</c:if>
											</td>
											<th width="15%">순공사원가</th>
											<td class="txt_c"><fmt:formatNumber value="${noticeBase.costPrice}" pattern="#,###" /> 원</td>
										</tr>
										<%-- <tr>
											<th width="15%">특이사항</th>
											<td class="txt_l" colspan="5" style="padding:10px;">${noticeBase.noticeItemMemo }</td>
										</tr> --%>
									</tbody>

								</table>
							</div>
							<!--[목록 end]-->

							<!--[목록]-->
							<div class="content_ico_div5 search_bullet">공고일반</div>

							<div class="div_margin7">
								<table width="100%" class="table07 tb_07">

									<tbody>
										<tr>
											<th class="txt_l" scope="row" width="15%">공고종류</th>
											<td>실공고</td>
											<td class="td_bg fb" width="15%">게시일시</td>
											<td><mr:formatDate type="long" value="${noticeBase.noticeTime }" default="-"/></td>
										</tr>
										<tr>
											<th class="txt_l" scope="row" width="15%">입찰공고번호</th>
											<td>
												${noticeBase.noticeNumber }<c:if test="${!empty noticeBase.noticeChasu }">-${noticeBase.noticeChasu }</c:if>
											</td>
											<td class="td_bg fb" width="15%">참조번호</td>
											<td>${noticeBase.refNumber }</td>
										</tr>
										<tr>
											<th class="txt_l" scope="row" width="15%">공고명</th>
											<td colspan="3">${noticeBase.noticeName }</td>
										</tr>
										<tr>
											<th class="txt_l" scope="row" width="15%">발주(공고)기관</th>
											<td><strong>${noticeBase.organOrder }</strong></td>
											<td class="td_bg fb" width="15%">실수요기관</td>
											<td>${noticeBase.organReal }</td>
										</tr>
										<tr>
											<th class="txt_l" scope="row" width="15%">입찰방식</th>
											<td>
												<c:choose>
													<c:when test="${noticeBase.bidType eq 0 }">전자입찰</c:when>
													<c:when test="${noticeBase.bidType eq 2 }">전자시담</c:when>
													<c:otherwise>직찰</c:otherwise>
												</c:choose>
											</td>
											<td class="td_bg fb" width="15%">낙찰방법</td>
											<td>
												<c:if test="${noticeBase.bidMethod eq 0 }">공고서참조</c:if>
											</td>
										</tr>
										<tr>
											<%-- <th class="txt_l" scope="row" width="15%">계약방법</th>
											<td>${contractMethod.method }</td> --%>
											<th class="txt_l" scope="row" width="15%">입찰자격</th>
											<td>공고서참조</td>
											<td class="td_bg fb" width="15%">국제입찰구분</td>
											<td>
												<c:choose>
													<c:when test="${noticeBase.inOut eq 0 }">국내</c:when>
													<c:otherwise>국제</c:otherwise>
												</c:choose>
											</td>
										</tr>
										<!-- <tr>
											<th class="txt_l" scope="row" width="15%">입찰자격</th>
											<td colspan="3">공고서참조</td>
										</tr> -->
									</tbody>

								</table>
							</div>
							<!--[목록 end]-->

							<!--[목록]-->
							<div class="content_ico_div5 search_bullet">입찰집행 및 진행정보</div>

							<div class="div_margin7">
								<table width="100%" class="table07 tb_07">

									<tbody>
										<tr>
											<th class="txt_l" scope="row" width="15%">집행관</th>
											<td>${noticeBase.executor }</td>
											<td class="td_bg fb" width="15%">입회관(담당자)</td>
											<td>${noticeBase.charger }</td>
										</tr>
										<tr>
											<th class="txt_l" scope="row" width="15%">PQ심사신청서</th>
											<td>
												<c:choose>
													<c:when test="${noticeBase.pQTest eq 0 }">방식:없음</c:when>
													<c:when test="${noticeBase.pQTest eq 1 }">방식:전자문서</c:when>
													<c:when test="${noticeBase.pQTest eq 2 }">방식:수기</c:when>
												</c:choose>
											</td>
											<td class="td_bg fb" width="15%">PQ심사신청서 신청기한</td>
											<td>${noticeBase.PQTime }</td>
										</tr>
										<tr>
											<th class="txt_l" scope="row" width="15%">실적심사신청서</th>
											<td>
												<c:choose>
													<c:when test="${noticeBase.resultTest eq 0 }">방식:없음</c:when>
													<c:when test="${noticeBase.resultTest eq 1 }">방식:전자문서</c:when>
													<c:otherwise>방식:수기</c:otherwise>
												</c:choose>
											</td>
											<td class="td_bg fb" width="15%">실적심사신청서 신청기한</td>
											<td>${noticeBase.resultTestTime }</td>
										</tr>
										<tr>
											<th class="txt_l" scope="row" width="15%">현장설명장소</th>
											<td>${noticeBase.explainPlace }</td>
											<td class="td_bg fb" width="15%">현장설명일시</td>
											<td>${noticeBase.explainTime }</td>
										</tr>
										<tr>
											<th class="txt_l" scope="row" width="15%">입찰참가자격등록마감일시</th>
											<td colspan="3"><mr:formatDate type="long" value="${noticeBase.bidJoinFinishTime }" default="-"/></td>
										</tr>
										<tr>
											<th class="txt_l" scope="row">공동수급협정서접수여부</th>
											<td>${noticeBase.coWorkAccept }</td>
											<td class="td_bg fb" width="15%">공동수급협정서마감일시</td>
											<td><mr:formatDate type="long" value="${noticeBase.coWorkAcceptClose }" default="-"/></td>
										</tr>
										<tr>
											<th class="txt_l" scope="row" width="15%">입찰개시일시</th>
											<td><mr:formatDate type="long" value="${noticeBase.startBidTime }" default="-"/></td>
											<td class="td_bg fb" width="15%">입찰마감일시</td>
											<td><mr:formatDate type="long" value="${noticeBase.closeBidTime }" default="-"/></td>
										</tr>
										<tr>
											<th class="txt_l" scope="row" width="15%">개찰(입찰)일시</th>
											<td><mr:formatDate type="long" value="${noticeBase.openBidTime }" default="-"/></td>
											<td class="td_bg fb" width="15%">개찰장소</td>
											<td>${noticeBase.openBidPlace }</td>
										</tr>
										<tr>
											<th class="txt_l" scope="row" width="15%">공고서</th>
											<td colspan="3" style="padding:10px;">
												<c:set var="noticeDocumentArr" value="${fn:split(noticeBase.noticeDocument, '|') }" />
												<c:if test="${!empty noticeDocumentArr }">
													<c:forEach var="noticeDocument" items="${noticeDocumentArr }" varStatus="noticeDocumentStatus" >
														<c:choose>
															<c:when test="${fn:split(noticeDocument, '.')[1] eq 'xml' }">
																<!-- xml 요청 -->
																<c:set var="xmlPath" value="${fn:substring(noticeBase.noticeNumber, 0, 6) }" />
																<c:set var="xmlFileName" value="${noticeBase.noticeNumber }${noticeBase.noticeChasu }.xml" />
																<!-- <div class="file div_margin6"> -->
																<div class="file">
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
																		<!-- <div class="file div_margin6"> -->
																		<div class="file">
																			<a href="${g2bFileArr[0] }" target="_blank;">
																				${g2bFileArr[1] }
																			</a>
																		</div>
																	</c:when>
																	<c:otherwise>
																		<!-- 기타 다운로드 -->
																		<!-- <div class="file div_margin6"> -->
																		<div class="file">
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
														<!-- <div class="file div_margin6"> --><div class="file"><a href="/common/download.do?filePath=${noticeFile.filePath }&fileName=${noticeFile.fileName}">${noticeFile.fileName }</a></div>
													</c:forEach>
												</c:if>
											</td>
										</tr>
										<tr>
											<th class="txt_l" scope="row" width="15%">관련공고</th>
											<td>${noticeBase.refNotice }</td>
											<td class="td_bg fb" width="15%">재입찰</td>
											<td>
												<c:choose>
													<c:when test="${noticeBase.reBid }">없음</c:when>
													<c:otherwise>허용</c:otherwise>
												</c:choose>
												(재입찰시 기존 예비가격을 사용하여 예정가격이 산정됩니다.)
										</tr>
										<tr>
											<th class="txt_l" scope="row" width="15%">현장설명서</th>
											<td>${noticeBase.explainDocument }</td>
											<td class="td_bg fb" width="15%">공내역서</td>
											<td>${noticeBase.emptyDetailDocument }</td>
										</tr>
									</tbody>

								</table>
							</div>
							<!--[목록 end]-->

							<!--[목록]-->
							<div class="content_ico_div5 search_bullet">입찰참가수수료 및 입찰보증금 납부 정보</div>

							<div class="div_margin7">
								<table width="100%" class="table07 tb_07">
									<tbody>
										<tr>
											<th class="txt_l" scope="row" width="15%">입찰참가수수료납부</th>
											<td>${noticeBase.bidJoinPayment }</td>
											<td class="td_bg fb" width="15%">입찰참가수수료금액</td>
											<td><fmt:formatNumber value="${noticeBase.bidJoinMoney }" pattern="#,###" /> 원</td>
										</tr>
										<tr>
											<th class="txt_l" scope="row" width="15%">입찰보증금납부</th>
											<td>${noticeBase.bidJoinPaymentMethod }</td>
											<td class="td_bg fb" width="15%">채권자명</td>
											<td>${noticeBase.creditor } </td>
										</tr>
									</tbody>

								</table>
							</div>
							<!--[목록 end]-->

							<!--[목록]-->
							<div class="content_ico_div5 search_bullet">투찰제한</div>

							<div class="div_margin7">
								<table width="100%" class="table07 tb_07">

									<tbody>
										<tr>
											<th class="txt_l" scope="row" width="15%">참가가능지역</th>
											<td colspan="3">${noticeBase.local }</td>
										</tr>
										<tr>
											<th class="txt_l" scope="row" width="15%">업종사항제한</th>
											<td colspan="3">
												
												<br />
												${noticeBase.license }
												<br />
												※[]안의 사항이 두가지일 경우 동시에 등록한 업체를 의미합니다.
												<br />
												※업종명을 클릭시 관련 근거법령을 조회하실수 있습니다.
												<br />
												※아래는 제한된 업종에 대해 투찰가능한 허용업종 상황을 보여줍니다. 확인하시기 바랍니다.
												<br /><br />
												
												<table width="100%" class="table07 tb_07">
													<tbody>
														<tr>
															<td class="td_bg fb">제한면허</td>
															<td class="td_bg fb">허용면허</td>
														</tr>
														<c:choose>
															<c:when test="${!empty noticeBase.limitLicense && !empty noticeBase.permitLicense }">
																<c:set var="limitLicenseArr" value="${fn:split(noticeBase.limitLicense, '|') }" />
																<c:set var="permitLicenseArr" value="${fn:split(noticeBase.permitLicense, '|') }" />
																<c:forEach begin="1" end="${fn:length(limitLicenseArr) }" varStatus="licenseStatus">
																	<tr>
																		<td>${limitLicenseArr[licenseStatus.index] }</td>
																		<td>${permitLicenseArr[licenseStatus.index] }</td>
																	</tr>
																</c:forEach>
															</c:when>
															<c:otherwise>
																<tr>
																	<td>&nbsp;</td>
																	<td>&nbsp;</td>
																</tr>
															</c:otherwise>
														</c:choose>
													</tbody>

												</table>
											</td>
										</tr>
										<tr>
											<th class="txt_l" scope="row" width="15%">공동도급지역</th>
											<td>${noticeBase.coContractLocal }</td>
											<td class="td_bg fb" width="15%">공동도급비율</td>
											<td>${noticeBase.coContractLocalPer }</td>
										</tr>
										<tr>
											<th class="txt_l" scope="row" width="15%">내역입찰여부</th>
											<td colspan="3">${noticeBase.detailBid }</td>
										</tr>
										<tr>
											<th class="txt_l" scope="row" width="15%">현장설명 제한여부</th>
											<td colspan="3">
												<c:choose>
													<c:when test="${noticeBase.explainLimit eq 0}">없음</c:when>
													<c:otherwise>제한함</c:otherwise>
												</c:choose>
											</td>
										</tr>
										<tr>
											<th class="txt_l" scope="row" width="15%">공동수급체 구성원 지역제한여부</th>
											<td colspan="3">${noticeBase.coCompanyNumLimit}</td>
										</tr>
										<tr>
											<th class="txt_l" scope="row" width="15%">공동수급 구성업체수제한</th>
											<td colspan="3">${noticeBase.coCompanyNumLocal}</td>
										</tr>
									</tbody>

								</table>
							</div>
							<!--[목록 end]-->

							<!--[목록]-->
							<div class="content_ico_div5 search_bullet">예정가격 결정 및 입찰금액 정보</div>

							<div class="div_margin7">
								<table width="100%" class="table07 tb_07">

									<tbody>
										<tr>
											<th class="txt_l" scope="row" width="15%">예가방법</th>
											<td>
												${noticeBase.prePriceMethod }
												복수예가 : 4 (추첨예가)/15 (총예가)
											</td>
											<td class="td_bg fb" width="15%">추첨번호공개여부</td>
											<td>
												<c:choose>
													<c:when test="${noticeBase.openNumber eq 0}">비공개</c:when>
													<c:otherwise>공개</c:otherwise>
												</c:choose>
											</td>
										</tr>
										<tr>
											<th class="txt_l" scope="row" width="15%">공사예정금액</th>
											<td><fmt:formatNumber value="${noticeBase.prePrice }" pattern="#,###" /> 원</td>
											<td class="td_bg fb" width="15%">추정가격</td>
											<td><fmt:formatNumber value="${noticeBase.assumPrice }" pattern="#,###" /> 원</td>
										</tr>
										<tr>
											<th class="txt_l" scope="row" width="15%">
												관급금액<br />(도급자설치관급자재금액)
											</th>
											<td>
												<c:choose>
													<c:when test="${!empty noticeBase.contractMoney && noticeBase.contractMoney gt 0}">
														<fmt:formatNumber value="${noticeBase.contractMoney }" pattern="#,###" /> 원
													</c:when>
													<c:otherwise>-</c:otherwise>
												</c:choose>
											</td>
											<td class="td_bg fb" width="15%">관급금액<br /> (관급자설치관급자재금액)</td>
											<td>
												<c:choose>
													<c:when test="${!empty noticeBase.govMoney && noticeBase.govMoney gt 0}">
														<fmt:formatNumber value="${noticeBase.govMoney }" pattern="#,###" /> 원
													</c:when>
													<c:otherwise>-</c:otherwise>
												</c:choose>
											</td>
										</tr>
									</tbody>

								</table>
							</div>
							<!--[목록 end]-->

							<!--[목록]-->
							<div class="content_ico_div5 search_bullet">기초금액공개</div>

							<div class="div_margin7">
								<c:set var="etcArr" value="${fn:split(noticeBase.etc, '|') }" />
								<table width="100%" class="table07 tb_07">

									<tbody>
										<tr>
											<td class="td_bg fb">기초금액</td>
											<td class="td_bg fb">비고1</td>
											<td class="td_bg fb">비고2</td>
											<td class="td_bg fb">비고3</td>
										</tr>
										<tr>
											<td class="txt_c"><fmt:formatNumber value="${noticeBase.basePrice }" pattern="#,###" /> 원</td>
											<td class="txt_c">${etcArr[0] }</td>
											<td class="txt_c">${etcArr[1] }</td>
											<td class="txt_c">-</td>
										</tr>
									</tbody>

								</table>
							</div>
							<!--[목록 end]-->

							<!--[목록]-->
							<div class="content_ico_div5 search_bullet">적격심사</div>

							<div class="div_margin7">
								<table width="100%" class="table07 tb_07">

									<tbody>
										<tr>
											<th class="txt_l" scope="row" width="15%">평가기준</th>
											<td>${noticeBase.evaluationStandard }</td>
											<td width="15%">주공종</td>
											<td>${noticeBase.mainJob }</td>
										</tr>
										<tr>
											<th class="txt_l" scope="row" width="15%">주공종 공사예정금액</th>
											<td colspan="3">
												<c:choose>
													<c:when test="${!empty noticeBase.mainJobPrePrice && noticeBase.mainJobPrePrice gt 0}">
														<fmt:formatNumber value="${noticeBase.mainJobPrePrice }" pattern="#,###" /> 원
													</c:when>
													<c:otherwise>-</c:otherwise>
												</c:choose>
											</td>
										</tr>
										<tr>
											<th class="txt_l" scope="row" width="15%">가산지역</th>
											<td colspan="3">${noticeBase.addtionLocal }</td>
										</tr>
									</tbody>

								</table>
							</div>
							<!--[목록 end]-->
							
							<!--[목록 end]-->

							<div class="txt_c">
								<a href="#" class="btn_go_list"><img src="${resourcePrefix}/images/common/mr_btn_list3.gif" align="absmiddle" alt="목록" /></a>
							</div>
							
						</td>
						<!-- <td class="Sub_body011"></td> -->
					</tr>
					<!-- <tr>
						<td class="Sub_body07"></td>
						<td class="Sub_body09"></td>
						<td class="Sub_body08"></td>
					</tr> -->
				</tbody>

			</table>
		</div>

	</div>
	<!--[Content End]-->

	<!--[Copyright]-->
	<jsp:include page="/WEB-INF/jsp/common/layout/includeFrontFooterNew.jsp" />
	<!--[Copyright end]-->
	
	</div> <!-- //warp -->

</div>

<form name="listForm" id="listForm" method="get" action="/bidding.do">
</form>
<mr:formatDate type="long" value="${noticeBase.closeBidTime }" default="-" pattern="yyyy" var="year"/>
<!-- Script Defined -->
<jsp:include page="/WEB-INF/jsp/common/layout/includeScript.jsp" />

<script type="text/javascript">
$(document).ready(function() {

	// 목록 버튼 바인딩
	$('.btn_go_list').bind('click', function(e) {
		e.preventDefault();
		history.back();
		
// 		$('#listForm').submit();
	});
	
	// 복수예가산출 팝업 버튼 바인딩
	$('.btn_open_multiple_example_price_popup').bind('click', function(e) {
		e.preventDefault();
		
		ASM.open('/bidding/calculate.do?number=${noticeBase.number }', {
			width : 1200,
			scrollbars : 'yes'
		});
	});
	
	// 투찰실 가기 버튼 바인딩
	$('.btn_insert_mybox').bind('click', function(e) {
		e.preventDefault();
		
		var number = '${noticeBase.number }';
		
		ASM.ajax.post('/mybox/insert.json', {
			data : {
				number : number
			},
			success : function(data) {
				console.log(data);
			},
			fail : function(data) {
				console.log(data);
			}
		});
	});
	
	// 분석시스템 버튼 바인딩
	$('.btn_analysis_system').bind('click', function(e) {
		e.preventDefault();
		
		if (!confirm('미래분석실로 이동하시겠습니까?')) return false;
		
		var parameter = '?organRealName=${noticeBase.organReal }&autoStart=Y';
		
		ASM.send('/analysis/myBidding.do' + parameter);
	});
	
	$('.btn_go_bid').bind('click', function(e) {
		//공고 투찰 버튼 클릭 - G2B
		e.preventDefault();
		var noticeNumber = '${noticeBase.noticeNumber}';
		var noticeChasu = '${noticeBase.noticeChasu}';
		var noticeOrgan = '${noticeBase.noticeOrgan}';
		var contractMethod = '${noticeBase.contractMethod}';
		var mbNum = '${param.mbNum}';
		var mbResult = '${param.mbResult}';
		
		//G2b
		if(noticeOrgan == '1' || noticeOrgan == '2'){
			bidG2BScript(noticeNumber, noticeChasu, mbNum, mbResult) ;
		}else{
			//타발주처
			annotationBid(noticeOrgan, noticeNumber, noticeChasu, mbNum, contractMethod, mbResult);
		}
	
	});
	
	function annotationBid(noticeOrgan, noticeNumber, noticeChasu, mbNum, contractMethod, mbResult) {
 
		// 기존 소스의 clipSet 로직 체크 후 추가 필요
		if(mbNum != ''){

			// 투찰 신청이 안된 상태면 갱신
			if (!(mbResult == 1 || mbResult == 3)) {
				updateMbResult(mbNum, 1, 'N');
			}
		}
		
		var callUrl = "";
		
		 if( noticeOrgan == 3 )// 한전
			{
			//callUrl = "http://srm.kepco.net/ba/TPBaUfAnnList.jsp?strSelAnn=LGANNOUNCE_NO&strTxtAnn=$NoticeNumber";
				//callUrl = "http://cbid.kepco.net:82/main.jsp";
				callUrl = "http://srm.kepco.net";
			 
			//// 여기부터 새로
			} else  if ( noticeOrgan == 0 ) {// 한국철도공사 jslee 061010

				if(noticeNumber.match("-"))
				requestUrl = "http://ebid.krnetwork.or.kr"; //한국철도 시설공사
				else
				requestUrl = "http://ebid.korail.com"; //철도공사 전자조달
			callUrl = requestUrl;

			} else  if ( noticeOrgan == 3 ) {// 한국전력공사
				requestUrl = "http://srm.kepco.net";
				callUrl = requestUrl;

			} else  if ( noticeOrgan == 4 ) {// 국방전자조달
				//requestUrl = "http://www.d2b.go.kr";
				//alert('국방전자조달');
				
				
				//수의시 시설공사 공개수의협상 페이지로
				if (contractMethod >= "22" && contractMethod <= "22"  || contractMethod == "59" || contractMethod == "60" 
					|| contractMethod == "62" || contractMethod == "102" || contractMethod == "104" || contractMethod >= "121"  && contractMethod <= "121"){

								requestUrl = "http://www.d2b.go.kr/Internet/jsp/peb/HI_PEB_Main.jsp?md=441&cfn=HI_PEB_OpenNego_Lst";
				    	requestUrl += "&txtNegoDateFrom="+eval(${year }-1)+"/01/01&txtNegoDateTo="+eval(${year }+1)+"/01/01&txtAnmtNumb="+noticeNumber;
						
				}
				else{

					requestUrl = "http://www.d2b.go.kr/Internet/jsp/peb/HI_PEB_Main.jsp?md=421&cfn=HI_PEB_Announce_Lst";

					requestUrl += "&txtBidxDateFrom="+eval(${year }-1)+"/01/01&txtBidxDateTo="+eval(${year }+1)+"/01/01&txtG2bNumb="+noticeNumber+"&startPageNo=1&pagePerRow=10";

				}
				console.log(requestUrl);
				callUrl = requestUrl;

			} else  if ( noticeOrgan == 5 ) {// 한국전자통신연구원
			requestUrl = "https://ebid.etri.re.kr/ebid/index.do";
			callUrl = requestUrl;

			} else  if ( noticeOrgan == 6 ) {// 대한주택공사
			requestUrl = "http://ebid.lh.or.kr";
			callUrl = requestUrl;

			} else  if ( noticeOrgan == 7 ) {// 한국도로공사
			//requestUrl = "http://ebid.ex.co.kr";
			//requestUrl = "http://ebid.freeway.co.kr";
			requestUrl = "http://ebid.ex.co.kr/ebid/jsps/index.html";
			callUrl = requestUrl;

			} else  if ( noticeOrgan == 8 ) {// 한국통신
			requestUrl = "https://partner.kt.com";
			callUrl = requestUrl;

			} else  if ( noticeOrgan == 9 ) {// 한국마사회
			requestUrl = "http://ebid.kra.co.kr/main/home.do";
			callUrl = requestUrl;

			} else  if ( noticeOrgan == 10 ) {// 한국가스공사
			requestUrl = "http://bid.kogas.or.kr/jsp/index_frame.jsp?menutype=2";
			callUrl = requestUrl;

			} else  if ( noticeOrgan == 11 ) {// 한국수자원공사
			requestUrl = "http://ebid.kwater.or.kr";
			callUrl = requestUrl;

			} else  if ( noticeOrgan == 12 ) {// 인천국제공항공사
			requestUrl = "http://ebid.airport.kr/UserMain.dc";
			callUrl = requestUrl;

			} else  if ( noticeOrgan == 13 ) {// 한국수력원자력
			requestUrl = "http://ebiz.khnp.co.kr";
			callUrl = requestUrl;

			} else  if ( noticeOrgan == 14 ) {// 한전 KDN 전자입찰
			requestUrl = "https://www.power-ec.com/bid/Common/Menu/newBizMainFrm.jsp";
			callUrl = requestUrl;

			}else  if ( noticeOrgan == 15 ) {// 한국석유공사
			requestUrl = "http://ebid.knoc.co.kr/supplier/index.jsp";
			callUrl = requestUrl;

			}else  if ( noticeOrgan == 16 ) {// 한국방송공사
			requestUrl = "https://tender.kbs.co.kr/index.kbs";
			callUrl = requestUrl;

			}else  if ( noticeOrgan == 17 ) {// 철도시설공단
			requestUrl = "http://ebid.kr.or.kr";
			callUrl = requestUrl;

			}else  if ( noticeOrgan == 18 ) {// 한국난방공사
			requestUrl = "http://econtract.kdhc.co.kr/econtract/index.jsp";
			callUrl = requestUrl;

			}else  if ( noticeOrgan == 20 ) {// 한국철도공사(코레일) 전자조달
				requestUrl = "http://ebid.korail.com";
				callUrl = requestUrl;

			}else  if ( noticeOrgan == 20 ) {// 한국철도공사(코레일) 전자조달
				requestUrl = "http://ebid.lh.or.kr";
				callUrl = requestUrl;

			}
		window.open(callUrl,'pop_etc','');
	}
	
	// mbResult 수정
	function updateMbResult(mbNum, mbResult, delYn, callback) {
		
		ASM.ajax.post('/mybox/mbResult.json', {
			data : {
				mbNum : mbNum,
				mbResult : mbResult,
				delYn : delYn
			},
			enableMessage : false, // 메시지 노출 여부
			process : true,
			success : function(data, processResult) {
				
				if (typeof(callback) == 'function') {
					callback();
				} else {
					ASM.reload();
				}
				
			},
			fail : function(data, processResult) {
				alert(processResult.message);
			}
		});
	}
	
	// 공고 투찰 버튼 클릭 - G2B
	function bidG2BScript(noticeNumber, noticeChasu, mbNum, mbResult) {
		var win = "http://www.g2b.go.kr/pt/menu/selectSubFrame.do?framesrc=/pt/menu/frameTgong.do?url=http://www.g2b.go.kr:8101/ep/tbid/tbidList.do?bidno="
			+ noticeNumber
			+"&searchType=2&bidSearchType=1"
		window.open(win,'pop_G2b','');

		// 기존 소스의 clipSet 로직 체크 후 추가 필요
		if(mbNum != ''){

			// 투찰 신청이 안된 상태면 갱신
			if (!(mbResult == 1 || mbResult == 3)) {
				updateMbResult(mbNum, 1, 'N');
			}
		}
	}


});


</script>

</body>
</html>