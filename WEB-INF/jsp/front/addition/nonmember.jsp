<%
 /**
  * @File Name : nonmember.jsp
  * @Description : 부가서비스_비회원조달청정보등록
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
            	<p>Home&nbsp;&nbsp;>&nbsp;&nbsp;부가서비스&nbsp;&nbsp;>&nbsp;&nbsp;정보등록</p>
            </div>

		</div> <!-- //navi -->

		<!-- <div class="Sub_body01"></div> -->
		<!-- <div class="Sub_body03"> -->
		<div class="content_box add_cont">

			<%-- <!--[Left]--> 
				<jsp:include page="/WEB-INF/jsp/common/layout/includeFrontLnb.jsp" >
					<jsp:param name="menuid" value="${menuid}"/>
				</jsp:include>			
			<!--[Left end]--> --%>

			<!--[Body]-->
			<!-- <div class="fl Sub_body_cont"> -->

			<!-- <div class="Sub_body015 fr">부가서비스 &gt; 비회원조달청정보등록</div>
				<div class="clear"></div> -->
			
			<%-- <!--[menu navi]-->
				<jsp:include url="/WEB-INF/jsp/include/frontNavi.jsp">
					<jsp:param name="menuid" value="${menuid}"/>
				</jsp:include>			
			<!--[menu navi end]--> --%>

				<!--[Content]-->
				<!-- <div class="txt_pad4"> -->
				<div class="add_box">

					<!-- <div class="hed_tit2 div_margin11">
						1. 등록 유효기간
					</div>
					<div class="div_margin13 txt_hit">
						&nbsp;&nbsp;⊙ 1. 등록일로부터 ～ 2010.5.3
						<br />
						&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;※ '09.6.1 확정된 2008년도 공사실적이 '10.5.31까지 적용됨에 따름
					</div>

					<br /><br /><br />

					<div class="hed_tit2 div_margin14">
						2. 등록 신청방법
					</div>
					<div class="content_ico_div5">
						신청방법 : 온라인 신청
					</div>
					<div class="txt_pad4 div_margin13 txt_hit">
						<span class="red">※ 당일 G2B(나라장터)자료전송 관계로 16시까지만 신청가능</span>
						<br /><br />
						⊙ 대한건설협회 본회 정보이용등록 홈페이지(http://www.cak.or.kr/info)로 로그인(공인인증서필요)
						<br />
						⊙ 상단메뉴 중 정보이용등록신청메뉴 클릭, 신청서 입력 후 안내되는 계좌로 정보이용등록비 입금
						<br />
						※ 입금계좌는 업체별로 부여된 고유계좌이므로 반드시 안내되는 계좌로 입금하여야 하며, 입금결과확인 및 계좌분실시 MY 
						&nbsp;&nbsp;&nbsp;&nbsp;PAGE 에서 확인 가능(상세한 내용은 홈페이지 참조)
					</div>

					<br /><br />

					<div class="content_ico_div5">
						세금계산서 발행
					</div>
					<div class="txt_pad4 div_margin13 txt_hit">
						⊙ 세금계산서는 E-mail로 송부(반드시 온라인 신청서에 E-mail 주소 입력 요망)
						<br />
						※ E-mail로 세금계산서를 미수령시 세무로 홈페이지(www.semuro.com)에 접속
						<br />
						&nbsp;&nbsp;&nbsp;&nbsp;(ID : 사업자등록번호, 비밀번호 : E-mail 주소)하면 확인ㆍ발급 가능
					</div>

					<br /><br /><br />

					<div class="hed_tit2 div_margin14">
						3. 정보이용등록비
					</div>
					<div class="div_margin13 txt_hit">
						&nbsp;: 년1,188,000원(월99,000원, 부가세 포함)/12월기준 594,000원
						<br />
						&nbsp;&nbsp;&nbsp;※ 등록비는 등록일로부터 '10.5.31까지 잔여월수 기준 월할 계산하며, 2010.4～5월 기간에 등록하는 때에는 기본등록비 
						&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;297,000원을 적용
					</div>

					<br /><br /><br />

					<div class="hed_tit2 div_margin14">
						4. 등록후 정보제공 개시시기
					</div>
					<div class="div_margin13 txt_hit">
						⊙ 제증명발급개시일 : 정보이용등록 신청일부터
						<br />
						⊙ G2B(나라장터)자료전송 : 정보이용등록 신청일 당일 전송
						<br />
						⊙ 정보이용등록을 신청한 업체는 신청 및 정보제공개시일 18시 이후 G2B(나라장터:www.g2b.go.kr →조달업무→시설→자기
						실적→경영상태)에서 실적ㆍ경영상태ㆍ영업기간 및 시공능력평가액자료가 전송되어 있는지 반드시 확인
						<br /><br />
						- 전송되어 있지 않은 경우 본회 건설정보실(02-3485-8327)로 문의 
						<br />
						※ 단, 당해연도에 신규로 건설업 등록을 한 업체는 시공실적이 없으므로 경영상태ㆍ영업기간 및 시공능력평가액만 확인이 가능
						&nbsp;&nbsp;&nbsp;&nbsp;함
					</div>

					<br /><br /><br />

					<div class="hed_tit2 div_margin14">
						5. 기 타
					</div>
					<div class="div_margin13 txt_hit">
						⊙ 문의처 : 대한건설협회 건설정보실(02-3485-8464～5)
						<br />
						⊙ 정보이용등록비는 협회회원으로 가입하는 경우를 제외하고는 환급되지 않음
					</div> -->
					
					<p class="tit">※ 2019년도 입찰자료제공 신청 안내(선납은 2019.5.15일부터 가능) </p>
	               	<div class="add_area">
	                    <p class="s_tit">입찰자료제공 이란? </p>
	                    <span>비회원사로서 희망하는 업체에 한하여 매년 신청기간동안 유료로 협회에서 관리중인 입찰업무 지원 서비스를 이용하는 것</span>
	                    <p>이용가능 서비스</p>
	                    <span>- G2B나라장터에 최근 5년간 실적, 경영상태 등 입찰심사자료 온라인 제공(1일 1회)</span>
	                    <span>- PQ 및 적격심사 등에 필요한 각종 확인서 발급 (28종, 유료)</span>
	                </div>
	
	               	<div class="add_area">
	                    <p class="s_tit">신청기간 : ’19. 5. 15(수) ~ ‘20. 5. 31(일)</p>
	                    <p>’18년도 공사실적이 ’19.6.1일자로 확정·적용되므로 6.1일 이전 신청을 권장함</p>
	                </div>
	
	               	<div class="add_area">
	                    <p class="s_tit">수수료 : 160만원 내외(VAT포함, 업체별 상이)</p>
	                    <p>입찰자료제공안내 홈페이지(www.cak.or.kr/info)에서 로그인시 자사 수수료 직접 확인</p>
	                    <span>- ’19.7월 이후 신청하는 경우, 신청일 기준으로 잔여월수를 반영하여 월할차감하여 부과하되, ’20.3∼5월 중 신청하는 경우에는 고정비를 감안하여 기본등록비(3개월분) 부과</span>
	                    <span>- 전자세금계산서는 신청서 작성시 입력한 E-mail로 전송되며, 협회 전자 세금계산서 발급 사이트(http://etax.cak.or.kr) 에서도 확인 가능</span>
	                </div>
	
	               	<div class="add_area">
	                    <p class="s_tit">신청방법</p>
	                    <span><strong class="number">1</strong> ‘입찰자료제공안내’ 홈페이지(www.cak.or.kr/info) 로그인</span>
	                    <span><strong class="number">2</strong> 상단메뉴 중 '입찰자료제공신청' 클릭</span>
	                    <span><strong class="number">3</strong> '신청서' 작성/입력</span>
	                    <span><strong class="number">4</strong> 수수료입금(가상계좌)</span>
	                    <span><strong class="number">5</strong> 협회 심사/승인(당일 16:00)</span>
	                    <span>- *’19.5.15~31 신청업체는 ’19.6.1 일괄 승인 및 서비스 개시됨</span>
	                    <span>- *1입찰자료제공안내 페이지에서 수수료 확인</span>
	                    <span>- *2가상계좌번호는 MY PAGE에서도 확인 가능하며, 신청 3일 후 자동 소멸되므로 이후 입금하려는 경우 재신청 해야함</span>	                    
	                    <span>- *3,4당일 오후 4시이후 또는 토·일에 신청하거나 수수료를 입금하는 경우에는 ‘익일’ 승인 처리됨</span>
	                    <span>- *G2B나라장터 자료 전송은 ‘협회 승인 당일 17:30’, 증명서 발급은 ‘협회 승인 즉시’ 이용 가능</span>
	                </div>
	
	               	<div class="add_area">
	                    <p class="s_tit">기타 유의사항</p>
	                    <span><strong class="number">1</strong> 입찰자료제공 신청사는 협회 승인일 17:30이후 G2B나라장터에서 자사의 입찰심사자료 전송결과를 확인 할 것</span>
	                    <span>- *’19.5.15~31 신청업체는 ’19.6.1 일괄 승인 및 서비스 개시됨</span>
	                    <span>- 확인방법 : www.g2b.go.kr→(로그인)→공사→자기실적→경영상태 </span>
	                    <span>- 확인내용 : 최근 5년간·3년간 실적(6.1), 경영상태(7.1), 시공능력평가액(7.31), 영업기간</span>
	                    <span><strong class="number">2</strong> 납부한 수수료는 협회 정회원으로 가입하는 경우를 제외하고는 환불되지 않음</span>
	                </div>
	                
	                <div class="tel_box">
	                	<span>문의처 : 대한건설협회 정보관리실 02 - 3485 - 8464, 8325</span>
	                </div>

				</div>
				<!--[Content end]-->

			<!-- </div> -->
			<!--[Body end]-->
			<div class="clear"></div>

		</div>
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