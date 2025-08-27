<%
 /**
  * @File Name : g2bEnter_03.jsp
  * @Description : 부가서비스_조달청업체정보등록방법_신규등록 절차 안내자료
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

<c:set var="menuid" value="007012" />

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
            	<p>Home&nbsp;&nbsp;>&nbsp;&nbsp;부가서비스&nbsp;&nbsp;>&nbsp;&nbsp;조달청업체정보등록방법</p>
            </div>

		</div> <!-- //navi -->

		<!-- <div class="Sub_body01"></div>
		<div class="Sub_body03"> -->

			<%-- <!--[Left]--> 
				<jsp:include page="/WEB-INF/jsp/common/layout/includeFrontLnb.jsp" >
					<jsp:param name="menuid" value="${menuid}"/>
				</jsp:include>			
			<!--[Left end]--> --%>

			<!--[Body]-->
			<!-- <div class="fl Sub_body_cont">

			<div class="Sub_body015 fr">부가서비스 &gt; 조달청업체정보등록방법 &gt; 신규등록 절차 안내자료</div>
				<div class="clear"></div> -->
			
			<%-- <!--[menu navi]-->
				<jsp:include url="/WEB-INF/jsp/include/frontNavi.jsp">
					<jsp:param name="menuid" value="${menuid}"/>
				</jsp:include>			
			<!--[menu navi end]--> --%>

				<!--[Content]-->
				<!-- <div class="txt_pad4"> -->
				<div class="content_box add_cont">

					<!--[Tab]-->
					<div class="tabs03 new_tab tab_07 div_margin11">
						<ul>
							<li><a href="/front/addition/g2bEnter_01.do"><span>공사용역업체안내</span></a></li>
							<li><a class="center" href="/front/addition/g2bEnter_02.do"><span>물품업체등록안내</span></a></li>
							<li class="current"><a class="m_left" href="/front/addition/g2bEnter_03.do"><span>신규등록 절차 안내자료</span></a></li>
							<li><a class="center" href="/front/addition/g2bEnter_04.do"><span>신청서 작성요령</span></a></li>
							<li><a class="m_left" href="/front/addition/g2bEnter_05.do"><span>전자입찰참가안내</span></a></li>
						</ul>
					</div>
					<div class="clear"></div>
					<!--[Tab end]-->

					<!--[Txt]-->
					<!-- <div class="div_margin9"> -->
					<div class="add_box">

						<!-- <p class="hed_tit div_margin11">
							신규 업체등록<span class="hed_tit2">(=입찰참가자격등록)</span> 절차
						</p> -->
						<p class="tit">신규 업체등록(=입찰참가자격등록) 절차</p>

						<div class="add_area area_2">
		                    <p class="s_tit">&lt;1단계&gt; 사업자용 범용인증서(유료) 발급 [업체 직접 신청 및 발급]</p>
							<div class="top_box">
		                    	<span>⊙ 아래 공인인증기관 중 한 곳을 자율선택하여 연락 후 <b>사업자용 범용 인증서</b>를 발급받는다. (제출서류를 지참하여 선택한 서류제출기관을 직접 방문해야 하며, 인증서는 <b>매년 11만원씩 납부</b>해야 함)</span>
		                        <span class="under"><b class="bg">* 매우중요</b> <strong>『지문보안토큰』</strong> 구매 안내 : 경쟁입찰은 원칙적으로 '지문등록'을 해야 하므로, <strong><1단계> 범용 인증서</strong>를 구매할 때  미리 <strong>지문보안토큰</strong>까지 동시에 
		                        구매(대금결제)하시기 바라며, 대금결제 후에 <strong>지문보안토큰 수령증</strong>을 <strong>출력하여 우선 보관</strong></span>
		                        <span>(※ 지문보안토큰 수령증 은 아래 <strong><3단계> 등록승인</strong> 완료된 후 조달청에 방문하여 <strong><4단계> 지문등록</strong> 시에 제출해야 함) </span>
		                        <ul class="color_box">
		                        	<li><b>한국전자인증</b> (www.crosscert.com) : 1566-0566</li>
		                        	<li><b>한국정보인증</b> (www.signgate.com) : 1577-8787</li>
		                        	<li><b>코 스 콤</b> (www.signkorea.com) : 1577-7337</li>
		                        	<li><b>한국무역정보통신</b> (www.tradesign.net) : 1688-2370</li>
		                        </ul>
		                    </div>
		                </div>

						<div class="add_area area_2">
		                    <p class="s_tit">&lt;2단계&gt;입찰참가자격 등록신청 [업체 → 조달청 송신]</p>
							<div class="top_box">
		                    	<span>⊙ <strong>나라장터(www.g2b.go.kr)</strong> 우측상단 ⇒ <strong>신규이용자등록</strong> ⇒ ③조달업체이용자(→등록) ⇒ '입찰참가자격등록신청' 메뉴에서 해당 신청항목만을 입력한 후 <strong>'송신'</strong>(가장 가까운 지방조달청으로 송신) ⇒ '시행문 출력' 클릭하여 출력 ⇒ <span class="under">등록신청 관련 제출서류(*시행문 내용참조)를
		                    	(<strong>해당 조달청(고객지원센터)</strong>)에 온라인첨부/등기우편/방문 제출</span></span>
		                        <span>*<span  class="under"> '제조물품'을 등록할 경우 반드시 ‘중소기업자간경쟁물품’ 여부를 중소기업중앙회(1666-9988)에 확인 후 신청</span></span>
		                    </div>
		                </div>

						<div class="add_area area_2">
		                    <p class="s_tit">&lt;3단계&gt;입찰참가자격 등록승인 [조달청(고객지원센터)]</p>
							<div class="top_box">
		                    	<span>⊙ 등록신청한 관할 조달청(고객지원센터)에서 신청내용 및 제출서류를 확인 후<span class="under"> 이상이 없을 경우 즉시 승인함</span></span>
		                    	<span>* 승인여부 확인 메뉴 : 나라장터 ⇒ 신규이용자등록 ⇒ ③조달업체이용자 (→등록) ⇒ '등록신청확인 및 시행문출력'</span>
		                    </div>
		               </div>
		               
		               <div class="add_area area_2">
		                    <p class="s_tit">&lt;4단계&gt;지문등록 [업체 → 조달청(고객지원센터) 직접 방문]</p>
							<div class="top_box">
		                    	<span>⊙ <span class="under">등록승인 여부를 확인</span> [나라장터 ⇒ 신규이용자등록 ⇒ ③조달업체이용자 (→등록) ⇒<span class="under">‘등록신청확인 및 시행문출력’</span>]하여 승인완료되었으면 <span class="under">조달청에 직접 방문하여 지문등록을 해야 함</span></span>
		                    	<span>⊙ 대표자(또는 등록된 입찰대리인) 지문등록 방문 시 필수 지참서류 (①, ②)</span>
		                    	<span>①<strong>지문보안토큰 수령증</strong>  ② <strong>신분증</strong> (각자 필히 지참) </span>
		                    	<span><span class="under">※  <strong>단,</strong> 미등록 입찰대리인의 경우</span> (나라장터에 먼저 입찰대리인 등록 후 지문등록 가능)</span>
		                    	<span>* 미등록 입찰대리인 제출서류 : [<span class="under">‘등록신청확인 및 시행문출력’</span>] 내용참조</span>
		                    </div>
		               </div>
		
						<div class="add_area area_2">
		                    <p class="s_tit">&lt;5단계&gt;인증서 등록 [업체 직접 등록]</p>
							<div class="top_box">
		                    	<span>⊙ <strong>나라장터 우측상단</strong> ⇒ 신규이용자등록 ⇒ ③조달업체이용자 ⇒ 인증서관리 ⇒ ‘인증서 신규등록’] 메뉴클릭 후 사업자등록번호로 조회하여 약관동의 등 간단한 절차를 거치면 <b>인증서 등록</b>이 완료 </span>
		                    </div>
		               </div>
		
		                <div class="tel_box">
		                	<span>나라장터 입력 등 이용방법 문의 : 정부조달콜센터 국번없이 1588 - 0800</span>
		                </div>

					</div>
					<!--[Txt end]-->

				</div>
				<!--[Content end]-->

			<!-- </div> -->
			<!--[Body end]-->
			<div class="clear"></div>

		<!-- </div>
		<div class="Sub_body02"></div> -->
	</div>
	<!--[Content End]-->


	<!--[Copyright]-->
	<jsp:include page="/WEB-INF/jsp/common/layout/includeFrontFooterNew.jsp" />			
	<!--[Copyright end]-->
	
	</div> <!-- //warp -->

</div>


</body>
</html>