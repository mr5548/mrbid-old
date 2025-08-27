<%
 /**
  * @File Name : category_02.jsp
  * @Description : 부가서비스_경영상태평균비율표_2011년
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

			<!-- <div class="Sub_body015 fr">부가서비스 &gt; 경영상태평균비율표 &gt; 2011년</div>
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
						    <li><a href="/front/addition/category_06.do?tab=2016"><span>2016년</span></a></li>
						    <li><a class="m_left" href="/front/addition/category_06.do?tab=2015"><span>2015년</span></a></li>
						    <li><a class="m_left" href="/front/addition/category_06.do?tab=2014"><span>2014년</span></a></li>
							<li><a class="m_left" href="/front/addition/category_06.do?tab=2013"><span>2013년</span></a></li>
							<li><a class="m_left" href="/front/addition/category_01.do"><span>2012년</span></a></li>
							<li class="current"><a class="m_left" href="/front/addition/category_02.do"><span>2011년</span></a></li>
							<!-- <li><a href="/front/addition/category_03.do"><span>2010년</span></a></li> -->
							<!-- <li><a href="/front/addition/category_04.do"><span>2009년</span></a></li> -->
							<li><a class="m_left" href="/front/addition/category_05.do"><span>업종별 평균비율의 의미 및 적용기간</span></a></li>
						</ul>
					</div>
					<div class="clear"></div>
					<!--[Tab end]-->

					<!--[Txt]-->
					<!-- <div class="div_margin9"> -->
					<div class="add_box">
					
						<div class="add_area area_2">

						<!-- <div class="content_ico_div5">
							 2011년도말 기준 종합건설업등 경영상태 평균비율 공고
						</div> -->
						<p class="s_tit">2011년도말 기준 종합건설업등 경영상태 평균비율 공고</p>
						
						<!-- <div class="txt_pad4 div_margin13 div_margin11"> -->
						<div class="txt_pad4 div_margin11">
							<table width="100%" class="table08 tb_08">
								<colgroup>
									<col style="width:auto;"/>
									<col style="width:auto;"/>
									<col style="width:auto;"/>
									<col style="width:auto;"/>
									<col style="width:auto;"/>
									<col style="width:auto;"/>
									<col style="width:auto;"/>
									<col style="width:auto;"/>
								</colgroup>

								<thead>
									<tr>
										<th scope="col">구 분</th>
										<th scope="col">실내건축</th>
										<th scope="col">토 공</th>
										<th scope="col">미장방수ㆍ조적</th>
										<th scope="col">석 공</th>
										<th scope="col">도 장</th>
										<th scope="col">비 계</th>
										<th scope="col">금속구조물ㆍ창호</th>
									</tr>
								</thead>

								<tbody>
									<tr>
										<td>부채비율</td>
										<td>94.69%</td>
										<td>86.87%</td>
										<td>105.57%</td>
										<td>83.06%</td>
										<td>92.62%</td>
										<td>100.56%</td>
										<td>84.59%</td>
									</tr>
									<tr>
										<td>유동비율</td>
										<td>126.13%</td>
										<td>153.46%</td>
										<td>116.85%</td>
										<td>125.21%</td>
										<td>131.94%</td>
										<td>125.36%</td>
										<td>141.78%</td>
									</tr>
								</tbody>

							</table>
						</div>

						<!-- <div class="txt_pad4 div_margin13 div_margin11"> -->
						<div class="txt_pad4 div_margin11">
							<table width="100%" class="table08 tb_08">
								<colgroup>
									<col style="width:auto;"/>
									<col style="width:auto;"/>
									<col style="width:auto;"/>
									<col style="width:auto;"/>
									<col style="width:auto;"/>
									<col style="width:auto;"/>
									<col style="width:auto;"/>
									<col style="width:auto;"/>
								</colgroup>

								<thead>
									<tr>
										<th scope="col">구 분</th>
										<th scope="col">지붕판금ㆍ건축물조립</th>
										<th scope="col">철근콘크리트</th>
										<th scope="col">상하수도</th>
										<th scope="col">보 링</th>
										<th scope="col">철도궤도</th>
										<th scope="col">포 장</th>
										<th scope="col">수 중</th>
									</tr>
								</thead>

								<tbody>
									<tr>
										<td>부채비율</td>
										<td>162.38%</td>
										<td>77.22%</td>
										<td>81.45%</td>
										<td>157.37%</td>
										<td>145.05%</td>
										<td>97.31%</td>
										<td>97.66%</td>
									</tr>
									<tr>
										<td>유동비율</td>
										<td>99.79%</td>
										<td>168.74%</td>
										<td>153.59%</td>
										<td>123.68%</td>
										<td>142.80%</td>
										<td>151.45%</td>
										<td>143.08%</td>
									</tr>
								</tbody>

							</table>
						</div>

						<!-- <div class="txt_pad4 div_margin13 div_margin11"> -->
						<div class="txt_pad4 div_margin11">
							<table width="100%" class="table08 tb_08">
								<colgroup>
									<col style="width:auto;"/>
									<col style="width:auto;"/>
									<col style="width:auto;"/>
									<col style="width:auto;"/>
									<col style="width:auto;"/>
									<col style="width:auto;"/>
									<col style="width:auto;"/>
									<col style="width:auto;"/>
								</colgroup>

								<thead>
									<tr>
										<th scope="col">구 분</th>
										<th scope="col">조경식재</th>
										<th scope="col">조경시설</th>
										<th scope="col">강구조물</th>
										<th scope="col">철강재</th>
										<th scope="col">삭 도</th>
										<th scope="col">준 설</th>
										<th scope="col">승강기</th>
									</tr>
								</thead>

								<tbody>
									<tr>
										<td>부채비율</td>
										<td>110.26%</td>
										<td>73.16%</td>
										<td>134.30%</td>
										<td>153.04%</td>
										<td>194.23%</td>
										<td>143.83%</td>
										<td>99.19%</td>
									</tr>
									<tr>
										<td>유동비율</td>
										<td>151.14%</td>
										<td>160.12%</td>
										<td>110.32%</td>
										<td>112.64%</td>
										<td>89.51%</td>
										<td>146.80%</td>
										<td>182.62%</td>
									</tr>
								</tbody>

							</table>
						</div>

						<!-- <div class="txt_pad4 div_margin13 div_margin11"> -->
						<div class="txt_pad4 div_margin11">
							<table width="100%" class="table08 tb_08">
								<colgroup>
									<col style="width:auto;"/>
									<col style="width:auto;"/>
									<col style="width:auto;"/>
									<col style="width:auto;"/>
									<col style="width:auto;"/>
									<col style="width:auto;"/>
									<col style="width:auto;"/>
									<col style="width:auto;"/>
									<col style="width:auto;"/>
								</colgroup>

								<thead>
									<tr>
										<th scope="col">구 분</th>
										<th scope="col">일반건설업</th>
										<th scope="col">전 기</th>
										<th scope="col">소 방</th>
										<th scope="col">통 신</th>
										<th scope="col">기계설비</th>
										<th scope="col">가스공사업</th>
										<th scope="col">시설물</th>
										<th scope="col">지하수</th>
									</tr>
								</thead>

								<tbody>
									<tr>
										<td>부채비율</td>
										<td>150.14%</td>
										<td>168.64%</td>
										<td>162.77%</td>
										<td>147.20%</td>
										<td>127.53%</td>
										<td>175.11%</td>
										<td>78.31%</td>
										<td>2.6%</td>
									</tr>
									<tr>
										<td>유동비율</td>
										<td>133.67%</td>
										<td>131.58%</td>
										<td>134.65%</td>
										<td>132.09%</td>
										<td>130.88%</td>
										<td>129.88%</td>
										<td>200.54%</td>
										<td>200.30%</td>
									</tr>
								</tbody>

							</table>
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
	<jsp:include page="/WEB-INF/jsp/common/layout/includeFrontFooter.jsp" />			
	<!--[Copyright end]-->

</div>


</body>
</html>