<%
 /**
  * @File Name : category_05.jsp
  * @Description : 부가서비스_경영상태평균비율표_업종별 평균비율의 의미 및 적용기간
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

<c:set var="menuid" value="007007" />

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
            	<p>Home&nbsp;&nbsp;>&nbsp;&nbsp;부가서비스&nbsp;&nbsp;>&nbsp;&nbsp;경영상태비율표</p>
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

			<!-- <div class="Sub_body015 fr">부가서비스 &gt; 경영상태평균비율표 &gt; 업종별 평균비율의 의미 및 적용기간</div>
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
					<div class="tabs03 new_tab tab_06 div_margin11">
						<ul>
						    <li><a href="/front/addition/category_06.do?tab=2018"><span>2018년</span></a></li>
						    <li><a class="m_left" href="/front/addition/category_06.do?tab=2017"><span>2017년</span></a></li>
						    <li><a class="m_left" href="/front/addition/category_06.do?tab=2016"><span>2016년</span></a></li>
						    <li><a class="m_left" href="/front/addition/category_06.do?tab=2015"><span>2015년</span></a></li>
						    <li><a class="m_left" href="/front/addition/category_06.do?tab=2014"><span>2014년</span></a></li>
							<li><a class="m_left" href="/front/addition/category_06.do?tab=2013"><span>2013년</span></a></li>
							<!--<li><a class="m_left" href="/front/addition/category_01.do"><span>2012년</span></a></li>
							<li><a class="m_left" href="/front/addition/category_02.do"><span>2011년</span></a></li>
							 <li><a href="/front/addition/category_03.do"><span>2010년</span></a></li> -->
							<!-- <li><a href="/front/addition/category_04.do"><span>2009년</span></a></li> -->
							<li class="current"><a class="m_left" href="/front/addition/category_05.do"><span>업종별 평균비율의 의미 및 적용기간</span></a></li>
						</ul>
					</div>
					<div class="clear"></div>
					<!--[Tab end]-->

					<!--[Txt]-->
					<!-- <div class="div_margin9"> -->
					<div class="add_box">
					
						<div class="add_area area_2">

						<!-- <div class="content_ico_div5">
							업종별 평균비율의 의미 및 적용기간
						</div> -->
						<p class="s_tit">업종별 평균비율의 의미 및 적용기간</p>

						<!-- <div class="txt_pad4 div_margin13 div_margin11">
							시설공사 적격심사경영상태 평가의 적용은 매년도말 기준으로 전문건설업 업종별 경영상태 평균비율이 발효됨에 따라 매년 7월초부터 "경영상태 등의 확인서"발급을 통하여 확인이 가능하다.
						</div> -->
						<span>시설공사 적격심사경영상태 평가의 적용은 매년도말 기준으로 전문건설업 업종별 경영상태 평균비율이 발효됨에 따라 매년 7월초부터 "경영상태 등의 확인서"발급을 통하여 확인이 가능하다.</span><br />

						<!-- <div class="txt_pad4 div_margin13"> -->
						<div class="txt_pad4 div_margin11">
							<table width="100%" class="table08 tb_08">
								<colgroup>
									<col style="width:auto;"/>
									<col style="width:auto;"/>
									<col style="width:auto;"/>
								</colgroup>

								<thead>
									<tr>
										<th scope="col">업종별</th>
										<th scope="col">적용기간</th>
										<th scope="col">비 고</th>
									</tr>
								</thead>

								<tbody>
									<tr>
										<td>일반건설업</td>
										<td>매년 06/01</td>
										<td>일괄입찰 및 대안입찰은 입찰서 제출마감일 전일분부터 적용(매년 07/01)</td>
									</tr>
									<tr>
										<td>전문건설업</td>
										<td>매년 07/01</td>
										<td>단, 승강기/시설물유지/철강재/삭도/준설공사업은 매년 06/01 입찰공고분부터 적용</td>
									</tr>
									<tr>
										<td>전기공사업</td>
										<td>매년 07/25</td>
										<td></td>
									</tr>
									<tr>
										<td>소방시설공사업</td>
										<td>매년 08/01</td>
										<td>매년도 경영상태 등의 확인서 발급개시일부터 적용</td>
									</tr>
									<tr>
										<td>정보통신공사업</td>
										<td>매년 07/01</td>
										<td></td>
									</tr>
									<tr>
										<td>기계설비공사업 및 가스시설공사업</td>
										<td>매년 07/01</td>
										<td>단, 가스시설공사업(1종)은 매년 06/01 입찰공고분부터 적용</td>
									</tr>
								</tbody>

							</table>

							<br /><!-- <br /> -->

							업종별 평균비율의 경우 각각의 업종별 입찰 공고 분부터 기 적용함 / 비고란 내용 참조.
						</div>
						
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