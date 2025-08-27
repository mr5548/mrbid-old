<%
 /**
  * @File Name : periodic_03.jsp
  * @Description : 부가서비스_주기적신고_등록기준 미달 건설사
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

<c:set var="menuid" value="007014" />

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
            	<p>Home&nbsp;&nbsp;>&nbsp;&nbsp;부가서비스&nbsp;&nbsp;>&nbsp;&nbsp;주기적신고</p>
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

			<!-- <div class="Sub_body015 fr">부가서비스 &gt; 주기적신고 &gt; 등록기준 미달 건설사</div>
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
					<div class="tabs03 new_tab tab_04 div_margin11">
						<ul>
							<li><a href="/front/addition/periodic_01.do"><span>관리지침 주요 개정</span></a></li>
							<li><a class="center" href="/front/addition/periodic_02.do"><span>주기적신고처리개정안</span></a></li>
							<li class="current"><a href="/front/addition/periodic_03.do"><span>등록기준 미달 건설사</span></a></li>
							<li><a class="m_left" href="/front/addition/periodic_04.do"><span>주기적신고</span></a></li>
						</ul>
					</div>
					<div class="clear"></div>
					<!--[Tab end]-->

					<!--[Txt]-->
					<!-- <div class="div_margin9">

						<p class="hed_tit div_margin11 fl">
							등록기준 미달 건설사 촘촘히 가려낸다
						</p>
						<p class="fr">
							작성일 : 2009-10-08 오후 6:50:08 
						</p>
						<div class="clear"></div>

						<div class="hed_tit2 div_margin11">
							자본금 요건 충족 업체까지 올해부터 조사대상 확대키로
						</div>

						<div class="div_margin11" style="line-height:18px;">
							등록기준 미달 건설사에 대한 정부의 올해 조사강도가 강화된다.  
							<br /><br />
							<span style="font-weight:bold; color:#F00;">그동안 법정 자본금 미달 건설사만 조사했지만 이번에는 자본금을 충족한 건설사까지 조사대상이 확대되기 때문이다.</span> 
							<br />
							국토해양부는 부실건설사에 대한 정부 차원의 지속적 퇴출노력에도 불구, 건설사 숫자가 계속 늘어남에 따라 올해 조사에서 이를 포함한 다양한 방안을 새로 도입할 계획이라고 8일 밝혔다.
							<br />
							국토부는 등록기준 미달로 인한 처분비율(작년 처분건수의 25%)이 가장 높은 자본금 충족 여부 조사 때 금액미달 건설사에 더해 <span style="font-weight:bold; color:#F00;">자본금을 충족한 건설사까지 조사할 방침이다.</span>
							<br /><br />
							건설산업기본법상 건설업종을 등록, 유지하기 위한 최소 자본금 요건은 토목건축·산업환경설비공사업 12억원, 토목·조경공사업 7억원, 건축공사업 5억원이고 전문공사업은 2억~3억원(철강재설치·준설공사업은 10억원)이다.
							<br /><br />
							토목건축공사업체라면 지금까지 법정자본금인 12억원에 미달되는 건설사만 조사했지만 올해 조사 때는 이를 20~30% 초과하는, 즉 15억원 내외 자본금을 갖춘 건설사까지 함께 조사하는 방식을 활용하는 게 국토부 계획이다.
							<br /><br />
							국토부는 세무서 제출자료 등을 총동원해 자본금 허위충족 건설사를 가려내는 한편 보증가능금액확인서, 기술자 요건 등의 위반 여부도 새로운 아이디어를 활용해 중점 조사한다. 
							<br /><br />
							이런 조사방침에 따라 올해 각 협회별로 제출된 시공능력평가용 제출자료를 토대로 착수된 등록기준 미달 건설사의 처분숫자도 올해 4월 처분(8090개사 퇴출)을 능가할 것으로 국토부는 내다봤다.  
							<br /><br />
							국토부 관계자는 "부실건설사, 페이퍼컴퍼니 퇴출만이 견실한 건설업체를 육성하고 산업을 발전시키는 길"이라며 "자본금 조사대상을 단계적으로 더 넓혀가는 것은 물론 다른 기법까지 총동원해 부실업체를 근절 할 것"이라고 말했다.
							<br /><br />
							올해 시행될 등록기준 조사 결과는 1차 의심업체 선별 후 내년 2월까지 서류 및 방문조사 등을 거쳐 내년 3~4월 퇴출대상을 확정해 각 지방자치단체에 통보, 처분을 내릴 예정이다.
						</div>

						<p class="fr">
							[출처 건설경제]
						</p>
						<div class="clear"></div>

					</div> -->
					
					<div class="top_box">
		                <div class="add_box add_st">
		                    <p class="tit txt_c">등록기준 미달 건설사 촘촘히 가려낸다</p>
		                    <b>작성일 : 2009-10-08 오후 6:50:08</b>
		                    <div class="add_area area_2">
		                        <span><strong>자본금 요건 충족 업체까지 올해부터 조사대상 확대키로</strong><br />등록기준 미달 건설사에 대한 정부의 올해 조사강도가 강화된다.</span>
		                        <span><strong>그동안 법정 자본금 미달 건설사만 조사했지만 이번에는 자본금을 충족한 건설사까지 조사대상이 확대되기 때문이다.</strong></span>
		                        <span>국토해양부는 부실건설사에 대한 정부 차원의 지속적 퇴출노력에도 불구, 건설사 숫자가 계속 늘어남에 따라 올해 조사에서 이를 포함한 다양한 방안을 새로 도입할 계획이라고 8일 밝혔다.</span>
		                        <span>국토부는 등록기준 미달로 인한 처분비율(작년 처분건수의 25%)이 가장 높은 자본금 충족 여부 조사 때 금액미달 건설사에 더해 <strong>자본금을 충족한 건설사까지 조사할 방침이다.</strong></span>
		                        <span>건설산업기본법상 건설업종을 등록, 유지하기 위한 최소 자본금 요건은 토목건축·산업환경설비공사업 12억원, 토목·조경공사업 7억원, 건축공사업 5억원이고 전문공사업은 2억~3억원(철강재설치·준설공사업은 10억원)이다.</span>
		                        <span>토목건축공사업체라면 지금까지 법정자본금인 12억원에 미달되는 건설사만 조사했지만 올해 조사 때는 이를 20~30% 초과하는, 즉 15억원 내외 자본금을 갖춘 건설사까지 함께 조사하는 방식을 활용하는 게 국토부 계획이다.</span><br />
		                        <span>국토부는 세무서 제출자료 등을 총동원해 자본금 허위충족 건설사를 가려내는 한편 보증가능금액확인서, 기술자 요건 등의 위반 여부도 새로운 아이디어를 활용해 중점 조사한다.</span>
		                        <span>이런 조사방침에 따라 올해 각 협회별로 제출된 시공능력평가용 제출자료를 토대로 착수된 등록기준 미달 건설사의 처분숫자도 올해 4월 처분(8090개사 퇴출)을 능가할 것으로 국토부는 내다봤다.</span>
		                        <span>국토부 관계자는 "부실건설사, 페이퍼컴퍼니 퇴출만이 견실한 건설업체를 육성하고 산업을 발전시키는 길"이라며 "자본금 조사대상을 단계적으로 더 넓혀가는 것은 물론 다른 기법까지 총동원해 부실업체를 근절 할 것"이라고 말했다.</span>
		                        <span>올해 시행될 등록기준 조사 결과는 1차 의심업체 선별 후 내년 2월까지 서류 및 방문조사 등을 거쳐 내년 3~4월 퇴출대상을 확정해 각 지방자치단체에 통보, 처분을 내릴 예정이다.</span><br />
								<b>[출처 건설경제]</b>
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