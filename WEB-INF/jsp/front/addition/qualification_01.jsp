<%
 /**
  * @File Name : qualification_01.jsp
  * @Description : 부가서비스_발주처별투찰율.적격심사표_일반건설업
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

<c:set var="menuid" value="007004" />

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
            	<p>Home&nbsp;&nbsp;>&nbsp;&nbsp;부가서비스&nbsp;&nbsp;>&nbsp;&nbsp;적격심사표</p>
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

			<!-- <div class="Sub_body015 fr">부가서비스 &gt; 발주처별투찰율.적격심사표 &gt; 일반건설업</div>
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
					<!-- <div class="tabs03"> -->
					<div class="tabs03 new_tab tab_03 div_margin11">
						<ul>
							<li class="current"><a href="/front/addition/qualification_01.do"><span>일반건설업</span></a></li>
							<li><a class="center" href="/front/addition/qualification_02.do"><span>전문건설업</span></a></li>
							<li><a href="/front/addition/qualification_03.do"><span>전기·소방·통신공 사업</span></a></li>
						</ul>
					</div>
					<div class="clear"></div>
					<!--[Tab end]-->

					<!--[Txt]-->
					<!-- <div class="div_margin9"> -->
					<div class="add_box">

						<!-- <div class="content_ico_div5">
							일반건설업
						</div> -->
						<p class="s_tit">일반건설업</p>

						<!-- <div class="txt_pad4 div_margin13 div_margin11"> -->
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
									<col style="width:auto;"/>
									<col style="width:auto;"/>
									<col style="width:auto;"/>
								</colgroup>

								<thead>
			                        <tr>
			                            <th colspan="2" scope="col">발주처</th>
			                            <th colspan="2" scope="col">조달청</th>
			                            <th colspan="2" scope="col">지방자치단체</th>
			                            <th colspan="2" scope="col">한국토지주택공사</th>
			                            <th colspan="2" scope="col">국방부</th>
			                            <th colspan="2" scope="col">수자원공사</th>
			                        </tr>
			                    </thead>
			
			                    <tbody>
			                        <tr>
			                            <td class="bgblue" colspan="2">적격평가금액</td>
			                            <td class="bgyellow" colspan="2">기초금액</td>
			                            <td class="bgyellow" colspan="2">추정가격</td>
			                            <td class="bgyellow" colspan="2">예정금액 (추정가+부가세)</td>
			                            <td class="bgyellow" colspan="2">기초금액</td>
			                            <td class="bgyellow" colspan="2">(추정가+부가세)</td>
			                        </tr>
			                        <tr>
			                            <td class="bgblue" colspan="2" rowspan="8">실적평가</td>
			                            <td>10~50억</td>
			                            <td>1배</td>
			                            <td>30~50억</td>
			                            <td>1배</td>
			                            <td>10~50억</td>
			                            <td>1배</td>
			                            <td>10~50억</td>
			                            <td>1배</td>
			                            <td>10~50억</td>
			                            <td>1배</td>
			                        </tr>
			                        <tr>
			                            <td>3~10억</td>
			                            <td>0.5배</td>
			                            <td>10~30억</td>
			                            <td>1배</td>
			                            <td>3~10억</td>
			                            <td>0.5배</td>
			                            <td>3~10억</td>
			                            <td>0.5배</td>
			                            <td>3~10억</td>
			                            <td>0.5배</td>
			                        </tr>
			                        <tr>
			                            <td colspan="2"></td>
			                            <td rowspan="2">4억~10억</td>
			                            <td>4년미만60%</td>
			                            <td>2억미만</td>
			                            <td>X</td>
			                            <td></td>
			                            <td></td>
			                            <td colspan="2"></td>
			                        </tr>
			                        <tr>
			                            <td>2~3억</td>
			                            <td>0.5배</td>
			                            <td>4년이상70%</td>
			                            <td>2억~3억</td>
			                            <td>0.5배</td>
			                            <td>2~3억</td>
			                            <td>0.5배</td>
			                            <td>2~3억</td>
			                            <td>0.5배</td>
			                        </tr>
			                        <tr>
			                            <td>2억미만</td>
			                            <td>X</td>
			                            <td rowspan="2">2~4억</td>
			                            <td>4년이상60%</td>
			                            <td>&nbsp;</td>
			                            <td>&nbsp;</td>
			                            <td>2억미만</td>
			                            <td>X</td>
			                            <td>2억미만</td>
			                            <td>X</td>
			                        </tr>
			                        <tr>
			                            <td>&nbsp;</td>
			                            <td>&nbsp;</td>
			                            <td>4년미만50%</td>
			                            <td>&nbsp;</td>
			                            <td>&nbsp;</td>
			                            <td>&nbsp;</td>
			                            <td>&nbsp;</td>
			                            <td>&nbsp;</td>
			                            <td>&nbsp;</td>
			                        </tr>
			                        <tr>
			                            <td>&nbsp;</td>
			                            <td>&nbsp;</td>
			                            <td rowspan="2">2억미만</td>
			                            <td>4년이상60%</td>
			                            <td>&nbsp;</td>
			                            <td>&nbsp;</td>
			                            <td>&nbsp;</td>
			                            <td>&nbsp;</td>
			                            <td>&nbsp;</td>
			                            <td>&nbsp;</td>
			                        </tr>
			                        <tr>
			                            <td>&nbsp;</td>
			                            <td>&nbsp;</td>
			                            <td>4년미만50%</td>
			                            <td>&nbsp;</td>
			                            <td>&nbsp;</td>
			                            <td>&nbsp;</td>
			                            <td>&nbsp;</td>
			                            <td>&nbsp;</td>
			                            <td>&nbsp;</td>
			                        </tr>
			
			                        <tr>
			                            <td class="bgblue" rowspan="17">경영상태</td>
			                            <td class="bgyellow">추정가격</td>
			                            <td class="bgyellow" colspan="2">10~50억</td>
			                            <td class="bgyellow" colspan="2">30~50억</td>
			                            <td class="bgyellow" colspan="2">10~50억</td>
			                            <td class="bgyellow" colspan="2">10~50억</td>
			                            <td class="bgyellow" colspan="2">10~50억</td>
			                      </tr>
			                        <tr>
			                            <td class="bgred">부채비율</td>
			                            <td>50%미만</td>
			                            <td>7</td>
			                            <td>50%미만</td>
			                            <td>7</td>
			                            <td>50%미만</td>
			                            <td>7</td>
			                            <td>50%미만</td>
			                            <td>7</td>
			                            <td>50%미만</td>
			                            <td>7</td>
			                        </tr>
			                        <tr>
			                            <td class="bgred">유동비율</td>
			                            <td>150%이상</td>
			                            <td>7</td>
			                            <td>150%이상</td>
			                            <td>7</td>
			                            <td>150%이상</td>
			                            <td>7</td>
			                            <td>150%이상</td>
			                            <td>7</td>
			                            <td>150%이상</td>
			                            <td>7</td>
			                        </tr>
			                        <tr>
			                            <td class="bgred">영업기간</td>
			                            <td>3년이상</td>
			                            <td>1</td>
			                            <td>3년이상</td>
			                            <td>1</td>
			                            <td>3년이상</td>
			                            <td>1</td>
			                            <td>3년이상</td>
			                            <td>1</td>
			                            <td>3년이상</td>
			                            <td>1</td>
			                        </tr>
			                        <tr>
			                            <td class="bgyellow">추정가격</td>
			                            <td class="bgyellow" colspan="2">3~10억</td>
			                            <td class="bgyellow" colspan="2">10~30억</td>
			                            <td class="bgyellow" colspan="2">3~10억</td>
			                            <td class="bgyellow" colspan="2">3~10억</td>
			                            <td class="bgyellow" colspan="2">3~10억</td>
			                      </tr>
			                        <tr>
			                            <td class="bgred">부채비율</td>
			                            <td>100%미만</td>
			                            <td>5</td>
			                            <td>50%미만</td>
			                            <td>8</td>
			                            <td>100%미만</td>
			                            <td>5</td>
			                            <td>100%미만</td>
			                            <td>5</td>
			                            <td>100%미만</td>
			                            <td>5</td>
			                        </tr>
			                        <tr>
			                            <td class="bgred">유동비율</td>
			                            <td>100%이상</td>
			                            <td>5</td>
			                            <td>150%이상</td>
			                            <td>7</td>
			                            <td>100%이상</td>
			                            <td>5</td>
			                            <td>100%이상</td>
			                            <td>5</td>
			                            <td>100%이상</td>
			                            <td>5</td>
			                        </tr>
			                        <tr>
			                            <td class="bgred">영업기간</td>
			                            <td>&nbsp;</td>
			                            <td>&nbsp;</td>
			                            <td>&nbsp;</td>
			                            <td>&nbsp;</td>
			                            <td>&nbsp;</td>
			                            <td>&nbsp;</td>
			                            <td>&nbsp;</td>
			                            <td>&nbsp;</td>
			                            <td>&nbsp;</td>
			                            <td>&nbsp;</td>
			                        </tr>
			                        <tr>
			                            <td class="bgyellow">추정가격</td>
			                            <td colspan="2" class="bgyellow">2~3억</td>
			                            <td colspan="2" class="bgyellow">4~10억</td>
			                            <td class="bgyellow" colspan="2">2~3억</td>
			                            <td class="bgyellow" colspan="2">2~3억</td>
			                            <td class="bgyellow" colspan="2">2~3억</td>
			                      </tr>
			                        <tr>
			                            <td class="bgred">부채비율</td>
			                            <td>100%미만</td>
			                            <td>3</td>
			                            <td>100%미만</td>
			                            <td>5</td>
			                            <td>100%미만</td>
			                            <td>3</td>
			                            <td>100%미만</td>
			                            <td>3</td>
			                            <td>100%미만</td>
			                            <td>3</td>
			                        </tr>
			                        <tr>
			                            <td class="bgred">유동비율</td>
			                            <td>&nbsp;</td>
			                            <td>2</td>
			                            <td>100%이상</td>
			                            <td>5</td>
			                            <td>100%이상</td>
			                            <td>2</td>
			                            <td>100%이상</td>
			                            <td>2</td>
			                            <td>100%이상</td>
			                            <td>2</td>
			                        </tr>
			                        <tr>
			                            <td class="bgred">비고</td>
			                            <td>&nbsp;</td>
			                            <td>&nbsp;</td>
			                            <td colspan="2">접근성0.5점 (5억까지)</td>
			                            <td>&nbsp;</td>
			                            <td>&nbsp;</td>
			                            <td>&nbsp;</td>
			                            <td>&nbsp;</td>
			                            <td>&nbsp;</td>
			                            <td>&nbsp;</td>
			                        </tr>
			                        <tr>
			                            <td class="bgyellow">추정가격</td>
			                            <td class="bgyellow" colspan="2">2억미만</td>
			                            <td class="bgyellow" colspan="2">2-4억미만</td>
			                            <td class="bgyellow" colspan="2">2억미만</td>
			                            <td class="bgyellow" colspan="2">2억미만</td>
			                            <td class="bgyellow" colspan="2">2억미만</td>
			                      </tr>
			                        <tr>
			                            <td class="bgred">부채비율</td>
			                            <td>100%미만</td>
			                            <td>5</td>
			                            <td>100%미만</td>
			                            <td>5</td>
			                            <td>100%미만</td>
			                            <td>5</td>
			                            <td>100%미만</td>
			                            <td>5</td>
			                            <td>100%미만</td>
			                            <td>5</td>
			                        </tr>
			                        <tr>
			                            <td class="bgred">유동비율</td>
			                            <td>100%이상</td>
			                            <td>5</td>
			                            <td>100%이상</td>
			                            <td>5</td>
			                            <td>100%이상</td>
			                            <td>5</td>
			                            <td>100%이상</td>
			                            <td>5</td>
			                            <td>100%이상</td>
			
			                            <td>5</td>
			                        </tr>
			                        <tr>
			                            <td class="bgred">비고</td>
			                            <td colspan="2">특별신인도2점 부여</td>
			                            <td colspan="2">접근성0.5점 (가산점)</td>
			                            <td colspan="2">특별신인도2점 부여</td>
			                            <td colspan="2">특별신인도2점 부여</td>
			                            <td colspan="2">특별신인도2점 부여</td>
			                        </tr>
			                        <tr>
			                            <td class="bgred">비고</td>
			                            <td>&nbsp;</td>
			                            <td>&nbsp;</td>
			                            <td colspan="2">4억미만 접근성0.2점 필수</td>
			                            <td>&nbsp;</td>
			                            <td>&nbsp;</td>
			                            <td>&nbsp;</td>
			                            <td>&nbsp;</td>
			                            <td>&nbsp;</td>
			                            <td>&nbsp;</td>
			                        </tr>
			                        <tr>
			                            <td class="bgblue" colspan="2" rowspan="2">낙찰 최저 하한율</td>
			                            <td>10~50억</td>
			                            <td>86.745%</td>
			                            <td>10~50억</td>
			                            <td>86.745%</td>
			                            <td>10~50억</td>
			                            <td>86.745%</td>
			                            <td>10~50억</td>
			                            <td>86.745%</td>
			                            <td>10~50억</td>
			                            <td>86.745%</td>
			                        </tr>
			                        <tr>
			                            <td>10억미만</td>
			                            <td>87.745%</td>
			                            <td>10억미만</td>
			                            <td>87.745%</td>
			                            <td>10억미만</td>
			                            <td>87.745%</td>
			                            <td>10억미만</td>
			                            <td>87.745%</td>
			                            <td>10억미만</td>
			                            <td>87.745%</td>
			                        </tr>
			                        <tr>
			                            <td class="bgblue" rowspan="3">복수예가</td>
			                            <td class="bgyellow">사정율범위</td>
			                            <td class="bgyellow" colspan="2">+2% ~ -2%</td>
			                            <td class="bgyellow" colspan="2">+3% ~ -3%</td>
			                            <td class="bgyellow" colspan="2">+2% ~ -2%</td>
			                            <td class="bgyellow" colspan="2">발주처에 따라 다름</td>
			                            <td class="bgyellow">15개 예가</td>
			                            <td class="bgyellow">4개 추첨</td>
			                        </tr>
			                        <tr>
			                            <td class="bgred" rowspan="2">복수예가 작성기준</td>
			                            <td>+2% ~ 0%</td>
			                            <td>8개</td>
			                            <td>+3% ~ 0%</td>
			                            <td>7개</td>
			                            <td>15개 예가</td>
			                            <td>4개 추첨</td>
			                            <td></td>
			                            <td></td>
			                            <td>+3% ~ 0%</td>
			                            <td>7개</td>
			                        </tr>
			                        <tr>
			                            <td>0% ~ -2%</td>
			                            <td>7개</td>
			                            <td>0% ~ -3%</td>
			                            <td>8개</td>
			                            <td>&nbsp;</td>
			                            <td>&nbsp;</td>
			                            <td></td>
			                            <td>&nbsp;</td>
			                            <td>0% ~ -3%</td>
			                            <td>8개</td>
			                        </tr>
			                    </tbody>

							</table>
						<!-- </div> -->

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