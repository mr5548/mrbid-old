<%
 /**
  * @File Name : bid_01_03.jsp
  * @Description : 부가서비스_전자입찰관리지침_국방부 이용자 등록_공동수급협정서제출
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


<div id="index" class="Layout01">

	<div id="wrap">

	<!--[Top]-->
	<jsp:include page="/WEB-INF/jsp/common/layout/includeFrontTopNew.jsp" >
		<jsp:param name="menuid" value="${menuid}"/>
	</jsp:include>			
	<!--[Top End]-->

	<!--[Content]-->
	<div id="content" class="Middle">
	
		<div class="sub_visual">
        	<div>
                <p class="tit">부가서비스</p>
        	</div>
            <p class="left_bg"></p>
        	<p class="right_bg"></p>
        </div> <!-- //sub_visual -->

		<div class="navi">
        	<div class="navi_box">
            	<p>Home&nbsp;&nbsp;>&nbsp;&nbsp;부가서비스&nbsp;&nbsp;>&nbsp;&nbsp;전자입찰관리지침</p>
            </div>

		</div> <!-- //navi -->

		<!-- <div class="Sub_body01"></div> -->
		<!-- <div class="Sub_body03"> -->

			<%-- <!--[Left]--> 
				<jsp:include page="/WEB-INF/jsp/common/layout/includeFrontLnb.jsp" >
					<jsp:param name="menuid" value="${menuid}"/>
				</jsp:include>			
			<!--[Left end]--> --%>

			<!--[Body]-->
			<!-- <div class="fl Sub_body_cont"> -->

			<!-- <div class="Sub_body015 fr">부가서비스 &gt; 전자입찰관리지침 &gt; 국방부 이용자 등록 &gt; 공동수급협정서제출</div>
				<div class="clear"></div> -->
			
			<%-- <!--[menu navi]-->
				<jsp:include url="/WEB-INF/jsp/include/frontNavi.jsp">
					<jsp:param name="menuid" value="${menuid}"/>
				</jsp:include>			
			<!--[menu navi end]--> --%>

				<!--[Content]-->
				<!-- <div class="txt_pad4"> -->
				<div class="content_box add_cont">

					<!--[Box menu]-->
					<!-- <div class="contentbox_div06 div_margin11 txt_hit">
						<a class="fb" href="/front/addition/bid_01_01.do"><span>국방부 이용자 등록,투찰방법, 공동도급</span></a>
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
						<a href="/front/addition/bid_07_01.do"><span>한국전력 이용자등록,투찰방법,공동도급</span></a>
					</div> -->
					
					<div class="tabs03 new_tab tab_08 div_margin11">
		                <ul>
		                    <li class="current"><a href="/front/addition/bid_01_01.do"><span>국방부</span></a></li><li><a class="m_left" href="/front/addition/bid_02_01.do"><span>나라장터</span></a></li><li><a class="m_left" href="/front/addition/bid_03_01.do"><span>수력원자력</span></a></li><li><a class="m_left" href="/front/addition/bid_04_01.do"><span>토지주택공사</span></a></li><li><a class="m_left" href="/front/addition/bid_05_01.do"><span>한국도로공사</span></a></li><li><a class="m_left" href="/front/addition/bid_06_01.do"><span>한국전력공사</span></a></li>
		                </ul>
		            </div>
					<!--[Box menu end]-->

					<!--[Tab]-->
					<!-- <div class="tabs03">
						<ul>
							<li><a href="/front/addition/bid_01_01.do"><span>공동수급협정서제출절차</span></a></li>
							<li><a href="/front/addition/bid_01_02.do"><span>공통도급분담이행</span></a></li>
							<li class="current"><a href="/front/addition/bid_01_03.do"><span>공동수급형정서제출</span></a></li>
							<li><a href="/front/addition/bid_01_04.do"><span>국방부이용자등록</span></a></li>
							<li><a href="/front/addition/bid_01_05.do"><span>국방부투찰</span></a></li>
						</ul>
					</div> -->
					
					<ul class="tab_s tab_s01">
		                <li class="first"><a href="/front/addition/bid_01_01.do">이용자등록</a></li> <li><a href="/front/addition/bid_01_02.do">입찰방법</a></li> <li class="last"><a class="on" href="/front/addition/bid_01_03.do">공동수급협정</a></li>
		            </ul>
					<div class="clear"></div>
					<!--[Tab end]-->

					<!--[Txt]-->
					<%-- <div class="div_margin9">

						<div class="content_ico_div5">
							공동수급협정서 제출 
						</div>
						<div class="txt_pad4 div_margin13 div_margin11 txt_hit">
							<img src="${resourcePrefix}/images/07service/img036.gif" alt="" />

							<br /><br />
							<img src="${resourcePrefix}/images/07service/img037.gif" alt="" />

							<br /><br />
							<img src="${resourcePrefix}/images/07service/img038.gif" alt="" />

							<br /><br />
							대표업체를 포함한 구성원 전체를 명시하고, 공동이행방식일 때에는 전체 공종에 대한 각 구성원의 출자비율를, 분담이행방식일 때에는 각 구성원의 공동분담공종을, 전체 100％ 기준하여 등록합니다.

							<br /><br />
							<img src="${resourcePrefix}/images/07service/img039.gif" alt="" />

							<br /><br />
							공공도급 입찰 건에서는 대표업체가 입찰등록을 신청한 직후이기에 나머지 구성원이 동의하지 않았음을 알려준다.

							<br /><br />
							<img src="${resourcePrefix}/images/07service/img040.gif" alt="" />

							<br /><br />
							구성원으로서 로그인 후「입찰참가신청」에 접속했을때'대표업체'로서의 나의입찰등록상태가 보이므로 아래의［구성업체］를 선택/조회하여야 한다.

							<br /><br />
							<img src="${resourcePrefix}/images/07service/img041.gif" alt="" />

							<br /><br />
							<img src="${resourcePrefix}/images/07service/img042.gif" alt="" />

							<br /><br />
							<img src="${resourcePrefix}/images/07service/img043.gif" alt="" />

							<br /><br />
							<img src="${resourcePrefix}/images/07service/img044.gif" alt="" />

							<br /><br />
							<img src="${resourcePrefix}/images/07service/img045.gif" alt="" />

							<br /><br />
							대표업체가「협정서제출」를 클릭하면 공동수급협정서를 첨부하여 입찰등록을 하게 되고 비로서 입찰참가신청서를 발주기관에 제출하여 등록심사를 기다리게 된다.

							<br /><br />
							<img src="${resourcePrefix}/images/07service/img046.gif" alt="" />

							<br /><br />
							입찰등록은 완료했으나, 발주기관의 등록심사는 미완료상태

							<br /><br />
							<img src="${resourcePrefix}/images/07service/img047.gif" alt="" />

							<br /><br />
							발주기관의 입찰등록심사가 완료된 상태 진행상태는 입찰등록이후 수시로 확인해야 함!
						</div>

					</div> --%>
					
					<div class="add_box">
		               	<div class="add_area area_2">
		                	<p class="s_tit">공동수급협정서 제출</p>
		                    <img src="${resourcePrefix}/images/07service/img036.gif" alt="" />
		                    <img src="${resourcePrefix}/images/07service/img037.gif" alt="" />
		                    <img src="${resourcePrefix}/images/07service/img038.gif" alt="" />
		                    <span>대표업체를 포함한 구성원 전체를 명시하고, 공동이행방식일 때에는 전체 공종에 대한 각 구성원의 출자비율를, 분담이행방식일 때에는 각 구성원의 공동분담공종을, 전체 100％ 기준하여 등록합니다.</span>
		                    <img src="${resourcePrefix}/images/07service/img039.gif" alt="" />
		                    <span>공공도급 입찰 건에서는 대표업체가 입찰등록을 신청한 직후이기에 나머지 구성원이 동의하지 않았음을 알려준다.</span>
		                    <img src="${resourcePrefix}/images/07service/img040.gif" alt="" />
		                    <span>구성원으로서 로그인 후「입찰참가신청」에 접속했을때'대표업체'로서의 나의입찰등록상태가 보이므로 아래의［구성업체］를 선택/조회하여야 한다.</span>
		                    <img src="${resourcePrefix}/images/07service/img041.gif" alt="" />
		                    <img src="${resourcePrefix}/images/07service/img042.gif" alt="" />
		                    <img src="${resourcePrefix}/images/07service/img043.gif" alt="" />
		                    <img src="${resourcePrefix}/images/07service/img044.gif" alt="" />
		                    <img src="${resourcePrefix}/images/07service/img045.gif" alt="" />
		                    <span>대표업체가「협정서제출」를 클릭하면 공동수급협정서를 첨부하여 입찰등록을 하게 되고 비로서 입찰참가신청서를 발주기관에 제출하여 등록심사를 기다리게 된다.</span>
		                    <img src="${resourcePrefix}/images/07service/img046.gif" alt="" />
		                    <span>입찰등록은 완료했으나, 발주기관의 등록심사는 미완료상태</span>
		                    <img src="${resourcePrefix}/images/07service/img047.gif" alt="" />
		                    <span>발주기관의 입찰등록심사가 완료된 상태 진행상태는 입찰등록이후 수시로 확인해야 함!</span>
		                </div>
		                
		            </div>
					<!--[Txt end]-->

				</div>
				<!--[Content end]-->

			<!-- </div> -->
			<!--[Body end]-->
			<div class="clear"></div>

		<!-- </div> -->
		<!-- <div class="Sub_body02"></div> -->
	</div>
	<!--[Content End]-->


	<!--[Copyright]-->
	<jsp:include page="/WEB-INF/jsp/common/layout/includeFrontFooterNew.jsp" />			
	<!--[Copyright end]-->
	
	</div> <!-- //warp -->

</div>


</body>
</html>