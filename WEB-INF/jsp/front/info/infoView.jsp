<%
 /**
  * @Description : 채용공고
  * @Modification Information
  * 
  * @author phj	
  * @since 2016.04.04
  * @version 1.0
  * @see
  *  
  * Copyright (C) All right reserved.
  */
%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/WEB-INF/jsp/common/layout/includeCommon.jsp" %>

<c:set var="menuid" value="006003" />

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
	<jsp:include page="/WEB-INF/jsp/common/layout/includeFrontHead.jsp" />
</head>
<body>


<div class="Layout01">

	<!--[Top]-->
	<jsp:include page="/WEB-INF/jsp/common/layout/includeFrontTop.jsp" >
		<jsp:param value="${menuid}" name="menuid"/>
	</jsp:include>
	<!--[Top End]-->

	<!--[Content]-->
	<div class="Middle">

		<div class="Sub_body01"></div>
		<div class="Sub_body03">

			<!--[Left]-->
			<jsp:include page="/WEB-INF/jsp/common/layout/includeFrontLnb.jsp" >
				<jsp:param value="${menuid}" name="menuid"/>
			</jsp:include>
			<!--[Left end]-->

			<!--[Body]-->
			<div class="fl Sub_body_cont">

				<div class="Sub_body015 fr">
					고객센터 > 채용공고
				</div>
				<div class="clear"></div>

				<div class="content_ico_title">
					<span>채용공고</span>
				</div>

				<!--[Content]-->
				<div class="txt_pad4">

					<div class="content_ico_div2">
						모집부분 및 자격요건
					</div>

					<div class="clear" style="margin-bottom: 10px;">
						<table width="100%" class="table06">
							<caption>
								모집부분 및 자격요건
							</caption>

							<colgroup>
								<col style="width:10%;"/>
								<col style="width:12%;"/>
								<col style="width:auto;"/>
							</colgroup>

							<thead>
								<tr>
									<th class="bod_l" scope="col">모집부분</th>
									<th class="bod_r" scope="col" colspan="2">모집내용</th>
								</tr>
							</thead>

							<tbody>
								<tr>
									<td class="bod_l" rowspan="11">영업 TM</td>
									<td rowspan="4">담당업무</td>
									<td class="bod_r txt_l"> ＞ 아웃바운드 TM</td>
								</tr>
								<tr>
									<td class="bod_r txt_l"> ＞ 건설사의 공공조달 전자입찰 참여지원</td>
								</tr>
								<tr>
									<td class="bod_r txt_l"> ＞ 전자입찰 참여 건설업체 상담 및 회원 유치의 1차 TM진행</td>
								</tr>
								<tr>
									<td class="bod_r txt_l"> ＞ 회원사 유치 고객 관리</td>
								</tr>
								<tr>
									<td rowspan="5">자격조건</td>
									<td class="bod_r txt_l"> ＞ 적극적이고 긍정적이며 영업마인드를 가진자</td>
								</tr>
								<tr>
									<td class="bod_r txt_l"> ＞ 인성, 열정적인 인재</td>
								</tr>
								<tr>
									<td class="bod_r txt_l"> ＞ 초보자 환영</td>
								</tr>
								<tr>
									<td class="bod_r txt_l"> ＞ 경력자 우대</td>
								</tr>
								<tr>
									<td class="bod_r txt_l"> ＞ 학력, 성별, 나이 무관</td>
								</tr>
								<tr>
									<td>우대사항</td>
									<td class="bod_r txt_l"> ＞ 전자입찰컨설팅TM 경력자</td>
								</tr>
								<tr>
									<td>모집인원</td>
									<td class="bod_r txt_l"> ＞ 00명</td>
								</tr>
							</tbody>
						</table>
					</div>
					<div class="content_ico_div4">
						영업관련 DB제공, 영업지원시스템을 통한 업무지원, 최신 입찰자료지원
					</div>
					<div class="content_ico_div4" style="margin-bottom:50px">
						별도의 교욕 시스템을 통한 교육 후 업무 투입
					</div>

					<div class="content_ico_div2">
						근무형태
					</div>

					<div class="clear div_margin7">
						<table width="100%" class="table06">
							<caption>
								근무형태
							</caption>

							<colgroup>
								<col style="width:auto;"/>
								<col style="width:auto;"/>
								<col style="width:auto;"/>
							</colgroup>

							<thead>
								<tr>
									<th class="bod_l" scope="col">구분</th>
									<th class="bod_r" scope="col" colspan="2">내용</th>
								</tr>
							</thead>

							<tbody>
								<tr>
									<td class="bod_l tdbg" rowspan="3">급여</td>
									<td class="tdbg">기본급</td>
									<td class="bod_r txt_l"> ＞ 1,200,000원(최소 기본급, 경력별 협의 후 인상)</td>
								</tr>
								<tr>
									<td class="tdbg">인센티브</td>
									<td class="bod_r txt_l"> ＞ 기본급 +@(영업 수당, 낙찰 수당)</td>
								</tr>
								<tr>
									<td class="tdbg">성과급</td>
									<td class="bod_r txt_l"></td>
								</tr>
								<tr>
									<td class="bod_l tdbg" rowspan="3">근무조건</td>
									<td class="tdbg">근무시간</td>
									<td class="bod_r txt_l"> ＞ 09 : 30 ~ 18 : 00(7시간 30분)</td>
								</tr>
								<tr>
									<td class="tdbg">점심시간</td>
									<td class="bod_r txt_l"> ＞ 12 : 00 ~ 13 : 00(1시간)</td>
								</tr>
								<tr>
									<td class="tdbg">휴계시간</td>
									<td class="bod_r txt_l"> ＞ 15 : 30 ~ 16 : 00(30분)</td>
								</tr>
								<tr>
									<td class="bod_l tdbg">근무장소</td>
									<td class="tdbg"></td>
									<td class="bod_r txt_l">경기 의왕시 이미로 40 ( 포일동 , 인덕원 아이티벨리 D동 815,816 )</td>
								</tr>
								<tr>
									<td class="bod_l tdbg" rowspan="3">복리후생</td>
									<td class="tdbg"></td>
									<td class="bod_r txt_l"> ＞ 4대 보험( 국민건강보험,고용보험,산재보험,국민연금) 의무가입</td>
								</tr>
								<tr>
									<td class="tdbg"></td>
									<td class="bod_r txt_l"> ＞ 별도의 휴게공간 운영</td>
								</tr>
								<tr>
									<td class="tdbg"></td>
									<td class="bod_r txt_l"> ＞ 경조사 관련 경조금 , 경조휴가</td>
								</tr>
							</tbody>

						</table>
					</div>
				</div>
				<!--[Content end]-->

			</div>
			<!--[Body end]-->
			<div class="clear"></div>

		</div>
		<div class="Sub_body02"></div>
	</div>
	<!--[Content End]-->


	<!--[Copyright]-->
	<jsp:include page="/WEB-INF/jsp/common/layout/includeFrontFooter.jsp" />
	<!--[Copyright end]-->

</div>

</body>
</html>