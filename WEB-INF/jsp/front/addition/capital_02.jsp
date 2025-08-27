<%
 /**
  * @File Name : capital_02.jsp
  * @Description : 부가서비스_건설업자본금중요도_개정안
  * @Modification Information
  * 
  * @author snup
  * @since 2014.07.09
  * @version 1.0
  * @see
  *  
  * Copyright (C) All right reserved.
  */
%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/WEB-INF/jsp/common/layout/includeCommon.jsp" %>
<% request.setCharacterEncoding("UTF-8"); %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
	<jsp:include page="/WEB-INF/jsp/common/layout/includeFrontHead.jsp" />
</head>

<body>


<div class="Layout01">

	<!--[Top]-->
	<jsp:include page="/WEB-INF/jsp/common/layout/includeFrontTop.jsp" >
		<jsp:param name="menuid" value="${menuid}"/>
	</jsp:include>			
	<!--[Top End]-->

	<!--[Content]-->
	<div class="Middle">

		<div class="Sub_body01"></div>
		<div class="Sub_body03">

			<!--[Left]--> 
				<jsp:include page="/WEB-INF/jsp/common/layout/includeFrontLnb.jsp" >
					<jsp:param name="menuid" value="${menuid}"/>
				</jsp:include>			
			<!--[Left end]-->

			<!--[Body]-->
			<div class="fl Sub_body_cont">

			<div class="Sub_body015 fr">부가서비스 &gt; 건설업자본금중요도 &gt; 개정안</div>
				<div class="clear"></div>
			
			<%-- <!--[menu navi]-->
				<jsp:include url="/WEB-INF/jsp/include/frontNavi.jsp">
					<jsp:param name="menuid" value="${menuid}"/>
				</jsp:include>			
			<!--[menu navi end]--> --%>

				<!--[Content]-->
				<div class="txt_pad4">

					<!--[Tab]-->
					<div class="tabs03">
						<ul>
								<li><a href="/front/addition/capital_01.do"><span>자본금증명</span></a></li>
							<li class="current"><a href="/front/addition/capital_02.do"><span>개정안</span></a></li>
							<li><a href="/front/addition/capital_03.do"><span>Q&amp;A</span></a></li>
						</ul>
					</div>
					<div class="clear"></div>
					<!--[Tab end]-->

					<!--[Txt]-->
					<div class="div_margin9">

						<div class="hed_tit2 div_margin11">
							국토해양부 예규 제2009-93호
						</div>
						<div class="div_margin11">
							「건설업관리지침」을 다음과 같이 발령합니다.
						</div>

						<div class="txt_c div_margin11">
							2009년 8월24일
						</div>
						<div class="txt_c fb div_margin11">
							국토해양부장관
						</div>

						<div class="hed_tit2 txt_c div_margin11">
							[ 목 차 ]
						</div>

						<div class="div_margin13 contentbox_div05_02">
							제1장 목 적
						</div>
						<div class="div_margin13 contentbox_div05_02">
							제2장 건설업의 등록
						</div>
						<div class="div_margin13 contentbox_div05_02">
							제3장 건설업등록기준에 관한 사항의 주기적 신고
						</div>
						<div class="div_margin13 contentbox_div05_02">
							제4장 건설업등록증 등의 기재사항 변경
						</div>
						<div class="div_margin13 contentbox_div05_02">
							제4장의2 건설업양도, 법인합병 및 상속
						</div>
						<div class="div_margin13 contentbox_div05_02">
							제5장 건설업 폐업신고 및 재등록 등
						</div>
						<div class="div_margin13 contentbox_div05_02">
							제6장 건설행정정보시스템(CIS)
						</div>
						<div class="div_margin13 contentbox_div05_02">
							제7장 건설산업기본법 위반자에 대한 제재기준
						</div>
						<div class="div_margin13 contentbox_div05_02">
							제8장 국가기술자격법에 의한 관련종목의 기술자격취득자의 범위
						</div>
						<div class="div_margin13 contentbox_div05_02">
							제9장 유효기간
						</div>

						<br /><br />

						<div class="div_margin13 contentbox_div07 txt_hit">
							⊙ 별지1 : 건설기술자 보유현황표
							<br />
							⊙ 별지2 : 건설업체 기업진단지침
							<br />
							⊙ 별지2의2 : 건설업등록사항신고서 심사결과 통보서
							<br />
							⊙ 별지2의3 : 건설업등록증 등 기재사항변경신청서 처리결과 통보서
							<br />
							⊙ 별지2의4 : 건설업양도신고서 심사결과 통보서
							<br />
							⊙ 별지2의5 : 법인합병신고서 심사결과 통보서
							<br />
							⊙ 별지2의6 : 건설업상속신고서 심사결과 통보서
							<br />
							⊙ 별지3 : 과징금 부과시 직선보간법의 적용실례
							<br />
							⊙ 별지4 : 청문서
							<br />
							⊙ 별지5 : 관련종목의 기술자격취득자의 범위
							<br />
							⊙ 별지6 : 시(도) 건설업 진단자 현황
						</div>

						<br /><br />

						<div class="contentbox_div06 div_margin5">
							<div class="file fb fl" style="margin-top:3px;">건설업관리지침</div>
							<div class="fr">
								<a href="/common/download.do?filePath=/upload/addition/건설업관리지침-2009-92.hwp&fileName=건설업관리지침-2009-92.hwp"><img src="${resourcePrefix}/images/common/mr_btn_download.gif" align="absmiddle" alt="건설업관리지침-2009-92.hwp" /></a>
							</div>
							<div class="clear"></div>
						</div>

					</div>
					<!--[Txt end]-->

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