<%
 /**
  * @File Name : category_06.jsp
  * @Description : 부가서비스_경영상태평균비율표_2013년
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
			<div class="content_box add_cont">

				<!--[Content]-->
					<!--[Tab]-->
					<div class="tabs03 new_tab tab_06 div_margin11">
						<ul>
							<li class="${search eq '2023' ? 'current':''}"><a href="/front/addition/category_06.do?tab=2023"><span>2023년</span></a></li>
							<li class="${search eq '2022' ? 'current':''}"><a class="m_left" href="/front/addition/category_06.do?tab=2022"><span>2022년</span></a></li>
							<li class="${search eq '2021' ? 'current':''}"><a class="m_left" href="/front/addition/category_06.do?tab=2021"><span>2021년</span></a></li>
							<li class="${search eq '2020' ? 'current':''}"><a class="m_left" href="/front/addition/category_06.do?tab=2020"><span>2020년</span></a></li>
						    <li class="${search eq '2019' ? 'current':''}"><a class="m_left" href="/front/addition/category_06.do?tab=2019"><span>2019년</span></a></li>
						    <li class="${search eq '2018' ? 'current':''}"><a class="m_left" href="/front/addition/category_06.do?tab=2018"><span>2018년</span></a></li>
						    <li class="${search eq '2017' ? 'current':''}"><a class="m_left" href="/front/addition/category_06.do?tab=2017"><span>2017년</span></a></li>
						    <%--<li class="${search eq '2016' ? 'current':''}"><a class="m_left" href="/front/addition/category_06.do?tab=2016"><span>2016년</span></a></li>
						    <li class="${search eq '2015' ? 'current':''}"><a class="m_left" href="/front/addition/category_06.do?tab=2015"><span>2015년</span></a></li>
						    <li class="${search eq '2014' ? 'current':''}"><a class="m_left" href="/front/addition/category_06.do?tab=2014"><span>2014년</span></a></li> 
							<li><a class="m_left" href="/front/addition/category_05.do"><span>업종별 평균비율의 의미 및 적용기간</span></a></li>--%>
						</ul>
					</div>
					<div class="clear"></div>
					<!--[Tab end]-->
					
					<c:choose>
					<c:when test="${search eq '2023'}">
		                <div class="add_box">
		                <div class="add_area">
		                <p class="s_tit">일반건설업종</p>
		                <p class="tit_01">경영상태 평균비율</p>
		                <div class="div_margin11">
	                    <table width="100%" class="table08 tb_08">
	                        <colgroup>
	                            <col width="auto"/>
	                            <col width="auto"/>
	                            <col width="auto"/>
	                            <col width="auto"/>
	                            <col width="auto"/>
	                        </colgroup>
	                        <tbody>
	                            <tr>
	                                <th scope="col">부채비율</th>
	                                <th scope="col">유동비율</th>
	                                <th scope="col">차입금의존도</th>
	                                <th scope="col">영업이익대비 이자보상배율</th>
	                                <th scope="col">매출액영업이익율</th>
	                            </tr>
	                            <tr>
	                                <td>108.98%</td>
	                                <td>143.94%</td>
	                                <td>22.39%</td>
	                                <td>2.35배</td>
	                                <td>3.14%</td>
	                            </tr>
	                            <tr>
	                                <th>매출액순이익율</th>
	                                <th>총자산순이익율</th>
	                                <th>총자산대비 영업현금흐름비율</th>
	                                <th>최근년도 자산회전율</th>
	                                <th>건설기술개발 투자비율</th>
	                            </tr>
	                            <tr>
	                                <td>2.62%</td>
	                                <td>2.01%</td>
	                                <td>1.51%</td>
	                                <td>0.79회</td>
	                                <td>0.07%</td>
	                            </tr>
	                        </tbody>
	                    </table>
	                    <span>※ 적용일자 : 2024. 7. 1. 입찰공고분부터 적용</span>
	                    <span>※ 3(5)년 실적 : 2024. 6. 1. 입찰공고분부터 적용</span>
	                </div>
	                </div>
	
	            	<div class="add_area">
	            	<p class="s_tit">전문건설업종</p>
	                <p class="tit_01">경영상태 평균비율</p>
	                <div class="div_margin11">
	                    <table width="100%" class="table08 tb_08">
	                        <colgroup>
	                            <col width="auto"/>
	                            <col width="auto"/>
	                            <col width="auto"/>
	                            <col width="auto"/>
	                            <col width="auto"/>
	                            <col width="auto"/>
	                            <col width="auto"/>
	                        </colgroup>
	
	                        <thead>
	                            <tr>
	                                <th scope="col">구 분</th>
	                                <th scope="col">지반조성.포장</th>
	                                <th scope="col">실내건축</th>
	                                <th scope="col">금속.지붕</th>
	                                <th scope="col">도장.습식.방수.석공</th>
	                                <th scope="col">조경식재.시설물</th>
	                                <th scope="col">철콘</th>
	                            </tr>
	                        </thead>
	
	                        <tbody>
	                            <tr>
	                                <td>부채비율</td>
	                                <td>60.46%</td>
	                                <td>66.62%</td>
	                                <td>72.54%</td>
	                                <td>62.07%</td>
	                                <td>81.35%</td>
	                                <td>66.27%</td>
	                            </tr>
	                            <tr>
	                                <td>유동비율</td>
	                                <td>212.16%</td>
	                                <td>155.70%</td>
	                                <td>152.05%</td>
	                                <td>188.17%</td>
	                                <td>135.71%</td>
	                                <td>199.65%</td>
	                            </tr>
	                        </tbody>
	                    </table>
	                </div>
	                <div class="txt_pad4 div_margin11">
	                    <table width="100%" class="table08 tb_08">
	                        <colgroup>
	                            <col width="auto"/>
	                            <col width="auto"/>
	                            <col width="auto"/>
	                            <col width="auto"/>
	                            <col width="auto"/>
	                            <col width="auto"/>
	                            <col width="auto"/>
	                        </colgroup>
	
	                        <thead>
	                            <tr>
	                                <th scope="col">구 분</th>
	                                <th scope="col">구조물해체.비계</th>
	                                <th scope="col">상하수도</th>
	                                <th scope="col">철도궤도</th>
	                                <th scope="col">철강구조물</th>
	                                <th scope="col">수중.준설</th>
	                                <th scope="col">승강기.삭도</th>
	                            </tr>
	                        </thead>
	
	                        <tbody>
	                            <tr>
	                                <td>부채비율</td>
	                                <td>58.68%</td>
	                                <td>54.08%</td>
	                                <td>137.60%</td>
	                                <td>132.66%</td>
	                                <td>125.00%</td>
	                                <td>75.22%</td>
	                            </tr>
	                            <tr>
	                                <td>유동비율</td>
	                                <td>164.15%</td>
	                                <td>238.62%</td>
	                                <td>134.45%</td>
	                                <td>130.99%</td>
	                                <td>135.83%</td>
	                                <td>112.49%</td>
	                            </tr>
	                        </tbody>
	
	                    </table>
	                </div>
	
	                <div class="txt_pad4 div_margin11">
						<span>※ 적용일자 : 2024. 7. 1. 입찰공고분부터 적용</span>
	                    <span>※ 3(5)년 실적 : 2024. 6. 1. 입찰공고분부터 적용</span>
	                </div>
	                </div>
	                
	                <div class="add_area">
	            	<p class="s_tit">전문건설업자 전체 경영상태 평균비율 (종합공사 입찰용)</p>
	            	<div class="div_margin11">
	                    <table width="100%" class="table08 tb_08">
	                        <colgroup>
	                            <col width="40%"/>
	                            <col width="auto"/>
	                            <col width="auto"/>
	                        </colgroup>
	
	                        <thead>
	                            <tr>
	                                <th scope="col">구 분</th>
	                                <th scope="col">부채비율</th>
	                                <th scope="col">유동비율</th>
	                            </tr>
	                        </thead>
	
	                        <tbody>
	                            <tr>
	                                <td>전문 전체</td>
	                                <td>92.13%</td>                         
	                                <td>143.30%</td>                       
	                            </tr>
	                           
	                        </tbody>
	                    </table>
	                    <span>※ 적용일자 : 2024. 7. 1. 입찰공고부터 적용</span>
	                </div>
	                </div>
	
	            	<div class="add_area">
	            	<p class="s_tit">기계설비.가스공사업 경영상태 평균비율</p>
	                <p class="tit_01">경영상태 평균비율</p>
	                <div class="div_margin11">
	                    <table width="100%" class="table08 tb_08">
	                        <colgroup>
	                            <col width="40%"/>
	                            <col width="auto"/>
	                            <col width="auto"/>
	                        </colgroup>
	
	                        <thead>
	                            <tr>
	                                <th scope="col">구 분</th>
	                                <th scope="col">부채비율</th>
	                                <th scope="col">유동비율</th>
	                            </tr>
	                        </thead>
	
	                        <tbody>
	                            <tr>
	                                <td>기계가스설비공사업</td>
	                                <td>103.19%</td>                         
	                                <td>126.96%</td>                       
	                            </tr>
	                        </tbody>
	                    </table>
	                    <span>※ 적용일자 : 2024. 7. 1. 입찰공고분부터 적용</span>
	                    <span>※ 3(5)년 실적 : 2024. 6. 1. 입찰공고분부터 적용</span>
	                </div>
	                </div>

	                <div class="add_area">
	            	<p class="s_tit">전기공사업종 . 정보통신공사업종 . 소방시설공사업</p>
	                <p class="tit_01">경영상태 평균비율</p>
	                <div class="div_margin11">
	                    <table width="100%" class="table08 tb_08">
	                        <colgroup>
	                            <col width="40%"/>
	                            <col width="auto"/>
	                            <col width="auto"/>
	                        </colgroup>
	
	                        <thead>
	                            <tr>
	                                <th scope="col">구 분</th>
	                                <th scope="col">부채비율</th>
	                                <th scope="col">유동비율</th>
	                            </tr>
	                        </thead>
	
	                        <tbody>
	                            <tr>
	                                <td>전기공사업종</td>
	                                <td>127.58%</td>                         
	                                <td>143.42%</td>                       
	                            </tr>
	                            <tr>
	                                <td>정보통신공사업종</td>
	                                <td>127.68%</td>           
	                                <td>140.46%</td>           
	                            </tr>
	                            <tr>
	                                <td>소방시설공사업</td>
	                                <td>104.10%</td>           
	                                <td>144.34%</td>           
	                            </tr>
	                        </tbody>
	                    </table>
	                    <span>※ 적용일자 : 2024. 7. 31 입찰공고분부터 적용</span>
	                    <span>※ 3(5)년 실적 : 2024. 7. 31 입찰공고분부터 적용</span>
	                </div>
	                </div>
	                </div><!-- add_box -->
	                </c:when>
					<c:when test="${search eq '2022'}">
		                <div class="add_box">
		                <div class="add_area">
		                <p class="s_tit">일반건설업종</p>
		                <p class="tit_01">경영상태 평균비율</p>
		                <div class="div_margin11">
	                    <table width="100%" class="table08 tb_08">
	                        <colgroup>
	                            <col width="auto"/>
	                            <col width="auto"/>
	                            <col width="auto"/>
	                            <col width="auto"/>
	                            <col width="auto"/>
	                        </colgroup>
	                        <tbody>
	                            <tr>
	                                <th scope="col">부채비율</th>
	                                <th scope="col">유동비율</th>
	                                <th scope="col">차입금의존도</th>
	                                <th scope="col">영업이익대비 이자보상배율</th>
	                                <th scope="col">매출액영업이익율</th>
	                            </tr>
	                            <tr>
	                                <td>111.43%</td>
	                                <td>148.8%</td>
	                                <td>20.86%</td>
	                                <td>4.65배</td>
	                                <td>4.06%</td>
	                            </tr>
	                            <tr>
	                                <th>매출액순이익율</th>
	                                <th>총자산순이익율</th>
	                                <th>총자산대비 영업현금흐름비율</th>
	                                <th>최근년도 자산회전율</th>
	                                <th>건설기술개발 투자비율</th>
	                            </tr>
	                            <tr>
	                                <td>4.34%</td>
	                                <td>3.51%</td>
	                                <td>0.74%</td>
	                                <td>0.83회</td>
	                                <td>0.07%</td>
	                            </tr>
	                        </tbody>
	                    </table>
	                    <span>※ 적용일자 : 2023. 7. 1. 입찰공고분부터 적용</span>
	                    <span>※ 3(5)년 실적 : 2023. 6. 1. 입찰공고분부터 적용</span>
	                </div>
	                </div>
	
	            	<div class="add_area">
	            	<p class="s_tit">전문건설업종</p>
	                <p class="tit_01">경영상태 평균비율</p>
	                <div class="div_margin11">
	                    <table width="100%" class="table08 tb_08">
	                        <colgroup>
	                            <col width="auto"/>
	                            <col width="auto"/>
	                            <col width="auto"/>
	                            <col width="auto"/>
	                            <col width="auto"/>
	                            <col width="auto"/>
	                            <col width="auto"/>
	                        </colgroup>
	
	                        <thead>
	                            <tr>
	                                <th scope="col">구 분</th>
	                                <th scope="col">지반조성.포장</th>
	                                <th scope="col">실내건축</th>
	                                <th scope="col">금속.지붕</th>
	                                <th scope="col">도장.습식.방수.석공</th>
	                                <th scope="col">조경식재.시설물</th>
	                                <th scope="col">철콘</th>
	                            </tr>
	                        </thead>
	
	                        <tbody>
	                            <tr>
	                                <td>부채비율</td>
	                                <td>58.91%</td>
	                                <td>78.23%</td>
	                                <td>80.3%</td>
	                                <td>61.67%</td>
	                                <td>88.5%</td>
	                                <td>64.96%</td>
	                            </tr>
	                            <tr>
	                                <td>유동비율</td>
	                                <td>215.12%</td>
	                                <td>164.72%</td>
	                                <td>145.82%</td>
	                                <td>191.05%</td>
	                                <td>128.72%</td>
	                                <td>203.98%</td>
	                            </tr>
	                        </tbody>
	                    </table>
	                </div>
	                <div class="txt_pad4 div_margin11">
	                    <table width="100%" class="table08 tb_08">
	                        <colgroup>
	                            <col width="auto"/>
	                            <col width="auto"/>
	                            <col width="auto"/>
	                            <col width="auto"/>
	                            <col width="auto"/>
	                            <col width="auto"/>
	                            <col width="auto"/>
	                        </colgroup>
	
	                        <thead>
	                            <tr>
	                                <th scope="col">구 분</th>
	                                <th scope="col">구조물해체.비계</th>
	                                <th scope="col">상하수도</th>
	                                <th scope="col">철도궤도</th>
	                                <th scope="col">철강구조물</th>
	                                <th scope="col">수중.준설</th>
	                                <th scope="col">승강기.삭도</th>
	                            </tr>
	                        </thead>
	
	                        <tbody>
	                            <tr>
	                                <td>부채비율</td>
	                                <td>65.57%</td>
	                                <td>54.04%</td>
	                                <td>165%</td>
	                                <td>135.12%</td>
	                                <td>131.47%</td>
	                                <td>92.12%</td>
	                            </tr>
	                            <tr>
	                                <td>유동비율</td>
	                                <td>152.46%</td>
	                                <td>232.56%</td>
	                                <td>124.04%</td>
	                                <td>124.86%</td>
	                                <td>138.85%</td>
	                                <td>106.31%</td>
	                            </tr>
	                        </tbody>
	
	                    </table>
	                </div>
	
	                <div class="txt_pad4 div_margin11">
						<span>※ 적용일자 : 2023. 7. 1. 입찰공고분부터 적용</span>
	                    <span>※ 3(5)년 실적 : 2023. 6. 1. 입찰공고분부터 적용</span>
	                </div>
	                </div>
	                
	                <div class="add_area">
	            	<p class="s_tit">전문건설업자 전체 경영상태 평균비율</p>
	            	<div class="div_margin11">
	                    <table width="100%" class="table08 tb_08">
	                        <colgroup>
	                            <col width="40%"/>
	                            <col width="auto"/>
	                            <col width="auto"/>
	                        </colgroup>
	
	                        <thead>
	                            <tr>
	                                <th scope="col">구 분</th>
	                                <th scope="col">부채비율</th>
	                                <th scope="col">유동비율</th>
	                            </tr>
	                        </thead>
	
	                        <tbody>
	                            <tr>
	                                <td>전문 전체</td>
	                                <td>103.27%</td>                         
	                                <td>140.31%</td>                       
	                            </tr>
	                           
	                        </tbody>
	                    </table>
	                    <span>※ 적용일자 : 2023. 7. 1. 입찰공고부터 적용</span>
	                </div>
	                </div>
	
	            	<div class="add_area">
	            	<p class="s_tit">기계설비.가스공사업 경영상태 평균비율</p>
	                <p class="tit_01">경영상태 평균비율</p>
	                <div class="div_margin11">
	                    <table width="100%" class="table08 tb_08">
	                        <colgroup>
	                            <col width="40%"/>
	                            <col width="auto"/>
	                            <col width="auto"/>
	                        </colgroup>
	
	                        <thead>
	                            <tr>
	                                <th scope="col">구 분</th>
	                                <th scope="col">부채비율</th>
	                                <th scope="col">유동비율</th>
	                            </tr>
	                        </thead>
	
	                        <tbody>
	                            <tr>
	                                <td>기계가스설비공사업</td>
	                                <td>116.37%</td>                         
	                                <td>127.29%</td>                       
	                            </tr>
	                        </tbody>
	                    </table>
	                    <span>※ 적용일자 : 2023. 7. 1. 입찰공고분부터 적용</span>
	                    <span>※ 3(5)년 실적 : 2023. 6. 1. 입찰공고분부터 적용</span>
	                </div>
	                </div>
	                
	                <div class="add_area">
	            	<p class="s_tit">시설물유지관리업종</p>
	                <p class="tit_01">경영상태 평균비율</p>
	                <div class="div_margin11">
	                    <table width="100%" class="table08 tb_08">
	                        <colgroup>
	                            <col width="40%"/>
	                            <col width="auto"/>
	                            <col width="auto"/>
	                        </colgroup>
	
	                        <thead>
	                            <tr>
	                                <th scope="col">구 분</th>
	                                <th scope="col">부채비율</th>
	                                <th scope="col">유동비율</th>
	                            </tr>
	                        </thead>
	
	                        <tbody>
	                            <tr>
	                                <td>시설물유지관리업</td>
	                                <td>73.21%</td>                         
	                                <td>197.85%</td>                       
	                            </tr>
	                        </tbody>
	                    </table>
	                    <span>※ 적용일자 : 2023. 7. 1. 입찰공고분부터 적용</span>
	                    <span>※ 3(5)년 실적 : 2023. 6. 1. 입찰공고분부터 적용</span>
	                </div>
	                </div>
	                
	                
	                <div class="add_area">
	            	<p class="s_tit">전기공사업종 . 정보통신공사업종 . 소방시설공사업</p>
	                <p class="tit_01">경영상태 평균비율</p>
	                <div class="div_margin11">
	                    <table width="100%" class="table08 tb_08">
	                        <colgroup>
	                            <col width="40%"/>
	                            <col width="auto"/>
	                            <col width="auto"/>
	                        </colgroup>
	
	                        <thead>
	                            <tr>
	                                <th scope="col">구 분</th>
	                                <th scope="col">부채비율</th>
	                                <th scope="col">유동비율</th>
	                            </tr>
	                        </thead>
	
	                        <tbody>
	                            <tr>
	                                <td>전기공사업종</td>
	                                <td>130.58%</td>                         
	                                <td>145.42%</td>                       
	                            </tr>
	                            <tr>
	                                <td>정보통신공사업종</td>
	                                <td>138.17%</td>           
	                                <td>142.31%</td>           
	                            </tr>
	                            <tr>
	                                <td>소방시설공사업</td>
	                                <td>103.58%</td>           
	                                <td>146.95%</td>           
	                            </tr>
	                        </tbody>
	                    </table>
	                    <span>※ 적용일자 : 2023. 7. 31 입찰공고분부터 적용</span>
	                    <span>※ 3(5)년 실적 : 2023. 7. 31 입찰공고분부터 적용</span>
	                </div>
	                </div>
	                </div><!-- add_box -->
	                </c:when>
					<c:when test="${search eq '2021'}">
		                <div class="add_box">
		                <div class="add_area">
		                <p class="s_tit">일반건설업종</p>
		                <p class="tit_01">경영상태 평균비율</p>
		                <div class="div_margin11">
	                    <table width="100%" class="table08 tb_08">
	                        <colgroup>
	                            <col width="auto"/>
	                            <col width="auto"/>
	                            <col width="auto"/>
	                            <col width="auto"/>
	                            <col width="auto"/>
	                        </colgroup>
	                        <tbody>
	                            <tr>
	                                <th scope="col">부채비율</th>
	                                <th scope="col">유동비율</th>
	                                <th scope="col">차입금의존도</th>
	                                <th scope="col">영업이익대비 이자보상배율</th>
	                                <th scope="col">매출액영업이익율</th>
	                            </tr>
	                            <tr>
	                                <td>104.84%</td>
	                                <td>156.79%</td>
	                                <td>19.31%</td>
	                                <td>6.04배</td>
	                                <td>4.88%</td>
	                            </tr>
	                            <tr>
	                                <th>매출액순이익율</th>
	                                <th>총자산순이익율</th>
	                                <th>총자산대비 영업현금흐름비율</th>
	                                <th>최근년도 자산회전율</th>
	                                <th>건설기술개발 투자비율</th>
	                            </tr>
	                            <tr>
	                                <td>6.21%</td>
	                                <td>4.61%</td>
	                                <td>4.54%</td>
	                                <td>0.77회</td>
	                                <td>0.07%</td>
	                            </tr>
	                        </tbody>
	                    </table>
	                    <span>※ 적용일자 : 2022. 7. 1. 입찰공고분부터 적용</span>
	                    <span>※ 3(5)년 실적 : 2022. 6. 1. 입찰공고분부터 적용</span>
	                </div>
	                </div>
	
	            	<div class="add_area">
	            	<p class="s_tit">전문건설업종</p>
	                <p class="tit_01">경영상태 평균비율</p>
	                <div class="div_margin11">
	                    <table width="100%" class="table08 tb_08">
	                        <colgroup>
	                            <col width="auto"/>
	                            <col width="auto"/>
	                            <col width="auto"/>
	                            <col width="auto"/>
	                            <col width="auto"/>
	                            <col width="auto"/>
	                            <col width="auto"/>
	                        </colgroup>
	
	                        <thead>
	                            <tr>
	                                <th scope="col">구 분</th>
	                                <th scope="col">지반조성.포장</th>
	                                <th scope="col">실내건축</th>
	                                <th scope="col">금속.지붕</th>
	                                <th scope="col">도장.습식.방수.석공</th>
	                                <th scope="col">조경식재.시설물</th>
	                                <th scope="col">철콘</th>
	                            </tr>
	                        </thead>
	
	                        <tbody>
	                            <tr>
	                                <td>부채비율</td>
	                                <td>58.84%</td>
	                                <td>69.1%</td>
	                                <td>70.96%</td>
	                                <td>59.49%</td>
	                                <td>77.38%</td>
	                                <td>62.72%</td>
	                            </tr>
	                            <tr>
	                                <td>유동비율</td>
	                                <td>212.81%</td>
	                                <td>180.96%</td>
	                                <td>150.21%</td>
	                                <td>190.83%</td>
	                                <td>136.1%</td>
	                                <td>208.31%</td>
	                            </tr>
	                        </tbody>
	                    </table>
	                </div>
	                <div class="txt_pad4 div_margin11">
	                    <table width="100%" class="table08 tb_08">
	                        <colgroup>
	                            <col width="auto"/>
	                            <col width="auto"/>
	                            <col width="auto"/>
	                            <col width="auto"/>
	                            <col width="auto"/>
	                            <col width="auto"/>
	                            <col width="auto"/>
	                        </colgroup>
	
	                        <thead>
	                            <tr>
	                                <th scope="col">구 분</th>
	                                <th scope="col">구조물해체.비계</th>
	                                <th scope="col">상하수도</th>
	                                <th scope="col">철도궤도</th>
	                                <th scope="col">철강구조물</th>
	                                <th scope="col">수중.준설</th>
	                                <th scope="col">승강기.삭도</th>
	                            </tr>
	                        </thead>
	
	                        <tbody>
	                            <tr>
	                                <td>부채비율</td>
	                                <td>57.16%</td>
	                                <td>56.26%</td>
	                                <td>125.54%</td>
	                                <td>138.38%</td>
	                                <td>128.34%</td>
	                                <td>66.59%</td>
	                            </tr>
	                            <tr>
	                                <td>유동비율</td>
	                                <td>162.61%</td>
	                                <td>228.85%</td>
	                                <td>149.14%</td>
	                                <td>116.51%</td>
	                                <td>147.06%</td>
	                                <td>118.38%</td>
	                            </tr>
	                        </tbody>
	
	                    </table>
	                </div>
	
	                <div class="txt_pad4 div_margin11">
						<span>※ 적용일자 : 2022. 7. 1. 입찰공고분부터 적용</span>
	                    <span>※ 3(5)년 실적 : 2022. 6. 1. 입찰공고분부터 적용</span>
	                </div>
	                </div>
	                
	                <div class="add_area">
	            	<p class="s_tit">전문건설업자 전체 경영상태 평균비율</p>
	            	<div class="div_margin11">
	                    <table width="100%" class="table08 tb_08">
	                        <colgroup>
	                            <col width="40%"/>
	                            <col width="auto"/>
	                            <col width="auto"/>
	                        </colgroup>
	
	                        <thead>
	                            <tr>
	                                <th scope="col">구 분</th>
	                                <th scope="col">부채비율</th>
	                                <th scope="col">유동비율</th>
	                            </tr>
	                        </thead>
	
	                        <tbody>
	                            <tr>
	                                <td>전문 전체</td>
	                                <td>92.27%</td>                         
	                                <td>147.17%</td>                       
	                            </tr>
	                           
	                        </tbody>
	                    </table>
	                    <span>※ 적용일자 : 2022. 7. 1. 입찰공고부터 적용</span>
	                </div>
	                </div>
	
	            	<div class="add_area">
	            	<p class="s_tit">기계설비공사업 및 가스시설시공업종</p>
	                <p class="tit_01">경영상태 평균비율</p>
	                <div class="div_margin11">
	                    <table width="100%" class="table08 tb_08">
	                        <colgroup>
	                            <col width="40%"/>
	                            <col width="auto"/>
	                            <col width="auto"/>
	                        </colgroup>
	
	                        <thead>
	                            <tr>
	                                <th scope="col">구 분</th>
	                                <th scope="col">부채비율</th>
	                                <th scope="col">유동비율</th>
	                            </tr>
	                        </thead>
	
	                        <tbody>
	                            <tr>
	                                <td>기계가스설비공사업</td>
	                                <td>100.03%</td>                         
	                                <td>129.7%</td>                       
	                            </tr>
	                        </tbody>
	                    </table>
	                    <span>※ 적용일자 : 2022. 7. 1. 입찰공고분부터 적용</span>
	                    <span>※ 3(5)년 실적 : 2022. 6. 1. 입찰공고분부터 적용</span>
	                </div>
	                </div>
	                
	                <div class="add_area">
	            	<p class="s_tit">시설물유지관리업종</p>
	                <p class="tit_01">경영상태 평균비율</p>
	                <div class="div_margin11">
	                    <table width="100%" class="table08 tb_08">
	                        <colgroup>
	                            <col width="40%"/>
	                            <col width="auto"/>
	                            <col width="auto"/>
	                        </colgroup>
	
	                        <thead>
	                            <tr>
	                                <th scope="col">구 분</th>
	                                <th scope="col">부채비율</th>
	                                <th scope="col">유동비율</th>
	                            </tr>
	                        </thead>
	
	                        <tbody>
	                            <tr>
	                                <td>시설물유지관리업</td>
	                                <td>68.67%</td>                         
	                                <td>212.63%</td>                       
	                            </tr>
	                        </tbody>
	                    </table>
	                    <span>※ 적용일자 : 2022. 7. 1. 입찰공고분부터 적용</span>
	                    <span>※ 3(5)년 실적 : 2022. 6. 1. 입찰공고분부터 적용</span>
	                </div>
	                </div>
	                
	            	<div class="add_area">
	            	<p class="s_tit">전기공사업종 . 정보통신공사업종 . 소방시설공사업</p>
	                <p class="tit_01">경영상태 평균비율</p>
	                <div class="div_margin11">
	                    <table width="100%" class="table08 tb_08">
	                        <colgroup>
	                            <col width="40%"/>
	                            <col width="auto"/>
	                            <col width="auto"/>
	                        </colgroup>
	
	                        <thead>
	                            <tr>
	                                <th scope="col">구 분</th>
	                                <th scope="col">부채비율</th>
	                                <th scope="col">유동비율</th>
	                            </tr>
	                        </thead>
	
	                        <tbody>
	                            <tr>
	                                <td>전기공사업종</td>
	                                <td>135.22%</td>                         
	                                <td>148.43%</td>                       
	                            </tr>
	                            <tr>
	                                <td>정보통신공사업종</td>
	                                <td>141.97%</td>           
	                                <td>144.43%</td>           
	                            </tr>
	                            <tr>
	                                <td>소방시설공사업</td>
	                                <td>97.43%</td>           
	                                <td>151.75%</td>           
	                            </tr>
	                        </tbody>
	                    </table>
	                    <span>[전기, 소방]</span>
	                    <span>※ 적용일자 : 2022. 7. 29 입찰공고분부터 적용</span>
	                    <span>※ 3(5)년 실적 : 2022. 7. 29 입찰공고분부터 적용</span>
	                    <span>[정보통신]</span>
	                    <span>※ 적용일자 : 2022. 7. 31 입찰공고분부터 적용</span>
	                    <span>※ 3(5)년 실적 : 2022. 7. 31 입찰공고분부터 적용</span>
	                </div>
	                </div><!-- add_area -->
	                </div><!-- add_box -->
	                </c:when>
					<c:when test="${search eq '2020'}">
		                <div class="add_box">
		                <div class="add_area">
		                <p class="s_tit">일반건설업종</p>
		                <p class="tit_01">경영상태 평균비율</p>
		                <div class="div_margin11">
	                    <table width="100%" class="table08 tb_08">
	                        <colgroup>
	                            <col width="auto"/>
	                            <col width="auto"/>
	                            <col width="auto"/>
	                            <col width="auto"/>
	                            <col width="auto"/>
	                        </colgroup>
	                        <tbody>
	                            <tr>
	                                <th scope="col">부채비율</th>
	                                <th scope="col">유동비율</th>
	                                <th scope="col">차입금의존도</th>
	                                <th scope="col">영업이익대비 이자보상배율</th>
	                                <th scope="col">매출액영업이익율</th>
	                            </tr>
	                            <tr>
	                                <td>106.45%</td>
	                                <td>160.38%</td>
	                                <td>21.24%</td>
	                                <td>5.11배</td>
	                                <td>4.67%</td>
	                            </tr>
	                            <tr>
	                                <th>매출액순이익율</th>
	                                <th>총자산순이익율</th>
	                                <th>총자산대비 영업현금흐름비율</th>
	                                <th>최근년도 자산회전율</th>
	                                <th>건설기술개발 투자비율</th>
	                            </tr>
	                            <tr>
	                                <td>4.15%</td>
	                                <td>3.22%</td>
	                                <td>4.48%</td>
	                                <td>0.80회</td>
	                                <td>0.07%</td>
	                            </tr>
	                        </tbody>
	                    </table>
	                    <span>※ 적용일자 : 2021. 7. 1. 입찰공고분부터 적용</span>
	                    <span>※ 3(5)년 실적 : 2021. 6. 1. 입찰공고분부터 적용</span>
	                </div>
	                </div>
	
	            	<div class="add_area">
	            	<p class="s_tit">전문건설업종</p>
	                <p class="tit_01">경영상태 평균비율</p>
	                <div class="div_margin11">
	                    <table width="100%" class="table08 tb_08">
	                        <colgroup>
	                            <col width="auto"/>
	                            <col width="auto"/>
	                            <col width="auto"/>
	                            <col width="auto"/>
	                            <col width="auto"/>
	                            <col width="auto"/>
	                            <col width="auto"/>
	                        </colgroup>
	
	                        <thead>
	                            <tr>
	                                <th scope="col">구 분</th>
	                                <th scope="col">지반조성.포장</th>
	                                <th scope="col">실내건축</th>
	                                <th scope="col">금속.지붕</th>
	                                <th scope="col">도장.습식.방수.석공</th>
	                                <th scope="col">조경식재.시설물</th>
	                                <th scope="col">철콘</th>
	                            </tr>
	                        </thead>
	
	                        <tbody>
	                            <tr>
	                                <td>부채비율</td>
	                                <td>57.28%</td>
	                                <td>70.80%</td>
	                                <td>72.61%</td>
	                                <td>62.34%</td>
	                                <td>78.43%</td>
	                                <td>59.76%</td>
	                            </tr>
	                            <tr>
	                                <td>유동비율</td>
	                                <td>219.34%</td>
	                                <td>192.87%</td>
	                                <td>152.36%</td>
	                                <td>195.05%</td>
	                                <td>129.60%</td>
	                                <td>214.72%</td>
	                            </tr>
	                        </tbody>
	                    </table>
	                </div>
	                <div class="txt_pad4 div_margin11">
	                    <table width="100%" class="table08 tb_08">
	                        <colgroup>
	                            <col width="auto"/>
	                            <col width="auto"/>
	                            <col width="auto"/>
	                            <col width="auto"/>
	                            <col width="auto"/>
	                            <col width="auto"/>
	                            <col width="auto"/>
	                        </colgroup>
	
	                        <thead>
	                            <tr>
	                                <th scope="col">구 분</th>
	                                <th scope="col">비계</th>
	                                <th scope="col">상하수도</th>
	                                <th scope="col">철도궤도</th>
	                                <th scope="col">철강구조물</th>
	                                <th scope="col">수중.준설</th>
	                                <th scope="col">승강기.삭도</th>
	                            </tr>
	                        </thead>
	
	                        <tbody>
	                            <tr>
	                                <td>부채비율</td>
	                                <td>57.81%</td>
	                                <td>53.13%</td>
	                                <td>88.17%</td>
	                                <td>121.42%</td>
	                                <td>133.52%</td>
	                                <td>71.24%</td>
	                            </tr>
	                            <tr>
	                                <td>유동비율</td>
	                                <td>157.82%</td>
	                                <td>240.05%</td>
	                                <td>138.91%</td>
	                                <td>141.13%</td>
	                                <td>135.25%</td>
	                                <td>112.59%</td>
	                            </tr>
	                        </tbody>
	
	                    </table>
	                </div>
	
	                <div class="txt_pad4 div_margin11">
						<span>※ 적용일자 : 2022. 1. 1. ~ 2022. 6. 30. 입찰공고까지 적용</span>
	                </div>
	                </div>
	                
	                <div class="add_area">
	            	<p class="s_tit">전문건설업자 전체 경영상태 평균비율</p>
	            	<div class="div_margin11">
	                    <table width="100%" class="table08 tb_08">
	                        <colgroup>
	                            <col width="40%"/>
	                            <col width="auto"/>
	                            <col width="auto"/>
	                        </colgroup>
	
	                        <thead>
	                            <tr>
	                                <th scope="col">구 분</th>
	                                <th scope="col">부채비율</th>
	                                <th scope="col">유동비율</th>
	                            </tr>
	                        </thead>
	
	                        <tbody>
	                            <tr>
	                                <td>전문 전체</td>
	                                <td>90.19%</td>                         
	                                <td>149.28%</td>                       
	                            </tr>
	                           
	                        </tbody>
	                    </table>
	                    <span>※ 적용일자 : 2021. 7. 1. ~ 2022. 6. 30. 입찰공고까지 적용</span>
	                </div>
	                </div>
	
	            	<div class="add_area">
	            	<p class="s_tit">기계설비공사업 및 가스시설시공업종</p>
	                <p class="tit_01">경영상태 평균비율</p>
	                <div class="div_margin11">
	                    <table width="100%" class="table08 tb_08">
	                        <colgroup>
	                            <col width="40%"/>
	                            <col width="auto"/>
	                            <col width="auto"/>
	                        </colgroup>
	
	                        <thead>
	                            <tr>
	                                <th scope="col">구 분</th>
	                                <th scope="col">부채비율</th>
	                                <th scope="col">유동비율</th>
	                            </tr>
	                        </thead>
	
	                        <tbody>
	                            <tr>
	                                <td>기계가스설비공사업</td>
	                                <td>100.18%</td>                         
	                                <td>131.89%</td>                       
	                            </tr>
	                        </tbody>
	                    </table>
	                    <span>※ 적용일자 : 2022. 1. 1. ~ 2022. 6. 30. 입찰공고까지 적용</span>
	                </div>
	                </div>
	                
	                <div class="add_area">
	            	<p class="s_tit">시설물유지관리업종</p>
	                <p class="tit_01">경영상태 평균비율</p>
	                <div class="div_margin11">
	                    <table width="100%" class="table08 tb_08">
	                        <colgroup>
	                            <col width="40%"/>
	                            <col width="auto"/>
	                            <col width="auto"/>
	                        </colgroup>
	
	                        <thead>
	                            <tr>
	                                <th scope="col">구 분</th>
	                                <th scope="col">부채비율</th>
	                                <th scope="col">유동비율</th>
	                            </tr>
	                        </thead>
	
	                        <tbody>
	                            <tr>
	                                <td>시설물유지관리업</td>
	                                <td>67.64%</td>                         
	                                <td>201.02%</td>                       
	                            </tr>
	                        </tbody>
	                    </table>
	                    <span>※ 적용일자 : 2021. 7. 1 입찰공고분부터 적용 ※ 3(5)년 실적 : 2021. 6. 1 입찰공고분부터 적용</span>
	                </div>
	                </div>
	                
	            	<div class="add_area">
	            	<p class="s_tit">전기공사업종 . 정보통신공사업종 . 소방시설공사업</p>
	                <p class="tit_01">경영상태 평균비율</p>
	                <div class="div_margin11">
	                    <table width="100%" class="table08 tb_08">
	                        <colgroup>
	                            <col width="40%"/>
	                            <col width="auto"/>
	                            <col width="auto"/>
	                        </colgroup>
	
	                        <thead>
	                            <tr>
	                                <th scope="col">구 분</th>
	                                <th scope="col">부채비율</th>
	                                <th scope="col">유동비율</th>
	                            </tr>
	                        </thead>
	
	                        <tbody>
	                            <tr>
	                                <td>전기공사업종</td>
	                                <td>140.57%</td>                         
	                                <td>143.57%</td>                       
	                            </tr>
	                            <tr>
	                                <td>정보통신공사업종</td>
	                                <td>144.64%</td>           
	                                <td>129.32%</td>           
	                            </tr>
	                            <tr>
	                                <td>소방시설공사업</td>
	                                <td>100.73%</td>           
	                                <td>146.77%</td>           
	                            </tr>
	                        </tbody>
	                    </table>
	                    <span>※ 적용일자 : 2021. 7. 31 입찰공고분부터 적용</span>
	                    <span>※ 3(5)년 실적 : 2021. 7. 31 입찰공고분부터 적용</span>
	                </div>
	                </div><!-- add_area -->
	                </div><!-- add_box -->
	                </c:when>
					<c:when test="${search eq '2019'}">
		                <div class="add_box">
		                <div class="add_area">
		                <p class="s_tit">일반건설업종</p>
		                <p class="tit_01">경영상태 평균비율</p>
		                <div class="div_margin11">
	                    <table width="100%" class="table08 tb_08">
	                        <colgroup>
	                            <col width="auto"/>
	                            <col width="auto"/>
	                            <col width="auto"/>
	                            <col width="auto"/>
	                            <col width="auto"/>
	                        </colgroup>
	                        <tbody>
	                            <tr>
	                                <th scope="col">부채비율</th>
	                                <th scope="col">유동비율</th>
	                                <th scope="col">차입금의존도</th>
	                                <th scope="col">영업이익대비 이자보상배율</th>
	                                <th scope="col">매출액영업이익율</th>
	                            </tr>
	                            <tr>
	                                <td>110.30%</td>
	                                <td>159.10%</td>
	                                <td>20.87%</td>
	                                <td>5.30배</td>
	                                <td>4.99%</td>
	                            </tr>
	                            <tr>
	                                <th>매출액순이익율</th>
	                                <th>총자산순이익율</th>
	                                <th>총자산대비 영업현금흐름비율</th>
	                                <th>최근년도 자산회전율</th>
	                                <th>건설기술개발 투자비율</th>
	                            </tr>
	                            <tr>
	                                <td>4.41%</td>
	                                <td>3.60%</td>
	                                <td>3.85%</td>
	                                <td>0.85회</td>
	                                <td>0.08%</td>
	                            </tr>
	                        </tbody>
	                    </table>
	                    <span>※ 적용일자 : 2020. 7. 1. 입찰공고분부터 적용</span>
	                    <span>※ 3(5)년 실적 : 2020. 6. 1. 입찰공고분부터 적용</span>
	                </div>
	                </div>
	
	            	<div class="add_area">
	            	<p class="s_tit">전문건설업종</p>
	                <p class="tit_01">경영상태 평균비율</p>
	                <div class="div_margin11">
	                    <table width="100%" class="table08 tb_08">
	                        <colgroup>
	                            <col width="auto"/>
	                            <col width="auto"/>
	                            <col width="auto"/>
	                            <col width="auto"/>
	                            <col width="auto"/>
	                            <col width="auto"/>
	                            <col width="auto"/>
	                            <col width="auto"/>
	                        </colgroup>
	
	                        <thead>
	                            <tr>
	                                <th scope="col">구 분</th>
	                                <th scope="col">실내건축</th>
	                                <th scope="col">토 공</th>
	                                <th scope="col">습식방수</th>
	                                <th scope="col">석 공</th>
	                                <th scope="col">도 장</th>
	                                <th scope="col">비 계</th>
	                                <th scope="col">금속구조물창호</th>
	                            </tr>
	                        </thead>
	
	                        <tbody>
	                            <tr>
	                                <td>부채비율</td>
	                                <td>78.75%</td>
	                                <td>76.05%</td>
	                                <td>87.05%</td>
	                                <td>57.30%</td>
	                                <td>78.28%</td>
	                                <td>52.55%</td>
	                                <td>82.77%</td>
	                            </tr>
	                            <tr>
	                                <td>유동비율</td>
	                                <td>166.71%</td>
	                                <td>171.90%</td>
	                                <td>128.49%</td>
	                                <td>227.92%</td>
	                                <td>140.62%</td>
	                                <td>142.64%</td>
	                                <td>149.46%</td>
	                            </tr>
	                        </tbody>
	                    </table>
	                </div>
	                <div class="txt_pad4 div_margin11">
	                    <table width="100%" class="table08 tb_08">
	                        <colgroup>
	                            <col width="auto"/>
	                            <col width="auto"/>
	                            <col width="auto"/>
	                            <col width="auto"/>
	                            <col width="auto"/>
	                            <col width="auto"/>
	                            <col width="auto"/>
	                            <col width="auto"/>
	                            <col width="auto"/>
	                        </colgroup>
	
	                        <thead>
	                            <tr>
	                                <th scope="col">구 분</th>
	                                <th scope="col">지붕판금</th>
	                                <th scope="col">철 콘</th>
	                                <th scope="col">상하수도</th>
	                                <th scope="col">보 링</th>
	                                <th scope="col">철도궤도</th>
	                                <th scope="col">포 장</th>
	                                <th scope="col">수 중</th>
	                                <th scope="col">지하수</th>
	                            </tr>
	                        </thead>
	
	                        <tbody>
	                            <tr>
	                                <td>부채비율</td>
	                                <td>82.21%</td>
	                                <td>71.07%</td>
	                                <td>66.78%</td>
	                                <td>66.78%</td>
	                                <td>68.48%</td>
	                                <td>48.83%</td>
	                                <td>49.45%</td>
	                                <td>35.59%</td>
	                            </tr>
	                            <tr>
	                                <td>유동비율</td>
	                                <td>108.06%</td>
	                                <td>183.39%</td>
	                                <td>181.75%</td>
	                                <td>186.29%</td>
	                                <td>219.82%</td>
	                                <td>246.97%</td>
	                                <td>199.52%</td>
	                                <td>345.17%</td>
	                            </tr>
	                        </tbody>
	
	                    </table>
	                </div>
	
	                <div class="txt_pad4 div_margin11">
	                    <table width="100%" class="table08 tb_08">
	                        <colgroup>
	                            <col width="auto"/>
	                            <col width="auto"/>
	                            <col width="auto"/>
	                            <col width="auto"/>
	                            <col width="auto"/>
	                            <col width="auto"/>
	                            <col width="auto"/>
	                            <col width="auto"/>
	                            <col width="auto"/>
	                        </colgroup>
	
	                        <thead>
	                            <tr>
	                                <th scope="col">구 분</th>
	                                <th scope="col">조경식재</th>
	                                <th scope="col">조경시설</th>
	                                <th scope="col">강구조물</th>
	                                <th scope="col">승강기</th>
	                                <th scope="col">삭 도</th>
	                                <th scope="col">철강재</th>
	                                <th scope="col">준 설</th>
	                                <th scope="col">시설물유지</th>
	                            </tr>
	                        </thead>
	
	                        <tbody>
	                            <tr>
	                                <td>부채비율</td>
	                                <td>80.95%</td>                       
	                                <td>72.40%</td>                       
	                                <td>104.00%</td>                       
	                                <td>70.44%</td>                      
	                                <td>230.59%</td>                     
	                                <td>154.74%</td>                      
	                                <td>141.59%</td>                     
	                                <td>66.55%</td>                     
	                            </tr>
	                            <tr>
	                                <td>유동비율</td>
	                                <td>123.46%</td>                       
	                                <td>109.16%</td>                       
	                                <td>149.59%</td>                       
	                                <td>119.69%</td>                      
	                                <td>89.97%</td>                     
	                                <td>132.08%</td>                      
	                                <td>141.63%</td>                     
	                                <td>210.80%</td>                     
	                            </tr>
	                        </tbody>
	                    </table>
						<span>※ 적용일자 : 2020. 7. 1. 입찰공고분부터 적용</span>
						<span>※ 3(5)년 실적 : 2020. 7. 1. 입찰공고분부터 적용<b>(시설물유지관리업은 6월 1일 입찰공고분부터 적용)</b></span>
	                </div>
	                </div>
	
	            	<div class="add_area">
	            	<p class="s_tit">기계설비공사업 및 가스시설시공업종(1종)</p>
	                <p class="tit_01">경영상태 평균비율</p>
	                <div class="div_margin11">
	                    <table width="100%" class="table08 tb_08">
	                        <colgroup>
	                            <col width="40%"/>
	                            <col width="auto"/>
	                            <col width="auto"/>
	                        </colgroup>
	
	                        <thead>
	                            <tr>
	                                <th scope="col">구 분</th>
	                                <th scope="col">부채비율</th>
	                                <th scope="col">유동비율</th>
	                            </tr>
	                        </thead>
	
	                        <tbody>
	                            <tr>
	                                <td>기계설비공사업</td>
	                                <td>97.20%</td>                         
	                                <td>127.90%</td>                       
	                            </tr>
	                            <tr>
	                                <td>가스시설시공업(1종)</td>
	                                <td>125.80%</td>           
	                                <td>117.43%</td>           
	                            </tr>
	                        </tbody>
	                    </table>
	                    <span>※ 적용일자 : 2020. 7. 1 입찰공고분부터 적용</span>
	                    <span>※ 3(5)년 실적 : 2020. 6. 1 입찰공고분부터 적용</span>
	                </div>
	                </div>
	                
	            	<div class="add_area">
	            	<p class="s_tit">전기공사업종 . 정보통신공사업종 . 소방시설공사업</p>
	                <p class="tit_01">경영상태 평균비율</p>
	                <div class="div_margin11">
	                    <table width="100%" class="table08 tb_08">
	                        <colgroup>
	                            <col width="40%"/>
	                            <col width="auto"/>
	                            <col width="auto"/>
	                        </colgroup>
	
	                        <thead>
	                            <tr>
	                                <th scope="col">구 분</th>
	                                <th scope="col">부채비율</th>
	                                <th scope="col">유동비율</th>
	                            </tr>
	                        </thead>
	
	                        <tbody>
	                            <tr>
	                                <td>전기공사업종</td>
	                                <td>148.16%</td>                         
	                                <td>138.56%</td>                       
	                            </tr>
	                            <tr>
	                                <td>정보통신공사업종</td>
	                                <td>147.16%</td>           
	                                <td>124.79%</td>           
	                            </tr>
	                            <tr>
	                                <td>소방시설공사업</td>
	                                <td>104.44%</td>           
	                                <td>145.01%</td>           
	                            </tr>
	                        </tbody>
	                    </table>
	                    <span>※ 적용일자 : 2020. 7. 31 입찰공고분부터 적용</span>
	                    <span>※ 3(5)년 실적 : 2020. 7. 31 입찰공고분부터 적용</span>
	                </div>
	                </div><!-- add_area -->
	                </div><!-- add_box -->
	                </c:when>
					<c:when test="${search eq '2018'}">
		                <div class="add_box">
		                <div class="add_area">
		                <p class="s_tit">일반건설업종</p>
		                <p class="tit_01">경영상태 평균비율</p>
		                <div class="div_margin11">
	                    <table width="100%" class="table08 tb_08">
	                        <colgroup>
	                            <col width="auto"/>
	                            <col width="auto"/>
	                            <col width="auto"/>
	                            <col width="auto"/>
	                            <col width="auto"/>
	                        </colgroup>
	                        <tbody>
	                            <tr>
	                                <th scope="col">부채비율</th>
	                                <th scope="col">유동비율</th>
	                                <th scope="col">차입금의존도</th>
	                                <th scope="col">영업이익대비 이자보상배율</th>
	                                <th scope="col">매출액영업이익율</th>
	                            </tr>
	                            <tr>
	                                <td>110.72%</td>
	                                <td>151.15%</td>
	                                <td>21.00%</td>
	                                <td>6.34배</td>
	                                <td>5.70%</td>
	                            </tr>
	                            <tr>
	                                <th>매출액순이익율</th>
	                                <th>총자산순이익율</th>
	                                <th>총자산대비 영업현금흐름비율</th>
	                                <th>최근년도 자산회전율</th>
	                                <th>건설기술개발 투자비율</th>
	                            </tr>
	                            <tr>
	                                <td>5.44%</td>
	                                <td>4.62%</td>
	                                <td>4.01%</td>
	                                <td>0.85회</td>
	                                <td>0.07%</td>
	                            </tr>
	                        </tbody>
	                    </table>
	                    <span>※ 적용일자 : 2019. 7. 1. 입찰공고분부터 적용</span>
	                    <span>※ 3(5)년 실적 : 2019. 6. 3. 입찰공고분부터 적용</span>
	                </div>
	                </div>
	
	            	<div class="add_area">
	            	<p class="s_tit">전문건설업종</p>
	                <p class="tit_01">경영상태 평균비율</p>
	                <div class="div_margin11">
	                    <table width="100%" class="table08 tb_08">
	                        <colgroup>
	                            <col width="auto"/>
	                            <col width="auto"/>
	                            <col width="auto"/>
	                            <col width="auto"/>
	                            <col width="auto"/>
	                            <col width="auto"/>
	                            <col width="auto"/>
	                            <col width="auto"/>
	                        </colgroup>
	
	                        <thead>
	                            <tr>
	                                <th scope="col">구 분</th>
	                                <th scope="col">실내건축</th>
	                                <th scope="col">토 공</th>
	                                <th scope="col">습식방수</th>
	                                <th scope="col">석 공</th>
	                                <th scope="col">도 장</th>
	                                <th scope="col">비 계</th>
	                                <th scope="col">금속구조물창호</th>
	                            </tr>
	                        </thead>
	
	                        <tbody>
	                            <tr>
	                                <td>부채비율</td>
	                                <td>71.93%</td>
	                                <td>75.38%</td>
	                                <td>75.54%</td>
	                                <td>58.14%</td>
	                                <td>60.77%</td>
	                                <td>72.10%</td>
	                                <td>80.59%</td>
	                            </tr>
	                            <tr>
	                                <td>유동비율</td>
	                                <td>177.57%</td>
	                                <td>173.91%</td>
	                                <td>145.61%</td>
	                                <td>280.98%</td>
	                                <td>179.74%</td>
	                                <td>135.90%</td>
	                                <td>153.74%</td>
	                            </tr>
	                        </tbody>
	                    </table>
	                </div>
	                <div class="txt_pad4 div_margin11">
	                    <table width="100%" class="table08 tb_08">
	                        <colgroup>
	                            <col width="auto"/>
	                            <col width="auto"/>
	                            <col width="auto"/>
	                            <col width="auto"/>
	                            <col width="auto"/>
	                            <col width="auto"/>
	                            <col width="auto"/>
	                            <col width="auto"/>
	                            <col width="auto"/>
	                        </colgroup>
	
	                        <thead>
	                            <tr>
	                                <th scope="col">구 분</th>
	                                <th scope="col">지붕판금</th>
	                                <th scope="col">철 콘</th>
	                                <th scope="col">상하수도</th>
	                                <th scope="col">보 링</th>
	                                <th scope="col">철도궤도</th>
	                                <th scope="col">포 장</th>
	                                <th scope="col">수 중</th>
	                                <th scope="col">지하수</th>
	                            </tr>
	                        </thead>
	
	                        <tbody>
	                            <tr>
	                                <td>부채비율</td>
	                                <td>92.67%</td>
	                                <td>70.82%</td>
	                                <td>65.76%</td>
	                                <td>67.86%</td>
	                                <td>43.46%</td>
	                                <td>54.31%</td>
	                                <td>57.12%</td>
	                                <td>35.59%</td>
	                            </tr>
	                            <tr>
	                                <td>유동비율</td>
	                                <td>113.55%</td>
	                                <td>184.87%</td>
	                                <td>189.11%</td>
	                                <td>184.17%</td>
	                                <td>242.85%</td>
	                                <td>228.49%</td>
	                                <td>189.13%</td>
	                                <td>345.17%</td>
	                            </tr>
	                        </tbody>
	
	                    </table>
	                </div>
	
	                <div class="txt_pad4 div_margin11">
	                    <table width="100%" class="table08 tb_08">
	                        <colgroup>
	                            <col width="auto"/>
	                            <col width="auto"/>
	                            <col width="auto"/>
	                            <col width="auto"/>
	                            <col width="auto"/>
	                            <col width="auto"/>
	                            <col width="auto"/>
	                            <col width="auto"/>
	                            <col width="auto"/>
	                        </colgroup>
	
	                        <thead>
	                            <tr>
	                                <th scope="col">구 분</th>
	                                <th scope="col">조경식재</th>
	                                <th scope="col">조경시설</th>
	                                <th scope="col">강구조물</th>
	                                <th scope="col">승강기</th>
	                                <th scope="col">삭 도</th>
	                                <th scope="col">철강재</th>
	                                <th scope="col">준 설</th>
	                                <th scope="col">시설물유지</th>
	                            </tr>
	                        </thead>
	
	                        <tbody>
	                            <tr>
	                                <td>부채비율</td>
	                                <td>90.01%</td>                       
	                                <td>75.82%</td>                       
	                                <td>131.94%</td>                       
	                                <td>85.94%</td>                      
	                                <td>236.80%</td>                     
	                                <td>113.19%</td>                      
	                                <td>146.78%</td>                     
	                                <td>70.41%</td>                     
	                            </tr>
	                            <tr>
	                                <td>유동비율</td>
	                                <td>118.13%</td>                       
	                                <td>126.58%</td>                       
	                                <td>138.98%</td>                       
	                                <td>115.52%</td>                      
	                                <td>78.48%</td>                     
	                                <td>129.76%</td>                      
	                                <td>135.39%</td>                     
	                                <td>205.94%</td>                     
	                            </tr>
	                        </tbody>
	                    </table>
						<span>※ 적용일자 : 2019. 7. 1. 입찰공고분부터 적용</span>
						<span>※ 3(5)년 실적 : 2019. 7. 1. 입찰공고분부터 적용<b>(시설물유지관리업은 6월 3일 입찰공고분부터 적용)</b></span>
	                </div>
	                </div>
	
	            	<div class="add_area">
	            	<p class="s_tit">기계설비공사업 및 가스시설시공업종(1종)</p>
	                <p class="tit_01">경영상태 평균비율</p>
	                <div class="div_margin11">
	                    <table width="100%" class="table08 tb_08">
	                        <colgroup>
	                            <col width="40%"/>
	                            <col width="auto"/>
	                            <col width="auto"/>
	                        </colgroup>
	
	                        <thead>
	                            <tr>
	                                <th scope="col">구 분</th>
	                                <th scope="col">부채비율</th>
	                                <th scope="col">유동비율</th>
	                            </tr>
	                        </thead>
	
	                        <tbody>
	                            <tr>
	                                <td>기계설비공사업</td>
	                                <td>105.66%</td>                         
	                                <td>121.22%</td>                       
	                            </tr>
	                            <tr>
	                                <td>가스시설시공업(1종)</td>
	                                <td>135.89%</td>           
	                                <td>114.47%</td>           
	                            </tr>
	                        </tbody>
	                    </table>
	                    <span>※ 적용일자 : 2019. 7. 1 입찰공고분부터 적용</span>
	                    <span>※ 3(5)년 실적 : 2019. 6. 3 입찰공고분부터 적용</span>
	                </div>
	                </div>
	                
	            	<div class="add_area">
	            	<p class="s_tit">전기공사업종 . 정보통신공사업종 . 소방시설공사업</p>
	                <p class="tit_01">경영상태 평균비율</p>
	                <div class="div_margin11">
	                    <table width="100%" class="table08 tb_08">
	                        <colgroup>
	                            <col width="40%"/>
	                            <col width="auto"/>
	                            <col width="auto"/>
	                        </colgroup>
	
	                        <thead>
	                            <tr>
	                                <th scope="col">구 분</th>
	                                <th scope="col">부채비율</th>
	                                <th scope="col">유동비율</th>
	                            </tr>
	                        </thead>
	
	                        <tbody>
	                            <tr>
	                                <td>전기공사업종</td>
	                                <td>149.57%</td>                         
	                                <td>137.34%</td>                       
	                            </tr>
	                            <tr>
	                                <td>정보통신공사업종</td>
	                                <td>147.66%</td>           
	                                <td>124.54%</td>           
	                            </tr>
	                            <tr>
	                                <td>소방시설공사업</td>
	                                <td>116.23%</td>           
	                                <td>140.06%</td>           
	                            </tr>
	                        </tbody>
	                    </table>
	                    <span>※ 적용일자 : 2019. 7. 31 입찰공고분부터 적용</span>
	                    <span>※ 3(5)년 실적 : 2019. 7. 31 입찰공고분부터 적용</span>
	                </div>
	                </div><!-- add_area -->
	                </div><!-- add_box -->
	                </c:when>
					<c:when test="${search eq '2017'}">
	                
	                <div class="add_box">
	                <div class="add_area">
	                <p class="s_tit">일반건설업종</p>
	                <p class="tit_01">경영상태 평균비율</p>
	                <div class="div_margin11">
                    <table width="100%" class="table08 tb_08">
                        <colgroup>
                            <col width="auto"/>
                            <col width="auto"/>
                            <col width="auto"/>
                            <col width="auto"/>
                            <col width="auto"/>
                        </colgroup>
                        <tbody>
                            <tr>
                                <th scope="col">부채비율</th>
                                <th scope="col">유동비율</th>
                                <th scope="col">차입금의존도</th>
                                <th scope="col">영업이익대비 이자보상배율</th>
                                <th scope="col">매출액영업이익율</th>
                            </tr>
                            <tr>
                                <td>117.02%</td>
                                <td>142.35%</td>
                                <td>21.75%</td>
                                <td>6.97배</td>
                                <td>5.87%</td>
                            </tr>
                            <tr>
                                <th>매출액순이익율</th>
                                <th>총자산순이익율</th>
                                <th>총자산대비 영업현금흐름비율</th>
                                <th>최근년도 자산회전율</th>
                                <th>건설기술개발 투자비율</th>
                            </tr>
                            <tr>
                                <td>5.48%</td>
                                <td>4.78%</td>
                                <td>3.41%</td>
                                <td>0.87회</td>
                                <td>0.08%</td>
                            </tr>
                        </tbody>
                    </table>
                    <span>※ 적용일자 : 2018. 7. 1. 입찰공고분부터 적용</span>
                    <span>※ 3(5)년 실적 : 2018. 6. 1. 입찰공고분부터 적용</span>
                </div>
                </div>

            	<div class="add_area">
            	<p class="s_tit">전문건설업종</p>
                <p class="tit_01">경영상태 평균비율</p>
                <div class="div_margin11">
                    <table width="100%" class="table08 tb_08">
                        <colgroup>
                            <col width="auto"/>
                            <col width="auto"/>
                            <col width="auto"/>
                            <col width="auto"/>
                            <col width="auto"/>
                            <col width="auto"/>
                            <col width="auto"/>
                            <col width="auto"/>
                        </colgroup>

                        <thead>
                            <tr>
                                <th scope="col">구 분</th>
                                <th scope="col">실내건축</th>
                                <th scope="col">토 공</th>
                                <th scope="col">습식방수</th>
                                <th scope="col">석 공</th>
                                <th scope="col">도 장</th>
                                <th scope="col">비 계</th>
                                <th scope="col">금속구조물창호</th>
                            </tr>
                        </thead>

                        <tbody>
                            <tr>
                                <td>부채비율</td>
                                <td>80.1%</td>
                                <td>82.89%</td>
                                <td>83.31%</td>
                                <td>59.75%</td>
                                <td>70.5%</td>
                                <td>81.65%</td>
                                <td>80.33%</td>
                            </tr>
                            <tr>
                                <td>유동비율</td>
                                <td>148.98%</td>
                                <td>158.43%</td>
                                <td>108.28%</td>
                                <td>244.48%</td>
                                <td>118.92%</td>
                                <td>120.71%</td>
                                <td>145.46%</td>
                            </tr>
                        </tbody>
                    </table>
                </div>
                <div class="txt_pad4 div_margin11">
                    <table width="100%" class="table08 tb_08">
                        <colgroup>
                            <col width="auto"/>
                            <col width="auto"/>
                            <col width="auto"/>
                            <col width="auto"/>
                            <col width="auto"/>
                            <col width="auto"/>
                            <col width="auto"/>
                            <col width="auto"/>
                            <col width="auto"/>
                        </colgroup>

                        <thead>
                            <tr>
                                <th scope="col">구 분</th>
                                <th scope="col">지붕판금</th>
                                <th scope="col">철 콘</th>
                                <th scope="col">상하수도</th>
                                <th scope="col">보 링</th>
                                <th scope="col">철도궤도</th>
                                <th scope="col">포 장</th>
                                <th scope="col">수 중</th>
                                <th scope="col">지하수</th>
                            </tr>
                        </thead>

                        <tbody>
                            <tr>
                                <td>부채비율</td>
                                <td>90.28%</td>
                                <td>77.46%</td>
                                <td>73.02%</td>
                                <td>74.8%</td>
                                <td>58.05%</td>
                                <td>62.1%</td>
                                <td>73.62%</td>
                                <td>77.2%</td>
                            </tr>
                            <tr>
                                <td>유동비율</td>
                                <td>93.58%</td>
                                <td>168.26%</td>
                                <td>176.76%</td>
                                <td>188.23%</td>
                                <td>173.02%</td>
                                <td>226.2%</td>
                                <td>142.29%</td>
                                <td>147.4%</td>
                            </tr>
                        </tbody>

                    </table>
                </div>

                <div class="txt_pad4 div_margin11">
                    <table width="100%" class="table08 tb_08">
                        <colgroup>
                            <col width="auto"/>
                            <col width="auto"/>
                            <col width="auto"/>
                            <col width="auto"/>
                            <col width="auto"/>
                            <col width="auto"/>
                            <col width="auto"/>
                            <col width="auto"/>
                            <col width="auto"/>
                        </colgroup>

                        <thead>
                            <tr>
                                <th scope="col">구 분</th>
                                <th scope="col">조경식재</th>
                                <th scope="col">조경시설</th>
                                <th scope="col">강구조물</th>
                                <th scope="col">승강기</th>
                                <th scope="col">삭 도</th>
                                <th scope="col">철강재</th>
                                <th scope="col">준 설</th>
                                <th scope="col">시설물유지</th>
                            </tr>
                        </thead>

                        <tbody>
                            <tr>
                                <td>부채비율</td>
                                <td>93.92%</td>                       
                                <td>79.02%</td>                       
                                <td>111.99%</td>                       
                                <td>86.08%</td>                      
                                <td>124.86%</td>                     
                                <td>140.91%</td>                      
                                <td>180.38%</td>                     
                                <td>77.99%</td>                     
                            </tr>
                            <tr>
                                <td>유동비율</td>
                                <td>120.7%</td>                       
                                <td>111.45%</td>                       
                                <td>117.73%</td>                       
                                <td>110.72%</td>                      
                                <td>62.69%</td>                     
                                <td>113.53%</td>                      
                                <td>120.32%</td>                     
                                <td>193.42%</td>                     
                            </tr>
                        </tbody>
                    </table>
					<span>※ 적용일자 : 2018. 7. 2. 입찰공고분부터 적용</span>
					<span>※ 3(5)년 실적 : 2018. 7. 2. 입찰공고분부터 적용<b>(시설물유지관리업은 6월 1일 입찰공고분부터 적용)</b></span>
                </div>
                </div>

            	<div class="add_area">
            	<p class="s_tit">기계설비공사업 및 가스시설시공업종(1종)</p>
                <p class="tit_01">경영상태 평균비율</p>
                <div class="div_margin11">
                    <table width="100%" class="table08 tb_08">
                        <colgroup>
                            <col width="40%"/>
                            <col width="auto"/>
                            <col width="auto"/>
                        </colgroup>

                        <thead>
                            <tr>
                                <th scope="col">구 분</th>
                                <th scope="col">부채비율</th>
                                <th scope="col">유동비율</th>
                            </tr>
                        </thead>

                        <tbody>
                            <tr>
                                <td>기계설비공사업</td>
                                <td>98.55%</td>                         
                                <td>131.52%</td>                       
                            </tr>
                            <tr>
                                <td>가스시설시공업(1종)</td>
                                <td>137.63%</td>           
                                <td>109.61%</td>           
                            </tr>
                        </tbody>
                    </table>
                    <span>※ 적용일자 : 2018. 7. 2 입찰공고분부터 적용</span>
                    <span>※ 3(5)년 실적 : 2018. 6. 1 입찰공고분부터 적용</span>
                </div>
                </div>
                
            	<div class="add_area">
            	<p class="s_tit">전기공사업종 . 정보통신공사업종 . 소방시설공사업</p>
                <p class="tit_01">경영상태 평균비율</p>
                <div class="div_margin11">
                    <table width="100%" class="table08 tb_08">
                        <colgroup>
                            <col width="40%"/>
                            <col width="auto"/>
                            <col width="auto"/>
                        </colgroup>

                        <thead>
                            <tr>
                                <th scope="col">구 분</th>
                                <th scope="col">부채비율</th>
                                <th scope="col">유동비율</th>
                            </tr>
                        </thead>

                        <tbody>
                            <tr>
                                <td>전기공사업종</td>
                                <td>150.93%</td>                         
                                <td>136.69%</td>                       
                            </tr>
                            <tr>
                                <td>정보통신공사업종</td>
                                <td>148.29%</td>           
                                <td>124.1%</td>           
                            </tr>
                            <tr>
                                <td>소방시설공사업</td>
                                <td>120.82%</td>           
                                <td>135.42%</td>           
                            </tr>
                        </tbody>
                    </table>
                    <span>※ 적용일자 : 2018. 7. 31 입찰공고분부터 적용</span>
                    <span>※ 3(5)년 실적 : 2018. 7. 31 입찰공고분부터 적용</span>
                </div>
                </div><!-- add_area -->
                </div><!-- add_box -->
                </c:when>	
                <c:when test="${search eq '2016'}">
                
                <div class="add_box">
                <div class="add_area">
                <p class="s_tit">일반건설업종</p>
                <p class="tit_01">경영상태 평균비율</p>
                <div class="div_margin11">
                    <table width="100%" class="table08 tb_08">
                        <colgroup>
                            <col width="auto"/>
                            <col width="auto"/>
                            <col width="auto"/>
                            <col width="auto"/>
                            <col width="auto"/>
                        </colgroup>
                        <tbody>
                            <tr>
                                <th scope="col">부채비율</th>
                                <th scope="col">유동비율</th>
                                <th scope="col">차입금의존도</th>
                                <th scope="col">영업이익대비 이자보상배율</th>
                                <th scope="col">매출액영업이익율</th>
                            </tr>
                            <tr>
                                <td>132.53%</td>
                                <td>134.68%</td>
                                <td>22.86%</td>
                                <td>4.19배</td>
                                <td>4.26%</td>
                            </tr>
                            <tr>
                                <th>매출액순이익율</th>
                                <th>총자산순이익율</th>
                                <th>총자산대비 영업현금흐름비율</th>
                                <th>최근년도 자산회전율</th>
                                <th>건설기술개발 투자비율</th>
                            </tr>
                            <tr>
                                <td>3.08%</td>
                                <td>2.62%</td>
                                <td>5.24%</td>
                                <td>0.86회</td>
                                <td>0.10%</td>
                            </tr>
                        </tbody>
                    </table>
                    <span>※ 적용일자 : 2017. 7. 1. 입찰공고분부터 적용</span>
                    <span>※ 3(5)년 실적 : 2017. 7. 1. 입찰공고분부터 적용</span>
                </div>
                </div>

            	<div class="add_area">
            	<p class="s_tit">전문건설업종</p>
                <p class="tit_01">경영상태 평균비율</p>
                <div class="div_margin11">
                    <table width="100%" class="table08 tb_08">
                        <colgroup>
                            <col width="auto"/>
                            <col width="auto"/>
                            <col width="auto"/>
                            <col width="auto"/>
                            <col width="auto"/>
                            <col width="auto"/>
                            <col width="auto"/>
                            <col width="auto"/>
                        </colgroup>

                        <thead>
                            <tr>
                                <th scope="col">구 분</th>
                                <th scope="col">실내건축</th>
                                <th scope="col">토 공</th>
                                <th scope="col">습식방수</th>
                                <th scope="col">석 공</th>
                                <th scope="col">도 장</th>
                                <th scope="col">비 계</th>
                                <th scope="col">금속구조물창호</th>
                            </tr>
                        </thead>

                        <tbody>
                            <tr>
                                <td>부채비율</td>
                                <td>80.50%</td>
                                <td>84.56%</td>
                                <td>83.49%</td>
                                <td>57.06%</td>
                                <td>67.79%</td>
                                <td>88.35%</td>
                                <td>84.86%</td>
                            </tr>
                            <tr>
                                <td>유동비율</td>
                                <td>145.30%</td>
                                <td>166.13%</td>
                                <td>110.02%</td>
                                <td>236.43%</td>
                                <td>128.68%</td>
                                <td>124.44%</td>
                                <td>142.35%</td>
                            </tr>
                        </tbody>
                    </table>
                </div>
                <div class="txt_pad4 div_margin11">
                    <table width="100%" class="table08 tb_08">
                        <colgroup>
                            <col width="auto"/>
                            <col width="auto"/>
                            <col width="auto"/>
                            <col width="auto"/>
                            <col width="auto"/>
                            <col width="auto"/>
                            <col width="auto"/>
                            <col width="auto"/>
                        </colgroup>

                        <thead>
                            <tr>
                                <th scope="col">구 분</th>
                                <th scope="col">지붕판금</th>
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
                                <td>99.74%</td>
                                <td>78.59%</td>
                                <td>59.76%</td>
                                <td>90.30%</td>
                                <td>197.89%</td>
                                <td>65.26%</td>
                                <td>65.68%</td>
                            </tr>
                            <tr>
                                <td>유동비율</td>
                                <td>106.88%</td>
                                <td>176.66%</td>
                                <td>176.14%</td>
                                <td>152.12%</td>
                                <td>121.61%</td>
                                <td>203.77%</td>
                                <td>170.74%</td>
                            </tr>
                        </tbody>

                    </table>
                </div>

                <div class="txt_pad4 div_margin11">
                    <table width="100%" class="table08 tb_08">
                        <colgroup>
                            <col width="auto"/>
                            <col width="auto"/>
                            <col width="auto"/>
                            <col width="auto"/>
                            <col width="auto"/>
                            <col width="auto"/>
                            <col width="auto"/>
                            <col width="auto"/>
                            <col width="auto"/>
                        </colgroup>

                        <thead>
                            <tr>
                                <th scope="col">구 분</th>
                                <th scope="col">조경식재</th>
                                <th scope="col">조경시설</th>
                                <th scope="col">강구조물</th>
                                <th scope="col">승강기</th>
                                <th scope="col">삭 도</th>
                                <th scope="col">철강재</th>
                                <th scope="col">준 설</th>
                                <th scope="col">시설물유지</th>
                            </tr>
                        </thead>

                        <tbody>
                            <tr>
                                <td>부채비율</td>
                                <td>108.17%</td>                       
                                <td>87.00%</td>                       
                                <td>107.07%</td>                       
                                <td>98.96%</td>                      
                                <td>123.86%</td>                     
                                <td>176.98%</td>                      
                                <td>182.58%</td>                     
                                <td>81.50%</td>                     
                            </tr>
                            <tr>
                                <td>유동비율</td>
                                <td>115.02%</td>                       
                                <td>111.89%</td>                       
                                <td>145.48%</td>                       
                                <td>111.81%</td>                      
                                <td>58.09%</td>                     
                                <td>106.11%</td>                      
                                <td>132.80%</td>                     
                                <td>193.15%</td>                     
                            </tr>
                        </tbody>
                    </table>
					<span>※ 적용일자 : 2017. 8. 1. 입찰공고분부터 적용</span>
					<span>※ 3(5)년 실적 : 2017. 8. 1. 입찰공고분부터 적용<b>(시설물유지관리업은 6월 1일 입찰공고분부터 적용)</b></span>
                </div>
                </div>

            	<div class="add_area">
            	<p class="s_tit">기계설비공사업 및 가스시설시공업종(1종)</p>
                <p class="tit_01">경영상태 평균비율</p>
                <div class="div_margin11">
                    <table width="100%" class="table08 tb_08">
                        <colgroup>
                            <col width="40%"/>
                            <col width="auto"/>
                            <col width="auto"/>
                        </colgroup>

                        <thead>
                            <tr>
                                <th scope="col">구 분</th>
                                <th scope="col">부채비율</th>
                                <th scope="col">유동비율</th>
                            </tr>
                        </thead>

                        <tbody>
                            <tr>
                                <td>기계설비공사업</td>
                                <td>104.78%</td>                         
                                <td>131.17%</td>                       
                            </tr>
                            <tr>
                                <td>가스시설시공업(1종)</td>
                                <td>155.60%</td>           
                                <td>113.06%</td>           
                            </tr>
                        </tbody>
                    </table>
                    <span>※ 적용일자 : 2017. 8. 1 입찰공고분부터 적용</span>
                    <span>※ 3(5)년 실적 : 2017. 8. 1 입찰공고분부터 적용</span>
                </div>
                </div>
                
            	<div class="add_area">
            	<p class="s_tit">전기공사업종 . 정보통신공사업종 . 소방시설공사업</p>
                <p class="tit_01">경영상태 평균비율</p>
                <div class="div_margin11">
                    <table width="100%" class="table08 tb_08">
                        <colgroup>
                            <col width="40%"/>
                            <col width="auto"/>
                            <col width="auto"/>
                        </colgroup>

                        <thead>
                            <tr>
                                <th scope="col">구 분</th>
                                <th scope="col">부채비율</th>
                                <th scope="col">유동비율</th>
                            </tr>
                        </thead>

                        <tbody>
                            <tr>
                                <td>전기공사업종</td>
                                <td>154.25%</td>                         
                                <td>135.28%</td>                       
                            </tr>
                            <tr>
                                <td>정보통신공사업종</td>
                                <td>148.76%</td>           
                                <td>125.04%</td>           
                            </tr>
                            <tr>
                                <td>소방시설공사업</td>
                                <td>133.54%</td>           
                                <td>134.31%</td>           
                            </tr>
                        </tbody>
                    </table>
                    <span>※ 적용일자 : 2017. 7. 31 입찰공고분부터 적용</span>
                    <span>※ 3(5)년 실적 : 2017. 7. 31 입찰공고분부터 적용</span>
                </div>
                </div><!-- add_area -->
                </div><!-- add_box -->
                </c:when>
                
                
                <%-- <c:when test="${search eq '2015'}">
                <div class="add_box">
                
                <div class="add_area">
                <p class="s_tit">일반건설업종</p>
                <p class="tit_01">경영상태 평균비율</p>
                <div class="div_margin11">
                    <table width="100%" class="table08 tb_08">
                        <colgroup>
                            <col width="auto"/>
                            <col width="auto"/>
                            <col width="auto"/>
                            <col width="auto"/>
                            <col width="auto"/>
                        </colgroup>
                        <tbody>
                            <tr>
                                <th scope="col">부채비율</th>
                                <th scope="col">유동비율</th>
                                <th scope="col">차입금의존도</th>
                                <th scope="col">영업이익대비 이자보상배율</th>
                                <th scope="col">매출액영업이익율</th>
                            </tr>
                            <tr>
                                <td>149.26%</td>
                                <td>131.63%</td>
                                <td>25.49%</td>
                                <td>0.58배</td>
                                <td>0.62%</td>
                            </tr>
                            <tr>
                                <th>매출액순이익율</th>
                                <th>총자산순이익율</th>
                                <th>총자산대비 영업현금흐름비율</th>
                                <th>최근년도 자산회전율</th>
                                <th>건설기술개발 투자비율</th>
                            </tr>
                            <tr>
                                <td>1.41%</td>
                                <td>1.13%</td>
                                <td>2.59%</td>
                                <td>0.85회</td>
                                <td>0.13%</td>
                            </tr>
                        </tbody>
                    </table>
                    <span>※ 적용일자 : 2016. 7. 1. 입찰공고분부터 적용</span>
                    <span>※ 3(5)년 실적 : 2016. 6. 1. 입찰공고분부터 적용</span>
                </div>
                </div><!-- add_area -->

            	<div class="add_area">
            	<p class="s_tit">전문건설업종</p>
                <p class="tit_01">경영상태 평균비율</p>
                <div class="div_margin11">
                    <table width="100%" class="table08 tb_08">
                        <colgroup>
                            <col width="auto"/>
                            <col width="auto"/>
                            <col width="auto"/>
                            <col width="auto"/>
                            <col width="auto"/>
                            <col width="auto"/>
                            <col width="auto"/>
                            <col width="auto"/>
                        </colgroup>

                        <thead>
                            <tr>
                                <th scope="col">구 분</th>
                                <th scope="col">실내건축</th>
                                <th scope="col">토 공</th>
                                <th scope="col">습식방수</th>
                                <th scope="col">석 공</th>
                                <th scope="col">도 장</th>
                                <th scope="col">비 계</th>
                                <th scope="col">금속구조물창호</th>
                            </tr>
                        </thead>

                        <tbody>
                            <tr>
                                <td>부채비율</td>
                                <td>76.26%</td>
                                <td>96.33%</td>
                                <td>76.83%</td>
                                <td>100.56%</td>
                                <td>72.54%</td>
                                <td>104.19%</td>
                                <td>92.91%</td>
                            </tr>
                            <tr>
                                <td>유동비율</td>
                                <td>105.24%</td>
                                <td>123.99%</td>
                                <td>113.25%</td>
                                <td>103.53%</td>
                                <td>128.41%</td>
                                <td>109.63%</td>
                                <td>126.87%</td>
                            </tr>
                        </tbody>
                    </table>
                </div>
                <div class="txt_pad4 div_margin11">
                    <table width="100%" class="table08 tb_08">
                        <colgroup>
                            <col width="auto"/>
                            <col width="auto"/>
                            <col width="auto"/>
                            <col width="auto"/>
                            <col width="auto"/>
                            <col width="auto"/>
                            <col width="auto"/>
                            <col width="auto"/>
                        </colgroup>

                        <thead>
                            <tr>
                                <th scope="col">구 분</th>
                                <th scope="col">지붕판금</th>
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
                                <td>104.21%</td>
                                <td>85.03%</td>
                                <td>68.9%</td>
                                <td>88.79%</td>
                                <td>121.94%</td>
                                <td>61.21%</td>
                                <td>67.83%</td>
                            </tr>
                            <tr>
                                <td>유동비율</td>
                                <td>103.53%</td>
                                <td>138.28%</td>
                                <td>193.48%</td>
                                <td>149.62%</td>
                                <td>143.21%</td>
                                <td>197.17%</td>
                                <td>177.63%</td>
                            </tr>
                        </tbody>

                    </table>
                </div>

                <div class="txt_pad4 div_margin11">
                    <table width="100%" class="table08 tb_08">
                        <colgroup>
                            <col width="auto"/>
                            <col width="auto"/>
                            <col width="auto"/>
                            <col width="auto"/>
                            <col width="auto"/>
                            <col width="auto"/>
                            <col width="auto"/>
                            <col width="auto"/>
                            <col width="auto"/>
                        </colgroup>

                        <thead>
                            <tr>
                                <th scope="col">구 분</th>
                                <th scope="col">조경식재</th>
                                <th scope="col">조경시설</th>
                                <th scope="col">강구조물</th>
                                <th scope="col">승강기</th>
                                <th scope="col">삭 도</th>
                                <th scope="col">철강재</th>
                                <th scope="col">준 설</th>
                                <th scope="col">시설물유지</th>
                            </tr>
                        </thead>

                        <tbody>
                            <tr>
                                <td>부채비율</td>
                                <td>115.07%</td>                       
                                <td>93.2%</td>                       
                                <td>85.6%</td>                       
                                <td>112.78%</td>                      
                                <td>158%</td>                     
                                <td>223.43%</td>                      
                                <td>160.65%</td>                     
                                <td>76.98%</td>                     
                            </tr>
                            <tr>
                                <td>유동비율</td>
                                <td>110.07%</td>                       
                                <td>106.94%</td>                       
                                <td>140.87%</td>                       
                                <td>107.84%</td>                      
                                <td>57.55%</td>                     
                                <td>102.35%</td>                      
                                <td>141.36%</td>                     
                                <td>202.56%</td>                     
                            </tr>
                        </tbody>
                    </table>
					<span>※ 적용일자 : 2016. 7. 1. 입찰공고분부터 적용</span>
					<span>※ 3(5)년 실적 : 2016. 7. 1. 입찰공고분부터 적용<b>(시설물유지관리업은 6월 1일 입찰공고분부터 적용)</b></span>
                </div>
                </div><!-- add_area -->

            	<div class="add_area">
            	<p class="s_tit">기계설비공사업 및 가스시설시공업종(1종)</p>
                <p class="tit_01">경영상태 평균비율</p>
                <div class="div_margin11">
                    <table width="100%" class="table08 tb_08">
                        <colgroup>
                            <col width="40%"/>
                            <col width="auto"/>
                            <col width="auto"/>
                        </colgroup>

                        <thead>
                            <tr>
                                <th scope="col">구 분</th>
                                <th scope="col">부채비율</th>
                                <th scope="col">유동비율</th>
                            </tr>
                        </thead>

                        <tbody>
                            <tr>
                                <td>기계설비공사업</td>
                                <td>122.27%</td>                         
                                <td>123.43%</td>                       
                            </tr>
                            <tr>
                                <td>가스시설시공업(1종)</td>
                                <td>169.75%</td>           
                                <td>115.57%</td>           
                            </tr>
                        </tbody>
                    </table>
                    <span>※ 적용일자 : 2016. 7. 1 입찰공고분부터 적용</span>
                    <span>※ 3(5)년 실적 : 2016. 6. 1 입찰공고분부터 적용</span>
                </div>
                </div><!-- add_area -->
                
            	<div class="add_area">
            	<p class="s_tit">전기공사업종</p>
                <p class="tit_01">경영상태 평균비율</p>
                <div class="div_margin11">
                    <table width="100%" class="table08 tb_08">
                        <colgroup>
                            <col width="auto"/>
                            <col width="auto"/>
                            <col width="auto"/>
                            <col width="auto"/>
                            <col width="auto"/>
                            <col width="auto"/>
                            <col width="auto"/>
                        </colgroup>

                        <thead>
                            <tr>
                                <th scope="col">부채비율</th>
                                <th scope="col">유동비율</th>
                                <th scope="col">매출액순이익율</th>
                                <th scope="col">자산회전율</th>
                                <th scope="col">매출액 영업이익율</th>
                                <th scope="col">영업이익대비 이자보상배율</th>
                                <th scope="col">총자산 순이익율</th>
                            </tr>
                        </thead>

                        <tbody>
                            <tr>
                                <td>160.90%</td>
                                <td>133.44%</td>                         
                                <td>2.58%</td>                       
                                <td>0.86회</td>                       
                                <td>3.39%</td>                       
                                <td>2.24배</td>                          
                                <td>2.21%</td>                         
                            </tr>
                        </tbody>
                    </table>
                    <span>※ 적용일자 : 2016. 7. 29 입찰공고분부터 적용</span>
                    <span>※ 3(5)년 실적 : 2016. 7. 29 입찰공고분부터 적용</span>
                </div>
                </div><!-- add_area -->
                
            	<div class="add_area">
            	<p class="s_tit">정보통신공사업종</p>
                <p class="tit_01">경영상태 평균비율</p>
                <div class="div_margin11">
                    <table width="100%" class="table08 tb_08">
                        <colgroup>
                            <col width="auto"/>
                            <col width="auto"/>
                            <col width="auto"/>
                            <col width="auto"/>
                            <col width="auto"/>
                            <col width="auto"/>
                            <col width="auto"/>
                        </colgroup>

                        <thead>
                            <tr>
                                <th scope="col">부채비율</th>
                                <th scope="col">유동비율</th>
                                <th scope="col">매출액순이익율</th>
                                <th scope="col">매출액영업익율</th>
                                <th scope="col">자산회전율</th>
                                <th scope="col">차입금의존도</th>
                                <th scope="col">총자산 순이익율</th>
                            </tr>
                        </thead>

                        <tbody>
                            <tr>
                                <td>146.63%</td>
                                <td>128.64%</td>                         
                                <td>0.29%</td>                       
                                <td>2.30%</td>                       
                                <td>0.86회</td>                       
                                <td>26.13%</td>                       
                                <td>0.25%</td>                         
                            </tr>
                        </tbody>
                    </table>
                    <span>※ 적용일자 : 2016. 7. 31 입찰공고분부터 적용</span>
                    <span>※ 3(5)년 실적 : 2016. 7. 31 입찰공고분부터 적용</span>
                </div>
                </div><!-- add_area -->
                
                <div class="add_area">
            	<p class="s_tit">소방시설공사업</p>
                <p class="tit_01">경영상태 평균비율</p>
                <div class="div_margin11">
                    <table width="100%" class="table08 tb_08">
                        <colgroup>
                            <col width="auto"/>
                            <col width="auto"/>
                            <col width="auto"/>
                            <col width="auto"/>
                            <col width="auto"/>
                        </colgroup>

                        <thead>
                            <tr>
                                <th scope="col">부채비율</th>
                                <th scope="col">유동비율</th>
                                <th scope="col">자산회전율</th>
                                <th scope="col">매출액순이익율</th>
                                <th scope="col">매출액영업익율</th>
                            </tr>
                        </thead>

                        <tbody>
                            <tr>
                                <td>154.89%</td>
                                <td>128.17%</td>                         
                                <td>0.88회</td>                       
                                <td>-</td>                       
                                <td>-</td>                       
                            </tr>
                        </tbody>
                    </table>
                    <span>※ 적용기간 : 2016. 7. 29 입찰공고분부터 적용</span>
                    <span>※ 3(5)년 실적 : 2016. 7. 29 입찰공고분부터 적용</span>
                </div>
                </div><!-- add_area -->
                
                </div><!-- add_box -->
                </c:when> --%>
                </c:choose>

					<!--[Txt]-->
					<c:if test="${search eq '2014' or search eq '2013'}">
					<!-- <div class="div_margin9"> -->
					<div class="add_box">
						
						<div class="add_area area_2">

						<!-- <div class="content_ico_div5"> -->
						<p class="s_tit">
							<c:choose>
							<c:when test="${search eq '2014'}">2014</c:when>
							<c:otherwise>2013</c:otherwise>
						</c:choose>년도말 기준 종합건설업등 경영상태 평균비율 공고
						<!-- </div> -->
						</p>
						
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
										<th scope="col">미장방수</th>
										<th scope="col">석 공</th>
										<th scope="col">도 장</th>
										<th scope="col">비 계</th>
										<th scope="col">금속구조</th>
									</tr>
								</thead>

								<tbody>
									<tr>
										<td>부채비율</td>
										<c:choose>
										<c:when test="${search eq '2013'}">
										<td>78.24%</td>
										<td>99.14%</td>
										<td>93.39%</td>
										<td>81.84%</td>
										<td>84.79%</td>
										<td>111.54%</td>
										<td>89.6%</td>
										</c:when>
										<c:when test="${search eq '2014'}">
										<td>73.23%</td>
										<td>79.62%</td>
										<td>85.18%</td>
										<td>65.20%</td>
										<td>76.88%</td>
										<td>84.63%</td>
										<td>78.73%</td>
										</c:when>
										<%-- <c:when test="${search eq '2015'}">
										<td>76.26%</td>
										<td>96.33%</td>
										<td>76.83%</td>
										<td>100.56%</td>
										<td>72.54%</td>
										<td>104.19%</td>
										<td>92.91%</td>
										</c:when>
										<c:when test="${search eq '2016'}">
										<td>80.50%</td>
										<td>84.56%</td>
										<td>83.49%</td>
										<td>57.06%</td>
										<td>67.79%</td>
										<td>88.35%</td>
										<td>84.86%</td>
										</c:when> --%>
										</c:choose>
									</tr>
									
									<tr>
										<td>유동비율</td>
										<c:choose>
										<c:when test="${search eq '2013'}">
										<td>140.4%</td>
										<td>141.61%</td>
										<td>118.22%</td>
										<td>153.39%</td>
										<td>125.13%</td>
										<td>120.02%</td>
										<td>141.68%</td>
										</c:when>
										<c:when test="${search eq '2014'}">
										<td>158.91%</td>
										<td>168.14%</td>
										<td>119.24%</td>
										<td>205.56%</td>
										<td>127.88%</td>
										<td>154.27%</td>
										<td>149.15%</td>
										</c:when>
										<%-- <c:when test="${search eq '2015'}">
										<td>150.24%</td>
										<td>123.99%</td>
										<td>113.25%</td>
										<td>103.53%</td>
										<td>128.41%</td>
										<td>109.63%</td>
										<td>126.87%</td>
										</c:when>
										<c:when test="${search eq '2016'}">
										<td>145.30%</td>
										<td>166.13%</td>
										<td>110.02%</td>
										<td>236.43%</td>
										<td>128.68%</td>
										<td>124.44%</td>
										<td>142.35%</td>
										</c:when> --%>
										</c:choose>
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
										<th scope="col">지붕판금</th>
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
										<c:choose>
										<c:when test="${search eq '2013'}">
										<td>108.46%</td>
										<td>83.84%</td>
										<td>82.65%</td>
										<td>114.61%</td>
										<td>119.6%</td>
										<td>80.55%</td>
										<td>70.86%</td>
										</c:when>
										<c:when test="${search eq '2014'}">
										<td>99.38%</td>
										<td>71.17%</td>
										<td>64.82%</td>
										<td>110.52%</td>
										<td>108.70%</td>
										<td>76.64%</td>
										<td>66.48%</td>
										</c:when>
										<%-- <c:when test="${search eq '2015'}">
										<td>104.21%</td>
										<td>85.03%</td>
										<td>68.9%</td>
										<td>88.79%</td>
										<td>121.94%</td>
										<td>61.21%</td>
										<td>67.83%</td>
										</c:when>
										<c:when test="${search eq '2016'}">
										<td>99.74%</td>
										<td>78.59%</td>
										<td>59.76%</td>
										<td>90.30%</td>
										<td>197.89%</td>
										<td>65.26%</td>
										<td>65.68%</td>
										</c:when> --%>
										</c:choose>
									</tr>
									<tr>
										<td>유동비율</td>
										<c:choose>
										<c:when test="${search eq '2013'}">
										<td>108.22%</td>
										<td>175.12%</td>
										<td>190.89%</td>
										<td>146.5%</td>
										<td>135.52%</td>
										<td>188.93%</td>
										<td>164.56%</td>
										</c:when>
										<c:when test="${search eq '2014'}">
										<td>118.74%</td>
										<td>191.01%</td>
										<td>196.83%</td>
										<td>145.36%</td>
										<td>154.05%</td>
										<td>182.57%</td>
										<td>181.74%</td>
										</c:when>
										<%-- <c:when test="${search eq '2015'}">
										<td>103.53%</td>
										<td>138.28%</td>
										<td>193.48%</td>
										<td>149.62%</td>
										<td>143.21%</td>
										<td>197.17%</td>
										<td>177.63%</td>
										</c:when>
										<c:when test="${search eq '2016'}">
										<td>106.88%</td>
										<td>176.66%</td>
										<td>176.14%</td>
										<td>152.12%</td>
										<td>121.61%</td>
										<td>203.77%</td>
										<td>170.74%</td>
										</c:when> --%>
										</c:choose>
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
										<c:choose>
										<c:when test="${search eq '2013'}">
										<td>131.69%</td>
										<td>77.86%</td>
										<td>140.99%</td>
										<td>158.52%</td>
										<td>201.63%</td>
										<td>150.64%</td>
										<td>135.39%</td>
										</c:when>
										<c:when test="${search eq '2014'}">
										<td>109.23%</td>                       
										<td>66.25%</td>                       
										<td>108.97%</td>                       
										<td>161.11%</td>                      
										<td>183.39%</td>                     
										<td>145.83%</td>                     
										<td>122.14%</td>                      
										</c:when>
										<%-- <c:when test="${search eq '2015'}">
										<td>115.07%</td>                       
										<td>93.2%</td>                       
										<td>85.6%</td>                       
										<td>223.43%</td>                      
										<td>158%</td>                     
										<td>160.65%</td>                     
										<td>112.78%</td>                      
										</c:when>
										<c:when test="${search eq '2016'}">
										<td>108.17%</td>                       
										<td>87.00%</td>                       
										<td>107.07%</td>                       
										<td>176.98%</td>                      
										<td>123.86%</td>                     
										<td>182.58%</td>                     
										<td>98.96%</td>                      
										</c:when> --%>
										</c:choose>
									</tr>
									<tr>
										<td>유동비율</td>
										<c:choose>
										<c:when test="${search eq '2013'}">
										<td>143.72%</td>                                    
										<td>156.22%</td>                                    
										<td>111.93%</td>                                    
										<td>117.15%</td>                                    
										<td>61.07%</td>                                     
										<td>134.71%</td>                                    
										<td>138.4%</td>                                     
										</c:when>
										<c:when test="${search eq '2014'}">
										<td>159.88%</td>                       
										<td>176.89%</td>                       
										<td>127.61%</td>                       
										<td>116.19%</td>                      
										<td>59.48%</td>                     
										<td>143.05%</td>                     
										<td>156.93%</td>                      
										</c:when>
										<%-- <c:when test="${search eq '2015'}">
										<td>110.07%</td>                       
										<td>106.94%</td>                       
										<td>140.87%</td>                       
										<td>102.35%</td>                      
										<td>57.55%</td>                     
										<td>141.36%</td>                     
										<td>107.84%</td>                      
										</c:when>
										<c:when test="${search eq '2016'}">
										<td>115.02%</td>                       
										<td>111.89%</td>                       
										<td>145.48%</td>                       
										<td>106.11%</td>                      
										<td>58.09%</td>                     
										<td>132.80%</td>                     
										<td>111.81%</td>                      
										</c:when> --%>
										</c:choose>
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
										<th scope="col">일반건설</th>
										<th scope="col">전 기</th>
										<th scope="col">소 방</th>
										<th scope="col">통 신</th>
										<th scope="col">기계설비</th>
										<th scope="col">가스공사</th>
										<th scope="col">시설물</th>
										<th scope="col">지하수</th>
									</tr>
								</thead>

								<tbody>
									<tr>
										<td>부채비율</td>
										<c:choose>
										<c:when test="${search eq '2013'}">
										<td>147.88%</td>                                    
										<td>168.20%</td>                                    
										<td>157.98%</td>                                    
										<td>145.47%</td>                                    
										<td>135.8%</td>                                     
										<td>173.98%</td>                                    
										<td>76.04%</td> 
										<td>57.40%</td>                                        
										</c:when>
										<c:when test="${search eq '2014'}">
										<td>143.68%</td>                         
										<td>166.89%</td>                       
										<td>146.50%</td>                       
										<td>147.46%</td>                       
										<td>130.59%</td>                          
										<td>167.00%</td>                         
										<td>71.22%</td>                        
										<td>56.20%</td>                              
										</c:when>
										<%-- <c:when test="${search eq '2015'}">
										<td>149.26%</td>                         
										<td>160.90%</td>                       
										<td>154.89%</td>                       
										<td>146.63%</td>                       
										<td>122.27%</td>                          
										<td>169.75%</td>                         
										<td>76.98%</td>                        
										<td>64.1%</td>                              
										</c:when>
										<c:when test="${search eq '2016'}">
										<td>132.53%</td>                         
										<td>154.25%</td>                       
										<td>133.54%</td>                       
										<td>148.76%</td>                       
										<td>104.78%</td>                          
										<td>155.60%</td>                         
										<td>81.50%</td>                        
										<td>67.80%</td>                              
										</c:when> --%>
										</c:choose>
									</tr>
									<tr>
									    <td>유동비율</td>
										<c:choose>
										<c:when test="${search eq '2013'}">
										<td>138.32%</td>            
										<td>130.85%</td>            
										<td>133.18%</td>            
										<td>125.81%</td>            
										<td>131.42%</td>            
										<td>124.59%</td>            
										<td>208.82%</td>           
										<td>256.41%</td>            
										</c:when>
										<c:when test="${search eq '2014'}">
										<td>141.17%</td>           
										<td>132.46%</td>           
										<td>136.01%</td>           
										<td>127.42%</td>           
										<td>126.64%</td>           
										<td>122.87%</td>           
										<td>219.75%</td>           
										<td>265.70%</td>           
										</c:when>
										<%-- <c:when test="${search eq '2015'}">
										<td>131.63%</td>           
										<td>133.44%</td>           
										<td>128.17%</td>           
										<td>128.64%</td>           
										<td>123.43%</td>           
										<td>115.57%</td>           
										<td>202.56%</td>           
										<td>216.4%</td>           
										</c:when>
										<c:when test="${search eq '2016'}">
										<td>134.68%</td>           
										<td>135.28%</td>           
										<td>134.31%</td>           
										<td>125.04%</td>           
										<td>131.17%</td>           
										<td>113.06%</td>           
										<td>193.15%</td>           
										<td>196.40%</td>           
										</c:when> --%>
										</c:choose>
									</tr>
								</tbody>

							</table>
						</div>
						
						</div>

					</div>
					</c:if>
					<!--[Txt end]-->

				<!-- </div> -->
				<!--[Content end]-->

			</div>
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