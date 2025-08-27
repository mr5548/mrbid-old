<%
 /**
  * @File Name : category_03.jsp
  * @Description : 부가서비스_경영상태평균비율표_2010년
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


<div class="Layout01">

	<!--[Top]-->
	<jsp:include page="/WEB-INF/jsp/common/layout/includeFrontTop.jsp" >
		<jsp:param name="menuid" value="${menuid}"/>
	</jsp:include>			
	<!--[Top End]-->

	<!--[Content]-->
	<div class="Middle">

		<div class="Sub_body01"></div>
		<div class="Sub_body03">

			<!--[Left]--> 
				<jsp:include page="/WEB-INF/jsp/common/layout/includeFrontLnb.jsp" >
					<jsp:param name="menuid" value="${menuid}"/>
				</jsp:include>			
			<!--[Left end]-->

			<!--[Body]-->
			<div class="fl Sub_body_cont">

			<div class="Sub_body015 fr">부가서비스 &gt; 경영상태평균비율표 &gt; 2010년</div>
				<div class="clear"></div>
			
			<%-- <!--[menu navi]-->
				<jsp:include url="/WEB-INF/jsp/include/frontNavi.jsp">
					<jsp:param name="menuid" value="${menuid}"/>
				</jsp:include>			
			<!--[menu navi end]--> --%>

				<!--[Content]-->
				<div class="txt_pad4">

					<!--[Tab]-->
					<div class="tabs03">
						<ul>
						    <li><a href="/front/addition/category_06.do?tab=2015"><span>2015년</span></a></li>
							<li><a href="/front/addition/category_06.do?tab=2014"><span>2014년</span></a></li>
							<li><a href="/front/addition/category_06.do?tab=2013"><span>2013년</span></a></li>
							<li><a href="/front/addition/category_01.do"><span>2012년</span></a></li>
							<li><a href="/front/addition/category_02.do"><span>2011년</span></a></li>
							<li class="current"><a href="/front/addition/category_03.do"><span>2010년</span></a></li>
							<!-- <li><a href="/front/addition/category_04.do"><span>2009년</span></a></li> -->
							<li><a href="/front/addition/category_05.do"><span>업종별 평균비율의 의미 및 적용기간</span></a></li>
						</ul>
					</div>
					<div class="clear"></div>
					<!--[Tab end]-->

					<!--[Txt]-->
					<div class="div_margin9">

						<div class="content_ico_div5">
							 2010년도말 기준 전문건설업종 경영상태 평균비율
						</div>
						<div class="txt_pad4 div_margin13 div_margin11">
							<table width="100%" class="table08">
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
										<td>97.44%</td>
										<td>87.27%</td>
										<td>92.99%</td>
										<td>73.83%</td>
										<td>75.05%</td>
										<td>94.00%</td>
										<td>84.37%</td>
									</tr>
									<tr>
										<td>유동비율</td>
										<td>121.66%</td>
										<td>164.33%</td>
										<td>119.10%</td>
										<td>149.65%</td>
										<td>140.51%</td>
										<td>123.71%</td>
										<td>143.46%</td>
									</tr>
									<tr>
										<td>자산회전율</td>
										<td>1.14회</td>
										<td>1.35회</td>
										<td>1.15회</td>
										<td>0.96회</td>
										<td>1.07회</td>
										<td>1.20회</td>
										<td>1.13회</td>
									</tr>
								</tbody>

							</table>
						</div>

						<div class="txt_pad4 div_margin13 div_margin11">
							<table width="100%" class="table08">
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
										<th scope="col">철 콘</th>
										<th scope="col">상하수도</th>
										<th scope="col">보 링</th>
										<th scope="col">도궤도</th>
										<th scope="col">포 장</th>
										<th scope="col">수 중</th>
									</tr>
								</thead>

								<tbody>
									<tr>
										<td>부채비율</td>
										<td>153.57%</td>
										<td>77.80%</td>
										<td>75.98%</td>
										<td>148.02%</td>
										<td>118.24%</td>
										<td>102.54%</td>
										<td>123.07%</td>
									</tr>
									<tr>
										<td>유동비율</td>
										<td>100.58%</td>
										<td>184.72%</td>
										<td>195.70%</td>
										<td>135.28%</td>
										<td>143.40%</td>
										<td>140.98%</td>
										<td>137.94%</td>
									</tr>
									<tr>
										<td>자산회전율</td>
										<td>1.14회</td>
										<td>1.29회</td>
										<td>1.47회</td>
										<td>1.75회</td>
										<td>1.81회</td>
										<td>1.46회</td>
										<td>2.02회</td>
									</tr>
								</tbody>

							</table>
						</div>

						<div class="txt_pad4 div_margin13 div_margin11">
							<table width="100%" class="table08">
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
										<td>117.62%</td>
										<td>70.77%</td>
										<td>119.83%</td>
										<td>149.88%</td>
										<td>129.72%</td>
										<td>154.71%</td>
										<td>93.64%</td>
									</tr>
									<tr>
										<td>유동비율</td>
										<td>158.11%</td>
										<td>151.95%</td>
										<td>124.81%</td>
										<td>106.85%</td>
										<td>78.50%</td>
										<td>129.08%</td>
										<td>157.72%</td>
									</tr>
									<tr>
										<td>자산회전율</td>
										<td>0.70회</td>
										<td>0.88회</td>
										<td>1.19회</td>
										<td>0.81회</td>
										<td>1.25회</td>
										<td>0.82회</td>
										<td>0.74회</td>
									</tr>
									<tr>
										<td>건설부문<br />기술개발<br />투자비율</td>
										<td>-</td>
										<td>-</td>
										<td>-</td>
										<td>4.12%</td>
										<td>-</td>
										<td>5.12%</td>
										<td>-</td>
									</tr>
								</tbody>

							</table>
						</div>

						<div class="div_margin13 contentbox_div05_02">
							 경영상태 적용일자 : 2011. 07. 01일.
						</div>
						<div class="div_margin13 contentbox_div05_02">
							 공사실적 적용일자 : 2011. 07. 01일.
						</div>

						<br /><br /><br />

						<div class="content_ico_div5">
							 2010년도말 기준 경영상태 평균비율
						</div>
						<div class="txt_pad4 div_margin13 div_margin11">
							<table width="100%" class="table08">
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
										<th scope="col">전기공사업</th>
										<th scope="col">소방공사업</th>
										<th scope="col">정보통신업</th>
										<th scope="col">기계설비</th>
										<th scope="col">가스시공업</th>
										<th scope="col">시설물</th>
										<th scope="col">지하수</th>
									</tr>
								</thead>

								<tbody>
									<tr>
										<td>부채비율</td>
										<td>145.12%</td>
										<td>168.55%</td>
										<td>153.03%</td>
										<td>150.93%</td>
										<td>115.09%</td>
										<td>171.33%</td>
										<td>146.22%</td>
										<td>116.20%</td>
									</tr>
									<tr>
										<td>유동비율</td>
										<td>132.81%</td>
										<td>130.89%</td>
										<td>122.83%</td>
										<td>129.85%</td>
										<td>147.19%</td>
										<td>120.59%</td>
										<td>130.73%</td>
										<td>203.50%</td>
									</tr>
									<tr>
										<td>자산회전율</td>
										<td>0.83회</td>
										<td>0.88회</td>
										<td>0.86회</td>
										<td>1.38회</td>
										<td>1.63회</td>
										<td>0.84회</td>
										<td>0.93회</td>
										<td>-</td>
									</tr>
								</tbody>

							</table>
						</div>

						<div class="div_margin13 contentbox_div05_02">
							 경영상태 적용일자 : 2011. 07. 01일 (정보통신공사업 2011. 06. 30일)
						</div>
						<div class="div_margin13 contentbox_div05_02">
							  공사실적 적용일자 : 2011. 06. 01일(정보통신공사업 2011. 06. 30일, 전기공사업 2011. 07. 01일)
						</div>

					</div>
					<!--[Txt end]-->

				</div>
				<!--[Content end]-->

			</div>
			<!--[Body end]-->
			<div class="clear"></div>

		</div>
		<div class="Sub_body02"></div>
	</div>
	<!--[Content End]-->


	<!--[Copyright]-->
	<jsp:include page="/WEB-INF/jsp/common/layout/includeFrontFooter.jsp" />			
	<!--[Copyright end]-->

</div>


</body>
</html>