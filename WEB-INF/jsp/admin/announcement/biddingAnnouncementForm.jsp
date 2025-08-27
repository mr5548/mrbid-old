<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/WEB-INF/jsp/common/layout/includeCommon.jsp" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
	<jsp:include page="/WEB-INF/jsp/common/layout/includeAdminHead.jsp" />
	<style>
	.limit_ul { margin-top:20px; }
	.limit_ul li { float:left; cursor :pointer; border :1px solid #000; padding:2px; margin-right:8px; margin-bottom:5px; height :22px; line-height:22px; }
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
				<div style="float:right;padding-right:10px;padding-bottom:5px"><a href="#" class="btn27 btnBase27 btn_list"><span>목록</span></a></div>
				<div class="body_cont_line2"></div>
				<!--[Title End]-->

				<!--[Content area]-->
				<div class="cont_box">

					<!--[Table content area]-->
					<div class="table_box">

						<form name="biddingForm" id="biddingForm" method="post" enctype="multipart/form-data">
							<input type="hidden" name="number" value="${noticeBase.number }" />
							<input type="hidden" name="noticeStatus" value="" />
							<input name="snoticeCheckYn" type="hidden" value="${paramMap.snoticeCheckYn }"/>
							<input name="inspectionType" type="hidden" value="${paramMap.inspectionType }"/>
							<input name="snoticeOrgan" type="hidden" value="${paramMap.snoticeOrgan }"/>
							<input name="license" type="hidden" value="${paramMap.license}" />
							<input name="local1" type="hidden" value="${paramMap.local1}" />
							<input name="local2" type="hidden" value="${paramMap.local2}" />
							<input name="searchTime" type="hidden" value="${paramMap.searchTime}" />
							<input name="startTimeInfo" type="hidden" value="${paramMap.startTimeInfo}" />
							<input name="endTimeInfo" type="hidden" value="${paramMap.endTimeInfo}" />
							<input name="searchType" type="hidden" value="${paramMap.searchType}" />
							<input name="searchKeyword" type="hidden" value="${paramMap.searchKeyword}" />
							<input name="anaAdminName" type="hidden" value="${noticeBase.anaAdminName}" />
							<input name="searchDateType" type="hidden" value="${paramMap.searchDateType }"/>
							
							
							<h3 class="subtitle">기본정보</h3>
							
							<table width="100%" class="table06">
								<caption>목록</caption>
	
								<colgroup>
									<col width="8%" />
									<col width="8%" />
									<col width="34%" />
									<col width="8%" />
									<col width="8%" />
									<col width="34%" />
								</colgroup>
	
								<tbody>
									<tr>
										<td class="tbg" colspan="2">공고분류</td>
										<td class="thb" colspan="4">시설</td>
									</tr>
									<tr>
										<td class="tbg" colspan="2">공고번호</td>
										<td>
										<c:choose>
											<c:when test="${!empty noticeBase.noticeNumber }">
												<c:set var="noticeNumberDupCheck" value="Y" />
											</c:when>
											<c:otherwise>
												<c:set var="noticeNumberDupCheck" value="N" />
											</c:otherwise>
										</c:choose>
										
											<input type="hidden" id="noticeNumberDupCheck" value="${noticeNumberDupCheck }"/>
											<%-- 
											<input name="noticeNumber" type="text" class="text_half" value="${noticeBase.noticeNumber }" <c:if test="${!empty noticeBase.noticeNumber }">readonly="readonly"</c:if>/>
											- <input name="noticeChasu" type="text" class="text_half" value="${noticeBase.noticeChasu }" style="width:30px;"  <c:if test="${!empty noticeBase.noticeNumber }">readonly="readonly"</c:if>/>
											--%>
											<input name="noticeNumber" type="text" class="text_half" value="${noticeBase.noticeNumber }"/>
											- <input name="noticeChasu" type="text" class="text_half" value="${noticeBase.noticeChasu }" style="width:30px;"/>
											<c:if test="${empty noticeBase.noticeNumber }"><input class="btn_dup_check_notice_number" type="button" value="중복확인" /></c:if>
										</td>
										<td class="tbg" colspan="2">공고게시기관</td>
										<td class="thb">
											<webcmm:combo items="${organList }" type="select" name="noticeOrgan" selected="${noticeBase.noticeOrgan }" />
										</td>
									</tr>
									<tr>
										<td class="tbg" colspan="2">공고명</td>
										<td class="thb" colspan="4">
											<input name="noticeName" type="text" class="text_half" value="${noticeBase.noticeName }" style="width:70%;"/>
											<input class="btn_notice_title_suffix" type="button" value="긴급" />
											<input class="btn_notice_title_suffix" type="button" value="재공고" />
											<input class="btn_notice_title_suffix" type="button" value="재입찰" />
										</td>
									</tr>
									<tr>
										<td class="tbg" rowspan="3">입찰분류</td>
										<td class="tbg">참여방법</td>
										<c:choose>
											<c:when test="${noticeBase.bidType eq null}">
												<c:set var="bType">0</c:set>
											</c:when>
											<c:otherwise>
												<c:set var="bType">${noticeBase.bidType }</c:set>
											</c:otherwise>
										</c:choose>
										<td colspan="4" style="line-height:20px;" class="thb">
											<webcmm:combo items="${bidTypeList }" type="radio" name="bidType" id="bidType" selected="${bType }" />
										</td>
									</tr>
									<tr>
										<td class="tbg">상태</td>
										<c:choose>
											<c:when test="${noticeBase.noticeType eq null}">
												<c:set var="nType">0</c:set>
											</c:when>
											<c:otherwise>
												<c:set var="nType">${noticeBase.noticeType }</c:set>
											</c:otherwise>
										</c:choose>
										<td colspan="4" style="line-height:20px;" class="thb">
											<webcmm:combo items="${statusTypeList }" type="radio" name="noticeType" id="noticeType" selected="${nType }" />
										</td>
									</tr>
									<tr>
										<td class="tbg">계약종류</td>
										<td colspan="4" style="line-height:20px;" class="thb">
											<webcmm:combo items="${contractMethodList }" type="radio" name="contractMethod" id="contractMethod" selected="${noticeBase.contractMethod }" />
										</td>
									</tr>
									<tr>
										<td class="tbg" colspan="2">발주처</td>
										<td>
											<input name="organOrder" type="text" class="text" value="${noticeBase.organOrder }" />
										</td>
										<td class="tbg" colspan="2">기초금액</td>
										<td class="thb">
											<input name="basePrice" id="basePrice" type="text" class="text input_price" value="${noticeBase.basePrice }" />
										</td>
									</tr>
									<tr>
										<td class="tbg" colspan="2">실수요기관</td>
										<td>
											<input name="organReal" type="text" class="text" value="${noticeBase.organReal }" />
										</td>
										<td class="tbg" colspan="2">추정가격</td>
										<td class="thb">
											<input name="assumPrice" id = "assumPrice" type="text" class="text input_price" value="${noticeBase.assumPrice }" />
										</td>
									</tr>
									<tr>
										<td class="tbg" colspan="2">적격심사평가기준</td>
										<td>
											<input type="text" name="evaluationStandard" size="10" class="text" value="${noticeBase.evaluationStandard }" />
										</td>
										<td class="tbg" colspan="2">하한율</td>
										<td class="thb">
											<input type="text" name="noticeLowLimit" id="noticeLowLimit" size="10" value="${noticeBase.noticeLowLimit }" />
										</td>
									</tr>
									<tr>
										<td class="tbg" colspan="2">공동도급</td>
										<td>
											<%--
												이 필드는 Text 정보를 담고 있지만 프로그램 상에서 강제로 셀렉트 박스로 바꿔버림
												무슨 배짱으로 그렇게 했는지는 모르겠다만 업데이트시 해당 필드 정보 날라감.
												그래서 의미에 맞는 데이터 타입으로 하기 위해 text로 변경.
											 --%>
											<input type="text" name="coWorkAccept" value="${noticeBase.coWorkAccept }" class="text" />
										</td>
										<td class="tbg" colspan="2">사정율</td>
										<td class="thb">
											<input type="text" name="perLowLimit" id="perLowLimit" size="5" value="${noticeBase.perLowLimit }" />
											~
											<input type="text" name="perHighLimit" id="perHighLimit" size="6" value="${noticeBase.perHighLimit }" />
										</td>
									</tr>
									<tr>
										<td class="tbg" colspan="2">접근성</td>
										<td>
											<webcmm:combo items="${area1List }" type="select" name="area1" id="area1" selected="${areaCode1 }" />
											<c:if test="${!empty area2List }">
												<webcmm:combo items="${area2List }" type="select" name="area2" id="area2" selected="${areaCode2 }" />
											</c:if>
										</td>
										<td class="tbg" colspan="2">A값</td>
										<td class="thb">
											<input name="aPrice" id="aPrice" type="text" class="text input_price" value="${noticeBase.aPrice }" />
										</td>
									</tr>
									<tr>
										<td class="tbg" colspan="2">공사현장주소</td>
										<td>
											<input name="explainPlaceAddr" type="text" class="text" value="${noticeBase.explainPlaceAddr}" />
										</td>
										<td class="tbg" colspan="2">순공사원가</td>
										<td class="thb">
											<input name="costPrice" id="costPrice" type="text" class="text input_price" value="${noticeBase.costPrice}" />
										</td>
									</tr>
									<tr>
										<td class="tbg" rowspan="2">현장설명</td>
										<td class="tbg">장소</td>
										<td>
											<input name="explainPlace" type="text" class="text" value="${noticeBase.explainPlace }" />
										</td>
										<td class="tbg" colspan="2">현필여부</td>
										<td class="thb">
											<input name="explainLimit" id="explainLimit" type="checkbox" value="1" <c:if test="${noticeBase.explainLimit eq '1' }">checked</c:if> />
											<span class="red"><label for="explainLimit">현필</label></span>
										</td>
									</tr>
									<tr>
										<td class="tbg">일시</td>
										<td colspan="4" class="thb">
											<mr:formatDate var="explainTimeDate" type="long" value="${noticeBase.explainTime }" pattern="yyyy-MM-dd" />
											<mr:formatDate var="explainTimeHour" type="long" value="${noticeBase.explainTime }" pattern="HH" />
											<mr:formatDate var="explainTimeMin" type="long" value="${noticeBase.explainTime }" pattern="mm" />
											<input type="text" style="width:80px;" name="explainTimeDate" id="explainTimeDate" value="${explainTimeDate }" />
											<span><a href="#" class="btn_explain_time_calendar"><img src="${resourcePrefix}/images/common/an_btn_cal.gif" align="absmiddle" alt="달력" /></a></span>
											<select name="explainTimeHour" id="explainTimeHour" >
												<c:forEach begin="0" end="24" varStatus="hourStatus" >
													<c:choose>
														<c:when test="${hourStatus.index < 0 }">
															<c:set var="hour" value="0${hourStatus.index }" />
														</c:when>
														<c:otherwise>
															<c:set var="hour" value="${hourStatus.index }" />
														</c:otherwise>
													</c:choose>
													<option value="${hourStatus.index }" <c:if test="${explainTimeHour eq hour }">selected</c:if>>${hourStatus.index }</option>
												</c:forEach>
											</select>시
											<select name="explainTimeMin" id="explainTimeMin">
												<c:forEach begin="0" end="59" varStatus="minStatus" >
													<c:choose>
														<c:when test="${minStatus.index < 0 }">
															<c:set var="min" value="0${minStatus.index }" />
														</c:when>
														<c:otherwise>
															<c:set var="min" value="${minStatus.index }" />
														</c:otherwise>
													</c:choose>
													<option value="${minStatus.index }" <c:if test="${explainTimeMin eq min }">selected</c:if>>${minStatus.index }</option>
												</c:forEach>
											</select>분
										</td>
									</tr>
									<tr>
										<td class="tbg" colspan="2">입찰개시일시</td>
										<td>
											<mr:formatDate var="startBidTimeDate" type="long" value="${noticeBase.startBidTime }" pattern="yyyy-MM-dd" />
											<mr:formatDate var="startBidTimeHour" type="long" value="${noticeBase.startBidTime }" pattern="HH" />
											<mr:formatDate var="startBidTimeMin" type="long" value="${noticeBase.startBidTime }" pattern="mm" />
											<input type="text" style="width:80px;" name="startBidTimeDate" id="startBidTimeDate" value="${startBidTimeDate }" />
											<span><a href="#" class="btn_start_bid_time_calendar"><img src="${resourcePrefix}/images/common/an_btn_cal.gif" align="absmiddle" alt="달력" /></a></span>
											<select name="startBidTimeHour" id="startBidTimeHour" >
												<c:forEach begin="0" end="24" varStatus="hourStatus" >
													<c:choose>
														<c:when test="${hourStatus.index < 0 }">
															<c:set var="hour" value="0${hourStatus.index }" />
														</c:when>
														<c:otherwise>
															<c:set var="hour" value="${hourStatus.index }" />
														</c:otherwise>
													</c:choose>
													<option value="${hourStatus.index }" <c:if test="${startBidTimeHour eq hour }">selected</c:if>>${hourStatus.index }</option>
												</c:forEach>
											</select>시
											<select name="startBidTimeMin" id="startBidTimeMin" >
												<c:forEach begin="0" end="59" varStatus="minStatus" >
													<c:choose>
														<c:when test="${minStatus.index < 0 }">
															<c:set var="min" value="0${minStatus.index }" />
														</c:when>
														<c:otherwise>
															<c:set var="min" value="${minStatus.index }" />
														</c:otherwise>
													</c:choose>
													<option value="${minStatus.index }" <c:if test="${startBidTimeMin eq min }">selected</c:if>>${minStatus.index }</option>
												</c:forEach>
											</select>분
										</td>
										<td class="tbg" colspan="2">투찰마감일시</td>
										<td class="thb">
											<mr:formatDate var="closeBidTimeDate" type="long" value="${noticeBase.closeBidTime }" pattern="yyyy-MM-dd" />
											<mr:formatDate var="closeBidTimeHour" type="long" value="${noticeBase.closeBidTime }" pattern="HH" />
											<mr:formatDate var="closeBidTimeMin" type="long" value="${noticeBase.closeBidTime }" pattern="mm" />
											<input type="text" style="width:80px;" name="closeBidTimeDate" id="closeBidTimeDate" value="${closeBidTimeDate }" />
											<span><a href="#" class="btn_close_bid_time_calendar"><img src="${resourcePrefix}/images/common/an_btn_cal.gif" align="absmiddle" alt="달력" /></a></span>
											<select name="closeBidTimeHour" id="closeBidTimeHour" >
												<c:forEach begin="0" end="24" varStatus="hourStatus" >
													<c:choose>
														<c:when test="${hourStatus.index < 0 }">
															<c:set var="hour" value="0${hourStatus.index }" />
														</c:when>
														<c:otherwise>
															<c:set var="hour" value="${hourStatus.index }" />
														</c:otherwise>
													</c:choose>
													<option value="${hourStatus.index }" <c:if test="${closeBidTimeHour eq hour }">selected</c:if>>${hourStatus.index }</option>
												</c:forEach>
											</select>시
											<select name="closeBidTimeMin" id="closeBidTimeMin" >
												<c:forEach begin="0" end="59" varStatus="minStatus" >
													<c:choose>
														<c:when test="${minStatus.index < 0 }">
															<c:set var="min" value="0${minStatus.index }" />
														</c:when>
														<c:otherwise>
															<c:set var="min" value="${minStatus.index }" />
														</c:otherwise>
													</c:choose>
													<option value="${minStatus.index }" <c:if test="${closeBidTimeMin eq min }">selected</c:if>>${minStatus.index }</option>
												</c:forEach>
											</select>분
										</td>
									</tr>
									<tr>
										<td class="tbg" colspan="2">등록마감일시</td>
										<td>
											<mr:formatDate var="bidJoinFinishTimeDate" type="long" value="${noticeBase.bidJoinFinishTime }" pattern="yyyy-MM-dd" />
											<mr:formatDate var="bidJoinFinishTimeHour" type="long" value="${noticeBase.bidJoinFinishTime }" pattern="HH" />
											<mr:formatDate var="bidJoinFinishTimeMin" type="long" value="${noticeBase.bidJoinFinishTime }" pattern="mm" />
											<input type="text" style="width:80px;" name="bidJoinFinishTimeDate" id="bidJoinFinishTimeDate" value="${bidJoinFinishTimeDate }" />
											<span><a href="#" class="btn_bid_join_finish_time_calendar"><img src="${resourcePrefix}/images/common/an_btn_cal.gif" align="absmiddle" alt="달력" /></a></span>
											<select name="bidJoinFinishTimeHour" id="bidJoinFinishTimeHour" >
												<c:forEach begin="0" end="24" varStatus="hourStatus" >
													<c:choose>
														<c:when test="${hourStatus.index < 0 }">
															<c:set var="hour" value="0${hourStatus.index }" />
														</c:when>
														<c:otherwise>
															<c:set var="hour" value="${hourStatus.index }" />
														</c:otherwise>
													</c:choose>
													<option value="${hourStatus.index }" <c:if test="${bidJoinFinishTimeHour eq hour }">selected</c:if>>${hourStatus.index }</option>
												</c:forEach>
											</select>시
											<select name="bidJoinFinishTimeMin" id="bidJoinFinishTimeMin" >
												<c:forEach begin="0" end="59" varStatus="minStatus" >
													<c:choose>
														<c:when test="${minStatus.index < 0 }">
															<c:set var="min" value="0${minStatus.index }" />
														</c:when>
														<c:otherwise>
															<c:set var="min" value="${minStatus.index }" />
														</c:otherwise>
													</c:choose>
													<option value="${minStatus.index }" <c:if test="${bidJoinFinishTimeMin eq min }">selected</c:if>>${minStatus.index }</option>
												</c:forEach>
											</select>분
										</td>
										<td class="tbg" colspan="2">입찰개찰일시</td>
										<td class="thb">
											<mr:formatDate var="openBidTimeDate" type="long" value="${noticeBase.openBidTime }" pattern="yyyy-MM-dd" />
											<mr:formatDate var="openBidTimeHour" type="long" value="${noticeBase.openBidTime }" pattern="HH" />
											<mr:formatDate var="openBidTimeMin" type="long" value="${noticeBase.openBidTime }" pattern="mm" />
											<input type="text" style="width:80px;" name="openBidTimeDate" id="openBidTimeDate" value="${openBidTimeDate }" />
											<span><a href="#" class="btn_open_bid_time_calendar"><img src="${resourcePrefix}/images/common/an_btn_cal.gif" align="absmiddle" alt="달력" /></a></span>
											<select name="openBidTimeHour" id="openBidTimeHour" >
												<c:forEach begin="0" end="24" varStatus="hourStatus" >
													<c:choose>
														<c:when test="${hourStatus.index < 0 }">
															<c:set var="hour" value="0${hourStatus.index }" />
														</c:when>
														<c:otherwise>
															<c:set var="hour" value="${hourStatus.index }" />
														</c:otherwise>
													</c:choose>
													<option value="${hourStatus.index }" <c:if test="${openBidTimeHour eq hour }">selected</c:if>>${hourStatus.index }</option>
												</c:forEach>
											</select>시
											<select name="openBidTimeMin" id="openBidTimeMin" >
												<c:forEach begin="0" end="59" varStatus="minStatus" >
													<c:choose>
														<c:when test="${minStatus.index < 0 }">
															<c:set var="min" value="0${minStatus.index }" />
														</c:when>
														<c:otherwise>
															<c:set var="min" value="${minStatus.index }" />
														</c:otherwise>
													</c:choose>
													<option value="${minStatus.index }" <c:if test="${openBidTimeMin eq min }">selected</c:if>>${minStatus.index }</option>
												</c:forEach>
											</select>분
										</td>
									</tr>
										<tr>
											<td class="tbg" colspan="2">첨부서류</td>
											<td colspan="4" class="thb"><%-- ${noticeBase.noticeDocument} --%>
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

											</td>
										</tr>
									<tr>
										<td class="tbg" colspan="2">첨부파일</td>
										<td colspan="4" class="thb">
											<div id="fileContainer">
												<c:if test="${!empty noticeFileList }">
													<c:forEach var="noticeFile" items="${noticeFileList }" varStatus="noticeFileStatus">
														<c:if test="${!empty noticeFile.fileName }">
														<div class="file">
															<a href="/common/download.do?filePath=${noticeFile.filePath }&fileName=${noticeFile.fileName}">
																${noticeFile.fileName }
															</a>
															<a href="#" class="btn_del_notice_file" asm-data="filePath=${noticeFile.filePath }">삭제</a>
														</div>
														</c:if>
													</c:forEach>
												</c:if>
											</div>
											<input type="button" class="btn_add_file" value="파일 추가" />
											<ul id="addFileContainer">
												<li>
													<input type="file" name="files" style="width:300px;" />
													<input type="button" class="btn_del_file" value="삭제" />
												</li>
												<li>
													<input type="file" name="files" style="width:300px;" />
													<input type="button" class="btn_del_file" value="삭제" />
												</li>
												<li>
													<input type="file" name="files" style="width:300px;" />
													<input type="button" class="btn_del_file" value="삭제" />
												</li>
											</ul>
										</td>
									</tr>
									<tr>
										<td class="tbg" colspan="2">메모</td>
										<td colspan="4" class="thb">
											<textarea name="noticeItemMemo" rows="5%" class="text">${noticeBase.noticeItemMemo }</textarea>
										</td>
									</tr>
								</tbody>
	
							</table>
	
							<c:if test="${!empty relationAnnouncementMngList }">
								<h3 class="subtitle">연관 공고</h3>
		
								<table width="100%" class="table01">
									<caption>목록</caption>
		
									<colgroup>
										<col width="5%" />
										<col width="10%" />
										<col width="15%" />
										<col width="10%" />
										<col width="10%" />
										<col width="10%" />
										<col width="10%" />
										<col width="10%" />
										<col width="10%" />
										<col width="10%" />
									</colgroup>
		
									<thead>
										<tr>
											<th scope="col">번호</th>
											<th scope="col">공고번호</th>
											<th scope="col">공고명</th>
											<th scope="col">기초금액</th>
											<th scope="col">등록마감</th>
											<th scope="col">투찰마감</th>
											<th scope="col">개찰일시</th>
											<th scope="col">사정율</th>
											<th scope="col">검수자</th>
											<th scope="col" class="bg">선택</th>
										</tr>
									</thead>
									
									<tbody>
										<c:set var="defaultNoticeCheckYn" value="N" />
										<c:set var="defaultNotice" value="N" />
										<c:forEach var="relationAnnouncementMng" items="${relationAnnouncementMngList }" varStatus="status" >
											<c:choose>
												<c:when test="${defaultNoticeCheckYn ne 'Y' && relationAnnouncementMng.isCurrent eq 'Y' }">
													<c:set var="defaultNoticeCheckYn" value="Y" />
													<c:set var="defaultNotice" value="Y" />
												</c:when>
												<c:otherwise>
													<c:set var="defaultNotice" value="N" />
												</c:otherwise>
											</c:choose>
											<tr>
												<td class="txt_pad">
													<a href="/admin/announcement/bidding/form.do?number=${relationAnnouncementMng.number }">
														${relationAnnouncementMng.number }
													</a>
												</td>
												<td class="txt_pad">
													<a href="/admin/announcement/bidding/form.do?number=${relationAnnouncementMng.number }">
														${relationAnnouncementMng.noticeNumber }<c:if test="${!empty relationAnnouncementMng.noticeChasu }">-${relationAnnouncementMng.noticeChasu }</c:if>
													</a>
												</td>
												<td class="txt_pad">
													<a href="/admin/announcement/bidding/form.do?number=${relationAnnouncementMng.number }">
														${relationAnnouncementMng.noticeName }
													</a>
												</td>
												<td class="txt_pad">
													<fmt:formatNumber value="${relationAnnouncementMng.basePrice }" pattern="#,###" />
												</td>
												<td class="txt_pad">
													<mr:formatDate type="long" value="${relationAnnouncementMng.bidJoinFinishTime }" default="-"/>
												</td>
												<td class="txt_pad">
													<mr:formatDate type="long" value="${relationAnnouncementMng.closeBidTime }" default="-"/>
												</td>
												<td class="txt_pad">
													<mr:formatDate type="long" value="${relationAnnouncementMng.openBidTime }" default="-"/>
												</td>
												<td class="txt_pad">${relationAnnouncementMng.noticeLowLimit }</td>
												<td class="txt_pad">${relationAnnouncementMng.anaAdminName }</td>
												<td class="txt_pad">
													<label for="defaultNotice${relationAnnouncementMng.number }">선택</label>
													<input type="radio" name="defaultNotice" id="defaultNotice${relationAnnouncementMng.number }" value="${relationAnnouncementMng.number }" <c:if test="${defaultNotice eq 'Y' }">checked</c:if> />
												</td>
											</tr>
										</c:forEach>
									</tbody>
		
								</table>
							</c:if>
	
							<h3 class="subtitle">면허/지역</h3>
	
							<table width="100%" class="table06">
								<caption>목록</caption>
	
								<colgroup>
									<col width="16%" />
									<col width="84%" />
								</colgroup>
	
								<tbody>
									<tr>
										<td class="tbg">면허</td>
										<td class="thb">
											<input type="button" class="btn_search_limit_facilities_license" value="시설면허검색" />
											<input type="button" class="btn_all_delete_limit_facilities_license" value="전체삭제" />
											<ul class="limit_ul" id="limit_facilities_license_list">
												<c:if test="${!empty noticeLimitLicenseList }">
													<c:forEach var="noticeLimitLicense" items="${noticeLimitLicenseList }" varStatus="status" >
														<li class="limit_li">
															<input type="hidden" name="licenseCode" class="licenseCode_${noticeLimitLicense.code }" value="${noticeLimitLicense.code }" />
															${noticeLimitLicense.licenseName }
														</li>
													</c:forEach>
												</c:if>
											</ul>
										</td>
									</tr>
									<tr>
										<td class="tbg">지역제한</td>
										<td class="thb">
											<input type="button" class="btn_search_limit_area" value="지역선택" />
											<input type="button" class="btn_all_delete_limit_area" value="전체삭제" />
											<ul class="limit_ul" id="limit_local_list">
												<c:if test="${!empty noticeLimitLocalList }">
													<c:forEach var="noticeLimitLocal" items="${noticeLimitLocalList }" varStatus="status" >
														<li class="limit_li">
															<input type="hidden" name="localCode" class="localCode_${noticeLimitLocal.code }" value="${noticeLimitLocal.code }" />
															${noticeLimitLocal.local1 }
															<c:if test="${noticeLimitLocal.code2 ne '00' }">
																${noticeLimitLocal.local2 }
															</c:if>
														</li>
													</c:forEach>
												</c:if>
											</ul>
										</td>
									</tr>
								</tbody>
	
							</table>
	
							<h3 class="subtitle">복수예가</h3>
							<div style="margin:auto; widtd:100px; text-align:center;">
								<textarea name="priceText" id="priceText" rows="5%" class="text"></textarea>
								<div style="margin-top:5px;">
								<a href="javascript:setPrices()" class="btn27 btnBase27"><span>변환하기</span></a>
								</div>
							</div>
	
							<table width="100%" class="table06" style="margin-top:5px">
								<caption>목록</caption>
								
								<colgroup>
									<col width="5%" />
									<col width="20%" />
									<col width="5%" />
									<col width="5%" />
									<col width="20%" />
									<col width="5%" />
									<col width="5%" />
									<col width="20%" />
									<col width="5%" />
								</colgroup>
	
								<tbody>
									<tr>
										<td class="tbg">번호</td>
										<td class="tbg">복수예가</td>
										<td class="tbg">사정율</td>
										<td class="tbg">번호</td>
										<td class="tbg">복수예가</td>
										<td class="tbg">사정율</td>
										<td class="tbg">번호</td>
										<td class="tbg">복수예가</td>
										<td class="tbg">사정율</td>
									</tr>
									<tr>
										<td class="thb center">1</td>
										<td class="thb"><input type="text" name="price1" class="text" value="<fmt:formatNumber value="${prePrice.price1 }" pattern="#,###" />" /></td>
										<td class="thb">${prePrice.percentage1 }</td>
										<td class="thb center">6</td>
										<td class="thb"><input type="text" name="price6" class="text" value="<fmt:formatNumber value="${prePrice.price6 }" pattern="#,###" />" /></td>
										<td class="thb">${prePrice.percentage6 }</td>
										<td class="thb center">11</td>
										<td class="thb"><input type="text" name="price11" class="text" value="<fmt:formatNumber value="${prePrice.price11 }" pattern="#,###" />" /></td>
										<td class="thb">${prePrice.percentage11 }</td>
									</tr>
									<tr>
										<td class="thb center">2</td>
										<td class="thb"><input type="text" name="price2" class="text" value="<fmt:formatNumber value="${prePrice.price2 }" pattern="#,###" />" /></td>
										<td class="thb">${prePrice.percentage2 }</td>
										<td class="thb center">7</td>
										<td class="thb"><input type="text" name="price7" class="text" value="<fmt:formatNumber value="${prePrice.price7 }" pattern="#,###" />" /></td>
										<td class="thb">${prePrice.percentage7 }</td>
										<td class="thb center">12</td>
										<td class="thb"><input type="text" name="price12" class="text" value="<fmt:formatNumber value="${prePrice.price12 }" pattern="#,###" />" /></td>
										<td class="thb">${prePrice.percentage12}</td>
									</tr>
									<tr>
										<td class="thb center">3</td>
										<td class="thb"><input type="text" name="price3" class="text" value="<fmt:formatNumber value="${prePrice.price3 }" pattern="#,###" />" /></td>
										<td class="thb">${prePrice.percentage3 }</td>
										<td class="thb center">8</td>
										<td class="thb"><input type="text" name="price8" class="text" value="<fmt:formatNumber value="${prePrice.price8 }" pattern="#,###" />" /></td>
										<td class="thb">${prePrice.percentage8}</td>
										<td class="thb center">13</td>
										<td class="thb"><input type="text" name="price13" class="text" value="<fmt:formatNumber value="${prePrice.price13 }" pattern="#,###" />" /></td>
										<td class="thb">${prePrice.percentage13}</td>
									</tr>
									<tr>
										<td class="thb center">4</td>
										<td class="thb"><input type="text" name="price4" class="text" value="<fmt:formatNumber value="${prePrice.price4 }" pattern="#,###" />" /></td>
										<td class="thb">${prePrice.percentage4 }</td>										
										<td class="thb center">9</td>
										<td class="thb"><input type="text" name="price9" class="text" value="<fmt:formatNumber value="${prePrice.price9 }" pattern="#,###" />" /></td>
										<td class="thb">${prePrice.percentage9}</td>
										<td class="thb center">14</td>
										<td class="thb"><input type="text" name="price14" class="text" value="<fmt:formatNumber value="${prePrice.price14 }" pattern="#,###" />" /></td>
										<td class="thb">${prePrice.percentage14}</td>
									</tr>
									<tr>
										<td class="thb center">5</td>
										<td class="thb"><input type="text" name="price5" class="text" value="<fmt:formatNumber value="${prePrice.price5 }" pattern="#,###" />" /></td>
										<td class="thb">${prePrice.percentage5}</td>
										<td class="thb center">10</td>
										<td class="thb"><input type="text" name="price10" class="text" value="<fmt:formatNumber value="${prePrice.price10 }" pattern="#,###" />" /></td>
										<td class="thb">${prePrice.percentage10}</td>
										<td class="thb center">15</td>
										<td class="thb"><input type="text" name="price15" class="text" value="<fmt:formatNumber value="${prePrice.price15 }" pattern="#,###" />" /></td>
										<td class="thb">${prePrice.percentage15}</td>
									</tr>
								</tbody>
	
							</table>
	
							<h3 class="subtitle">원문</h3>
	
							<table width="100%" class="table06">
								<caption>목록</caption>
	
								<colgroup>
									<col width="16%" />
									<col width="84%" />
								</colgroup>
	
								<tbody>
									<tr>
										<td class="tbg">원문검수확인</td>
										<td class="thb">
											<input type="radio" name="noticeCheckYn" value="Y" <c:if test="${noticeBase.noticeCheckYN eq 'Y' }" >checked="checked"</c:if> />검수완료
											<input type="radio" name="noticeCheckYn" value="N" <c:if test="${noticeBase.noticeCheckYN ne 'Y' }" >checked="checked"</c:if> />미검수
<!-- 											<span style="margin-left:20px; cursor:pointer;">주요구문강조</span> -->
	<!-- 										<span><a href="#" class="btn27 btnBase27"><span>확인</span></a></span> -->
	<!-- 										<span><a href="#" class="btn27 btnGray27"><span>취소</span></a></span> -->
	                                    </td>
<!-- 										<td class="tbg">원문바로가기</td> -->
<!-- 										<td class="thb"> -->
<!-- 											<a href="">조달청</a> -->
<!-- 	                                    </td> -->
									</tr>
<!-- 									<tr> -->
<!-- 										<td class="tbg">공고원문</td> -->
<!-- 										<td class="thb"> -->
<!--  										<textarea name="" rows="15%" class="text"></textarea>  -->
<!-- 										</td> -->
<!-- 									</tr> -->
									<tr>
										<td class="tbg">공고원문<br/>(추가입력)</td>
										<td class="thb">
											<textarea name="originalText" rows="15%" class="text">${original.originalText }</textarea>
										</td>
									</tr>
								</tbody>
	
							</table>

						</form>
						
					</div>
					<!--[Table content area end]-->


					<!--[Button]-->
					<div style="margin:auto; padding-top:10px; widtd:100px; text-align:center;">
						<a href="#" class="btn27 btnBase27 btn_save_bidding"><span>확인</span></a>
						<a href="#" class="btn27 btnGray27 btn_cancel"><span>취소</span></a>
						<a href="#" class="btn27 btnBase27 btn_list"><span>목록</span></a>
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

<div id="layer_popup_area" />

<form id="searchForm" name="searchForm" action="/admin/announcement/bidding.do" method="post">
<asm.core:paramMapToHiddenTag paramMap="${paramMap }" />
</form>

<!-- Script Defined -->
<jsp:include page="/WEB-INF/jsp/common/layout/includeScript.jsp" />

<script type="text/javascript">
$(document).ready(function() {
	
	$('.input_price').formatter({
		type : 'number',
		after : function(e) {
		}
	});
	
	$('.input_price').each(function() {
		var value = ASM.util.replaceAll($(this).val(), ',', '');

		$(this).val(value.replace(/\B(?=(\d{3})+(?!\d))/g, ","));
	});
	
	// 입찰개시일시
	ASM.comp.calendar('#startBidTimeDate', {
		showOn : 'focus'
	});

	// 투찰마감일시
	ASM.comp.calendar('#closeBidTimeDate', {
		showOn : 'focus'
	});

	// 등록마감일시
	ASM.comp.calendar('#bidJoinFinishTimeDate', {
		showOn : 'focus'
	});

	// 입찰개찰일시
	ASM.comp.calendar('#openBidTimeDate', {
		showOn : 'focus'
	});

	// 현장설명일시
	ASM.comp.calendar('#explainTimeDate', {
		showOn : 'focus'
	});
	
	// 공고명 suffix 버튼 바인딩
	$('.btn_notice_title_suffix').bind('click', function(e) {
		
		var suffix = '(' + $(this).val() + ')';
		var $noticeName = $('input[name=noticeName]');
		
		$noticeName.val($noticeName.val() + suffix);
		$('input[name=noticeStatus]').val(suffix);
	});
	
	// 공고번호 중복 체크
	$('.btn_dup_check_notice_number').bind('click', function(e) {
		
		var noticeNumber = $('input[name=noticeNumber]').val();
		var noticeChasu = $('input[name=noticeChasu]').val();
		
		if (ASM.util.isEmpty(noticeNumber)) {
			alert('공고번호를 입력 해주세요.');
			$('input[name=noticeNumber]').focus();
			return false;
		}
		
		ASM.ajax.get('/admin/announcement/bidding/valid/noticenumber.json', {
			enableMessage : false,
			data : {
				noticeNumber : noticeNumber,
				noticeChasu : noticeChasu
			},
			success : function(data, processResult) {
				
				if (!data.isDuplication) {
					alert('사용 가능한 공고번호 입니다.');
					$('#noticeNumberDupCheck').val('Y');
// 					$('input[name=noticeNumber]').prop('readonly', true);
				} else {
					alert('이미 등록된 공고번호 입니다.');
				}
			}
		});
	});
	
	// 공고번호 / 차수에서 키보드 입력하면 중복 체크 초기화
	<c:if test="${empty noticeBase.noticeNumber }">
		$('input[name=noticeNumber], input[name=noticeChasu]').bind('keydown', function() {
			$('#noticeNumberDupCheck').val('N');
		});
	</c:if>
	// 입찰개시일시 버튼 바인딩
	$('.btn_start_bid_time_calendar').bind('click', function(e) {
		e.preventDefault();
		$('#startBidTimeDate').focus();
	});
	
	// 입찰개시일시 버튼 바인딩
	$('.btn_close_bid_time_calendar').bind('click', function(e) {
		e.preventDefault();
		$('#closeBidTimeDate').focus();
	});
	
	// 입찰개시일시 버튼 바인딩
	$('.btn_bid_join_finish_time_calendar').bind('click', function(e) {
		e.preventDefault();
		$('#bidJoinFinishTimeDate').focus();
	});
	
	// 입찰개시일시 버튼 바인딩
	$('.btn_open_bid_time_calendar').bind('click', function(e) {
		e.preventDefault();
		$('#openBidTimeDate').focus();
	});
	
	// 입찰개시일시 버튼 바인딩
	$('.btn_explain_time_calendar').bind('click', function(e) {
		e.preventDefault();
		$('#explainTimeDate').focus();
	});
	
	// 제한 시설 면허 찾기 버튼 바인딩
	$('.btn_search_limit_facilities_license').bind('click', function(e) {
		e.preventDefault();

		ASM.ajax.layer({
			url : '/admin/announcement/bidding/search/license.do',
			layerSelector : '#layer_facilities_license'
		});
		
	});

	// 접근성 지역 조회 셀렉트 박스 변경 바인딩
	$('#area1').bind('change', function(e) {
		
		// area2는 삭제
		$('#area2').remove();
		
		var value = $(this).val();
		
		// 값이 없거나 전국인 경우
		if (value == '' || value == '0000') {
			return false;
		}
		
		// 시군구 조회시 시도 코드의 앞 2자리만 사용
		value = value.substring(0, 2);
		
		// 시군구 데이터 조회 요청
		ASM.ajax.get('/common/code/local/sigungu.json', {
			enableMessage : false,
			data : {
				sido : value
			},
			success : function(data, processResult) {
				
				var sigunguList = data.sigunguList;
				
				if (sigunguList.length > 0) {
					
					var $select = $('<select/>');
					
					// 시군구 셀렉트 박스 생성
					$select.attr({
						name : 'area2',
						id : 'area2'
					});
					
					$select.append($('<option/>').attr({ value : '' }).text('전체'));
					
					for (var i = 0; i < sigunguList.length; i++) {
						
						// 시군구만큼 옵션 생성
						var sigungu = sigunguList[i];
						var $option = $('<option />');
						
						$option.attr({
							value : sigungu.code
						}).text(sigungu.name);
						
						$select.append($option);
					}
					
					$('#area1').after($select);
				}
			}
		});
			
	});
	
	// 제한 시설 면허 전체 삭제 버튼 바인딩
	$('.btn_all_delete_limit_facilities_license').bind('click', function(e) {
		e.preventDefault();
		
		$('#limit_facilities_license_list').empty();
	});
	
	// 제한 지역 찾기 버튼 바인딩
	$('.btn_search_limit_area').bind('click', function(e) {
		e.preventDefault();

		ASM.ajax.layer({
			url : '/admin/announcement/bidding/search/local.do',
			layerSelector : '#limit_area'
		});
	});
	
	// 제한 시설 면허 전체 삭제 버튼 바인딩
	$('.btn_all_delete_limit_area').bind('click', function(e) {
		e.preventDefault();
		
		$('#limit_local_list').empty();
	});
	
	// 확인(저장) 버튼 바인딩
	$('.btn_save_bidding').bind('click', function(e) {
		e.preventDefault();
		
		if ($('#noticeNumberDupCheck').val() != 'Y') {
			alert('중복체크를 해주세요');
			$('input[name=noticeNumber]').focus();
			return false;
		}
		if($('#assumPrice').val()==''||$('#assumPrice').val()==null){$('#assumPrice').val("0")}
		if($('#basePrice').val()==""||$('#basePrice').val()==null){$('#basePrice').val("0")}
		if($('#noticeLowLimit').val()==""||$('#noticeLowLimit').val()==null){$('#noticeLowLimit').val("0")}
		if($('#perLowLimit').val()==""||$('#perLowLimit').val()==null){$('#perLowLimit').val("0")}
		if($('#perHighLimit').val()==""||$('#perHighLimit').val()==null){$('#perHighLimit').val("0")}
		if($('#aPrice').val()==''||$('#aPrice').val()==null){$('#aPrice').val("0")}
		if($('#costPrice').val()==''||$('#costPrice').val()==null){$('#costPrice').val("0")}
		
		var prePriceCnt = 0;
		
		$('input[name^=price]').each(function() {
			if (!ASM.util.isEmpty($(this).val())) {
				prePriceCnt++;
			}
		});
		
		if (prePriceCnt > 0 && prePriceCnt < 15) {
			alert('복수예가는 전체 입력해야 합니다.\n(15개 중 ' + prePriceCnt + '개 입력됨)');
			return false;
		}
		
		var formMethod = '${formMethod}';
		var callUrl = '/admin/announcement/bidding/insert.do';

		if (formMethod == 'update') {
			callUrl = '/admin/announcement/bidding/update.do';
		}
		
		if (confirm('저장 하시겠습니까?')) {
			$('.input_price').each(function() {
				var value = ASM.util.replaceAll($(this).val(), ',', '');

				$(this).val(value);
			});
			for(var i=1;i<=15;i++){
				$('input[name=price'+i+']').val($('input[name=price'+i+']').val().replace(/\,/gi,""));
			}
			
			//데이터검증
			if (!ASM.ajax.valid('#biddingForm',{
				rules : {
					noticeNumber : { required : true }
					, noticeOrgan : { required : true }
					, noticeName : { required : true }
					, bidType : { required : true }
					, noticeType : { required : true }
					, contractMethod : { required : true }
					, organOrder : { required : true }
					, basePrice : { digits: true }
					, organReal : { required : true }
					, assumPrice : { digits: true }
					, noticeLowLimit : { number: true }
					, perLowLimit : { number: true }
					, perHighLimit : { number: true }
					, area1 : { required : true }
					, area2 : { required : true }
					, price1 : { digits: true }
					, price2 : { digits: true }
					, price3 : { digits: true }
					, price4 : { digits: true }
					, price5 : { digits: true }
					, price6 : { digits: true }
					, price7 : { digits: true }
					, price8 : { digits: true }
					, price9 : { digits: true }
					, price10 : { digits: true }
					, price11 : { digits: true }
					, price12 : { digits: true }
					, price13 : { digits: true }
					, price14 : { digits: true }
					, price15 : { digits: true }
					, noticeCheckYn : { required : true }
				}
			})) {
				return false;
			}
			
			$.blockUI({message: "processing..."});
			
			document.biddingForm.action=callUrl;
			document.biddingForm.submit();
			// ajax 전송
			/*
			ASM.ajax.form('#biddingForm', callUrl, {
				enableMessage : false,
				success : function(data, processResult) {
					if ('${noticeBase.number}' != '') {
						ASM.send('/admin/announcement/bidding/form.do?number=${noticeBase.number}');
					} else {
						//ASM.reload();
					}
				},
				fail : function(data, processResult) {
					console.log(data);
				},
				validate : {
					rules : {
						noticeNumber : { required : true }
						, noticeOrgan : { required : true }
						, noticeName : { required : true }
						, bidType : { required : true }
						, noticeType : { required : true }
						, contractMethod : { required : true }
						, organOrder : { required : true }
						, basePrice : { digits: true }
						, organReal : { required : true }
						, assumPrice : { digits: true }
						, noticeLowLimit : { number: true }
						, perLowLimit : { number: true }
						, perHighLimit : { number: true }
						, area1 : { required : true }
						, area2 : { required : true }
						, price1 : { digits: true }
						, price2 : { digits: true }
						, price3 : { digits: true }
						, price4 : { digits: true }
						, price5 : { digits: true }
						, price6 : { digits: true }
						, price7 : { digits: true }
						, price8 : { digits: true }
						, price9 : { digits: true }
						, price10 : { digits: true }
						, price11 : { digits: true }
						, price12 : { digits: true }
						, price13 : { digits: true }
						, price14 : { digits: true }
						, price15 : { digits: true }
						, noticeCheckYn : { required : true }
					}
				}
			});*/
		}

	});
	
	// 취소 버튼 바인딩
	$('.btn_cancel').bind('click', function(e) {
		e.preventDefault();
		
		if (!confirm('입력한 내용이 사라집니다.\n정말 취소하시겠습니까?')) {
			return false;
		}
		
		history.back();
	});
	
	// 목록버튼 바인딩
	$('.btn_list').bind('click', function(e) {
		e.preventDefault();
		$('#searchForm').find('input[name=number]').remove();		
		$('#searchForm').attr('action','/admin/announcement/bidding.do');
		$('#searchForm').submit();
	});
	
	
	// 시설 공고 제한 면허 / 지역 아이템 클릭시 바인딩
	$('.limit_li').bind('click', function(e) {
		removeLimitItem($(this));
	});
	
	// 파일 추가 버튼 바인딩
	$('.btn_add_file').bind('click', function(e) {
		
		var chkLen = 8;
		var fileLen = $('#fileContainer div').length;
		var addFileLen = $('#addFileContainer li').length;
		
		if ((fileLen + addFileLen) >= chkLen) {
			alert('파일은 8개까지 추가 가능합니다.');
			return false;
		}
		
		// 파일 아이템 생성
		var $li = $('<li />');
		
		// 파일 컴포넌트 생성
		var $file = $('<input />');
		$file.attr({
			type : 'file',
			name : 'files'
		});
		$file.css({
			width : '300px'
		});
		
		// 삭제 버튼 생성
		var $button = $('<input />');
		$button.attr({
			type : 'button'
		});
		$button.val('삭제');
		$button.bind('click', function(e) {
			if (confirm('삭제하시겠습니까?')) {
				$li.remove();
			}
		});
		
		$li.append($file);
		$li.append(' ');
		$li.append($button);
		
		$('#addFileContainer').append($li);
	});
	
	// 파일 삭제 버튼 바인딩
	$('.btn_del_file').bind('click', function(e) {
		if (confirm('삭제하시겠습니까?')) {
			$(this).parents('li:eq(0)').remove();
		}
	});
	
	// DB 저장 파일 삭제
	$('.btn_del_notice_file').bind('click', function(e) {
		e.preventDefault();
		
		if (confirm('삭제하시겠습니까?')) {

			var data = $(this).attr('asm-data');
			var filePath = ASM.getParameter('filePath', data);
			
			var $input = $('<input/>');
			$input.attr({
				type : 'hidden',
				name : 'delFilePath'
			});
			
			$input.val(filePath);
			$('#fileContainer').append($input);
			
			$(this).parents('div.file:eq(0)').remove();
		}
	});
});

// 시설 공고 제한 면허 설정 - 찾기 레이어에서 호출
function setLimitFacilitiesLicense(items) {
	
	var $container = $('#limit_facilities_license_list');
	
	$.each(items, function(idx, item) {
		
		if ($container.find('.licenseCode_' + item.code).length == 0) {
			
			var $item = $('<li/>');
			var $input = $('<input/>');

			// 실제 값 설정
			$input.attr({
				type : 'hidden',
				name : 'licenseCode'
			});
			$input.addClass('licenseCode_' + item.code);
			$input.val(item.code);
			
			// 텍스트 설정
			$item.addClass('limit_li');
			$item.text(item.name);
			$item.append($input);
			$item.bind('click', function(e) {
				removeLimitItem($(this));
			});
			
			$container.append($item);
		}
	});
}

// 시설 공고 제한 지역 설정 - 찾기 레이어에서 호출
function setLimitArea(items) {
	
	var $container = $('#limit_local_list');
	
	$.each(items, function(idx, item) {

		if ($container.find('.localCode_' + item.code).length == 0) {

			var $item = $('<li/>');
			var $input = $('<input/>');

			// 실제 값 설정
			$input.attr({
				type : 'hidden',
				name : 'localCode'
			});
			$input.addClass('localCode_' + item.code);
			$input.val(item.code);
			
			// 텍스트 설정
			$item.addClass('limit_li');
			$item.text(item.name);
			$item.append($input);
			$item.bind('click', function(e) {
				removeLimitItem($(this));
			});
			
			$container.append($item);
		}
	});
}

// 시설 공고 제한 면허/지역 삭제
function removeLimitItem($item) {
	console.log($item.text());
	
	var text = $item.text();
	text = ASM.util.replaceAll(text, '\t', '');
	text = ASM.util.replaceAll(text, '\n', ' ');
	
	if (!confirm($.trim(text) + '를(을) 삭제하시겠습니까?')) return false;
	
	$item.remove();
}

//복수예가 변환
function setPrices(){
	var prices = $("#priceText").val();
	var price1 = prices.split('②');
	var price2 = prices.split('②')[1]!=null ? prices.split('②')[1].split('③') : '';
	var price3 = prices.split('③')[1]!=null ? prices.split('③')[1].split('④') : '';
	var price4 = prices.split('④')[1]!=null ? prices.split('④')[1].split('⑤') : '';
	var price5 = prices.split('⑤')[1]!=null ? prices.split('⑤')[1].split('⑥') : '';
	var price6 = prices.split('⑥')[1]!=null ? prices.split('⑥')[1].split('⑦') : '';
	var price7 = prices.split('⑦')[1]!=null ? prices.split('⑦')[1].split('⑧') : '';
	var price8 = prices.split('⑧')[1]!=null ? prices.split('⑧')[1].split('⑨') : '';
	var price9 = prices.split('⑨')[1]!=null ? prices.split('⑨')[1].split('⑩') : '';
	var price10 = prices.split('⑩')[1]!=null ? prices.split('⑩')[1].split('⑪') : '';
	var price11 = prices.split('⑪')[1]!=null ? prices.split('⑪')[1].split('⑫') : '';
	var price12 = prices.split('⑫')[1]!=null ? prices.split('⑫')[1].split('⑬') : '';
	var price13 = prices.split('⑬')[1]!=null ? prices.split('⑬')[1].split('⑭') : '';
	var price14 = prices.split('⑭')[1]!=null ? prices.split('⑭')[1].split('⑮') : '';
	var price15 = prices.split('⑮')[1]!=null ? prices.split('⑮')[1] : '';
		
	var f = document.biddingForm;
	f.price1.value = price1[0] !=null ? $.trim(price1[0].replace('①','')) : '';
	f.price2.value = price2[0] !=null ? $.trim(price2[0].replace('③','')) : '';
	f.price3.value = price3[0] !=null ? $.trim(price3[0].replace('④','')) : '';
	f.price4.value = price4[0] !=null ? $.trim(price4[0].replace('⑤','')) : '';
	f.price5.value = price5[0] !=null ? $.trim(price5[0].replace('⑥','')) : '';
	f.price6.value = price6[0] !=null ? $.trim(price6[0].replace('⑦','')) : '';
	f.price7.value = price7[0] !=null ? $.trim(price7[0].replace('⑧','')) : '';
	f.price8.value = price8[0] !=null ? $.trim(price8[0].replace('⑨','')) : '';
	f.price9.value = price9[0] !=null ? $.trim(price9[0].replace('⑩','')) : '';
	f.price10.value = price10[0] !=null ? $.trim(price10[0].replace('⑪','')): '';
	f.price11.value = price11[0] !=null ? $.trim(price11[0].replace('⑫','')): '';
	f.price12.value = price12[0] !=null ? $.trim(price12[0].replace('⑬','')): '';
	f.price13.value = price13[0] !=null ? $.trim(price13[0].replace('⑭','')): '';
	f.price14.value = price14[0] !=null ? $.trim(price14[0].replace('⑮','')): '';
	f.price15.value = $.trim(price15);                
	
	/*
	//사정율계산 java에서 자동계산됨.
	var basePrice = ASM.util.replaceAll(f.basePrice.value, ',', '');
	f.percentage1.value = ((ASM.util.replaceAll(f.price1.value, ',', '') / basePrice)*100).toFixed(3);
	f.percentage2.value = ((ASM.util.replaceAll(f.price2.value, ',', '') / basePrice)*100).toFixed(3);
	f.percentage3.value = ((ASM.util.replaceAll(f.price3.value, ',', '') / basePrice)*100).toFixed(3);
	f.percentage4.value = ((ASM.util.replaceAll(f.price4.value, ',', '') / basePrice)*100).toFixed(3);
	f.percentage5.value = ((ASM.util.replaceAll(f.price5.value, ',', '') / basePrice)*100).toFixed(3);
	f.percentage6.value = ((ASM.util.replaceAll(f.price6.value, ',', '') / basePrice)*100).toFixed(3);
	f.percentage7.value = ((ASM.util.replaceAll(f.price7.value, ',', '') / basePrice)*100).toFixed(3);
	f.percentage8.value = ((ASM.util.replaceAll(f.price8.value, ',', '') / basePrice)*100).toFixed(3);
	f.percentage9.value = ((ASM.util.replaceAll(f.price9.value, ',', '') / basePrice)*100).toFixed(3);
	f.percentage10.value = ((ASM.util.replaceAll(f.price10.value, ',', '') / basePrice)*100).toFixed(3);
	f.percentage11.value = ((ASM.util.replaceAll(f.price11.value, ',', '') / basePrice)*100).toFixed(3);
	f.percentage12.value = ((ASM.util.replaceAll(f.price12.value, ',', '') / basePrice)*100).toFixed(3);
	f.percentage13.value = ((ASM.util.replaceAll(f.price13.value, ',', '') / basePrice)*100).toFixed(3);
	f.percentage14.value = ((ASM.util.replaceAll(f.price14.value, ',', '') / basePrice)*100).toFixed(3);
	f.percentage15.value = ((ASM.util.replaceAll(f.price15.value, ',', '') / basePrice)*100).toFixed(3);
	*/
}
</script>

</body>
</html>