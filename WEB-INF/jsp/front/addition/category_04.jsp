<%
 /**
  * @File Name : category_04.jsp
  * @Description : 부가서비스_경영상태평균비율표_2009년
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

			<div class="Sub_body015 fr">부가서비스 &gt; 경영상태평균비율표 &gt; 2009년</div>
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
						    <li><a href="/front/addition/category_06.do?tab=2014"><span>2014년</span></a></li>
							<li><a href="/front/addition/category_06.do?tab=2013"><span>2013년</span></a></li>
							<li><a href="/front/addition/category_01.do"><span>2012년</span></a></li>
							<li><a href="/front/addition/category_02.do"><span>2011년</span></a></li>
							<li><a href="/front/addition/category_03.do"><span>2010년</span></a></li>
							<li class="current"><a href="/front/addition/category_04.do"><span>2009년</span></a></li>
							<li><a href="/front/addition/category_05.do"><span>업종별 평균비율의 의미 및 적용기간</span></a></li>
						</ul>
					</div>
					<div class="clear"></div>
					<!--[Tab end]-->

					<!--[Txt]-->
					<div class="div_margin9">

						<div class="content_ico_div5">
							 2009년도말 기준 일반건설업종 경영상태 평균비율
						</div>
						<div class="txt_pad4 div_margin13 div_margin11">
							<table width="100%" class="table08">
								<colgroup>
									<col style="width:auto;"/>
									<col style="width:auto;"/>
									<col style="width:auto;"/>
									<col style="width:auto;"/>
									<col style="width:auto;"/>
								</colgroup>

								<thead>
									<tr>
										<th scope="col">부채비율</th>
										<th scope="col">유동비율</th>
										<th scope="col">차입금의존도</th>
										<th scope="col">영업이익대비<br />이자보상배율</th>
										<th scope="col">매출액영업<br />이익율</th>
									</tr>
								</thead>

								<tbody>
									<tr>
										<td>171.68%</td>
										<td>130.13%</td>
										<td>23.1%</td>
										<td>2.93배</td>
										<td>5.08%</td>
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
								</colgroup>

								<thead>
									<tr>
										<th scope="col">매출액순이익율</th>
										<th scope="col">총자산순이익율</th>
										<th scope="col">총자산대비<br />영업현금흐름비율</th>
										<th scope="col">최근년도<br />자산회전율</th>
										<th scope="col">건설기술개발<br />투자비율</th>
									</tr>
								</thead>

								<tbody>
									<tr>
										<td>171.68%</td>
										<td>130.13%</td>
										<td>23.1%</td>
										<td>2.93배</td>
										<td>5.08%</td>
									</tr>
								</tbody>

							</table>
						</div>

						<div class="div_margin13 contentbox_div05_02">
							  적용일자 : 2010. 7. 1 입찰공고분부터 적용
						</div>
						<div class="div_margin13 contentbox_div05_02">
							  3(5)년 실적 : 2010. 6. 1. 입찰공고분부터 적용
						</div>

						<br /><br /><br />

						<div class="content_ico_div5">
							전문건설업종 경영상태 평균비율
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
										<td>102.78%</td>
										<td>79.88%</td>
										<td>95.04%</td>
										<td>59.64%</td>
										<td>61.17%</td>
										<td>110.34%</td>
										<td>92.23%</td>
									</tr>
									<tr>
										<td>유동비율</td>
										<td>139.48%</td>
										<td>189.92%</td>
										<td>115.10%</td>
										<td>231.54%</td>
										<td>220.39%</td>
										<td>121.85%</td>
										<td>143.71%</td>
									</tr>
									<tr>
										<td>자산회전율</td>
										<td>1.18회</td>
										<td>1.43회</td>
										<td>1.13회</td>
										<td>1.13회</td>
										<td>0.99회</td>
										<td>1.30회</td>
										<td>1.17회</td>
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
										<th scope="col">철도궤도</th>
										<th scope="col">포 장</th>
										<th scope="col">수 중</th>
									</tr>
								</thead>

								<tbody>
									<tr>
										<td>부채비율</td>
										<td>156.40%</td>
										<td>75.06%</td>
										<td>64.49%</td>
										<td>137.93%</td>
										<td>108.73%</td>
										<td>81.67%</td>
										<td>117.70%</td>
									</tr>
									<tr>
										<td>유동비율</td>
										<td>86.29%</td>
										<td>205.26%</td>
										<td>240.94%</td>
										<td>144.47%</td>
										<td>164.42%</td>
										<td>203.50%</td>
										<td>134.72%</td>
									</tr>
									<tr>
										<td>자산회전율</td>
										<td>1.05회</td>
										<td>1.41회</td>
										<td>1.49회</td>
										<td>1.76회</td>
										<td>1.78회</td>
										<td>1.55회</td>
										<td>1.90회</td>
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
										<th scope="col">철도궤도</th>
										<th scope="col">포 장</th>
										<th scope="col">수 중</th>
									</tr>
								</thead>

								<tbody>
									<tr>
										<td>부채비율</td>
										<td>121.05%</td>
										<td>79.99%</td>
										<td>140.89%</td>
										<td>215.59%</td>
										<td>141.71%</td>
										<td>205.28%</td>
										<td>119.59%</td>
									</tr>
									<tr>
										<td>유동비율</td>
										<td>188.64%</td>
										<td>153.33%</td>
										<td>113.54%</td>
										<td>106.81%</td>
										<td>69.51%</td>
										<td>129.08%</td>
										<td>135.71%</td>
									</tr>
									<tr>
										<td>자산회전율</td>
										<td>0.87회</td>
										<td>0.87회</td>
										<td>0.83회</td>
										<td>0.88회</td>
										<td>1.14회</td>
										<td>0.80회</td>
										<td>0.80회</td>
									</tr>
									<tr>
										<td>건설부문<br />기술개발<br />투자비율</td>
										<td>-</td>
										<td>-</td>
										<td>-</td>
										<td>0.81%</td>
										<td>-</td>
										<td>1.10%</td>
										<td>-</td>
									</tr>
								</tbody>

							</table>
						</div>

						<div class="div_margin13 contentbox_div05_02">
							적용일자 : 2010. 7. 1. 입찰공고분부터 적용.
						</div>
						<div class="div_margin13 contentbox_div05_02">
							3(5)년 실적 : 2010. 7. 1. 입찰공고분부터 적용.(시설물유지관리업은 6월1일 입찰공고분부터 적용)
						</div>

						<br /><br /><br />

						<div class="content_ico_div5">
							기계설비공사업 및 가스시설시공업종 경영상태 평균비율
						</div>
						<div class="txt_pad4 div_margin13 div_margin11">
							<table width="100%" class="table08">
								<colgroup>
									<col style="width:auto;"/>
									<col style="width:auto;"/>
									<col style="width:auto;"/>
									<col style="width:auto;"/>
								</colgroup>

								<thead>
									<tr>
										<th scope="col">구 분</th>
										<th scope="col">부채비율</th>
										<th scope="col">유동비율</th>
										<th scope="col">자산회전율</th>
									</tr>
								</thead>

								<tbody>
									<tr>
										<td>기계설비공사업</td>
										<td>110.04%</td>
										<td>89.88%</td>
										<td>1.42회</td>
									</tr>
									<tr>
										<td>가스시설공사업</td>
										<td>191.67%</td>
										<td>118.90%</td>
										<td>0.85회</td>
									</tr>
								</tbody>

							</table>
						</div>

						<div class="div_margin13 contentbox_div05_02">
							적용일자 : 2010. 7. 1 입찰공고분부터 적용
						</div>
						<div class="div_margin13 contentbox_div05_02">
							3(5)년 실적 : 2010. 6. 1. 입찰공고분부터 적용
						</div>

						<br /><br /><br />

						<div class="content_ico_div5">
							전기공사업종 경영상태 평균비율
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
								</colgroup>

								<thead>
									<tr>
										<th scope="col">부채비율</th>
										<th scope="col">유동비율</th>
										<th scope="col">매출액<br />순 이익율</th>
										<th scope="col">자산회전율</th>
										<th scope="col">매출액영업<br />이익율</th>
										<th scope="col">영업이익대비<br />이자보상배율</th>
										<th scope="col">총자산순이익율</th>
									</tr>
								</thead>

								<tbody>
									<tr>
										<td>166.61%</td>
										<td>132.21%</td>
										<td>3.10%</td>
										<td>0.65회</td>
										<td>3.57%</td>
										<td>2.77배</td>
										<td>2.00%</td>
									</tr>
								</tbody>

							</table>
						</div>

						<div class="div_margin13 contentbox_div05_02">
							적용일자 : 2010. 7. 1. 입찰공고분부터 적용
						</div>
						<div class="div_margin13 contentbox_div05_02">
							3(5)년 실적 : 2010. 7. 1. 입찰공고분부터 적용
						</div>

						<br /><br /><br />

						<div class="content_ico_div5">
							정보통신공사업종 경영상태 평균비율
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
								</colgroup>

								<thead>
									<tr>
										<th scope="col">부채비율</th>
										<th scope="col">유동비율</th>
										<th scope="col">매출액<br />순 이익율</th>
										<th scope="col">매출액영업<br />이익율</th>
										<th scope="col">자산회전율</th>
										<th scope="col">영업이익대비<br />이자보상배율</th>
										<th scope="col">총자산순이익율</th>
									</tr>
								</thead>

								<tbody>
									<tr>
										<td>155.02%</td>
										<td>125.22%</td>
										<td>2.79</td>
										<td>4.97%</td>
										<td>1.05회</td>
										<td>-</td>
										<td>2.74%</td>
									</tr>
								</tbody>

							</table>
						</div>

						<div class="div_margin13 contentbox_div05_02">
							적용일자 : 2010. 6. 30. 입찰공고분부터 적용
						</div>
						<div class="div_margin13 contentbox_div05_02">
							3(5)년 실적 : 2010. 6. 30. 입찰공고분부터 적용
						</div>

						<br /><br /><br />

						<div class="content_ico_div5">
							소방시설공사업종 경영상태 평균비율
						</div>
						<div class="txt_pad4 div_margin13 div_margin11">
							<table width="100%" class="table08">
								<colgroup>
									<col style="width:auto;"/>
									<col style="width:auto;"/>
									<col style="width:auto;"/>
									<col style="width:auto;"/>
									<col style="width:auto;"/>
								</colgroup>

								<thead>
									<tr>
										<th scope="col">부채비율</th>
										<th scope="col">유동비율</th>
										<th scope="col">자산회전율</th>
										<th scope="col">매출액순이익율</th>
										<th scope="col">매출액영업이익율</th>
									</tr>
								</thead>

								<tbody>
									<tr>
										<td>173.21%</td>
										<td>122.08%</td>
										<td>-</td>
										<td>-</td>
										<td>-</td>
									</tr>
								</tbody>

							</table>
						</div>

						<div class="div_margin13 contentbox_div05_02">
							적용일자 : 2010. 8. 1. 입찰공고분부터 적용
						</div>
						<div class="div_margin13 contentbox_div05_02">
							3(5)년 실적 : 2010. 8. 1. 입찰공고분부터 적용
						</div>

						<br /><br /><br />

						<div class="content_ico_div5">
							지하수공사업종 경영상태 평균비율
						</div>
						<div class="txt_pad4 div_margin13">
							<table width="100%" class="table08">
								<colgroup>
									<col style="width:auto;"/>
									<col style="width:auto;"/>
									<col style="width:auto;"/>
									<col style="width:auto;"/>
									<col style="width:auto;"/>
								</colgroup>

								<thead>
									<tr>
										<th scope="col">부채비율</th>
										<th scope="col">유동비율</th>
										<th scope="col">자산회전율</th>
										<th scope="col">매출액순이익율</th>
										<th scope="col">매출액영업이익율</th>
									</tr>
								</thead>

								<tbody>
									<tr>
										<td>102.30%</td>
										<td>232.20%</td>
										<td>-</td>
										<td>-</td>
										<td>-</td>
									</tr>
								</tbody>

							</table>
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