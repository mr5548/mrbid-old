<%
 /**
  * @File Name : bid_03_03.jsp
  * @Description : 부가서비스_전자입찰관리지침_조달청 이용자등록,투찰방법,공동도급_공동수급협정서 작성방법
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

			<!-- <div class="Sub_body015 fr">부가서비스 &gt; 전자입찰관리지침 &gt; 조달청 이용자등록,투찰방법,공동도급 &gt; 공동수급협정서 작성방법</div>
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
						<a class="fb" href="/front/addition/bid_03_01.do"><span>조달청 이용자등록,투찰방법,공동도급</span></a>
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
		                    <li><a href="/front/addition/bid_01_01.do"><span>국방부</span></a></li><li><a class="m_left" href="/front/addition/bid_02_01.do"><span>나라장터</span></a></li><li class="current"><a class="m_left" href="/front/addition/bid_03_01.do"><span>수력원자력</span></a></li><li><a class="m_left" href="/front/addition/bid_04_01.do"><span>토지주택공사</span></a></li><li><a class="m_left" href="/front/addition/bid_05_01.do"><span>한국도로공사</span></a></li><li><a class="m_left" href="/front/addition/bid_06_01.do"><span>한국전력공사</span></a></li>
		                </ul>
		            </div>
					<!--[Box menu end]-->

					<!--[Tab]-->
					<!-- <div class="tabs03">
						<ul>
							<li><a href="/front/addition/bid_03_01.do"><span>이용자등록</span></a></li>
							<li><a href="/front/addition/bid_03_02.do"><span>투찰하는방법</span></a></li>
							<li class="current"><a href="/front/addition/bid_03_03.do"><span>공동수급협정서 작성방법</span></a></li>
							<li><a href="/front/addition/bid_03_04.do"><span>공동수급협정서 승인하는 방법</span></a></li>
						</ul>
					</div> -->
					
					<ul class="tab_s tab_s01">
		                <li class="first"><a href="/front/addition/bid_03_01.do">이용자등록</a></li> <li><a href="/front/addition/bid_03_02.do">입찰방법</a></li> <li class="last"><a class="on" href="/front/addition/bid_03_03.do">공동수급협정</a></li>
		            </ul>
					<div class="clear"></div>
					<!--[Tab end]-->

					<!--[Txt]-->
					<%-- <div class="div_margin9">

						<div class="content_ico_div5">
							 조달청 공동수급협정서 작성방법
						</div>
						<div class="txt_pad4 div_margin13 div_margin11 txt_hit">
							<img src="${resourcePrefix}/images/07service/img077.gif" alt="" />

							<br /><br />
							1. 나라장터(g2b.go.kr)-입찰정보-시설- 공고현황 -공고번호로 검색하면 현재화면이 보입니다.
							<br />
							2. 협정버튼을 누릅니다

							<br /><br /><br />
							<img src="${resourcePrefix}/images/07service/img078.gif" alt="" />

							<br /><br />
							1. 인증서 로그인을 하면 현재화면이 보입니다.
							<br />
							2. 대표업체검색을 누릅니다

							<br /><br /><br />
							<img src="${resourcePrefix}/images/07service/img079.gif" alt="" />

							<br /><br />
							1. 대표업체 사업자등록번호를 넣고
							<br />
							2. 조회버튼을 누르면
							<br />
							3. 업체가 검색됩니다.

							<br /><br /><br />
							<img src="${resourcePrefix}/images/07service/img080.gif" alt="" />

							<br /><br />
							1. 대표업체 사업자번호가 자동등록이 됩니다.
							<br />
							2. 공동이행방식과 분담이행방식을 선택을 합니다.
							<br />
							3. 공동이행일 경우 출자비율을 적어 넣습니다.
							<br />
							4. 송신버튼을 누릅니다.
							<br />
							5. 정상적으로 송신되었다는 메시지를 확인합니다.

							<br /><br /><br />
							<img src="${resourcePrefix}/images/07service/img081.gif" alt="" />

							<br /><br />
							1. 분담이행방식일 경우에는 분담이행방식에 체크를 하시면 
							<br />
							2. 공동이행방식의 출자비율대신 분담코드가 뜨고 옆에 검색버튼이 보입니다.

							<br /><br /><br />
							<img src="${resourcePrefix}/images/07service/img082.gif" alt="" />

							<br /><br />
							1. 분담코드의 검색버튼을 누르면 현재화면이 보입니다.
							<br />
							2. 공종명에서 소방이면 소방이라고 입력하고 조회버튼을 누르면 하단의 소방(기계,전기,전문)이 나옵니다.
							<br />
							3. 전문소방이면 옆의 0040 이라는 파란색 글씨를 클릭합니다.

							<br /><br /><br />
							<img src="${resourcePrefix}/images/07service/img083.gif" alt="" />

							<br /><br />

							<img src="${resourcePrefix}/images/07service/img084.gif" alt="" />

							<br /><br />
							1. 대표업체와 구성업체를 확인하시고 분담코드 업종이 정확한가 확인하시고 
							<br />
							2. 송신버튼을 누르면 됩니다.
							<br />
							3. 정상적으로 송신되었다는 메시지를 확인하시면 송신이 완료된것입니다.

							<br /><br /><br />
							<img src="${resourcePrefix}/images/07service/img085.gif" alt="" />
						</div>

					</div> --%>
					
					<div class="add_box">
		               	<div class="add_area area_2">
		                    <p class="s_tit">전자 공동수급 협정서 란?</p>
		                    <span>종이 공동수급협정서를 수기로 작성하여 등기우편으로 발송하거나 담당직원이 전달하여 접수 받던 방식을 인터넷을 통하여 간단하고 편리하게 주고 받을 수 있도록 한 서비스를 말합니다.<br />전자공동수급협정서는 공인인증기관으로부터 전자서명인증서(법인용) 를 발급 받아 한수원 전자공동수급협정서 양식에 의거 <b>전자서명</b>한 전자파일을 말합니다. 전자서명 된 암호화된 파일형태가 원본으로 인정됩니다.</span>
		               </div>
		
		               	<div class="add_area area_2">
		                    <p class="s_tit">전자 공동수급협정서를 사용하려면?</p>
		                    <span>한수원㈜ 전자상거래시스템에 등록된 업체로서 공인인증기관으로부터 발급 받은 유효한 <b>전자인증서(법인용)</b> 보유하고 해당 입찰건의 유자격업체여야 합니다.</span><br />
		                    <span><strong class="number">1</strong> 전자공동수급협정서 작성여부 확인</span>
		                    <span><strong>전자공동수급협정서 대상입찰 입찰서제출시 자동으로 공동수급 협정서 작성화면이 호출됨</strong><b>(주의 : 반드시 대표업체가 작성하여야 함)</b></span>
		                    <img class="b_n" src="${resourcePrefix}/images/07service/img0187.gif" alt="" /><br /><br />
		
		                    <span><strong class="number">2</strong> 전자공동수급협정서 구성업체 추가, 삭제</span>
		                    <span><strong>대표업체가 공동수급 협정서 를 작성하기 위하여 들어온 화면</strong></span>
		                    <img class="b_n" src="${resourcePrefix}/images/07service/img0188.gif" alt="" /><br /><br />
		
		                    <span><strong class="number">3-1</strong> 대표,구성업체의 분담내역 및 출자비율 입력(공동이행방식)</span>
		                    <img class="b_n" src="${resourcePrefix}/images/07service/img0189.gif" alt="" /><br /><br />
		
		                    <span><strong class="number">3-2</strong> 대표,구성업체의 분담내역 및 출자비율 입력(분담이행방식)</span>
		                    <img class="b_n" src="${resourcePrefix}/images/07service/img0190.gif" alt="" /><br /><br />
		
		                    <span><strong class="number">3-3</strong> 대표,구성업체의 분담내역 및 출자비율 입력(공동+분담이행방식)</span>
		                    <img class="b_n" src="${resourcePrefix}/images/07service/img0191.gif" alt="" /><br /><br />
		
		                    <span><strong class="number">4</strong> 공동수급협정서 발송</span>
		                    <img class="b_n" src="${resourcePrefix}/images/07service/img0192.gif" alt="" /><br /><br />
		
		                    <span><strong class="number">5</strong> 구성업체 공동수급협정서 서명요청 확인</span>
		                    <span>구성업체는 K-PRO(한수원 전자상거래시스템)의 <b>“전자입찰서류함”에서 공동수급협정서 전자서명 요청 메일 확인</b></span>
		                    <img class="b_n" src="${resourcePrefix}/images/07service/img0193.gif" alt="" /><br /><br />
		
		                    <span><strong class="number">6</strong> 구성업체 공동수급협정서 서명</span>
		                    <span>내용 확인 후 전자서명 (주의 : 전자서명 후 자동발송 됨 철저히 검토 바람)</span>
		                    <img class="b_n" src="${resourcePrefix}/images/07service/img0194.gif" alt="" /><br /><br />
		
		                    <span><strong class="number">7</strong> 완료된 전자공동수급협정서</span>
		                    <span>구성업체 모두 전자서명을 한 후 대표업체에서 투찰 가능 합니다.</span>
		                    <img class="b_n" src="${resourcePrefix}/images/07service/img0195.gif" alt="" />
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