<%
 /**
  * @File Name : grade.jsp
  * @Description : 부가서비스_조달청등급별유자격명부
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

<c:set var="menuid" value="007011" />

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
            	<p>Home&nbsp;&nbsp;>&nbsp;&nbsp;부가서비스&nbsp;&nbsp;>&nbsp;&nbsp;조달청등급별유자격명부</p>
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

			<div class="Sub_body015 fr">부가서비스 &gt; 조달청등급별유자격명부</div>
				<div class="clear"></div> -->
			
			<%-- <!--[menu navi]-->
				<jsp:include url="/WEB-INF/jsp/include/frontNavi.jsp">
					<jsp:param name="menuid" value="${menuid}"/>
				</jsp:include>			
			<!--[menu navi end]--> --%>

				<!--[Content]-->
				<!-- <div class="txt_pad4"> -->
				<div class="content_box add_cont">

					<!-- <p class="hed_tit div_margin11 txt_c">조달청 등급별 유자격자명부 등록 및 운용기준</p>

					<div class="txt_r blue div_margin11">조달청공고 2013-34호</div>
					<div class="clear txt_c blue div_margin11">조달청 2013년도 등급별 유자격자명부 등록 및 운용기준을 다음과 같이 공고합니다.</div>
					<div class="txt_r div_margin11">
						<span class="blue">2013. 6. 26</span><br /><br />조달청장
					</div>
					<div class="clear txt_hit">
						<strong>1. 등록대상자 및 적용대상공사</strong><br /><br />
						1.1 유자격자명부 등록대상자<br />
						&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;⊙ 건설산업기본법에 의한 토건, 토목 또는 건축공사업자로 등록된 자(외국업체는 정부조달협정 가입국에 한함)로서 입찰공고
						&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;일 현재의 시공능력평가액이 87억원 이상인 자<br /><br />
						1.2 적용 대상공사<br />
						&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;⊙ 추정가격 87억원 이상의 토목 및 건축공사로서 경쟁입찰 대상공사<br />
						&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;⊙ 다만, 국내입찰에서 입찰참가자격사전심사요령 제5조 각호에 해당되는 공사의 경우 또는 국내․국제입찰에서 유자격자 명부
						&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;를 적용하는 것이 적정하지 않다고 인정되는 경우에는 제외함<br /><br /><br />
						<strong>2. 등록내용</strong><br />
						<table width="100%" class="table08">
							<caption>등록내용</caption>

							<colgroup>
								<col style="width:auto;"/>
								<col style="width:auto;"/>
								<col style="width:auto;"/>
								<col style="width:auto;"/>
								<col style="width:auto;"/>
							</colgroup>

							<thead>
								<tr>
									<th rowspan="2" scope="col">등급</th>
									<th rowspan="2" scope="col">시공능력평가액(토건, 토목, 건축)</th>
									<th colspan="2" scope="col">공사배정규모(추정금액기준)</th>
									<th rowspan="2" scope="col">비고</th>
								</tr>
								<tr>
									<th scope="col">토목공사</th>
									<th scope="col">건축공사</th>
								</tr>
							</thead>

							<tbody>
								<tr>
									<td>1</td>
									<td>1700억원 이상</td>
									<td>1300억원 이상</td>
									<td>600억원 이상</td>
									<td></td>
								</tr>
								<tr>
									<td>2</td>
									<td>1700억원～700억원</td>
									<td>1300억원～700억원</td>
									<td>600억원～500억원</td>
									<td></td>
								</tr>
								<tr>
									<td>3</td>
									<td>700억원～400억원</td>
									<td>700억원～400억원</td>
									<td>500억원～400억원</td>
									<td></td>
								</tr>
								<tr>
									<td>4</td>
									<td>400억원～270억원</td>
									<td>400억원～270억원</td>
									<td>400억원～270억원</td>
									<td></td>
								</tr>
								<tr>
									<td>5</td>
									<td>270억원～190억원</td>
									<td>270억원～190억원</td>
									<td>270억원～190억원</td>
									<td></td>
								</tr>
								<tr>
									<td>6</td>
									<td>190억원～ 130억원</td>
									<td>190억원～ 130억원</td>
									<td>190억원～ 130억원</td>
									<td></td>
								</tr>
								<tr>
									<td>7</td>
									<td>130억원～ 87억원</td>
									<td>130억원～ 87억원</td>
									<td>130억원～ 87억원</td>
									<td></td>
								</tr>
							</tbody>

						</table><br />
						※ 주) 입찰공고일 현재의 시공능력평가액기준임<br /><br /><br />
						<strong>3. 등록 및 운용기준</strong><br /><br />
						3.1 등급별 유자격자명부에 의한 입찰참가신청 기준은 다음과 같다.<br />
						3.1.1 공사배정규모에 따라 해당 등급별 유자격자명부에 등록한 자중 입찰공고 또는 입찰설명서에서 정한 입찰참가 자격요건에 적
						&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;합한 자로 한다.<br />
						3.1.2 국제입찰의 경우 해당 등급이상인 자 중 입찰공고 또는 입찰설명서에 정한 입찰참가 자격요건에 적합한 자로 할 수 있다.<br /><br />
						3.2 공동수급체를 구성하여 입찰에 참여하고자 할 경우에는 해당 등급에 등록된 자가 대표자 이어야 한다.<br />
						<span class="blue">3.2.1 해당 등급이하로 등록된 공동수급체 구성원(대표자를 포함한다) 전체의 계약참여지분율 합(여러 업종이 복합된 공사에서는 
						&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;전체 업종을 기준)은 80%이상이어야 한다. 다만, 등급별 유자격자명부 등록대상자가 아닌 업체는 해당 등급 이하로 등록된 공
						&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;동수급체 구성원으로 본다. &lt;신설 2013.6.26&gt;<br />
						3.1.2 2 등급이하 공사에서 1등급으로 등록된 공동수급체 구성원 전체의 계약참여지분율 합은 10%이하이어야 한다. &lt;신설 
						&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;2013.6.26&gt;</span><br /><br />
						3.3 등급별 유자격자 명부상 토건업으로 등록된 자에 대한 시공능력 평가액은 토건시공능력 평가액에 의거 등급 명부에 편성된다.<br />
						3.3.1 등급에 의한 경쟁입찰에서 공동수급체를 구성한 경우 토건업 등록업체의 시공능력 평가액 합산은 토건시공능력 평가액에 의
						&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;한다.<br /><br />
						3.4 건설산업기본법상의 토목공사업자 또는 건축공사업자는 대상공사의 주 공종 업종인 경우에 한하여 명부에 등록된 것으로 본다.<br />
						3.4.1 토목공사업 또는 건축공사업자로 등록된 업체의 경우에는 업종별 시공능력평가액에 의하여 해당 등급 명부에 편성되는바, 토
						&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;목공사업 및 건축공사 업종에 각각 등록된 업체의 경우에는 업종별 시공능력평가액에 따른 등급에 편성되어 발주되는 공사의 
						&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;공종에 따라 해당공사 입찰에 참여할 수 있다.<br /><br />
						3.5 공사규모에 따른 등급별 배정은 해당공사의 추정금액을 기준으로 하되「국가를 당사자로 하는 계약에 관한 법률」제21조에서 
						&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;정한 장기계속 공사의 경우에는 총공사 추정금액을 기준으로 한다.<br /><br />
						3.6 등급별 배정은 총공사 추정금액을 기준으로 하며, 주 공종에 따라 토목 또는 건축공사에 배정한다. 이 때 주 공종은 추정금액을 
						&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;기준으로 규모가 큰 공사를 말한다.<br /><br />
						3.7 2012년도 등급별 유자격자명부 등록은 건설산업기본법에 의하여 국토해양부장관(대한건설협회)이 발표한 2012년도 토건, 토목 
						&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;또는 건축등록업체의 시공능력평가액에 의한다. 다만, 2013년도 시공능력평가액 적용일자 이후에 입찰공고 되는 공사에 대하여
						&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;는 조달청의 2013년도 등급별 유자격자명부 등록 및 운용기준이 수립되기 전까지는 2013년도 업체별 시공능력평가액에 의거 
						&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;2012년도 등급별 유자격자명부 등록 및 운용기준에 의하여 업체별 시공능력평가액에 따라 해당 등급에 편성된다. 건설업의 양
						&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;도․양수 등으로 시공능력평가액의 변경이 있을 경우에도 또한 같다.<br /><br /><br />
						<strong>4. 시공능력평가액에 의한 경쟁입찰</strong><br /><br />
						4.1 시공능력평가액에 의한 경쟁입찰에서의 입찰참가자격(공동수급체를 구성할 경우 대표사를 말함)은 발주되는 공사의 공종에 따
						&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;라 토건업체의 경우 토목부분 또는 건축부분의 시공능력 평가액에 의하여 입찰참가자격을 부여한다.<br />
						4.1.1 시공능력 평가액에 의하여 집행되는 공사에서 공동수급체를 구성한자 중 토건업체에 대하여는 발주되는 공사의 공종에 따라 
						&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;토목 또는 건축 부분의 시공능력평가액을 각각 적용한다.<br /><br />
						4.2 시공능력평가액에 의한 경쟁입찰에서 입찰참가자격(공동수급체를 구성할 경우 대표사를 말함)의 기준은 특별한 사유가 없는 한 
						&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;해당공사 추정금액의 70%이상 시공능력 보유자를 유자격자로 한다.<br /><br />
						4.3 토목․건축 복합공사인 경우에는 주 공종에 해당하는 공사의 추정금액 70% 이상 시공능력 보유자를 유자격자로 한다. 이때 주 공
						&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;종은 추정금액을 기준으로 규모가 큰 공사를 말한다.<br /><br /><br />
						<strong>5. 시 행</strong><br /><br />
						<span class="blue"><u>이 등급별 유자격자명부 등록 및 운용기준은 2013년 7월 1일 입찰공고 되는 공사부터 적용한다.</u></span><br /><br />
						<span class="blue"><u>5.1 (재검토기한) 「훈령ㆍ예규 등의 발령 및 관리에 관한 규정」(대통령훈령 제248호)에 따라 이 공고 발령 후의 법령이나 현실 여</u></span><br />
						<span class="blue" style="padding-left:20px;"><u>건의 변화 등을 검토하여 이 공고의 폐지, 개정 등의 조치를 하여야 하는 기한은 2016년 6월 25일까지로 한다.</u></span><br /><br /><br /><br />
						<div class="txt_c">부      칙&lt;2012. 12. 31&gt;</div><br /><br />
						이 기준은 2013년 1월 1일부터 시행한다.<br /><br /><br />
						<div class="blue txt_c"><u>부      칙&lt;2013. 6. 26&gt;</u></div><br />
						<div class="blue"><u>이 기준은 2013년 7월 1일부터 시행한다.</u></div>
					</div> -->
					
					<div class="top_box">
		            	<div class="txt_c add_st">
		                    <strong class="s_tit">조달청 등급별 유자격자명부 등록 및 운용기준</strong><br />
		                	<p class="color">[시행 2021. 4. 12.] [조달청공고 제2021-9호, 2021. 4. 12., 일부개정.]</p>
		                    <b>조달청(시설총괄과), 070-4056-7346</b>
		                </div>
		                <div class="add_area area_4">
		                    <p><strong class="number">1</strong> 등록대상자 및 적용대상공사</p>
		                    <strong>1.1 유자격자명부 등록대상자</strong>
		                    <span>건설산업기본법에 의한 토건, 토목 또는 건축공사업자로 등록된 자(외국업체는 정부조달협정 가입국에 한함) 로서 입찰공고일 현재의 시공능력평가액이「국가를 당사자로 하는 계약에 관한 법률」제4조제1항의 규정에 의한 기획재정부장관이 정하여 고시하는 금액(이하 ‘고시금액’이라 한다) 이상인 자
		                    </span><br />
		                    <span>건설산업기본법에 따라 전문공사를 시공하는 업종(이하 “전문업종”이라 한다)을 등록한 건설사업자(이하 “전문건설사업자”라 한다)가 종합공사에 참가하는 경우에는 당해 종합공사를 구성하는 전문업종을 모두 등록한 건설사업자(외국업체는 정부조달협정 가입국에 한함)로서 4.에 해당하는 자 <신설 2021.4.12>
		                    </span><br />
		                    <span>종합공사를 시공하는 업종(토건, 토목, 건축공사업)과 전문업종을 모두 등록한 건설사업자는 토건, 토목 또는 건축공사업 기준으로 유자격자명부에 등록 <신설 2021.4.12>
		                    </span><br />
		                    <strong>1.2 적용 대상공사</strong>
		                    <span>추정가격 고시금액 이상의 토목 및 건축공사로서 경쟁입찰 대상공사</span>
		                    <span>다만, 국내입찰에서 입찰참가자격사전심사요령 제5조 각호에 해당되는 공사의 경우 또는 국내·국제입찰에서 유자격자 명부를 적용하는 것이 적정하지 않다고 인정되는 경우에는 제외함</span><br />
		                    <p><strong class="number">2</strong> 등록내용</p>
		                    <div class="box_in">
		                    	<b>(단위 : 미만～이상)</b>
		                    	<table width="100%" class="table08 tb_08">
		                        	<colgroup>
		                            	<col width="" />
		                            	<col width="" />
		                            	<col width="" />
		                            	<col width="" />
		                            	<col width="7%" />
		                            </colgroup>
		                            <thead>
		                            	<tr>
		                                    <th scope="col" rowspan="2">등급</th>
		                                    <th colspan="2">공사배정규모(추정금액기준)</th>
		                                    <th scope="col" rowspan="2">시공능력평가액<br />(토건, 토목, 건축)</th>
		                                    <th scope="col" rowspan="2">비고</th>
		                                </tr>
		                            	<tr>
		                            	  <th scope="col">토목공사</th>
		                            	  <th scope="col">건축공사</th>
		                       	      </tr>
		                            </thead>
		                            <tbody>
		                            	<tr>
		                                	<td>1</td>
		                                	<td>1700억원 이상</td>
		                                	<td>1200억원 이상</td>
		                                	<td>6000억원 이상</td>
		                                	<td>&nbsp;</td>
		                                </tr>
		                            	<tr>
		                                	<td>2</td>
		                                	<td>1700억원 ~ 950억원</td>
		                                	<td>1200억원 ~ 950억원</td>
		                                	<td>6000억원 ~ 1200억원</td>
		                                	<td>&nbsp;</td>
		                                </tr>
		                            	<tr>
		                                	<td>3</td>
		                                	<td>950억원 ~ 550억원</td>
		                                	<td>950억원 ~ 550억원</td>
		                                	<td>1200억원 ~ 600억원</td>
		                                	<td>&nbsp;</td>
		                                </tr>
		                            	<tr>
		                                	<td>4</td>
		                                	<td>550억원 ~ 400억원</td>
		                                	<td>550억원 ~ 400억원</td>
		                                	<td>600억원 ~ 330억원</td>
		                                	<td>&nbsp;</td>
		                                </tr>
		                            	<tr>
		                                	<td>5</td>
		                                	<td>400억원 ~ 220억원</td>
		                                	<td>400억원 ~ 220억원</td>
		                                	<td>330억원 ~ 200억원</td>
		                                	<td>&nbsp;</td>
		                                </tr>
		                            	<tr>
		                                	<td>6</td>
		                                	<td>220억원 ~ 140억원</td>
		                                	<td>220억원 ~ 130억원</td>
		                                	<td>200억원 ~ 120억원</td>
		                                	<td>&nbsp;</td>
		                                </tr>
		                            	<tr class="color">
		                                	<td>7</td>
		                                	<td>140억원 ~ 고시금액</td>
		                                	<td>130억원 ~ 고시금액</td>
		                                	<td>120억원 ~ 고시금액</td>
		                                	<td>82억</td>
		                                </tr>
		                            </tbody>
		                        </table>
		                        <p>※ 주) 입찰공고일 현재의 시공능력평가액기준임</p>
							</div>
		                    
		                    <p><strong class="number">3</strong> 등록 및 운용기준</p>
		                    <strong>3.1 등급별 유자격자명부에 의한 입찰참가신청 기준은 다음과 같다.</strong>
		                    <span>3.1.1 공사배정규모에 따라 해당 등급별 유자격자명부에 등록한 자중 입찰공고 또는 입찰설명서에서 정한 입찰참가 자격요건에 적합한 자로 한다.</span>
		                    <span>3.1.2 국제입찰의 경우 해당 등급이상인 자 중 입찰공고 또는 입찰설명서에 정한 입찰참가 자격요건에 적합한 자로 할 수 있다.</span><br />
		                    <strong>3.2 공동수급체를 구성하여 입찰에 참여하고자 할 경우에는 해당 등급에 등록된 자가 대표자 이어야 한다.</strong>
		                    <span>3.2.1 해당 등급이하로 등록된 공동수급체 구성원(대표자를 포함한다) 전체의 계약참여지분율 합(여러 업종이 복합된 공사에서는 전체 업종을 기준)은 80%이상이어야 한다. 다만, 등급별 유자격자명부 등록대상자가 아닌 업체는 해당 등급 이하로 등록된 공동수급체 구성원으로 본다. &lt;신설 2013.6.26&gt;</span>
		                    <span>3.2.2 2등급이하 공사에서 1등급으로 등록된 공동수급체 구성원 전체의 계약참여지분율 합은 10%이하이어야 한다. &lt;신설 2013.6.26&gt;</span>
		                    <span>3.2.3 3.2.1 및 3.2.2의 적용에서 여러 업종이 복합된 공사에 주 공종 이외 공종에 참여하는 구성원의 등급은 당해 구성원이 주 공종에서 갖는 등급과 동일하게 적용한다. &lt;신설 2013.12.26&gt;</span><br />
		                    <strong>3.3 등급별 유자격자 명부상 토건업으로 등록된 자에 대한 시공능력 평가액은 토건시공능력 평가액에 의거 등급 명부에 편성된다.</strong>
		                    <span>3.3.1 등급에 의한 경쟁입찰에서 공동수급체를 구성한 경우 토건업 등록업체의 시공능력 평가액 합산은 토건시공능력 평가액에 의한다.</span><br />
		                    <strong>3.4 건설산업기본법상의 토목공사업자 또는 건축공사업자는 대상공사의 주 공종 업종인 경우에 한하여 명부에 등록된 것으로 본다.</strong>
		                    <span>3.4.1 토목공사업 또는 건축공사업자로 등록된 업체의 경우에는 업종별 시공능력평가액에 의하여 해당 등급 명부에 편성되는바, 토목공사업 및 건축공사 업종에 각각 등록된 업체의 경우에는 업종별 시공능력평가액에 따른 등급에 편성되어 발주되는 공사의 공종에 따라 해당공사 입찰에 참여할 수 있다.</span><br />
		                    <strong>3.5 공사규모에 따른 등급별 배정은 해당공사의 추정금액을 기준으로 하되「국가를 당사자로 하는 계약에 관한 법률」제21조에서 정한 장기계속 공사의 경우에는 총공사 추정금액을 기준으로 한다.</strong><br /><br />
		                    <strong>3.6 등급별 배정은 총공사 추정금액을 기준으로 하며, 주 공종에 따라 토목 또는 건축공사에 배정한다. 이 때 주 공종은 추정금액을 기준으로 규모가 큰 공사를 말한다.</strong><br /><br />
		                    <strong>3.7 등급별 유자격자명부 등록은 건설산업기본법에 의하여 국토교통부장관(대한건설협회, 대한전문건설협회)이 발표한 최근년도 토건, 토목, 건축공사업 및 전문업종의 시공능력평가액에 의한다.</strong><br/>
		                    <span>3.7.1 건설업의 양도양수 등으로 시공능력평가액의 변경이 있는 경우에도 3.7과 같다.</span><br />		
		                    <p><strong class="number">4</strong> 전문건설사업자의 유자격자명부 등록 <신설 2021.4.12></p>
		                    <strong>4.1 건설산업기본법에 따라 전문건설사업자가 종합공사에 참가하는 경우에는 당해 종합공사를 구성하는 전문업종을 모두 등록한 건설사업자로서 4.2 기준을 만족하는 자는 유자격자명부에 등록된 것으로 본다.</strong><br /><br />
		                    <strong>4.2 당해 종합공사를 구성하는 전문업종을 모두 등록한 전문건설사업자의 등급은 2. 등록내용에 따른 당해 종합공사 등급의 시공능력평가액 최저금액 및 최고금액(이하 “등급 최저금액” 및 “등급 최고금액”이라 한다), 전문건설사업자의 전문업종별 시공능력평가액(이하 “전문업종별 시공능력평가액”이라 한다), 입찰공고에 명시한 추정금액 기준 전문업종별 구성비율(이하 “구성비율”이라 한다)을 적용해 4.2.1 내지 4.2.3에 따라 결정한다.</strong><br />
		                    <span>4.2.1 모든 전문업종별 시공능력평가액이 등급 최저금액에 구성비율을 곱한 금액 이상이고, 각 전문업종별 시공능력평가액을 합산한 금액(이하 “합산 시공능력평가액”이라 한다)이 등급 최고금액 미만인 전문건설사업자는 당해 종합공사 등급으로 편성한다. 다만, 1등급 공사에 대해서는 모든 전문업종별 시공능력평가액이 1등급 최저금액에 구성비율을 곱한 금액 이상인 경우 1등급으로 편성한다.</span><br />	
		                    <span>4.2.2 모든 전문업종별 시공능력평가액이 등급 최저금액에 구성비율을 곱한 금액 이상이고, 합산 시공능력평가액이 등급 최고금액 이상인 전문건설사업자는 합산 시공능력평가액을 기준으로 당해 종합공사 등급보다 상위 등급으로 편성한다.</span><br />
		                    <span>4.2.3 4.2.1 및 4.2.2에 해당하지 않는 전문건설사업자는 유자격자명부에 등록하지 아니한다. 다만, 3.2.1 적용 시 유자격자명부 등록대상자가 아닌 전문건설사업자는 해당 등급 이하로 등록된 공동수급체 구성원으로 본다.</span><br />	
		                    <p><strong class="number">5</strong> 시공능력평가액에 의한 경쟁입찰</p>
		                    <strong>5.1 시공능력평가액에 의한 경쟁입찰에서의 입찰참가자격(공동수급체를 구성할 경우 대표사를 말함)은 발주되는 공사의 공종에 따라 토건업체의 경우 토목부분 또는 건축부분의 시공능력 평가액에 의하여 입찰참가자격을 부여한다.</strong><br />
		                    <span>5.1.1 시공능력 평가액에 의하여 집행되는 공사에서 공동수급체를 구성한자 중 토건업체에 대하여는 발주되는 공사의 공종에 따라 토목 또는 건축 부분의 시공능력평가액을 각각 적용한다.</span><br />	
		                    <strong>5.2 시공능력평가액에 의한 경쟁입찰에서 입찰참가자격(공동수급체를 구성할 경우 대표사를 말함)의 기준은 특별한 사유가 없는 한 해당공사 추정금액의 70% 이상 시공능력 보유자를 유자격자로 한다. 다만, 해당공사 추정금액의 70%가 추정가격을 초과하는 경우에는 해당공사 추정가격 이상 시공능력 보유자를 유자격자로 한다.</strong><br /><br />
		                    <strong>5.3 토목․건축 복합공사인 경우에는 주 공종에 해당하는 공사의 추정금액 70% 이상 시공능력 보유자를 유자격자로 한다. 이때 주 공종은 추정금액을 기준으로 규모가 큰 공사를 말한다. 다만, 해당공사 추정금액의 70%가 추정가격을 초과하는 경우에는 해당공사 추정가격 이상 시공능력 보유자를 유자격자로 한다.</strong><br /><br />
		                    <p><strong class="number">6</strong> 시 행</p>
		                    <strong class="color">이 등급별 유자격자명부 등록 및 운용기준은 2021년 4월 12일 입찰공고 되는 공사부터 적용한다.</strong><br />
		                    <strong class="color">6.1 (재검토기한)「훈령ㆍ예규 등의 발령 및 관리에 관한 규정」에 따라 이 공고에 대하여 2021년 1월 1일 기준으로 매3년이 되는 시점(매 3년째의 12월 31일까지를 말한다)마다 그 타당성을 검토하여 개선 등의 조치를 하여야 한다.</strong><br /><br />
		                </div>
		
		            </div>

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