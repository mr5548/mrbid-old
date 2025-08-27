<%
 /**
  * @File Name : bid_05_02.jsp
  * @Description : 부가서비스_전자입찰관리지침_주택공사, 도로공사 등록방법 및 투찰하는방법_도로공사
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

			<!-- <div class="Sub_body015 fr">부가서비스 &gt; 전자입찰관리지침 &gt; 주택공사, 도로공사 등록방법 및 투찰하는방법 &gt; 도로공사</div>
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
							<li><a href="/front/addition/bid_05_01.do"><span>주택공사</span></a></li>
							<li class="current"><a href="/front/addition/bid_05_02.do"><span>도로공사</span></a></li>
						</ul>
					</div> -->
					
					<ul class="tab_s tab_s01">
		                <li class="first"><a href="/front/addition/bid_05_01.do">이용자등록</a></li> <li><a class="on" href="/front/addition/bid_05_02.do">입찰방법</a></li> <li class="last"><a href="/front/addition/bid_05_03.do">공동수급협정</a></li>
		            </ul>
					<div class="clear"></div>
					<!--[Tab end]-->

					<!--[Txt]-->
					<%-- <div class="div_margin9">

						<div class="content_ico_div5">
							 한국도로공사 회원가입 방법
						</div>
						<div class="txt_pad4 div_margin13 txt_hit">
							<img src="${resourcePrefix}/images/07service/img0106.gif" alt="" />
							<br /><br />
							<img src="${resourcePrefix}/images/07service/img0107.gif" alt="" />
							<br /><br />
							<img src="${resourcePrefix}/images/07service/img0108.gif" alt="" />
							<br /><br />
							<img src="${resourcePrefix}/images/07service/img0109.gif" alt="" />
							<br /><br />
							<img src="${resourcePrefix}/images/07service/img0110.gif" alt="" />
						</div>

						<br /><br /><br /><br />

						<div class="content_ico_div5">
							 한국도로공사 입찰서 제출 하는 방법
						</div>
						<div class="txt_pad4 div_margin13 txt_hit">
							<img src="${resourcePrefix}/images/07service/img0111.gif" alt="" />
							<br /><br />
							<img src="${resourcePrefix}/images/07service/img0112.gif" alt="" />
							<br /><br />
							<img src="${resourcePrefix}/images/07service/img0113.gif" alt="" />
							<br /><br />
							<img src="${resourcePrefix}/images/07service/img0114.gif" alt="" />
							<br /><br />
							<img src="${resourcePrefix}/images/07service/img0115.gif" alt="" />
						</div>

					</div> --%>
					
					<div class="add_box">
		               	<div class="add_area area_2">
		                    <p class="s_tit">입찰서 작성</p>
		                    <img class="b_n" src="${resourcePrefix}/images/07service/img0222.gif" alt="" />
		                    
		                    <p>개요</p>
		                    <span>공고된 입찰건에 대한 입찰서를 작성하여 제출한다. 일단 제출된 입찰서는 전자조달시스템 내에서 암호화및 전자서명 된 상태로 보관되므로 개찰 이전에는 누구도 제출된 입찰서 자료를 볼 수 없다. 한번제출된 입찰서에 대하여는 수정 및 취소가 불가능하다.</span>
		
		                    <p>주요 관리 항목</p>
		                    <span>1. 입찰개요<br />2. 입찰내역<br />3. 예가선택<br />4. 신청인</span>
		
		                    <p>예가선택</p>
		                    <span>공고된 입찰건이 복수예가(15)개를 가지는 경우 입찰서를 제출하는 업체는 15개의 예가 중 2개를 선택해야 한다. 단 단수예가 인 경우 및 매각, 역경매는 예가 선택이 생략된다.</span>
		
		                    <p>기타</p>
		                    <span>지문인식 로그인 및 지문인식 예외적용 로그인을 하지 않은 경우 입찰서제출이 불가능하다.<br /><strong>참고: &lt;입찰서제출 시 지문인식 로그인 안내화면&gt;</strong></span>
		                    <img class="b_n" src="${resourcePrefix}/images/07service/img0223.gif" alt="" />
		               </div>
		
		               	<div class="add_area area_2">
		                    <p class="s_tit">입찰참가신청서 작성</p>
		                    <img class="b_n" src="${resourcePrefix}/images/07service/img0224.gif" alt="" />
		                    <p>개요</p>
		                    <span>입찰 건의 입찰참가신청서를 작성한다.</span>
		
		                    <p>주요 관리 항목</p>
		                    <span>1. 입찰개요<br />2. 신청인<br />3. 입찰보증금<br />4. 공동수급여부<br />5. 부적격업체차단</span>
		
		                    <p>기타</p>
		                    <span>입찰보증금 지급각서에 동의 한 후 참가신청을 해야된다. 공동수급여부는 공동수급건인 경우 항목이 나타난다. 공동수급여부에서 단독은 단독입찰참가이며 단독으로 입찰참가를 하면 공동으로 수정이 불가능하며공동을 선택하면 공동수급협정서를 제출한 후 투찰을 한다. 부적격 업체로 판별이 되어있는 경우 입찰참가신청 차단이 되며, 예외 신청을 할 수 있다.<br /><strong>참고: &lt;참가신청 시 인증서 선택화면&gt;</strong></span>
		                    <img class="b_n" src="${resourcePrefix}/images/07service/img0225.gif" alt="" />
		               </div>
		
		               	<div class="add_area area_2">
		                    <p class="s_tit">부적격 업체 입찰 참가 제한</p>
		                    <img class="b_n" src="${resourcePrefix}/images/07service/img0226.gif" alt="" />
		                    <p>개요</p>
		                    <span>부적격 업체일 시 입찰 참가 제한이 된다.</span>
		
		                    <p>주요 관리 항목</p>
		                    <span>1. 업체정보갱신 - 업체정보를 갱신한다. 시간이 약간 소요된다.<br />2. 예외신청 - 업체정보가 계속 부적격 상태일 경우 예외신청을 클릭하여 입찰참가신청을 할 수 있다.<br />3. 취소신청 - 입찰참가를 취소한다.</span><br />
		                    <span><strong>참고: &lt;부적격 업체 입찰 참가 제한 화면&gt;</strong></span>
		                    <img class="b_n" src="${resourcePrefix}/images/07service/img0227.gif" alt="" />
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