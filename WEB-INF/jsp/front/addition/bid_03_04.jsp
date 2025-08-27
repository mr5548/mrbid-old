<%
 /**
  * @File Name : bid_03_04.jsp
  * @Description : 부가서비스_전자입찰관리지침_조달청 이용자등록,투찰방법,공동도급_공동수급협정서 승인하는 방법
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

			<div class="Sub_body015 fr">부가서비스 &gt; 전자입찰관리지침 &gt; 조달청 이용자등록,투찰방법,공동도급 &gt; 공동수급협정서 승인하는 방법</div>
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
						<a class="fb" href="/front/addition/bid_03_01.do"><span>조달청 이용자등록,투찰방법,공동도급</span></a>
						<span>&nbsp;l&nbsp;</span>
						<a href="/front/addition/bid_04.do"><span>철도시설공단</span></a> 

						<br /><br />

						<a href="/front/addition/bid_05_01.do"><span>주택공사, 도로공사 등록방법 및 투찰하는방법</span></a>
						<span>&nbsp;l&nbsp;</span>
						<a href="/front/addition/bid_06.do"><span>한국가스공사-협정방법</span></a>
						<span>&nbsp;l&nbsp;</span>
						<a href="/front/addition/bid_07_01.do"><span>한국전력 이용자등록,투찰방법,공동도급</span></a>
					</div>
					<!--[Box menu end]-->

					<!--[Tab]-->
					<div class="tabs03">
						<ul>
							<li><a href="/front/addition/bid_03_01.do"><span>이용자등록</span></a></li>
							<li><a href="/front/addition/bid_03_02.do"><span>투찰하는방법</span></a></li>
							<li><a href="/front/addition/bid_03_03.do"><span>공동수급협정서 작성방법</span></a></li>
							<li class="current"><a href="/front/addition/bid_03_04.do"><span>공동수급협정서 승인하는 방법</span></a></li>
						</ul>
					</div>
					<div class="clear"></div>
					<!--[Tab end]-->

					<!--[Txt]-->
					<div class="div_margin9">

						<div class="content_ico_div5">
							 조달청 공동수급협정서 승인하는방법
						</div>
						<div class="txt_pad4 div_margin13 div_margin11 txt_hit">
							<img src="${resourcePrefix}/images/07service/img086.gif" alt="" />
							<br /><br />
							<img src="${resourcePrefix}/images/07service/img087.gif" alt="" />

							<br /><br />
							1. 조달업체업무-시설-공동수급협정서승인으로 들어갑니다.
							<br />
							2. 입찰공고번호를 입력하시고 조회버튼을 누릅니다.

							<br /><br /><br />
							<img src="${resourcePrefix}/images/07service/img088.gif" alt="" />

							<br /><br />
							1. 빨간색 공동협정서 또는 분담협정서를 클릭합니다.
							<br />
							2. 현재 미승인 입니다.

							<br /><br /><br />
							<img src="${resourcePrefix}/images/07service/img089.gif" alt="" />

							<br /><br />
							1. 협정비율을 확인하시고 맨오른쪽 네모칸에 모두 클릭합니다.

							<br /><br /><br />
							<img src="${resourcePrefix}/images/07service/img090.gif" alt="" />

							<br /><br />
							1. 미승인이 승인으로 바뀝니다.

							<br /><br /><br />
							<img src="${resourcePrefix}/images/07service/img091.gif" alt="" />

							<br /><br />
							1. 조달업체업무-시설-공동수급협정서조회로 들어갑니다.
							<br />
							2. 입찰공고번호를 입력하시고 조회버튼을 누릅니다.

							<br /><br /><br />
							<img src="${resourcePrefix}/images/07service/img092.gif" alt="" />

							<br /><br />
							1. 협정비율을 확인하시고 맨오른쪽 미승인이 승인으로 바뀐것을 확인하여 구성업체가 협정서의 승인여부를 확인할 수 있습니다.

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