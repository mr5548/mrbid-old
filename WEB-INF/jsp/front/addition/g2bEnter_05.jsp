<%
 /**
  * @File Name : g2bEnter_05.jsp
  * @Description : 부가서비스_조달청업체정보등록방법_전자입찰참가안내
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

			<div class="Sub_body015 fr">부가서비스 &gt; 조달청업체정보등록방법 &gt; 전자입찰참가안내</div>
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
							<li><a class="m_left" href="/front/addition/g2bEnter_03.do"><span>신규등록 절차 안내자료</span></a></li>
							<li><a class="center" href="/front/addition/g2bEnter_04.do"><span>신청서 작성요령</span></a></li>
							<li class="current"><a class="m_left" href="/front/addition/g2bEnter_05.do"><span>전자입찰참가안내</span></a></li>
						</ul>
					</div>
					<div class="clear"></div>
					<!--[Tab end]-->

					<!--[Txt]-->
					<!-- <div class="div_margin9"> -->
					<div class="add_box">

						<!-- <p class="hed_tit div_margin11"><u>전자입찰참가 안내서</u></p> -->
						<p class="tit">전자입찰참가 안내서</p>

						<div class="add_area area_2">
						<!-- <div class="content_ico_div5">전자입찰 접속 방법</div>
						<div class="txt_pad4 div_margin13 txt_hit">
							☞ 국가종합전자조달(www.g2b.go.kr)홈페이지 접속 ⇒ 로그인(좌측) ⇒입찰공고(상단)<br />
							&nbsp;&nbsp;&nbsp;&nbsp;→ 물품,공사,용역 중 해당분야 클릭<br /><br />
							<strong>▲ 공고현황 조회</strong><br />
							&nbsp;&nbsp;&nbsp;<strong>⊙ 검색방법</strong><br />
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;- 입찰공고는 2개월간, 입찰(개찰일)은 3개월간을 기준으로 되어 있으므로 검색(가운데 하단)을 눌러 조회<br />
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;- 기관별 검색 (찾기로 조건 검색 가능)<br />
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;▣ 발주(공고)기관 : 수요기관으로부터 입찰의뢰 받아 집행하는 기관<br />
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;▣ 실수요기관    :  입찰을 의뢰하는 기관<br />
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;※ 기관 유사어를 넣고 검색하면 조회됨<br />
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;- 공고명을 알고 있는 경우에는 공고명 중 지명 또는 단어만 입력 후 검색하면 용이<br />
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;- 공고게시일자 및 개찰일자<br />
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;▣ 공고게시일자 : 공고 게시한 날짜를 기준으로 조회<br />
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;▣ 개찰일자 : 개찰 날짜를 기준으로 조회<br />
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;- 참조번호 및 입찰공고번호<br />
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;▣ 내용을 아는 경우는 선택적으로 검색 가능<br />
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;※ 입찰일자를 아는 경우는 개찰일자를 조정하여 검색<br /><br />
							&nbsp;&nbsp;&nbsp;<strong>⊙ 공고서 보는 방법(검색 후 과정)</strong><br />
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;- 우측에 『투찰』부분이 보이는 것은 전자입찰이며, 그 외는 수기입찰임<br />
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;- 공고내용을 보려면 「공고번호-차수」의 공고번호를 클릭<br />
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;▣ 공고일반의  입찰참가자격을 반드시 확인하여 참여 대상인가를 결정하여야 함<br />
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;▣ 공고서, 규격서등을 참고하고, 해당 공고내용에 관한 질문사항을 입찰공고 담당자에게 문의하시기 바랍니다.<br />
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;- 입찰마감일시<br />
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;▣ 입찰참가자격등록이 입찰일 전일까지 되어 있어야 입찰참가가 가능하므로 미등록시에는 결과적으로 마감시간이 전일
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;로 결정되므로 시간적 여유를 가지고 입찰에 참여하는 것이 좋습니다.<br /><br />
							&nbsp;&nbsp;&nbsp;<strong>⊙ 공동수급협정서 제출방법</strong><br />
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;- 공고서의 『협정』클릭<br />
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;▣ 대표업체코드 검색 클릭하여 사업자번호로 검색하여 선택<br />
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;▣ 입찰기관에서 공고시 공동 또는 분담방식 중 한가지인 경우는 자동 반영되며, 두가지 경우는 선택하도록 되어 있음<br />
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;▣ 「공동수급체 및 구성원」의 대표업체구분은 자동 선택되며, 공동이행방식의 경우는 출자비율을 입력하시고, 분담이
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;행방식일 경우는 공종을 선택하시기 바랍니다.	<br /><br />
							&nbsp;&nbsp;&nbsp;<strong>⊙ 대표업체『공동수급협정서』승인 방법</strong><br />
							&nbsp;&nbsp;&nbsp;☞ 국가종합전자조달(www.g2b.go.kr)홈페이지 ⇒ 조달업체업무(우측상단) ⇒ 물품․시설․용역⇒ 투찰관리(좌측)<br />
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;- 공동수급협정서 승인(좌측)에서 해당공고번호 입력하여 맞으면 승인처리<br /><br />
							<strong>▲ 사전 규격(수요기관 요청서 공개)</strong><br />
							&nbsp;&nbsp;&nbsp;⊙ 입찰공고가 되기 이전에 수요기관에서 요청한 사전 규격이 공고가 되므로 규격에 대한 이의신청등이 있을 경우는 규격 담
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;당자에게 의견을 제출하여 주시기 바랍니다.<br /><br />
							<strong>▲ 기초금액</strong><br />
							&nbsp;&nbsp;&nbsp;⊙ 조달청 입찰공고시 입찰일(5～3일전)에 예비가격기초금액을 발표하므로 반드시 확인 하신후 투찰에 참여바라며, 타 기관 
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;공고시는 예비가격기초금액이 없는 경우가 많음<br />
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;- 조달청 공고의 입찰투찰 가격은 예비가격기초금액을 기준으로 작성하여야만 됨<br /><br />
							<strong>▲ 개찰결과 및 최종낙찰자조회</strong><br />
							&nbsp;&nbsp;&nbsp;⊙ 개찰결과 : 입찰 후 개찰된 결과를 보여줌<br />
							&nbsp;&nbsp;&nbsp;⊙ 최종낙찰자 조회 : 낙찰된 업체를 보여줌 -->
							<p class="s_tit">전자입찰 접속 방법</p>
		                    <p>국가종합전자조달(www.g2b.go.kr)홈페이지 접속 ⇒ 로그인(좌측) ⇒입찰공고(상단) → 물품,공사,용역 중 해당분야 클릭</p>
		                	<span><strong>▲ 공고현황 조회</strong></span>
		                    <span>⊙ 검색방법</span>
		                    <div class="area_3">
		                        <p class="bullet">입찰공고는 2개월간, 입찰(개찰일)은 3개월간을 기준으로 되어 있으므로 검색(가운데 하단)을 눌러 조회</p>
		                        <p class="bullet">기관별 검색 (찾기로 조건 검색 가능)</p>
		                        <span>발주(공고)기관 : 수요기관으로부터 입찰의뢰 받아 집행하는 기관<br />실수요기관 : 입찰을 의뢰하는 기관<br />※ 기관 유사어를 넣고 검색하면 조회됨</span>
		                        <p class="bullet">공고명을 알고 있는 경우에는 공고명 중 지명 또는 단어만 입력 후 검색하면 용이</p>
		                        <p class="bullet">공고게시일자 및 개찰일자</p>
		                        <span>공고게시일자 : 공고 게시한 날짜를 기준으로 조회<br />개찰일자 : 개찰 날짜를 기준으로 조회</span>
		                        <p class="bullet">참조번호 및 입찰공고번호</p>
		                        <span>내용을 아는 경우는 선택적으로 검색 가능<br />※ 입찰일자를 아는 경우는 개찰일자를 조정하여 검색</span>
		                    </div>
		                    <span>⊙ 공고서 보는 방법(검색 후 과정)</span>
		                    <div class="area_3">
		                    	<p class="bullet">우측에 『투찰』부분이 보이는 것은 전자입찰이며, 그 외는 수기입찰임</p>
		                        <p class="bullet">공고내용을 보려면 「공고번호-차수」의 공고번호를 클릭</p>
		                        <span>공고일반의 입찰참가자격을 반드시 확인하여 참여 대상인가를 결정하여야 함<br />공고서, 규격서등을 참고하고, 해당 공고내용에 관한 질문사항을 입찰공고 담당자에게 문의하시기 바랍니다.</span>
		                        <p class="bullet">입찰마감일시</p>
		                        <span>입찰참가자격등록이 입찰일 전일까지 되어 있어야 입찰참가가 가능하므로 미등록시에는 결과적으로 마감시간이 전일로 결정되므로 시간적 여유를 가지고 입찰에 참여하는 것이 좋습니다.</span>
		                    </div>
		                    <span>⊙ 공동수급협정서 제출방법</span>
		                    <div class="area_3">
		                    	<p class="bullet">공고서의 『협정』클릭</p>
		                        <span>대표업체코드 검색 클릭하여 사업자번호로 검색하여 선택<br />입찰기관에서 공고시 공동 또는 분담방식 중 한가지인 경우는 자동 반영되며, 두가지 경우는 선택하도록 되어 있음<br />「공동수급체 및 구성원」의 대표업체구분은 자동 선택되며, 공동이행방식의 경우는 출자비율을 입력하시고, 분담이 행방식일 경우는 공종을 선택하시기 바랍니다.</span>
		                        <p class="bullet">입찰마감일시</p>
		                        <span>입찰참가자격등록이 입찰일 전일까지 되어 있어야 입찰참가가 가능하므로 미등록시에는 결과적으로 마감시간이 전일로 결정되므로 시간적 여유를 가지고 입찰에 참여하는 것이 좋습니다.</span>
		                    </div>
		                    <span>⊙ 대표업체『공동수급협정서』승인 방법</span>
		                    <span class="bullet"><strong>국가종합전자조달(www.g2b.go.kr)홈페이지 ⇒ 조달업체업무(우측상단) ⇒ 물품․시설․용역⇒ 투찰관리(좌측)</strong><br />- 공동수급협정서 승인(좌측)에서 해당공고번호 입력하여 맞으면 승인처리</span><br />
		                	<span><strong>▲ 사전 규격(수요기관 요청서 공개)</strong></span>
		                    <span>⊙ 입찰공고가 되기 이전에 수요기관에서 요청한 사전 규격이 공고가 되므로 규격에 대한 이의신청등이 있을 경우는 규격 담당자에게 의견을 제출하여 주시기 바랍니다.</span><br />
		
		                	<span><strong>▲ 기초금액</strong></span>
		                    <span>⊙ 조달청 입찰공고시 입찰일(5～3일전)에 예비가격기초금액을 발표하므로 반드시 확인 하신후 투찰에 참여바라며, 타 기관 공고시는 예비가격기초금액이 없는 경우가 많음<br />조달청 공고의 입찰투찰 가격은 예비가격기초금액을 기준으로 작성하여야만 됨</span><br />
		                    
		                	<span><strong>▲ 개찰결과 및 최종낙찰자조회</strong></span>
		                    <span>⊙ 개찰결과 : 입찰 후 개찰된 결과를 보여줌<br />⊙ 최종낙찰자 조회 : 낙찰된 업체를 보여줌</span>
						</div>

						<!-- <br /><br /><br />

						<div class="content_ico_div5">국가종합전자조달(G2B)홈페이지 주요사항 안내</div>
						<div class="txt_pad4 div_margin13 txt_hit">
							<strong>▲ e-고객센터(우측상단)</strong><br />
							&nbsp;&nbsp;&nbsp;⊙ 법령정보 :  회계예규 및 조달청훈령 등 입찰에 필요한 규정<br />
							&nbsp;&nbsp;&nbsp;⊙ 공지사항br />
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;- 운영자 공지사항 : 전자입찰에 필요정보<br />
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;- 기관별 공지사항 : 각 기관에서 업체에게 필요한 정보<br />
							&nbsp;&nbsp;&nbsp;⊙ 자료실	<br />
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;- 업무별자료실 :  업무에 관련된  사항<br />
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;- 일반자료실   :  일반적인 주요 질문사항 등록<br />
							&nbsp;&nbsp;&nbsp;⊙ FAQ, Q&amp;A :  시스템관련 각종 질문사항 및 업체필요 정보<br /><br />
							<strong>▲ e-고객센터(우측상단)</strong><br /><br />
							<strong>▲ 이용가이드(우측상단)</strong>	<br />
							&nbsp;&nbsp;&nbsp;⊙ 이용자 매뉴얼<br />
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;- 입찰에 필요한 각종 자료
						</div>

						<br /><br /> -->
						<div class="add_area area_2">
		                    <p class="s_tit">국가종합전자조달(G2B)홈페이지 주요사항 안내</p>
		                	<span><strong>▲ e-고객센터(우측상단)</strong></span>
		                    <span>⊙ 법령정보 : 회계예규 및 조달청훈령 등 입찰에 필요한 규정</span>
		                    <span>⊙ 공지사항</span>
		                    <div class="area_3">
		                        <span>운영자 공지사항 : 전자입찰에 필요정보</span>
		                        <span>기관별 공지사항 : 각 기관에서 업체에게 필요한 정보</span>
		                    </div>
		                    <span>⊙ 자료실</span>
		                    <div class="area_3">
		                        <span>업무별자료실 : 업무에 관련된 사항</span>
		                        <span>일반자료실 : 일반적인 주요 질문사항 등록</span>
		                    </div>
		                    <span>⊙ FAQ, Q&amp;A : 시스템관련 각종 질문사항 및 업체필요 정보</span><br />
		                	<span><strong>▲ 이용가이드(우측상단)</strong></span>
		                    <span>⊙ 이용자 매뉴얼</span>
		                    <div class="area_3">
		                        <span>입찰에 필요한 각종 자료</span>
		                    </div>
		                </div>

						<!-- <div class="contentbox_div06">각종 전자입찰관련 문의 : 정부조달콜센터 ☎  국번없이 1588- 0800</div> -->
						<div class="tel_box">
		                	<span>각종 전자입찰관련 문의 : 정부조달콜센터 국번없이 1588 - 0800</span>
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