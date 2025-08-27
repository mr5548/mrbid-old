<%
 /**
  * @File Name : result.jsp
  * @Description : 부가서비스_실적신고개요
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
<% request.setCharacterEncoding("UTF-8"); %>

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
            	<p>Home&nbsp;&nbsp;>&nbsp;&nbsp;부가서비스&nbsp;&nbsp;>&nbsp;&nbsp;실적신고개요</p>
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
			<div class="content_box add_cont">

			<!-- <div class="Sub_body015 fr">부가서비스 &gt; 실적신고개요</div>
				<div class="clear"></div> -->
			
			<%-- <!--[menu navi]-->
				<jsp:include url="/WEB-INF/jsp/include/frontNavi.jsp">
					<jsp:param name="menuid" value="${menuid}"/>
				</jsp:include>			
			<!--[menu navi end]--> --%>

				<!--[Content]-->
				<!-- <div class="txt_pad4"> -->

					<%-- <div class="contentbox_div06 div_margin5">
						<div class="file fb fl" style="margin-top:3px;">일반건설업</div>
						<div class="fr">
							<a href="/common/download.do?filePath=/upload/addition/일반건설업.hwp&fileName=일반건설업.hwp"><img src="${resourcePrefix}/images/common/mr_btn_download.gif" align="absmiddle" alt="일반건설업" /></a>
						</div>
						<div class="clear"></div>
					</div>

					<div class="contentbox_div06 div_margin5">
						<div class="file fb fl" style="margin-top:3px;">전문건설업</div>
						<div class="fr">
							<a href="/common/download.do?filePath=/upload/addition/전문건설업.hwp&fileName=전문건설업.hwp"><img src="${resourcePrefix}/images/common/mr_btn_download.gif" align="absmiddle" alt="전문건설업" /></a>
						</div>
						<div class="clear"></div>
					</div>

					<div class="contentbox_div06 div_margin5">
						<div class="file fb fl" style="margin-top:3px;">정보통신공사업</div>
						<div class="fr">
							<a href="/common/download.do?filePath=/upload/addition/정보통신공사업.hwp&fileName=정보통신공사업.hwp"><img src="${resourcePrefix}/images/common/mr_btn_download.gif" align="absmiddle" alt="정보통신공사업" /></a>
						</div>
						<div class="clear"></div>
					</div> --%>
					
					<div class="down_box">
		            	<p>일반건설업</p> <a href="/common/download.do?filePath=/upload/addition/20190125131501.hwp&fileName=2018년도 실적신고서 작성요령(일반).hwp"><span>다운받기</span></a>
		            </div>
		            
		            <div class="down_box">
		            	<p>전문건설업</p> <a href="/common/download.do?filePath=/upload/addition/20190125131502.hwp&fileName=2018년도 실적신고서 작성요령(전문).hwp"><span>다운받기</span></a>
		            </div>
		            
		            <div class="down_box">
		            	<p>전기공사업</p> <a href="/common/download.do?filePath=/upload/addition/20190125131503.docx&fileName=2018년도 실적신고서 작성요령(전기).docx"><span>다운받기</span></a>
		            </div>


					<!-- <br /><br /><br /> -->
					
					<div class="add_box">
					
						<div class="add_area area_2">


					<!-- <div class="content_ico_div5">업체 실적신고의 개요</div>
					<div class="txt_pad4 div_margin13 fb">① 시공능력평가란?</div>
					<div class="txt_pad4 div_margin13 txt_hit">
						&nbsp;&nbsp;&nbsp;&nbsp;⊙ 발주자가 적정한 건설업자를 선정할 수 있도록 하기위하여 국토해양부(구·건설교통부)장관은 건설업자의 신청이 있는 경
						&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;우 당해 건설업자의 건설공사실적, 재 무상태, 기술능력, 대외신인도 등에 따라 시공능력을 평가하여 공시하되, 평가는 연 
						&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;1회 정기평가하고 시공능력평가의 적용기간은 매년 공시일(7월 31일)부터 익년도 공사일 이전까지 임
					</div>

					<br /><br />

					<div class="txt_pad4 div_margin13 fb">② 시공능력평가액 공시</div>
					<div class="txt_pad4 div_margin13 txt_hit">
						&nbsp;&nbsp;&nbsp;&nbsp;⊙ 협회는 건설산업기본법 시행령 제 87조에 의거 전문건설업자의 시공능력평가, 공시 및 건설공사실적 등의 신고의 처리업
						&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;무를 국토해양부(구. 건설교통부)장관으 로부터 위탁을 받았음.
						<br /><br />
						&nbsp;&nbsp;&nbsp;&nbsp;⊙ 이에 따라 건설산업기본법시행규칙 제 24조의 규정에 의거 매년 7월 31일까지 협회 정보통신망 등에 공시하고, 일반인이 
						&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;시공능력에 관한 서류를 열람할 수 있 도록 비치하며, 건설업등록수첩에 시공능력평가액을 기재하여야 함.
					</div>

					<br /><br />

					<div class="txt_pad4 div_margin13 fb">③ 실적신고의 법적신고기</div>
					<div class="txt_pad4 div_margin13 txt_hit">
						&nbsp;&nbsp;&nbsp;&nbsp;⊙ 시공능력을 평가받고자 하는 건설업자는 건설산업기본법 제 23조 및 동법시행 규칙 제 22조의 규정에 의거 매년 2월 16일
						&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;까지 건설공사기성실적신고서를, 4월 15일까지는 재무제표를 제출하도록 규정하고 있고, 국토해양부(구. 건설교통부)로 
						&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;부터 제출기한을 준수하여야 한다는 유권해석[국토해양부 건경 58113-139호(2001. 2. 7)] 이 있어 2월 16일 이후에는 실적
						&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;신고접수가 불가능하다.
					</div>

					<br /><br />

					<div class="txt_pad4 div_margin13 fb">④ 과세자료의 제출</div>
					<div class="txt_pad4 div_margin13 txt_hit">
						&nbsp;&nbsp;&nbsp;&nbsp;⊙ 과세자료의 제출 및 관리에 관한 법률에 의거 협회에 제출한 전문건설업자의 건설공사 실적신고자료는 관할세무서에 통보
						&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;되어 과세기초자료에 활용됨.
					</div>

					<br /><br />

					<div class="txt_pad4 div_margin13 fb">⑤ 실적신고 서류 허위제출시 제재사항</div>
					<div class="txt_pad4 div_margin13 txt_hit">
						&nbsp;&nbsp;&nbsp;&nbsp;ⓐ 시공능력을 기준으로 건설공사의 수급인이나 하수급인의 자격을 제한 할 수 있음.(건설산업기본법 제 25조 2항)
						<br />
						&nbsp;&nbsp;&nbsp;&nbsp;ⓑ 건설공사 실적, 기술자보유현황, 재무 상태를 허위로 제출한 자는 1,000만원 이하의 벌금을 부과(건설산업기본법 제 97조 
						&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;1항)
						<br />
						&nbsp;&nbsp;&nbsp;&nbsp;ⓒ 건설공사실적, 기술자보유현황 등 거짓으로 제출한 때에는 영업정지 4월의 행정제재처분(건설산업기본법 제 82조 1항)
						<br />
						&nbsp;&nbsp;&nbsp;&nbsp;ⓓ 입찰 또는 계약에 관한 서류를 위조,변조하거나 부정하게 행사한 자 또는 허위서류를 제출한 자는 부정당업자제재 처분
						&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;(국가계약법시행규칙 제 76조 별표2)
					</div>

					<br /><br />

					<div class="txt_pad4 div_margin13 fb">⑥ 실적신고의 미제출시 불이익</div>
					<div class="txt_pad4 div_margin13 txt_hit">
						&nbsp;&nbsp;&nbsp;&nbsp;ⓐ 시공능력을 기준으로 건설공사의 수급인이나 하수급인의 자격을 제한 할 수 있음.(건설산업기본법 제 25조 2항)
						<br />
						&nbsp;&nbsp;&nbsp;&nbsp;ⓑ 발주자는 건설공사의 시공에 있어 현저히 부적당하다고 인정하는 수급인이 있는 때에는 하수급인의 변경을 요구할 수 있
						&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;음.(건설산업기본법 제 31조 1항)
						<br />
						&nbsp;&nbsp;&nbsp;&nbsp;ⓒ 제한경쟁입찰에 있어서 시공능력을 기준으로 해서 입찰참가를 제한할 수 있음(국가계약법시행령 제 21조 1항)
						<br />
						&nbsp;&nbsp;&nbsp;&nbsp;ⓓ 조달청 시설공사적격심사세부기준은 '관련협회로부터 통보되어 입찰공고일을 기준으로 국가종합전자조달(G2B)시스템에 
						&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;등록된 자료(최근 5년(3년)간 시공경험, 기술능력, 경영상태)를 기준으로 평가' 하도록 되어있음.
						<br />
						&nbsp;&nbsp;&nbsp;&nbsp;ⓔ 일반건설업체의 협력업체 등록 및 하도급공사 수주를 제한 받을 수 있음.
						<br />
						&nbsp;&nbsp;&nbsp;&nbsp;ⓕ 최근 2년간의 건설공사 실적의 연 평균액이 5천만원 미달 시 영업정지 4월의 행정제재처분(건설산업기본법 제 82조 1항 2
						&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;호)
					</div> -->
						<p class="s_tit">업체 실적신고의 개요</p>
	                    <p>시공능력평가란?</p>
	                    <span>발주자가 적정한 건설업자를 선정할 수 있도록 하기 위하여 국토교통부장관은 설업자의 신청이 있는 경우 당해 건설업자의 건설공사실적, 재무상태, 기술능력, 대외신인도 등에 따라 시공능력을 평가하여 공시하되, 평가는 연 1회 정기평가하고 시공능력평가의 적용기간은 매년 공시일(7월 31일)부터 익년도 공시일 이전까지 임</span>
	                    
	                    <p>시공능력평가액의 공시</p>
	                    <span>협회는 건설산업기본법시행령 제87조에 의거 전문건설업자의 시공능력 평가․공시 및 건설공사실적 등의 신고의 처리 업무를 국토교통부장관으로부터 위탁받았음.<br />이에 따라 건설산업기본법시행규칙 제24조의 규정에 의거 매년 7월 31일까지 협회 정보통신망 등에 공시하고, 일반인이 시공능력에 관한 서류를 열람할 수 있도록 비치하며, 건설업 등록수첩에 시공능력평가액을 기재하여야 함</span>
	                    
	                    <p>실적신고의 법적신고 기한</p>
	                    <span>시공능력을 평가받고자 하는 건설업자는 건설산업기본법 제23조 및 동법시행규칙 제22조의 규정에 의거 매년 2월 15일까지 건설공사기성실적신고서를, 4월 15일까지는 재무제표를 제출하도록 규정하고 있고, 국토교통부로부터 제출기한을 준수하여야 한다는 유권해석 [국토부 건경58113-139호(2001. 2. 7)]이 있어 2월 15일 이후에는 실적신고 접수가 불가능함</span>
	                    
	                    <p>과세자료의 제출</p>
	                    <span>「과세자료의 제출 및 관리에 관한 법률」에 의거 협회에 제출한 전문건설업자의 건설공사 실적신고 자료는 국세청에 통보되어 과세기초자료로 활용됨</span>
	                    
	                    <p>실적신고 서류의 허위 제출 시 제재사항</p>
	                    <ul>
	                    	<li>가. 허위제출 사실이 확인된 때의 다음연도와 그 다음연도의 시공능력평가시 최근 3년간 건설공사실적의 연차별가중평균액의 100분의 30에 해당하는 금액을 뺌( 건설산업기본법 시행규칙 [별표2] 제1호라목(8) )</li>
	                        <li>나. 건설공사 실적, 기술자보유현황, 재무상태를 거짓으로 제출한 자는 1년 이하의 징역 또는 1,000만원 이하 벌금 부과 (건설산업기본법 제97조 제2호)</li>
	                        <li>다. 건설공사 실적, 기술자보유현황 등을 거짓으로 제출한 때에는 영업정지 4월 또는 8천만원이하 과징금 부과(건설산업기본법 제82조 제1항제3호)</li>
	                        <li>라. 입찰 또는 계약에 관한 서류를 위조․변조하거나 부정하게 행사한 자 또는 허위서류를 제출한 자는 부정당업자 제재처분 (국가계약법시행규칙 제76조 별표2)</li>
	                    </ul>
	                    
	                    <p>실적신고의 미제출 시 불이익</p>
	                    <ul>
	                        <li>가. 시공능력 등을 기준으로 건설공사의 수급인이나 하수급인의 자격을 제한할 수 있음.(건설산업기본법제25조제3항)</li>
	                        <li>나. 발주자는 건설공사의 시공에 있어 현저히 부적당하다고 인정하는 수급인이 있는 때에는 하수급인의 변경을 요구할 수 있음.(건설산업기본법 제31조제3항)</li>
	                        <li>다. 제한경쟁입찰에 있어서 시공능력을 기준으로 해서 입찰참가자를 제한할 수 있음.(국가계약법시행령 제21조 제1항)</li>
	                        <li>라. 조달청 시설공사적격심사세부기준은「관련협회로부터 통보되어 입찰공고일을 기준으로 국가종합전자조달(G2B)시스템에 등록된 자료(최근 5년(3년)간 시공경험, 기술능력, 경영상태)를 기준으로 평가」하도록 되어 있음.</li>
	                        <li>마. 종합건설업체의 협력업체 등록 및 하도급공사 수주를 제한받을 수 있음</li>
	                    </ul>
	                </div>

					<!-- <br /><br /><br /><br />

					<div class="content_ico_div5">2008년도 건설시공실적신고 지침</div>
					<div class="txt_pad4 div_margin13 fb">① 실적신고 접수기한</div>
					<div class="txt_pad4 div_margin13 txt_hit">
						&nbsp;&nbsp;&nbsp;&nbsp;ⓐ 건설공사 실적신고서류(증명서류 포함) : 2009. 2. 16까지 제출
						<br />
						&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;- 인터넷 실적 신고 시 제출 서류의 우편발송은 2009. 2. 16 도착 분까지 유효
						<br />
						&nbsp;&nbsp;&nbsp;&nbsp;ⓑ 관할세무서에 제출한 재무제표(대차대조표 및 손익계산서 포함) 서류 세무대리인의 확인을 받아 2009.4. 15까지 제출(단, 
						&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;개인업체는 6월 1일까지) 단, 주식회사의 외부감사에 관한 법률에 의하여 외부감사대상인 건설업자(직전 연도 자산총액이 
						&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;70억 이상인 법인)인 경우 외부감사를 행한 공인회계사가 결 산한 재무제표 제출
					</div>

					<br /><br />

					<div class="txt_pad4 div_margin13 fb">② 실적신고대상업체 :</div>
					<div class="txt_pad4 div_margin13 txt_hit">
						&nbsp;&nbsp;&nbsp;&nbsp;신고일 현재 전문건설업 등록업체로서 시공능력평가, 공시를 희망하는 업체
					</div>

					<br /><br />

					<div class="txt_pad4 div_margin13 fb">③ 실적신고접수처 :</div>
					<div class="txt_pad4 div_margin13 txt_hit">
						&nbsp;&nbsp;&nbsp;&nbsp;대한전문건설협회 해당지역 시, 도회
					</div>

					<br /><br />

					<div class="txt_pad4 div_margin13 fb">④ 실적 신고시 제출서류</div>
					<div class="txt_pad4 div_margin13 txt_hit">
						&nbsp;&nbsp;&nbsp;&nbsp;ⓐ 실적신고프로그램(CD)으로 작성하여 실적신고 내용이 저장된 전산디스켓 또는 USB 등 저장매체에 저장 후 자료 제출
						<br />
						&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;- 인터넷 실적 신고 시에는 온라인 전송
						<br />
						&nbsp;&nbsp;&nbsp;&nbsp;ⓑ 전산디스켓 또는 USB 등 저장매체에 저장된(인터넷 실적 신고시 온라인 전송된) 내용과 동일한 실적신고 출력내용(원본) 
						&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;1부
						<br />
						&nbsp;&nbsp;&nbsp;&nbsp;ⓒ 각종증명서류 (건설공사기성실적증명서,기술자자격증사본,고용증빙서류등포함)
					</div> -->
					
					<div class="add_area area_2">
	                    <p class="s_tit">2017년도 건설공사 실적신고 지침</p>
	                    <p>실적신고 접수기한</p>
	                    <ul>
	                    	<li>
	                        	가. 건설공사 실적신고 서류(증명서류 포함) : 2018년 2월 19일까지 제출
	                            <div class="area_3">
	                                - 인터넷 실적신고 시 제출서류의 우편발송은 2018년 2월 19일 도착 분까지 유효
	                            </div>
	                        </li>
	                        <li>
	                            나. 관할세무서에 제출한 재무제표(대차대조표 및 손익계산서 포함) 서류
	                            <div class="area_3">
	                                - 세무대리인의 확인을 받아 2018년 4월 16일까지 제출(단, 개인업체는 5월 31일까지 제출, *성실신고확인대상사업자 6월 30일까지 제출). 단, 주식회사의 외부감사에 관한 법률에 의하여 외부감사 대상인 건설업자(직전사업연도 말 자산총액이 120억원 이상인 법인)인 경우 외부감사를 행한 공인회계사가 결산한 재무제표 제출	                                
	                            </div>
	                        </li>
	                    </ul>
	                    <p>실적신고 대상업체 : 신고일 현재 전문건설업 등록업체로서 시공능력 평가․공시를 희망하는 업체</p>
	                    <p>실적신고 접수처 : 대한전문건설협회 해당지역 시․도회</p>
	                    <p>실적신고 시 제출서류</p>
	                    <ul>
	                    	<li>
	                        	가. 실적신고프로그램으로 작성하여 실적신고 내용이 저장된 USB메모리 1개.
	                            <div class="area_3">- 실적신고프로그램을 통한 온라인 전송시 USB 제출 생략 가능</div>
	                        </li>
	                        <li>나. 실적신고서류 (원본) 1부</li>
	                        <li>다. 각종 증명서류 1부</li>
	                    </ul>
	                </div>
                
                

					<!-- <br /><br />

					<div class="txt_pad4 div_margin13 fb">⑤ 공사실적확인서 및 경영상태 등의 확인서 발급(정부, 공공공사의 PQ 및 적격심사 적용</div>
					<div class="txt_pad4 div_margin13 txt_hit">
						&nbsp;&nbsp;&nbsp;&nbsp;ⓐ 실적에 대한 확인서 발급
						<br />
						&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;- 2008. 6. 1부터 : 일반건설업과 겸업 가능한 업종(철강재설치공사업, 삭도설치공사업, 준설공사업, 승강기설치공사업, 시
						&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;설물유지관리업에 한함)
						<br />
						&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;- 2008. 7. 1부터 : 전문건설업종(기계설비, 가스시설시공업 제외)
						<br />
						&nbsp;&nbsp;&nbsp;&nbsp;ⓑ 경영상태 등의 확인서 발급
						<br />
						&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;- 2008. 7. 1부터 : 전문건설업종(기계설비, 가스시설시공업 제외)
						<br />
						&nbsp;&nbsp;&nbsp;&nbsp;ⓒ 각종증명서류 (건설공사기성실적증명서,기술자자격증사본,고용증빙서류등포함)
					</div> -->

					<!-- <br /><br /><br /><br />

					<div class="content_ico_div5">건설공사 기성실적 인정을 위한 증빙(첨부)서류</div>
					<div class="txt_pad4 div_margin13 fb">
						① 국가, 지방자치단체, 정부투자기관으로부터 원도급 받은 건설공사의 경우
						<br /><br />
						<div class="txt_pad4 div_margin13 contentbox_div05_02 fbn">
							증빙서류 : 당해 건설공사 발주자가 발행한 건설공사기성실적증명서[서식 6-1]
						</div>
					</div>
					<div class="txt_pad4 div_margin13 txt_hit">
						&nbsp;&nbsp;&nbsp;&nbsp;<strong>[유의사항]</strong>
						<br />
						&nbsp;&nbsp;&nbsp;&nbsp;⊙ 건설공사기성실적증명서 이외의 다른 서류로는 실적인정이 안됨.
						<br />
						&nbsp;&nbsp;&nbsp;&nbsp;⊙ 해당관서의 장이 확인하지 않고 해당실무자(담당자)가 확인한 기성실적증명서는 인정되지 않음.
					</div>

					<br /><br />

					<div class="txt_pad4 div_margin13 fb">
						② "가"이외 법인 또는 개인으로부터 받은 원(하)도급공사의 경우
						<br /><br />
						<div class="txt_pad4 div_margin13 contentbox_div05_02 fbn">
							증빙서류 : ⓐ와ⓑ의 서류
						<br />
						&nbsp;&nbsp;&nbsp;&nbsp;ⓐ 건설공사의 발주자 또는 수급인이 발행한 건설공사기성실적증명서[서식 6]
						<br />
						&nbsp;&nbsp;&nbsp;&nbsp;ⓑ 해당업체의 세무대리인이 확인한 매출처별(세금)계산서 합계표
						</div>
					</div>
					<div class="txt_pad4 div_margin13 txt_hit">
						&nbsp;&nbsp;&nbsp;&nbsp;<strong>[유의사항]</strong>
						<br />
						&nbsp;&nbsp;&nbsp;&nbsp;⊙ ⓐ와 ⓑ의 2가지 서류를 반드시 제출하여야 함.
						<br />
						&nbsp;&nbsp;&nbsp;&nbsp;⊙ 공인인증기관의 인증을 통한 전자날인방식(공인전자서명)의 기성실적증명서 인정
						<br />
						&nbsp;&nbsp;&nbsp;&nbsp;⊙ 기성실적증명서 대신에 원(하)도급계약서, (재)하도급계약서 제출은 건설공사기성실적증명서를 제출할 수 없는 객관적인 
						&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;사유(발주자 또는 원도급자의 부도, 해외장기체류 또는 신청인과의 분쟁 등)가 있는 경우에 한하여 가능하며, 거리 및 시
						&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;간상의 이유는 해당하지 아니함.]
					</div>

					<br /><br />

					<div class="txt_pad4 div_margin13 fb">
						③ 자기공사인 경우
						<br /><br />
						<div class="txt_pad4 div_margin13 contentbox_div05_02 fbn">
							증빙서류 : 당해 건설공사에 대하여 관계법령에 의하여 인, 허가를 한 기관이 확인한 건설공사기성실적증명서
						</div>
					</div>
					<div class="txt_pad4 div_margin13 txt_hit">
						&nbsp;&nbsp;&nbsp;&nbsp;<strong>[유의사항]</strong>
						<br />
						&nbsp;&nbsp;&nbsp;&nbsp;⊙ 자기 건설공사란 회사에서 계획, 설계하여 시공까지 자체예산으로 수행한 건설 공사를 말하며 도급받은 공사가 아님
					</div>

					<br /><br />

					<div class="txt_pad4 div_margin13 fb">
						④ 해외건설촉진법에 의한 해외공사인 경우
						<br /><br />
						<div class="txt_pad4 div_margin13 contentbox_div05_02 fbn">
							증빙서류 : 해외건설협회가 확인한 건설공사 기성실적 증명서
						</div>
					</div>
					<div class="txt_pad4 div_margin13 txt_hit">
						&nbsp;&nbsp;&nbsp;&nbsp;<strong>[유의사항]</strong>
						<br />
						&nbsp;&nbsp;&nbsp;&nbsp;⊙ 해외건설업 등록업체가 해외에서 공사한 경우에만 인정됨.
					</div>

					<br /><br />

					<div class="txt_pad4 div_margin13 fb">
						⑤ 주한국제연합군, 기타 외국군의 기관으로부터 도급 받은 공사인 경우
						<br /><br />
						<div class="txt_pad4 div_margin13 contentbox_div05_02 fbn">
							증빙서류 : 거래하는 외국환이 발행한 외화입금증명서와 도급계약서 사본
						</div>
					</div>

					<br /><br />

					<div class="txt_pad4 div_margin13 fb txt_hit">
						⑥ 외국인인 건설업자(건설산업기본법 시행규칙 제3조 1항, 2항)가 외국에서 시공한 공사로서 국가, 지방자치단체 
						&nbsp;&nbsp;&nbsp;&nbsp;또는 정부기관이 발주한 공사는 해당국가의 발주기관이 발행한 건설공사기성실적증명서 단, 공공기관 이외의 자
						&nbsp;&nbsp;&nbsp;&nbsp;가 발주하거나, 자기공사의 경우는 당해 공사의 감리자가 발행하고 해당국가상공회의소 또는 해당 국가에 주재하
						&nbsp;&nbsp;&nbsp;&nbsp;는 대한민국공관이 확인한 건설공사기성실적증명서
					</div> -->
					
					<div class="add_area area_2">
	                    <p class="s_tit">건설공사 기성실적 인정을 위한 증빙(첨부)서류</p>
	                    <p>국가․지방자치단체․정부투자기관으로부터 원도급받은 건설공사의 경우</p>
	                    <span class="bullet">증빙서류 : 당해 건설공사 발주자가 발행한 건설공사기성실적증명서〔서식 6-1〕</span>
	                    <strong>〈유의사항〉</strong>
	                    <div class="area_3">- 건설공사기성실적증명서 이외의 다른 서류로는 실적인정이 안됨<br />- 해당관서의 장이 확인하지 않고 해당실무자(담당자)가 확인한 기성실적증명서는 인정되지 않음</div>
	                    <p>“가”이외 법인 또는 개인으로부터 받은 원도급, (재)하도급공사의 경우</p>
	                    <span class="bullet">증빙서류 : ①과 ②의 서류</span>
	                    <span>① 건설공사의 발주자 또는 (하)수급인이 발행한 건설공사기성실적증명서[서식 6]<br />다만, 건설공사기성실적증명서를 제출할 수 없는 경우에는 당해 건설공사의 도급계약서,(재)하도급인 경우에는 (재)하도급계약서 사본</span>
	                    <span>② 해당업체의 세무대리인이 확인한 매출처별(세금)계산서합계표<br />다만, 매출처별(세금)계산서합계표를 제출할 수 없는 경우에는 당해 건설공사의 인․허가 기관이 발급한 건축허가서․착공신고필증 또는 사용승인서 및 직전회계연도 부가가치세(비)과세표준증명원 함께 제출</span><br />
	                    <strong>〈유의사항〉</strong>
	                    <div class="area_3">- ①과②의2가지서류를반드시 제출하여야함<br />- 공인인증기관의 인증을 통한 전자날인방식(공인전자서명)의 기성실적증명서 및 도급계약서,(재)하도급계약서 인정<br />- 도급계약서, (재)하도급계약서 제출은 건설공사기성실적증명서를 제출할 수 없는 객관적인사유(발주자 또는 원도급자, 하도급자의 부도, 해외장기체류 또는 신청인과의 분쟁 등)가 있는 경우에 한하여 가능하며, 거리 및 시간상의 사유는 해당되지 아니함.</div>
	
	                    <p>자기공사인 경우</p>
	                    <span class="bullet">증빙서류 : 당해 건설공사에 대하여 관계법령에 의하여 인․허가를 한 기관이 확인한 건설공사 기성실적증명서</span>
	                    <strong>〈유의사항〉</strong>
	                    <div class="area_3">- 자기건설공사란 회사에서 계획․설계하여 시공까지 자체예산으로 수행한 건설공사를 말하며 도급 받은 공사가 아님</div>
	
	                    <p>주한국제연합군, 기타 외국군의 기관으로부터 도급 받은 공사인 경우</p>
	                    <span class="bullet">증빙서류 : 거래하는 鏡외국환은행이 발행한 외화입금증명서와 도급계약서 사본</span>
	
	                    <p>외국인인 건설업자(건설산업기본법 시행규칙 제3조 제1항, 2항)가 외국에서 시공한 공사로서 국가․지방자치단체 또는 정부기관이 발주한 공사는 해당국가의 발주기관이 발행한 건설공사기성실적증명서 단, 공공기관 이외의 자가 발주하거나, 자기공사의 경우는 당해 공사의 감리자가 발행하고, 해당 국가 상공회의소 또는 해당 국가에 주재하는대한민국 공관이 확인한 건설공사기성실적증명서</p>
	                </div>

					<!-- <br /><br /><br /><br />

					<div class="content_ico_div5">
						 경영평가를 위한 제출서류
					</div>
					<div class="txt_pad4 div_margin13 fb">
						① 재무제표(대차대조표, 손익계산서 포함)
						<br /><br />
						<div class="txt_pad4 div_margin13 contentbox_div05_02 txt_hit fbn">
							관할세무서에 제출한 2007년도 결산재무제표를 세무대리인(공인회계사 또는 세무사의 확인을 받아 제출하여야 한다.(각 장마다 날인 또는 간인)
						</div>
						<div class="txt_pad4 div_margin13 contentbox_div05_02 txt_hit fbn">
							단, 주식회사의 외부감사에 관한 법률에 의거 외부감사대상인 건설업자(직전연도 자산총액이 70억 원 이상인 자)인 경우 외부감사를 행한 공인회계사가 결산한 재무제표를 제출
						</div>
						<div class="txt_pad4 div_margin13 contentbox_div05_02 txt_hit fbn">
							자체기장 등으로 세무대리인의 확인을 받지 못하는 경우
						</div>
						<div class="txt_pad4 div_margin13 contentbox_div05_02 txt_hit fbn">
							세무사가 조정한 세무조정계산서(재무제표 포함)를 제출
							<br />
							⊙ 세무사가 조정한 세무조정계산서(재무제표 포함)를 제출
						</div>
						<div class="txt_pad4 div_margin13 contentbox_div05_02 txt_hit fbn">
							자체 기장하는 업체로서 세무사로부터 세무조정을 받지 않은 업체의 경우
							<br />
							⊙ 업체에서 자체 기장한 재무제표를 대표자(대표이사)가 날인하여 제출하고 공문서를 첨부(자체기장, 세무서에 제출한 
						&nbsp;&nbsp;&nbsp;&nbsp;것과 동일, 위/변조시 민, 형사상 책임 을 진다는 내용을 포함)하여 함께 제출
						</div>
						<div class="txt_pad4 div_margin13 contentbox_div05_02 txt_hit fbn">
							제출기한
							<br />
							⊙ 2008년 12월말 결산법인 : 2009. 4. 15까지
							<br />
							⊙ 2008년 12월말 이외의 결산법인 : 직전회계연도 결산서를 2008. 4. 15까지 * 직전회계연도 부가가치세(비)과세 표준증명서 함께 제출
							<br />
							⊙ 개인업체 : 2009. 6. 1 까지
						</div>
					</div>
					<div class="txt_pad4 div_margin13 txt_hit">
						&nbsp;&nbsp;&nbsp;&nbsp;<strong>[유의사항]</strong>
						<br />
						<div class="txt_pad4 div_margin13 contentbox_div05_02 txt_hit fbn">
							실적신고를 하였어도 재무제표를 법정기일 이내에 제출하지 않는 경우 시공능 력평가를 받을 수 없음.
						</div>
						<div class="txt_pad4 div_margin13 contentbox_div05_02 txt_hit fbn">
							재무제표를 협회에 제출한 후 수정된 결산재무제표를 제출은 불가능함
							<br />
							⊙ 재무제표가 '법인세법' 및 '소득세법'의 규정에 의하여 관할세무서장에게 제출 된 조세에 관한 신고서류로서 제출기한
						&nbsp;&nbsp;&nbsp;&nbsp내에 세무서에 정식제출된 것만 인정함
						</div>
						<div class="txt_pad4 div_margin13 contentbox_div05_02 txt_hit fbn">
							재무제표상 손익계산서는 매출액중 건설매출액 또는 공사수입금이 구분되도록 작성되어야 함.
						</div>
					</div>

					<div class="txt_pad4 div_margin13 fb">
						② 소명서
						<br /><br />
						<div class="txt_pad4 div_margin13 contentbox_div05_02 txt_hit fbn">
							실적신고액이 매출액보다 10%(부가세)이상 초과한 업체만 작성제출
						</div>
					</div>

					<br />

					<div class="txt_pad4 div_margin13 fb">
						③ 기타 건설업 매출액에 대한 증빙서류(겸업매출 산정시)
						<br /><br />
						<div class="txt_pad4 div_margin13 contentbox_div05_02 txt_hit fbn">
							기타 건설업 매출액이 있는 업체만 제출 
						</div>
					</div> -->
					<div class="add_area area_2">
	                    <p class="s_tit">경영평가를 위한 제출서류</p>
	                    <p>재무제표(재무상태표, 손익계산서 포함)</p>
	                    <span>관할세무서에 제출한 2017년도 결산재무제표를 세무대리인(공인회계사 또는 세무사)의 확인을 받아 제출하여야 한다.(각장 마다 날인 또는 간인)</span>
	                    <span>단, 주식회사의 외부감사에 관한 법률에 의거 외부감사대상인 건설업자(직전연도 자산총액이 120억원 이상인자)인 경우 외부감사를 행한 공인회계사가 결산한 재무제표 제출</span><br />
	                    <span class="bullet">자체기장 등으로 세무대리인의 확인을 받지 못하는 경우</span>
	                    <div class="area_3">- 세무사가 조정한 세무조정계산서(재무제표 포함)를 제출</div>
	                    
	                    <span class="bullet">자체 기장하는 업체로서 세무사로부터 세무조정을 받지 않는 업체의 경우</span>
	                    <div class="area_3">- 업체에서 자체기장 한 재무제표를 대표자(대표이사)가 날인하여 제출하고 공문서를 첨부(자체기장, 세무서에 제출한 것과 동일, 위․변조시 민․형사상 책임을 진다는 내용 포함)하여 함께 제출</div>
	                    
	                    <span class="bullet">제출기한</span>
	                    <div class="area_3">- 2017년 12월말 결산법인 : 2018년 4월 16일까지<br />- 2017년 12월말 이외의 결산법인 : 직전회계연도 결산서를 2018년 4월 16일까지<br />* 직전회계연도 부가가치세(비)과세표준증명원 함께 제출<br />- 개인업체 : 2018년 5월 31일까지, 성실신고확인대상자 6월 30일까지</div>
	
	                    <strong>〈유의사항〉</strong>
	                    <div class="area_3">- 실적신고를 하였어도 재무제표를 법정기일 이내에 제출하지 않는 경우 시공능력평가를 받을 수 없음<br />
	                    	- 재무제표를 협회에 제출한 후 수정된 결산재무제표의 제출은 불가능 함
	                    	<ul>
	                        	<li>재무제표가「법인세법」및「소득세법」의 규정에 의하여 관할세무서장에게 제출된 조세에 관한 신고서류로서 제출기한 내에 세무서에 정식 제출된 것만 인정함</li>
	                        </ul>
	                        - 재무제표상 손익계산서는 매출액 중 건설매출액 또는 공사수입금이 구분되도록 작성하여야 함
	                    </div>
	                    
	                    <p>소명서</p>
	                    <span>실적신고액이 매출액보다 10%(부가세)이상 초과한 업체만 작성 제출</span>
	                    
	                    <p>기타 건설업 매출액에 대한 증빙서류(겸업매출 산정 시 필요)</p>
	                    <span>기타 건설업 매출액이 있는 업체만 제출</span>
	                </div>

					<!-- <br /><br /><br /><br />

					<div class="content_ico_div5">
						 기술능력평가를 위한 제출서류
					</div>
					<div class="txt_pad4 div_margin13 fb">
						① 건설기술인력보유신고서 [서식 7]
						<br /><br />
						<div class="txt_pad4 div_margin13 contentbox_div05_02 txt_hit fbn">
							당해업종의 건설업등록기준에 인정하는 건설기술자(기능사)로서 2008. 12. 31 기준 회사원에 상시 근무하는 자를 입력(기재)함(2008. 12. 31 입사자/비상근임원, 일용 및 임시고용원, 건설업 이외 타산업종사자 제외)
						</div>
						<div class="txt_pad4 div_margin13 contentbox_div05_02 txt_hit fbn">
							건설기술자 1인이 여러 종류의 기술분야 또는 국가기술자격의 학/경력 기술자격을 동시에 보유한 경우에는 건설업등록지누에 의하여 인정받고자 하는 1개 기 술자격만을 선택하여 보유업종에 적용함
						</div>
						<div class="txt_pad4 div_margin13 contentbox_div05_02 txt_hit fbn">
							기술자격자, 학/경력자, 경력자의 기술자격을 우선적으로 신고하되, 반드시 기술분야의 등급(초급, 중급, 고급, 특급)이 기재되어 있는 경우에만 기술자로 인정 됨
						</div>
						<div class="txt_pad4 div_margin13 contentbox_div05_02 txt_hit fbn">
							기술자가 자격보유사실을 증명하는 서류와 해당업체에 재직중임을 증명하는 서류를 제출하지 않을 겨우 시공능력평가를 위한 기술자로 인정되지 않음.
						</div>
						<div class="txt_pad4 div_margin13 contentbox_div05_02 txt_hit fbn">
							국가기술자격법에 의하여 그 자격이 정지된 자와 건설기술관리법에 의한 업무 정지처분을 받은 자는 제외함
						</div>
					</div>

					<div class="txt_pad4 div_margin13 txt_hit">
						&nbsp;&nbsp;&nbsp;&nbsp;<strong>[유의사항]</strong>
						<br />
						<div class="txt_pad4 div_margin13 contentbox_div05_02 txt_hit fbn">
							건설기계조정사 운전면허증은 건설기술자로 인정되지 아니함.(건설기술자로 인정받기 위해서는 산업인력관리공단에서 기능사자격증을 발급 받아야됨.)
							<br />
							⊙ 소형건설기계(5톤 미만의 불도저 및 로더, 3톤미만의 지게차 및 굴삭기)조종 사 면허는 건설업관리지침에 해당분야 기
						&nbsp;&nbsp;&nbsp;&nbsp;술자로 인정되지 아니함.
						</div>
						<div class="txt_pad4 div_margin13 contentbox_div05_02 txt_hit fbn">
							조경식재, 시설물설치 업종인 경우 학/경력에 의한 인정기술자는 국토개발분야 중 전문분야가 조경으로 된 경우에만 인정함
						</div>
						<div class="txt_pad4 div_margin13 contentbox_div05_02 txt_hit fbn">
							포장공사업에 한하여 콘크리트믹스운전기능사 자격소지자가 1999. 10. 26이전 입하사여 계속 근무하는 경우에만 인정됨
						</div>
						<div class="txt_pad4 div_margin13 contentbox_div05_02 txt_hit fbn">
							보링, 그라우팅 등록을 보유하고 있는 자는 응용지질기술자로 갈음
						</div>
						<div class="txt_pad4 div_margin13 txt_hit red fbn">
							* 재직중임을 증빙하는 서류는 2009.1.1 이후 발행분이어야 함.
						</div>
						<div class="txt_pad4 div_margin13 txt_hit fbn">
							[참고사항] 시공능력평가에 반영되는 건설기술자의 종류.
						</div>
						<div class="txt_pad4 div_margin13 txt_hit fbn">
							ⓐ 국가기술자격자
							<br />
							&nbsp;&nbsp;&nbsp;&nbsp;⊙ 국가기술자격법에 의한 기술자격종목 중 건설기술관리법 별표 1 제 3호의 규정에 의한 직무분야의 기술자격취득자(기
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;술사, 기사, 산업기사)
							<br />
							&nbsp;&nbsp;&nbsp;&nbsp;⊙ 건설업관리지침중 국가기술자격법에 의한 관련종목의 기술자격취득자(기술사, 기능장, 기사, 산업기사, 기능사, 기능
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;사보)
							<br />
							ⓑ 학력, 경력기술자
							<br />
							&nbsp;&nbsp;&nbsp;&nbsp;⊙ 교육법에 의한 해당학교에서 건설기술관련학과의 소정의 과정을 이수하고 졸 업하거나, 기타 관계법령에 의하여 국내 
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;또는 외국에서 이와 동등이상의 학력이 있다고 인정이 되어, 한국건설기술인협회에 학력, 경력기술자로 등록된 자(초
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;급, 중급, 고급, 특급의 등급을 받은 경우에만 인정)
							<br />
							ⓒ 경력기술자
							<br />
							&nbsp;&nbsp;&nbsp;&nbsp;⊙ 건설기술관련학과 외의 학과를 졸업한 자로써 한국건설기술인협회에 경력기술 자로 등록된 자(경력기술자는 분야 및 
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;등급을 받은 경우에만 인정)
							<br />
							ⓓ 인정기능사
							<br />
							&nbsp;&nbsp;&nbsp;&nbsp;⊙ 건설산업기본법 시행령 제 13조 1항 1호의 별표 2 비고 1, 기술능력 라목 규 정에 의하여 관련분야 공사의 실무에 5년
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;이상 종사한 자로서 협회(대한전문건설 협회, 대한설비건설협회) 등 사업자당체가 그 능력이 있다고 인정하는 자.
						</div>
					</div> -->
					<div class="add_area area_2">
	                    <p class="s_tit">기술능력평가를 위한 제출서류 유의사항</p>
	                    <p>건설기술인력 보유 신고서〔서식7〕</p>
	                    <span>당해업종의 건설업등록기준에 인정하는 건설기술자(기능사)로서 2017년 12월 31일기준회사에 상시 근무하는 자를 입력(기재)함.(2017년12월30일 퇴사자, 비상근임원, 일용 및 임시고용원 건설업이외 타산업종사자 제외)</span>
	                    <div class="area_3">- 4대보험상 취득일이 12.31일 경우는 인정, 상실일이 12.31일 경우는 불인정<br />
	                    	※ 4대 보험 취득 및 상실신고서 (국민건강보험법 시행규칙 별지6호, 별지8호)
	                    	<ul>
	                        	<li>자격취득일은 사업장의 채용일</li>
	                            <li>상실연월일은 사유가 발생한 날의 다음 날 (예시) 퇴직일/상실일: 12월30일/12월31일</li>
	                        </ul>
	                    </div>
	                    <span>건설기술자 1인이 여러 종류의 기술분야 또는 국가기술자격과 학․경력 기술자격을 동시에 보유한 경우에는 건설업등록기준에 의하여 인정받고자 하는 1개 기술자격만을 선택하여 보유업종에 적용함</span>
	                    <span>한국건설기술인협회에 경력신고하여 학경력자 자격등급을 취득한 건설기술자는 동 협회의 자료를 제공받아 평가하므로 자격증 사본 등 증빙서류 제출 없음</span>
	                    <span>기술자가 자격보유 사실을 증명하는 서류와 해당업체에 재직중임을 증명하는 서류를 제출하지 않을 경우 시공능력평가를 위한 기술자로 인정되지 않음</span>
	                    <span>국가기술자격법에 의하여 그 자격이 정지된 자와 건설기술진흥법에 의한 업무정지처분을 받은 자는 제외 함</span><br />
	                    <strong>〈유의사항〉</strong>
	                    <div class="area_3">- 건설기계조종사 운전면허증은 건설기술자로 인정되지 아니함. (건설기술자로 인정받기 위하여는 산업인력관리공단에서 기능사자격증을 발급받아야 됨)<br />
	                     	<ul>
	                        	<li>소형건설기계(5톤 미만의 불도저 및 로더, 3톤 미만의 지게차 및 굴삭기)조종사 면허는건설업 관리규정에 해당분야 기술자로 인정되지 아니함</li>
	                        </ul>
	                        - 포장공사업에 한하여 콘크리트믹스운전기능사 자격소지자가 1999년 10월 26일 이전 입사하여 계속 근무한 경우에만 인정됨
	                    </div>
	
	                    <strong>〈참고사항〉시공능력평가에 반영되는 건설기술자의 종류 </strong>
	                    <div class="area_3">① 국가기술자격자<br />- 국가기술자격법에 의한 기술자격종목 중 건설기술진흥법 별표1 제3호의 규정에 의한 직무분야의 기술자격취득자〔기술사․기사․산업기사〕<br />- 건설업관리지침 중 국가기술자격법에 의한 관련종목의 기술자격취득자〔기술사․기능장․기사․산업기사․기능사․기능사보〕</div>
	                    <div class="area_3">② 학력·경력기술자<br />교육법에 의한 해당학교에서 건설기술관련학과의 소정의 과정을 이수하고 졸업하거나, 기타 관계법령에 의하여 국내 또는 외국에서 이와 동등 이상의 학력이 있다고 인정이 되어, 건설기술진흥법 제21조 위탁업무 수행기관에서 건설기술진흥법으로 발급한 학력․경력기술자로 등록된 자(초급, 중급, 고급, 특급의 등급을 받은 경우에만 인정)</div>
	                    <div class="area_3">③ 경력기술자<br />건설기술관련학과 외의 학과를 졸업한자로서 건설기술진흥법 제21조 위탁업무 수행기관에 경력기술자로 등록된 자(경력기술자는 분야 및 등급을 받은 경우에만 인정)</div>
	                    <div class="area_3">④ 인정기능사<br />건설산업기본법시행령 제13조제1항제1호의 별표2 비고 1.기술능력 라목 규정에 의하여 관련분야 공사의 실무에 3년이상 종사한 자로서 협회(대한전문건설협회, 대한기계설비건설협회) 등 사업자 단체가 그 능력이 있다고 인정하는 자</div>
	                    <div class="area_3">⑤ 기타 인정 기술자<br />「근로자직업능력개발법」에 의한 직업능력개발훈련시설에서 시행하는 6월이상의 관련분야의 직업훈련과정을 수료한 자</div>
	               </div>

					<!-- <br /><br /><br /><br />

					<div class="content_ico_div5">
						건설기술자 임을 인정받기위한 증빙(첨부)서류 
					</div>
						<div class="txt_pad4 div_margin13 txt_hit">
							<table width="100%" class="table08">
								<colgroup>
									<col style="width:18%;"/>
									<col style="width:16%;"/>
									<col style="width:auto;"/>
								</colgroup>

								<thead>
									<tr>
										<th scope="col">구분</th>
										<th scope="col">자격을 증명하는 서류</th>
										<th scope="col">2008. 12. 31현재 재직중임을 증명하는 서류</th>
									</tr>
								</thead>

								<tbody>
									<tr>
										<td>기술계 기술자</td>
										<td>국가기술자격증 사본</td>
										<td class="txt_l" rowspan="6" valign="top">
											<br /><br />
											다음 서류중 택일하여 1가지 서류를 제출한다.
											<br /><br />
											① 한국건설기술인협회 건설기술자보유(경력)증명서
											<br />
											② 갑근세납입증명서(세무대리인 확인)
											<br />
											&nbsp;&nbsp;&nbsp;&nbsp;+ 근로계약서(입사일자 도는 계약기간 명기)
											<br />
											③ 건강보험 강비을 확인 할 수 있는 서류
											<br />
											&nbsp;&nbsp;&nbsp;&nbsp;→ 건강보험자격취득확인통지서
											<br />
											④ 국민연금 강비을 확인 할 수 있는 서류
											<br />
											&nbsp;&nbsp;&nbsp;&nbsp;→ 국민연금정보자료통지서
											<br />
											⑤ 고용보험 가입을 확인 할 수 있는 서류
											<br />
											&nbsp;&nbsp;&nbsp;&nbsp;→ 고용보험피보험자격취득확인통지서
											<br /><br /><br />
											* 대표자가 기술자인 경우 재직중임을 증명하는 서류는 제출할 필요가 없음
											<br /><br />
											* EDI문서의 경우에는 전산출력원본(업체확인필)을 제출하여야 함.
											<br /><br />
											* 재직중임을 증명하는 서류[보유(경력)증명서포함] 는 2009. 1. 1이후 발급된 서류이어야 한다(발급기관에 발급가능여부를 사전에 확인)
										</td>
									</tr>
									<tr>
										<td>기능계 기술자</td>
										<td>국가기술자격증 사본</td>
									</tr>
									<tr>
										<td>건설기술자(기술자격자, 학력경력자, 경력자) (초급, 중급, 고급, 특급)</td>
										<td>건설기술자 경력증 사본</td>
									</tr>
									<tr>
										<td>인정기능사</td>
										<td>인정기능사 경력증사본 또는 인정기능사 보유증명서</td>
									</tr>
									<tr>
										<td>국가 또는 지방공무원으로서 철도보선기술업무 9급 또는 9급상당이상의 직에 5년이상 경력이 있는 자(07.12.28삭제)</td>
										<td>경력증명서</td>
									</tr>
									<tr>
										<td>국가 또는 공인기관에서 잠수교육을 이수한 자로서 실무경력 2년이상인 자(07.12.28삭제)</td>
										<td>잠수교육이수증명서와 실무경력 입증서류</td>
									</tr>
								</tbody>

							</table>
							<br />
							※ 국가기술자격으로 신고할 경우에는 "자격을 증명하는 서류"는 한국건설기술인협회 발행 건설기술자보유(경력)증명서 또는 경력증명서사본(원본대조필) [국가기술자격 기술종목, 등급, 합격일자 명기시]으로 인정함.
						</div> -->
						
						<div class="add_area area_2">
	                    <p class="s_tit">건설기술자임을 인정받기 위한 증빙(첨부)서류</p>
	                    <div class="box_01">
	                    	<table width="100%" class="table08 tb_08">
	                        	<colgroup>
	                            	<col width="26%" />
	                                <col width="25%" />
	                                <col width="" />
	                            </colgroup>
	                            <thead>
	                            	<tr>
	                                	<th>구분</th>
	                                    <th>자격을 증명하는 서류</th>
	                                    <th>2017년12월31일 현재 재직중임을 증명하는 서류</th>
	                                </tr>
	                            </thead>
	                            <tbody>
	                            	<tr>
	                                	<td>기술계 기술자</td>
	                                    <td>국가기술자격증 사본</td>
	                                    <td rowspan="4" class="txt_l">
							                                        다음 서류 중 택일하여 1가지 서류를 제출<br /><br />
							                                        ①갑근세납입증명서(세무대리인 확인) + 근로계약서(입사일자 또는 계약기간 명기)<br />
							                                        ②건강보험 가입을 확인할 수 있는 서류 → 건강보험사업장가입명부<br />
							                                        ③국민연금 가입을 확인할 수 있는 서류 → 국민연금사업장가입명부<br />
							                                        ④고용보험 가입을 확인할 수 있는 서류 → 고용보험피보험자격취득내역(확인)서(사업장용)<br />
							                                        ※ 대표자가 기술자인 경우 재직중임을 증명하는 서류는 제출할 필요가 없음<br />
							                                        ※ EDI 문서의 경우에는 전산출력원본(업체확인필)을 제출하여야 함<br />
							                                        ※ 재직중임을 증명하는 서류[보유(경력)증명서포함]는 2017년 1월 1일 이후 발급된 서류이어야 한다(발급기관에 발급 가능여부를 사전 확인하여야 함)
	                                    </td>
	                                </tr>
	                            	<tr>
	                                	<td>기능계 기술자</td>
	                                    <td>국가기술자격증 사본</td>
	                                </tr>
	                            	<tr>
	                                	<td>건설기술자(기술자격자, 학력․경력자, 경력자)〔초급·중급·고급,특급〕</td>
	                                    <td>증빙서류 또는 자격증 사본 생략</td>
	                                </tr>
	                            	<tr>
	                                	<td>인정기능사</td>
	                                    <td>인정기능사 경력증 사본 또는 인정기능사 보유증명서</td>
	                                </tr>
	                            </tbody>
	                        </table><br />
	                        <p>※ 국가기술자격으로 신고할 경우에는 “자격을 증명하는 서류”는 한국건설기술인협회 발행 건설기술자보유(경력)증명서 또는 경력증사본(원본대조필)〔국가기술자격 기술종목․등급․합격일자 명기시〕으로 인정함</p>
	                    </div>
	               </div>

					<!-- <br /><br /><br /><br />

					<div class="content_ico_div5">
						신인도평가를 위한 제출서류
					</div>
					<div class="txt_pad4 div_margin13 txt_hit fbn">
						① 신기술지정신고서[서식 10]
						<br />
						&nbsp;&nbsp;&nbsp;&nbsp;⊙ 건설기술관리법 제 18조의 규정에 의하여 신기술의 지정을 받은(보호 기간내) 업자는 신기술지정증서를 제출하여야 인정
						&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;됨
					</div>
					<div class="txt_pad4 div_margin13 txt_hit">
						&nbsp;&nbsp;&nbsp;&nbsp;<strong>[유의사항]</strong>
						&nbsp;&nbsp;&nbsp;&nbsp;<br />
						&nbsp;&nbsp;&nbsp;&nbsp;⊙ 특허, 실용신안, 국토해양부(구. 건설교통)이외의 정부부처의 신기술, 기술협약서 등은 해당되지 아니함.
					</div>
					<div class="txt_pad4 div_margin13 txt_hit fbn">
						② 우수건설업자 지정신고서[서식 11]
						<br />
						&nbsp;&nbsp;&nbsp;&nbsp;⊙ 건설기술관리법 제 36조 2항, 동법시행령 59조 규정에 의하여 우수건설업자를 지정할 수 있는 기관(국가, 지방자치단체, 
						&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;정부투자기관)으로부터 지정된 경우(유 효기간 내) 우수건설업자로 지정받은 지정서, 국토해양부(구. 건설교통부)장관이 
						&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;통보한 공문사본 또는 일간신문이나 관보에 공고한 우수건설업자 공고문 사본을 제출하여야 인정됨.
					</div>
					<div class="txt_pad4 div_margin13 txt_hit">
						&nbsp;&nbsp;&nbsp;&nbsp;<strong>[유의사항]</strong>
						&nbsp;&nbsp;&nbsp;&nbsp;<br />
						&nbsp;&nbsp;&nbsp;&nbsp;⊙ 건설공사는 총 공사비 50억 원 이상인 공사가 대상이며 단순반복적인 공사로서 국토해양부(구. 건설교통부)령이 정하는 
						&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;건설공사를 제외함
					</div>
					<div class="txt_pad4 div_margin13 txt_hit fbn">
						③ 품질, 경영 등의 인증자격취득신고서[서식 12]
						<br />
						&nbsp;&nbsp;&nbsp;&nbsp;⊙ 품질, 경영 등의 인증자격취득사항은 건설업자가 ISO 등을 취득한 경우(유효기 간 내)에 품질, 경영인증서 사본을 제출하
						&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;여야 인정됨.
					</div>
					<div class="txt_pad4 div_margin13 txt_hit">
						&nbsp;&nbsp;&nbsp;&nbsp;<strong>[유의사항]</strong>
						&nbsp;&nbsp;&nbsp;&nbsp;<br />
						&nbsp;&nbsp;&nbsp;&nbsp;⊙ 시공능력평가에 적용하는 ISO 경우에는 'KSA9001 : 2001(ISO 9001:2000판)' (건설공사에 관한) 한가지만이 있으며, 동 항
						&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;목 외에 KSA9001 : 1998, ISO9001 : 1994판, ISO9002, ISO9003, QS, KSA등의 품질인증항목은 대상이 아님
						&nbsp;&nbsp;&nbsp;&nbsp;<br />
						&nbsp;&nbsp;&nbsp;&nbsp;⊙ 2008. 12. 31이전 취소 또는 반납된 경우 인정되지 아니함
					</div>
					<div class="txt_pad4 div_margin13 txt_hit fbn">
						④ 2008년도 국내인력의 해외건설현장 고용신고서[서식 13]
						<br />
						&nbsp;&nbsp;&nbsp;&nbsp;⊙ 해외건설촉진법에 의한 해외건설업을 신고하고 해외건설현장에 국내인력을 고용한 경우에 해당되며 해외건설협회발행 해
						&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;외건설현장인력고용확인서 및 2007. 12 원천징수이행상황신고서를 제출하여야만 인정됨.
					</div>
					<div class="txt_pad4 div_margin13 txt_hit">
						&nbsp;&nbsp;&nbsp;&nbsp;<strong>[유의사항]</strong>
						&nbsp;&nbsp;&nbsp;&nbsp;<br />
						&nbsp;&nbsp;&nbsp;&nbsp;⊙ 해당업체가 해외건설현장에 고용하고 직접 인건비를 지급하는 국내인력수(3개월 이상 체류한 인력에 한하여 1인으로 인
						&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;정)을 기준으로 하며 하도급업체 또는 시공참여자가 고용한 인력 수는 제외함
					</div> -->
					
					<div class="add_area area_2">
	                    <p class="s_tit">신인도평가를 위한 제출서류</p>
	                    <p>신기술지정 신고서[서식 10]</p>
	                    <span>건설기술 진흥법 제14조의 규정에 의하여 신기술의 지정을 받은(보호기간내) 업자는 신기술지정증서를 제출하여야 인정됨</span><br />
	                    <strong>〈유의사항〉</strong>
	                    <div class="area_3">특허, 실용신안, 국토교통부 이외의 정부부처의 신기술, 기술협약서 등은 해당되지 아니함</div>
	
	                    <p>우수건설업자 지정 신고서[서식 11]</p>
	                    <span>건설기술 진흥법 제51조, 시행령 제85조 규정에 의하여 우수 건설업자를 지정할 수 있는 기관(국가, 지방자치단체, 정부투자기관)으로부터 지정된 경우(유효기간 내) 우수건설업자로 지정 받은 지정서, 국토교통부장관이 통보한 공문사본 또는 일간신문이나 관보에 공고한 우수건설업자 공고문 사본을 제출하여야 인정됨</span><br />
	                    <strong>〈유의사항〉</strong>
	                    <div class="area_3">건설공사는 총공사비 100억원 이상인 공사가 대상이며, 단순반복적인 공사로서 국토교통부령이 정하는 건설공사를 제외함(시행령 82조)</div>
	
	                    <p>2017년도 국내인력의 해외건설현장 고용신고서[서식 12]</p>
	                    <span>해외건설촉진법에 의한 해외건설업을 신고하고 해외건설현장에 국내인력을 고용한 경우에 해당되며, 해외건설협회에서 발행한 해외건설현장인력고용확인서 및 2017년 12월 원천징수 이행상황신고서를 제출하여야 인정됨</span><br />
	                    <strong>〈유의사항〉</strong>
	                    <div class="area_3">해당업체가 해외건설현장에 고용하고 직접 인건비를 지급하는 국내인력수(3개월 이상 체류한 인력에 한하여 1인으로 인정)를 기준으로 하며 하도급업체 또는 시공참여자가 고용한 인력의 수는 제외함</div>
	
	                    <p>기타 신인도평가 사항</p>
	                    <span>기타 신인도평가 사항인 부도업체, 건설업영위기간, 건설산업기본법상의 행정제재사항(영업정지, 과징금 처분), 상습체불업자, 건설기술자교육 등은 협회에서 확인한 자료로 평가함으로 업체에서 별도의 증빙서류를 제출할 필요가 없음</span>
	                </div>
					
					</div> <!-- //add_box -->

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