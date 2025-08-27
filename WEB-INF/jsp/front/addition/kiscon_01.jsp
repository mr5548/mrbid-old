<%
 /**
  * @File Name : kiscon_01.jsp
  * @Description : 부가서비스_키스콘신고_01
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

<c:set var="menuid" value="007018" />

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
            	<p>Home&nbsp;&nbsp;>&nbsp;&nbsp;부가서비스&nbsp;&nbsp;>&nbsp;&nbsp;키스콘신고</p>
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

			<!-- <div class="Sub_body015 fr">부가서비스 &gt; 키스콘신고 &gt; 건설공사대장 전자통보제도</div>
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
					<div class="tabs03 new_tab tab_03 div_margin11">
						<ul>
							<li class="current"><a href="/front/addition/kiscon_01.do"><span>건설공사대장 전자통보제도</span></a></li>
							<li><a class="center" href="/front/addition/kiscon_02.do"><span>건설공사대장전자통보 FAQ</span></a></li>
							<li><a href="/front/addition/kiscon_03.do"><span>사용자매뉴얼 다운로드</span></a></li>
						</ul>
					</div>
					<div class="clear"></div>
					<!--[Tab end]-->

					<!--[Txt]-->
					<!-- <div class="div_margin9">
					
						<div class="content_ico_div5">건설공사대장 전자통보제도	</div>
						<div class="div_margin13 contentbox_div05_02">원·하도급 건설공사대장</div>

						<div class="txt_pad4 div_margin13">
							<strong>1. 개요</strong>
						</div>
						<div class="txt_pad4 div_margin13 div_margin11" style="line-height:18px;">
							건설산업의 투명성제고 및 건설업체의 경쟁력을 강화하고 대중소 건설업체간 상생협력체계를 구축<br />
							(불법·불공정행위 모니터링 및 사전방지)
						</div>

						<div class="txt_pad4 div_margin13">
							<strong>2. 건설공사대장의 기재사항</strong>
						</div>
						<div class="txt_pad4 div_margin13 div_margin11">
							<table width="100%" class="table08">
								<caption>
									건설공사대장의 기재사항
								</caption>

								<colgroup>
									<col style="width:0%;"/>
									<col style="width:0%;"/>
									<col style="width:0%;"/>
								</colgroup>

								<thead>
									<tr>
										<th colspan="2" scope="col">건설공사대장기재항목(필수)</th>
										<th scope="col">건설공사대장기재항목(선택)</th>
									</tr>
								</thead>

								<tbody>
									<tr>
										<td>공사개요</td>
										<td>현장기술인</td>
										<td>직접시공계획서</td>
									</tr>
									<tr>
										<td>도급계약내용</td>
										<td>(재)하도급 업체</td>
										<td>하도급계약통보서</td>
									</tr>
									<tr>
										<td>보증금</td>
										<td>건설기계대여업체</td>
										<td>하도급대금지급보증서 부본</td>
									</tr>
									<tr>
										<td>공사대금수령</td>
										<td>부품제작.남품업체</td>
										<td>기성실적증명서발급</td>
									</tr>
								</tbody>

							</table>
						</div>

						<div class="txt_pad4 div_margin13">
							<strong>3. 통보대상 및 시기</strong>
						</div>
						<div class="txt_pad4 div_margin13 div_margin11">
							<table width="100%" class="table08">
								<caption>
									통보대상 및 시기
								</caption>

								<colgroup>
									<col style="width:15%;"/>
									<col style="width:auto;"/>
									<col style="width:auto;"/>
								</colgroup>

								<thead>
									<tr>
										<th scope="col">구분</th>
										<th scope="col">원도급건설공사대장</th>
										<th scope="col">하도급건설공사대장</th>
									</tr>
								</thead>

								<tbody>
									<tr>
										<td>시행</td>
										<td>2003년 1월 1일 이후</td>
										<td>2008년 1월 1일 이후</td>
									</tr>
									<tr>
										<td>통보대상공사</td>
										<td>1건 공사의 계약금액이 1억원이상(VAT포함)</td>
										<td>1건 공사의 계약금액이 4천만원 이상(VAT포함)</td>
									</tr>
									<tr>
										<td>통보시기</td>
										<td colspan="2">
											원도급(하도급) 계약을 체결한 날로부터 <strong>30일이내</strong><br />
											변경(추가)사항이 발생하였을 경우 발생한 날로부터 <strong>30일이내</strong>
										</td>
									</tr>
								</tbody>

							</table>
						</div>

						<div class="txt_pad4 div_margin13">
							<strong>4. 통보방법</strong>
						</div>
						<div class="txt_pad4 div_margin13 div_margin11" style="line-height:18px;">
							① 건설공사정보시스템(CWS) www.kiscon.net 접속 및 로그인<br />
							② 원도급건설공사대장관리 or 하도급건설공사대장관리 선택<br />
							③ 원·하도급건설공사대장 작성 및 통보(계약일로부터 30일 이내 신규통보)<br />
							④ 변경(추가)사항이 발생한 경우(발생한 날로부터 30일 이내 변경통보)
						</div>

						<div class="txt_pad4 div_margin13">
							<strong>5. 건설공사대장의 통보 관련 과태료 규정</strong>
						</div>
						<div class="txt_pad4 div_margin13 div_margin11" style="line-height:18px;">
							건설공사대장을 기한 내에 통보하지 않거나 허위 내용을 통보한 경우에는 각각 <strong>100만원의 과태료</strong>가 부과됩니다.<br />
							[건설산업기본법 시행령 별표7 3의2항]<br /><br />
							※ 건설공사정보시스템 고객지원센터 1588-8456
						</div>
						<div class="txt_pad4 div_margin13 div_margin11" style="line-height:18px;">
							<table width="100%" class="table08">
								<caption>
									전자적 통보 
								</caption>

								<colgroup>
									<col style="width:13%;"/>
									<col style="width:auto;"/>
								</colgroup>

								<thead>
									<tr>
										<th colspan="2" scope="col">전자적 통보 [건설산업기본법 시행령 제26조, 시행령 부칙]</th>
									</tr>
								</thead>

								<tbody>
									<tr>
										<td>통보대상공사</td>
										<td class="txt_l">
										ㆍ2004년 1월 1일 이후 도급계약(원도급)이 체결된 공사로서 도급금액이 1억원 이상인 공사<br />
										&nbsp;&nbsp;&nbsp;(공공 및 민간공사 모두 해당)<br />
										&nbsp;&nbsp;&nbsp;(※ 2003년에 도급계약이 체결된 공사는 도급금액이 3억원 이상인 공사)
										</td>
									</tr>
									<tr>
										<td>통보방법</td>
										<td class="txt_l">
											건설교통부 장관이 지정ㆍ고시하는 정보통신망 (건설산업지식정보시스템, www.kiscon.net)을 통하여 통보<br />
											※ 건설교통부 고시 제2002-274호
										</td>
									</tr>
									<tr>
										<td>통보내용</td>
										<td class="txt_l">건설공사대장 기재사항 및 기재 변경(추가) 사항</td>
									</tr>
									<tr>
										<td>통보시기</td>
										<td class="txt_l">
											ㆍ도급계약을 체결한 날로부터 30일 이내<br />
											ㆍ통보한 사항에 변경이 발생하거나 새로이 기재하여야 할 사항이 발생한 경우 발생한 날로부터 30일 이내
										</td>
									</tr>
								</tbody>

							</table>
						</div>

						<div class="content_ico_div5">
							건설공사대장의 통보 관련 과태료 규정
						</div>
						<div class="div_margin13 contentbox_div05_02">
							건설공사대장을 기한 내에 통보하지 않거나 허위 내용을 통보한 경우에는 각각 100만원의 과태료가 부과됩니다.<br /><br />
							[건설산업기본법 시행령 별표7 3의2항]
						</div>

					</div> -->
					<div class="add_box">
		                <p class="tit">통보대상공사.방법.시기.절차</p>
		                <p class="s_tit">통보대상공사·방법·시기</p>
		                <table width="100%" class="table08 tb_08">
		
		                    <colgroup>
		                        <col width="12%;"/>
		                        <col width="auto;"/>
		                        <col width="auto;"/>
		                    </colgroup>
		
		                    <thead>
		                        <tr>
		                            <th scope="col">구분</th>
		                            <th scope="col">건설공사대장</th>
		                            <th scope="col">하도급건설공사대장</th>
		                        </tr>
		                    </thead>
		
		                    <tbody>
		                        <tr>
		                            <td>시행시기</td>
		                            <td class="txt_l">2003년 1월 1일</td>
		                            <td class="txt_l">2008년 1월 1일</td>
		                        </tr>
		                        <tr>
		                            <td>통보하는주체</td>
		                            <td class="txt_l">원도급업체</td>
		                            <td class="txt_l">하도급업체</td>
		                        </tr>
		                        <tr>
		                            <td>통보받는주체</td>
		                            <td class="txt_l">발주자</td>
		                            <td class="txt_l">발주자</td>
		                        </tr>
		                        <tr>
		                            <td>통보대상공사</td>
		                            <td class="txt_l">- <strong>2003년 1월 1일 이후 3억원(VAT포함)이상 원도급공사를</strong> 도급받은 경우<br />- <strong>2004년 1월 1일 이후 1억원(VAT포함)이상 원도급공사를</strong> 도급받은 경우</td>
		                            <td class="txt_l">- <strong>2008년 1월 1일 이후 4천만원(VAT포함)이상의 하도급공사를</strong> 하도급받은 경우<p class="color_b">단, 원도급공사가 건설공사대장 통보대상(1억원 이상의 공사)인 경우에 한함</p></td>
		                        </tr>
		                        <tr>
		                            <td>통보방법</td>
		                            <td colspan="2" class="txt_l">건설산업종합정보망(<a href="www.kiscon.net" target="_blank">www.kiscon.net</a>)을 이용하여 전자적으로 통보</td>
		                        </tr>
		                        <tr>
		                            <td>통보내용</td>
		                            <td class="txt_l">- 원도급계약일로부터 30일 이내<br />- 통보한 사항에 변경이 발생하거나 새로이 기재하여야 할 사항이 발생한 경우 발생한 날로부터 30일 이내</td>
		                            <td class="txt_l">- 하도급계약일로부터 30일 이내<br />- 통보한 사항에 변경이 발생하거나 새로이 기재하여야 할 사항이 발생한 경우 발생한 날로부터 30일 이내</td>
		                        </tr>
		                        <tr>
		                            <td>관련법령</td>
		                            <td class="txt_l">건설산업기본법 시행령 제26조 제1항, 제3항</td>
		                            <td class="txt_l">건설산업기본법 시행령 제26조 제2항 및 제3항</td>
		                        </tr>
		                    </tbody>
		                </table>
		               	<div class="add_area area_2">
		                    <p class="s_tit">통보절차</p>
		                    <p>건설공사대장 신규통보</p>
		                    <img class="b_n" src="${resourcePrefix}/images/common/kiscon_01.jpg" alt="건설공사대장 신규통보" />
		                    <p>건설공사대장 변경사항 및 추가사항 통보</p>
		                    <img class="b_n" src="${resourcePrefix}/images/common/kiscon_02.jpg" alt="건설공사대장 변경사항 및 추가사항 통보" />
		                    <p>하도급건설공사대장 신규통보</p>
		                    <img class="b_n" src="${resourcePrefix}/images/common/kiscon_03.jpg" alt="하도급건설공사대장 신규통보" />
		                    <p>하도급건설공사대장 변경사항 및 추가사항 통보</p>
		                    <img class="b_n" src="${resourcePrefix}/images/common/kiscon_04.jpg" alt="하도급건설공사대장 변경사항 및 추가사항 통보" />
						</div>
		                <p class="tit">행정처분</p>
		                <table width="100%" class="table08 tb_08">
		
		                    <colgroup>
		                        <col width="15%;"/>
		                        <col width="auto;"/>
		                        <col width="15%;"/>
		                    </colgroup>
		
		                    <thead>
		                        <tr>
		                            <th scope="col">법조문</th>
		                            <th scope="col">위반행위</th>
		                            <th scope="col">행정처분</th>
		                        </tr>
		                    </thead>
		
		                    <tbody>
		                        <tr>
		                            <td>법 제81조 제3호</td>
		                            <td class="txt_l">제22조제6항을 위반하여 건설공사대장의 기재사항을 발주자에게 통보하지 아니한 때</td>
		                            <td>시정명령</td>
		                        </tr>
		                        <tr>
		                            <td>법 제99조의11</td>
		                            <td class="txt_l">제81조제3호의 사유로 인한 시정명령이나 지시에 따르지 아니한 자</td>
		                            <td>과태료⑴</td>
		                        </tr>
		                        <tr>
		                            <td colspan="3" class="txt_l">1) 시행령별표7 더. 법 제81조제3호의 사유로 인한 시정명령이나 지시에 따르지 아니한 자<p>-과태료의 금액 : 100만원</p></td>
		                        </tr>
		                        <tr>
		                            <td>법 제99조 제3호</td>
		                            <td class="txt_l">제22조제6항에 따른 건설공사대장의 기재 사항을 해당 공사 완료일까지 발주자에게 통보하지 아니하거나 거짓으로 통보한 자</td>
		                            <td>과태료⑵</td>
		                        </tr>
		                        <tr>
		                            <td colspan="3" class="txt_l">2) 시행령별표7 바. 법 제22조제6항에 따른 건설공사대장의 기재사항을 발주자에게 통보하지 않거나 거짓으로 통보한 경우<p>-과태료의 금액 : 1차(100만원), 2차(200만원), 3차이상(400만원)</p></td>
		                        </tr>
		                    </tbody>
		                </table>  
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