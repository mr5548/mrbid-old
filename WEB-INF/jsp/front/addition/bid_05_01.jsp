<%
 /**
  * @File Name : bid_05_01.jsp
  * @Description : 부가서비스_전자입찰관리지침_주택공사, 도로공사 등록방법 및 투찰하는방법_주택공사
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

			<!-- <div class="Sub_body015 fr">부가서비스 &gt; 전자입찰관리지침 &gt; 주택공사, 도로공사 등록방법 및 투찰하는방법 &gt; 주택공사</div>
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
						<a href="/front/addition/bid_01_01.do"><span>국방부 이용자 등록,투찰방법, 공동도급</span></a>
						<span>&nbsp;l&nbsp;</span>
						<a href="/front/addition/bid_02.do"><span>수자원공사</span></a>
						<span>&nbsp;l&nbsp;</span>
						<a href="/front/addition/bid_03_01.do"><span>조달청 이용자등록,투찰방법,공동도급</span></a>
						<span>&nbsp;l&nbsp;</span>
						<a href="/front/addition/bid_04.do"><span>철도시설공단</span></a> 

						<br /><br />

						<a class="fb" href="/front/addition/bid_05_01.do"><span>주택공사, 도로공사 등록방법 및 투찰하는방법</span></a>
						<span>&nbsp;l&nbsp;</span>
						<a href="/front/addition/bid_06.do"><span>한국가스공사-협정방법</span></a>
						<span>&nbsp;l&nbsp;</span>
						<a href="/front/addition/bid_07_01.do"><span>한국전력 이용자등록,투찰방법,공동도급</span></a>
					</div> -->
					
					<div class="tabs03 new_tab tab_08 div_margin11">
		                <ul>
		                    <li><a href="/front/addition/bid_01_01.do"><span>국방부</span></a></li><li><a class="m_left" href="/front/addition/bid_02_01.do"><span>나라장터</span></a></li><li><a class="m_left" href="/front/addition/bid_03_01.do"><span>수력원자력</span></a></li><li><a class="m_left" href="/front/addition/bid_04_01.do"><span>토지주택공사</span></a></li><li class="current"><a class="m_left" href="/front/addition/bid_05_01.do"><span>한국도로공사</span></a></li><li><a class="m_left" href="/front/addition/bid_06_01.do"><span>한국전력공사</span></a></li>
		                </ul>
		            </div>
					<!--[Box menu end]-->

					<!--[Tab]-->
					<!-- <div class="tabs03">
						<ul>
							<li class="current"><a href="/front/addition/bid_05_01.do"><span>주택공사</span></a></li>
							<li><a href="/front/addition/bid_05_02.do"><span>도로공사</span></a></li>
						</ul>
					</div> -->
					
					<ul class="tab_s tab_s01">
		                <li class="first"><a class="on" href="/front/addition/bid_05_01.do">이용자등록</a></li> <li><a href="/front/addition/bid_05_02.do">입찰방법</a></li> <li class="last"><a href="/front/addition/bid_05_03.do">공동수급협정</a></li>
		            </ul>
					<div class="clear"></div>
					<!--[Tab end]-->

					<!--[Txt]-->
					<%-- <div class="div_margin9">

						<div class="content_ico_div5">
							 대한주택공사 업체등록방법
						</div>
						<div class="txt_pad4 div_margin13 txt_hit">
							<img src="${resourcePrefix}/images/07service/img099.gif" alt="" />
							<br /><br />
							<img src="${resourcePrefix}/images/07service/img0100.gif" alt="" />
							<br /><br />
							<img src="${resourcePrefix}/images/07service/img0101.gif" alt="" />
						</div>

						<br /><br /><br /><br />

						<div class="content_ico_div5">
							 대한주택공사 입찰서 제출 방법
						</div>
						<div class="txt_pad4 div_margin13 txt_hit">
							<img src="${resourcePrefix}/images/07service/img0102.gif" alt="" />
							<br /><br />
							1. 로그인 한다.

							<br /><br /><br />
							<img src="${resourcePrefix}/images/07service/img0103.gif" alt="" />
							<br /><br />
							2. 전자입찰 - 시설공사 클릭!

							<br /><br /><br />
							<img src="${resourcePrefix}/images/07service/img0104.gif" alt="" />
							<br /><br />
							3. 입찰 참가 신청서를 작성합니다.

							<br /><br /><br />
							<img src="${resourcePrefix}/images/07service/img0105.gif" alt="" />
							<br /><br />
							공고번호 검색후 빈칸 작성 후 동의 한다음 전송
						</div>

					</div> --%>
					
					<div class="add_box">
		               	<div class="add_area area_2">
		                    <p class="s_tit">개요</p>
		                    <span>본 전자조달시스템을 사용하기 위해서는 국가종합전자조달 시스템에 기 가입되어 있고, 우리 공사 전자조달 시스템에서 발급 받은 아이디를 가지고 있어야 한다. 아이디는 신규가입시 등록되는 사업자등록번호('-'를 제외한 숫자 10자리)를 사용한다. (- 본 시스템을 사용하기 위해서는 우선, 신규가입을 통하여 업체등록을 하여야 만 한다.)</span>
		               </div>
		
		               	<div class="add_area area_2">
		                    <p class="s_tit">로그인 가능시점</p>
		                    <p>참고사항</p>
		                    <span>1. 한국도로공사 등록, 국가종합전자조달 등록/승인된 업체<br />- 즉시 로그인 가능<br /><strong>『본 전자조달시스템 접속 ⇒ 로그인 가능』</strong></span><br />
		                    <span>2. 한국도로공사 미등록, 국가종합전자조달 등록/승인된 업체<br />- 본 전자조달시스템 신규가입후 로그인 가능<br /><strong>『본 전자조달시스템 접속 ⇒ 신규가입 ⇒ 로그인 가능』</strong></span><br />
		                    <span>3. 한국도로공사 미등록, 국가종합전자조달 미등록/미승인된 업체<br />- 국가종합전자조달 등록/승인 이후 본 전자조달시스템 신규가입후 로그인 가능<br /><strong>『국가종합전자조달 시스템 접속 ⇒ 국가종합전자조달 신규가입(업체등록및 신규가입) ⇒ 국가종합전자조달 승인 이후 본 전자조달 시스템 접속 ⇒ 신규가입 ⇒ 로그인 가능』</strong></span>
		               </div>
		
		               	<div class="add_area area_2">
		                    <p class="s_tit">참고사항</p>
		                    <span>신규가입시 한국정보인증, 코스콤, 금융결제원, 한국전자인증, 무역정보통신 등에서 발행한 공인 인증서가 있어야 합니다. 업체정보 입력후 인증서를 선택하도록 본 전자조달시스템은 구현되어 있으며, 업체의 인증서 정보는 본 시스템에 등록되어 로그인시 검증합니다. 또한 기존에 등록되어 있는 인증서와 로그인시의 인증서가 다른경우, 인증서 교체여부를 묻는 메시지창이 나타납니다. 확인을 누르시면 업체의 인증서 정보가 교체되어 본시스템에 저장되고, 이후 새로운 인증서로 본시스템을 이용하게 됩니다. 인증서 분실이나 폐기등의 사유 발생시 업체가 새로운 인증서로 로그인하고자 할때 위와 같이 업데이트 하시면 됩니다.</span>
		                    <img class="b_n" src="${resourcePrefix}/images/07service/img0221.gif" alt="" />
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