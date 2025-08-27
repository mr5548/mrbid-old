<%
 /**
  * @File Name : capital_01.jsp
  * @Description : 부가서비스_건설업자본금중요도_자본금증명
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

<c:set var="menuid" value="007001" />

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
            	<p>Home&nbsp;&nbsp;>&nbsp;&nbsp;부가서비스&nbsp;&nbsp;>&nbsp;&nbsp;자본금중요도</p>
            </div>

		</div> <!-- //navi -->

		<!-- <div class="Sub_body01" style="width:100%"></div> -->
		<!-- <div class="Sub_body03"> -->
		<div class="content_box add_cont">

			<%-- <!--[Left]--> 
				<jsp:include page="/WEB-INF/jsp/common/layout/includeFrontLnb.jsp" >
					<jsp:param name="menuid" value="${menuid}"/>
				</jsp:include>			
			<!--[Left end]--> --%>

			<!--[Body]-->
			<!-- <div class="fl Sub_body_cont"> -->

			<!-- <div class="Sub_body015 fr">부가서비스 &gt; 건설업자본금중요도 &gt; 자본금증명</div>
				<div class="clear"></div> -->
			
			<%-- <!--[menu navi]-->
				<jsp:include url="/WEB-INF/jsp/include/frontNavi.jsp">
					<jsp:param name="menuid" value="${menuid}"/>
				</jsp:include>			
			<!--[menu navi end]--> --%>

				<!--[Content]-->
				<!-- <div class="txt_pad4"> -->

					<!--[Tab]-->
					<div class="tabs03 new_tab tab_05 div_margin11">
						<ul>
							<li class="current"><a href="/front/addition/capital_01.do"><span>자본금증명</span></a></li>
							<!-- <li><a class="m_left" href="/front/addition/capital_02.do"><span>개정안</span></a></li> -->
							<li><a class="m_left" href="/front/addition/capital_03.do"><span>Q&amp;A</span></a></li>
						</ul>
					</div>
					<div class="clear"></div>
					<!--[Tab end]-->

					<!--[Txt]-->
					<!-- <div class="div_margin9"> -->

						<!-- <p class="txt_hit"> -->
						<div class="top_box">
							2009년도에도 건설업관리지침에 따라 연말결산자본금에 대해 강력한 실태조사 중이며 특히 행정처분대상 3년 이내 업체 및 1년 이내 주기적 
							신고대상 업체는 같은 사안으로 행정처분 두 번이면 면허취소 이므로 관련업체의 <!-- <span class="red"><strong>부실자금사용</strong></span> --><strong>부실자금사용</strong>에 유의하시기 바랍니다.
						</div>
						<div class="add_box">
							<!-- <br /><br /> -->
							<p>※ 국토해양부 예규 제 2009-92호 건설업관리지침 참조 2009년 8월 24일</p>
						<br />
						<!-- <div class="div_margin13 contentbox_div05_02"> -->
						<div class="add_area">
							<p>국공채 : 법인명의 계좌에서 취득대금이 출금 및 송금명세서 등 소명자료 첨부 시 인정 <strong>(현재 시장에서는 신규발행불가 및 기간만기로 사라짐)</strong></p>
							<!-- <br /><br /> -->
							<span>⊙ 일반건설의 경우 현재 <strong><!-- <span class="red">국공채(현재 만기지남)</span> --><b>국공채(현재 만기지남)</b>로는 결산자본금 증명이 불가함.</strong></span>
						<!-- </div>
						<!-- <br />
						<div class="div_margin13 contentbox_div05_02"> -->
							<p>예 금 : 결산일 현재 대출여부 기재된 은행잔액증명서로 1차 대조 후 30일간 은행거래실적증명</p>
							<!-- <br /><br /> -->
							<span>⊙ 원본이 없으면 잔고증명의 의미가 없으며 한달 이내는 추가 소명자료 요청받을 수 있으므로 <!-- <span class="red"><strong>2~3개월 예금유지(평잔)</strong></span> --><b>2~3개월 예금유지(평잔)</b>가 필요하다.</span>
						<!-- </div>
						<br />
						<div class="div_margin13 contentbox_div05_02"> -->
							<p>현 금 : 자산총계의2/100 초과는 부실자산으로 처리</p>
							<!-- <br /><br /> -->
							<span>⊙ 예금되어 있지 않는 순수 현금 보유는 인정하지 않는다.</span>
						</div>

						<!-- <br /><br /> -->

						<!-- <p class="hed_tit"> --><p class="tit">※ 계정별 자본금 인정 내용</p>

						<!-- <br /><br /> -->

						<!-- <div class="content_ico_div5"> -->
						<div class="add_area">
							<p class="s_tit">정기예금(평잔, 질권설정</p>
						<!-- </div>
						<div class="div_margin13 contentbox_div05_02 txt_hit"> -->
							<p>통장원본,예금거래내역서,예금잔액증명서,원천징수영수증 또는 이자소득계산서 까지 2~3개월(평잔) 유지하여야 하며 질권설정이 안되어 있고 원본이 있어야 한다.</p>
							<!-- <br /><br /> -->
							<span>⊙<!--  <span class="red"><strong>대부분의 업체에서 질권설정을 임의로 삭제</strong></span> --> <b>대부분의 업체에서 질권설정을 임의로 삭제</b>하는 경우가 많으니 주의요함.</span>
						<!-- </div>
						<br />
						<div class="div_margin13 contentbox_div05_02"> -->
							<p>정기예금(질권설정) - 1개월이상 유지하나 "질권설정"이 되어 추가 소명자료 요구 시 인정안됨.</p>
						<!-- </div>
						<br />
						<div class="div_margin13 contentbox_div05_02"> -->
							<p>표지어음 : 유효기간 1개월~60일</p>
						</div>

						<!-- <br /><br /> -->

						<!-- <p class="txt_hit2"> -->
							<p>예금자보호가 되는 가장 무난한 단기금융투자 상품으로 기간 내 할인이 않되고 발행한 원본통장소유 해야 함.</p>
							<!-- <br /> -->
							<div class="add_area">
								<span>⊙ 취득대금에 대한 <b>출금내역서</b>, 금융기관에 대한 송금내역서 증빙</span>
								<span>⊙ 만기 시 <b>원천징수영수증(이자정산내역기재)</b> 이 없으면 원칙적으로 <strong>자본금인정 불가</strong></span>
								<span>⊙ 취급금융사의 <b>발행사실 확인원(전산거래내역기재)</b> 필수 확보해야 함</span>
								<span>⊙ 매도 시 <b>매도자금 소명이 확실한 경우(법인통장)</b> 만 인정 가능함</span>
							</div>
							<!-- &nbsp;⊙ 취득대금에 대한 <span class="red"><strong>출금내역서</strong></span>, 금융기관에 대한 송금내역서 증빙
							<br />
							&nbsp;⊙ 만기 시 <span class="red"><strong>원천징수영수증(이자정산내역기재)</strong></span> 이 없으면 원칙적으로 <strong>자본금인정 불가</strong>
							<br />
							&nbsp;⊙ 취급금융사의 <span class="red"><strong>발행사실 확인원(전산거래내역기재)</strong></span> 필수 확보해야 함
							<br />
							&nbsp;⊙ 매도 시 <span class="red"><strong>매도자금 소명이 확실한 경우(법인통장)</strong></span> 만 인정 가능함 -->
						<!-- </p> -->

					<!-- </div> -->
					<!--[Txt end]-->

				<!-- </div> -->
				<!--[Content end]-->

			<!-- </div> -->
			<!--[Body end]-->
			<div class="clear"></div>

		</div>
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