<%
 /**
  * @File Name : capital_03.jsp
  * @Description : 부가서비스_건설업자본금중요도_Q&A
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

		<!-- <div class="Sub_body01"></div> -->
		<!-- <div class="Sub_body03"> -->
		<div class="content_box add_cont">

			<%-- <!--[Left]--> 
				<jsp:include page="/WEB-INF/jsp/common/layout/includeFrontLnb.jsp" >
					<jsp:param name="menuid" value="${menuid}"/>
				</jsp:include>			
			<!--[Left end]--> --%>

			<!--[Body]-->
			<!-- <div class="fl Sub_body_cont"> -->

			<!-- <div class="Sub_body015 fr">부가서비스 &gt; 건설업자본금중요도 &gt; Q&A</div>
				<div class="clear"></div> -->
			
			<%-- <!--[menu navi]-->
				<jsp:include url="/WEB-INF/jsp/include/frontNavi.jsp">
					<jsp:param name="menuid" value="${menuid}"/>
				</jsp:include>			
			<!--[menu navi end]--> --%>

				<!--[Content]-->
				<!-- <div class="txt_pad4"> -->

					<!--[Tab]-->
					<!-- <div class="tabs03"> -->
					<div class="tabs03 new_tab tab_05 div_margin11">
						<ul>
							<li><a href="/front/addition/capital_01.do"><span>자본금증명</span></a></li>
							<!-- <li><a href="/front/addition/capital_02.do"><span>개정안</span></a></li> -->
							<li class="current"><a class="m_left" href="/front/addition/capital_03.do"><span>Q&amp;A</span></a></li>
						</ul>
					</div>
					<div class="clear"></div>
					<!--[Tab end]-->

					<!--[Txt]-->
					<!-- <div class="div_margin9"> -->
					<div class="add_box">

						<!-- <div class="content_ico_div5">
							［Q&amp;A］개정 건설업관련지침(2000-92호, 2009년 8월 24일)
						</div> -->
						<p class="s_tit">[Q&amp;A] 개정 건설업관련지침(2000-92호, 2009년 8월 24일) </p>

						<!-- <p class="txt_hit"> -->
						<p>
							지난 7월 건설업관리지침 개정에 따라 건설업등록 처리기준을 둘러싸고 혼란이 거듭되고 있다.　이에 따라 세부처리기준에 대한 궁금증을 Q&amp;A 형식으로 정리했다.
						</p>

						<!-- <div class="contentbox_div010"> -->
						<div class="info_box">
							<!-- <div class="contentbox_div011">
								<div class="txt_Q div_margin fl">Q :</div>
								<div class="fb fl txt_pad4">부실자산 여부에 대해 소명해야 하는 '기타 부실 우려가 있다고 인정되는 자산'의 범위는?</div>
								<div class="clear"></div>
							</div>
							<div class="contentbox_div012">
								<div class="txt_A div_margin fl">A :</div>
								<div class="fl txt_pad5 txt_hit">
									⊙ 실재하지 않거나 출처가 불분명한 국공채·예금·현금
									<br />
									⊙ 법인세법상 특수관계자에 대한 채권(질권설정)
									<br />
									⊙ 실재성 또는 과대 계상(임차보증금, 회원권, 상호주식, 장기투자증권 등) 여부를 확인할 필요가 있다고 인정되는
									<br />
									&nbsp;&nbsp;&nbsp;&nbsp;경우다.
								</div>
								<div class="clear"></div>
							</div>

							<div class="contentbox_div011">
								<div class="txt_Q div_margin fl">Q :</div>
								<div class="fb fl txt_pad4">자산의 실재성 또는 과대 계상 여부에 대한 검토가 필요할 때 확인 서류 및 방법은?</div>
								<div class="clear"></div>
							</div>
							<div class="contentbox_div012">
								<div class="txt_A div_margin fl">A :</div>
								<div class="fl txt_pad5 txt_hit">
									공채의 경우 현물매입증명은 법인명의 예금계좌에서 취득대금이 지출된 사실이 있고, 취득자금의 출처가 명확해야 한다.
									<br />
									또한 금융기관에 대한 송금내역 및 보관증이나 실물조사 등을 통해 실제 확인할 수 있다. 이때 자금출처 등이 불분명하면 
									<br />
									부실자산으로 차감된다. 이때 증권회사 등 금융기관의 연말잔고증명 확인은 위에서 설명한 것과 같다.
									<br /><br />
									예금은 결산일 현재 예금잔액증명서로 1차 대조하고 결산일 전후에 걸친 30일간의 은행거래실적 증명서로 입출금 내역을
									<br />
									확인하되 그 내역까지 명확한 때에 한해 인정한다. 단 결산일 전후에 걸친 30일은 이 기간의 예금 평균 잔액을 의미하는
									<br />
									것이 아니며 결산서상의 예금액이 결산일 전후에 걸쳐 30일 이상 유지된 때는 소명이 필요없다.
									<br /><br />
									현금은 현금출납장과 관련 증빙자료를 통해 현금의 실재 여부를 확인하되 자산 총계의 100분의 2 초과금액은 부실자산으로
									<br />
									차감 처리한다.
									<br /><br />
									이 밖에 주주와 임직원들이 30% 이상 출자한 법인, 회사가 50% 이상 출자한 다른 법인에 대한 것도 차감한다.
								</div>
								<div class="clear"></div>
							</div>

							<div class="contentbox_div011">
								<div class="txt_Q div_margin fl">Q :</div>
								<div class="fb fl txt_pad4">기업진단 보고서를 제출받은 경우 실질자본금 확인절차는?</div>
								<div class="clear"></div>
							</div>
							<div class="contentbox_div012">
								<div class="txt_A div_margin fl">A :</div>
								<div class="fl txt_pad5 txt_hit">
									진단자에 대해 진단조서 및 관련 증빙자료를 제출하도록 해 진단보고서상 자산의 실재성 및 적정성 여부를 판단한다.
									<br />
									이때 관련 증빙자료를 요구하는 자산은 건설업 관리지침 제3장 제3항에서 정한 부실 혐의 자산 등을 말한다.
									<br />
								</div>
								<div class="clear"></div>
							</div> -->
							
							<div class="info_cont cont_03">
			                	<ul class="infor_area">
			                    	<li class="txt_q"><div>부실자산 여부에 대해 소명해야 하는 '기타 부실 우려가 있다고 인정되는 자산'의 범위는?</div></li>
			                    	<li class="txt_a"><div>⊙ 실재하지 않거나 출처가 불분명한 국공채·예금·현금<br />⊙ 법인세법상 특수관계자에 대한 채권(질권설정)<br />⊙ 실재성 또는 과대 계상(임차보증금, 회원권, 상호주식, 장기투자증권 등) 여부를 확인할 필요가 있다고 인정되는 경우다.</div></li>
			                    	<li class="txt_q"><div>자산의 실재성 또는 과대 계상 여부에 대한 검토가 필요할 때 확인 서류 및 방법은?</div></li>
			                    	<li class="txt_a"><div>공채의 경우 현물매입증명은 법인명의 예금계좌에서 취득대금이 지출된 사실이 있고, 취득자금의 출처가 명확해야 한다. 또한 금융기관에 대한 송금내역 및 보관증이나 실물조사 등을 통해 실제 확인할 수 있다. 이때 자금출처 등이 불분명하면 부실자산으로 차감된다. 이때 증권회사 등 금융기관의 연말잔고증명 확인은 위에서 설명한 것과 같다.<br /><br />예금은 결산일 현재 예금잔액증명서로 1차 대조하고 결산일 전후에 걸친 30일간의 은행거래실적 증명서로 입출금 내역을 확인하되 그 내역까지 명확한 때에 한해 인정한다. 단 결산일 전후에 걸친 30일은 이 기간의 예금 평균 잔액을 의미하는 것이 아니며 결산서상의 예금액이 결산일 전후에 걸쳐 30일 이상 유지된 때는 소명이 필요없다.<br /><br />현금은 현금출납장과 관련 증빙자료를 통해 현금의 실재 여부를 확인하되 자산 총계의 100분의 2 초과금액은 부실자산으로 차감 처리한다.<br /><br />이 밖에 주주와 임직원들이 30% 이상 출자한 법인, 회사가 50% 이상 출자한 다른 법인에 대한 것도 차감한다.</div></li>
			                    	<li class="txt_q"><div>기업진단 보고서를 제출받은 경우 실질자본금 확인절차는?</div></li>
			                    	<li class="txt_a last"><div>진단자에 대해 진단조서 및 관련 증빙자료를 제출하도록 해 진단보고서상 자산의 실재성 및 적정성 여부를 판단한다. 이때 관련 증빙자료를 요구하는 자산은 건설업 관리지침 제3장 제3항에서 정한 부실 혐의 자산 등을 말한다.</div></li>
			                    </ul>
			                </div>

						</div>

					</div>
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