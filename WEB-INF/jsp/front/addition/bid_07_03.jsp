<%
 /**
  * @File Name : bid_07_01.jsp
  * @Description : 부가서비스_전자입찰관리지침_한국전력 이용자등록, 투찰방법, 공동도급_한전 투찰방법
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

<c:set var="menuid" value="007008" />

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

			<div class="Sub_body015 fr">부가서비스 &gt; 전자입찰관리지침 &gt; 한국전력 이용자등록, 투찰방법, 공동도급 &gt; 한전 투찰방법</div>
				<div class="clear"></div>
			
			<%-- <!--[menu navi]-->
				<jsp:include url="/WEB-INF/jsp/include/frontNavi.jsp">
					<jsp:param name="menuid" value="${menuid}"/>
				</jsp:include>			
			<!--[menu navi end]--> --%>

				<!--[Content]-->
				<div class="txt_pad4">

					<!--[Box menu]-->
					<div class="contentbox_div06 div_margin11 txt_hit">
						<a href="/front/addition/bid_01_01.do"><span>국방부 이용자 등록,투찰방법, 공동도급</span></a>
						<span>&nbsp;l&nbsp;</span>
						<a href="/front/addition/bid_02.do"><span>수자원공사</span></a>
						<span>&nbsp;l&nbsp;</span>
						<a href="/front/addition/bid_03_01.do"><span>조달청 이용자등록,투찰방법,공동도급</span></a>
						<span>&nbsp;l&nbsp;</span>
						<a href="/front/addition/bid_04.do"><span>철도시설공단</span></a> 

						<br /><br />

						<a href="/front/addition/bid_05_01.do"><span>주택공사, 도로공사 등록방법 및 투찰하는방법</span></a>
						<span>&nbsp;l&nbsp;</span>
						<a href="/front/addition/bid_06.do"><span>한국가스공사-협정방법</span></a>
						<span>&nbsp;l&nbsp;</span>
						<a class="fb" href="/front/addition/bid_07_01.do"><span>한국전력 이용자등록,투찰방법,공동도급</span></a>
					</div>
					<!--[Box menu end]-->

					<!--[Tab]-->
					<div class="tabs03">
						<ul>
							<li><a href="/front/addition/bid_07_01.do"><span>한전 공동도급</span></a></li>
							<li><a href="/front/addition/bid_07_02.do"><span>한전 등록방법</span></a></li>
							<li class="current"><a href="/front/addition/bid_07_03.do"><span>한전 투찰방법</span></a></li>
						</ul>
					</div>
					<div class="clear"></div>
					<!--[Tab end]-->

					<!--[Txt]-->
					<div class="div_margin9">

						<div class="txt_pad4 div_margin13 txt_hit">
							<img src="${resourcePrefix}/images/07service/img0142.gif" alt="" />
							<br /><br />
							1.로그인을 합니다 ( 한전등록 후 사용이 가능합니다.)
							<br />
							&nbsp;&nbsp;&nbsp;※ 한전등록은 관할 한전에 [ 연간등록 및 기타 서류 ]를 제출 후 승인후 투찰이 가능합니다.
							<br /><br /><br />
							<img src="${resourcePrefix}/images/07service/img0143.gif" alt="" />
							<br /><br />
							2. 인증서 로그인을 합니다.
							<br /><br /><br />
							<img src="${resourcePrefix}/images/07service/img0144.gif" alt="" />
							<br /><br />
							3. 시설공사의 경우 - 하단의 [공사용역입찰]을 클릭합니다.
							<br /><br /><br />
							<img src="${resourcePrefix}/images/07service/img0145.gif" alt="" />
							<br /><br />
							4. 한전공사는 입찰 참가 신청서를 투찰마감일 전까지 제출하여야만 합니다. 진행상태의 입찰신청을 클릭합니다.
							<br /><br /><br />
							<img src="${resourcePrefix}/images/07service/img0146.gif" alt="" />
							<br /><br />
							<img src="${resourcePrefix}/images/07service/img0147.gif" alt="" />
							<br /><br />
							5. 입찰 보증금 지급조건에 [면제 지급각서]를 선택 한 후 신청 합니다. 
							<br /><br /><br />
							<img src="${resourcePrefix}/images/07service/img0148.gif" alt="" />
							<br /><br />
							6. [입찰 보증금 지급각서] 에 전자 서명을 합니다.
							<br /><br /><br />
							<img src="${resourcePrefix}/images/07service/img0149.gif" alt="" />
							<br /><br />
							7. 인증서(법인) 비밀번호를 넣습니다.
							<br /><br /><br />
							<img src="${resourcePrefix}/images/07service/img0150.gif" alt="" />
							<br /><br />
							8. 입찰 참가 신청이 완료 되었습니다. 발주처에서 심사 후 투찰마감전까지 입찰서를 제출하시면됩니다.
							<br /><br /><br />
							<img src="${resourcePrefix}/images/07service/img0151.gif" alt="" />
							<br /><br />
							9. 공사입찰 - 나의 입찰목록 - 공고명 또는 공고번호로 조회 - 투찰 - 입찰서 제출하시면 됩니다.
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