<%
 /**
  * @File Name : onlinesystem.jsp
  * @Description : 부가서비스_나라장터 이외 가입방법
  * @Modification Information
  * 
  * @since 2019.11.11
  * @version 1.0
  * @see
  *  
  * Copyright (C) All right reserved.
  */
%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/WEB-INF/jsp/common/layout/includeCommon.jsp" %>

<c:set var="menuid" value="007010" />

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
	<div class="Middle">
	
		<div class="sub_visual">
        	<div>
                <p class="tit">부가서비스</p>
        	</div>
            <p class="left_bg"></p>
        	<p class="right_bg"></p>
        </div> <!-- //sub_visual -->

		<div class="navi">
        	<div class="navi_box">
            	<p>Home&nbsp;&nbsp;>&nbsp;&nbsp;부가서비스&nbsp;&nbsp;>&nbsp;&nbsp;나라장터 이외 가입방법</p>
            </div>

		</div> <!-- //navi -->

				<!--[Content]-->
				<div class="content_box add_cont">
					<div class="add_box">
		               	<div class="add_area area_2">
		                    <p class="s_tit">나라장터 및 타 입찰집행 발주기관 사이트 등록방법</p>
		                    <p>나라장터 국가종합전자조달 - <a href="http://www.g2b.go.kr" target="_blank">www.g2b.go.kr</a></p>
		                    <span>1.사이트 접속 후 이용자등록 > 조달업체 이용자 통한 업태(ex.공사 등)에 맞는 업체 등록</span>
		                    <span>2. 입찰 참여를 위한 해당 업종관련 등록신청 관련 제출서류를 해당 조달청(고객지원센터)에 온라인첨부/등기우편/방문 제출</span>
		                    <span>- 인증서 등록 및 지문보안 토큰 절차 완료 후 입찰 참가가능</span>
		                    <span>※ 처리완료까지 대략 1~2일 소요 - 문의전화(1588-0800)</span>
		                </div>

						<div class="add_area area_2">
		                    <p>한국전력공사 - <a href="http://srm.kepco.net" target="_blank">http://srm.kepco.net</a></p>
		                    <span>◎ 한국전력 전자조달시스템 홈페이지 좌측 중단 [회원가입]에서 업체 등록, 인증서등록</span>
		                    <span>※ 나라장터(G2B) 국가종합전자조달 연계로 별도 제출자료 없음.</span>
		                </div>
		                
		                <div class="add_area area_2">
		                    <p>국방전자조달 - <a href="http://www.d2b.go.kr" target="_blank">http://www.d2b.go.kr</a></p>
		                    <span>◎ 국방전자조달시스템 홈페이지 우측 상단 [사용자등록]에서 업체 등록, 인증서 등록</span>
		                    <span>※ 나라장터(G2B) 국가종합전자조달 연계로 별도 제출자료 없음.</span>
		                </div>
		                
		                <div class="add_area area_2">
		                    <p>한국토지주택공사 - <a href="http://ebid.lh.or.kr" target="_blank">http://ebid.lh.or.kr</a></p>
		                    <span>◎ 한국토지주택공사 전자조달시스템 홈페이지 좌측 상단 [이용자등록]에서 업체 및 인증서 등록</span>
		                    <span>※ 나라장터(G2B) 국가종합전자조달 연계로 별도 제출자료 없음.</span>
		                </div>
		                
		                <div class="add_area area_2">
		                    <p>한국도로공사 - <a href="http://ebid.ex.co.kr" target="_blank">http://ebid.ex.co.kr</a></p>
		                    <span>◎ 한국도로공사 전자조달시스템 홈페이지 상단 [신규등록]에서 업체 등록, 인증서 등록</span>
		                    <span>※ 나라장터(G2B) 국가종합전자조달 연계로 별도 제출자료 없음.</span>
		                </div>
		                
		                <div class="add_area area_2">
		                    <p>한국마사회 - <a href="http://ebid.kra.co.kr" target="_blank">http://ebid.kra.co.kr</a></p>
		                    <span>◎ 한국마사회 전자입찰시스템 홈페이지 죄측 상단 [이용자등록]에서 업체 및 인증서 등록</span>
		                    <span>※ 나라장터(G2B) 국가종합전자조달 연계로 별도 제출자료 없음.</span>
		                </div>
		                
		                <div class="add_area area_2">
		                    <p>한국수자원공사 - <a href="http://ebid.kwater.or.kr" target="_blank">http://ebid.kwater.or.kr</a></p>
		                    <span>◎ Kwater 전자조달시스템 홈페이지 좌측 [이용자등록]에서 업체 등록, 인증서 등록</span>
		                    <span>※ 나라장터(G2B) 국가종합전자조달 연계로 별도 제출자료 없음.</span>
		                </div>
		                
		                <div class="add_area area_2">
		                    <p>한국수력원자력 - <a href="http://ebiz.khnp.co.kr" target="_blank">http://ebiz.khnp.co.kr</a></p>
		                    <span>◎ 한국수력원자력 전자상거래시스템 홈페이지 좌측 상단 [회원가입]에서 업체 등록, 인증서 등록</span>
		                    <span>※ 나라장터(G2B) 국가종합전자조달 연계로 별도 제출자료 없음.</span>
		                </div>
		                
		                <div class="add_area area_2">
		                    <p>한국철도공사 - <a href="http://ebid.korail.com" target="_blank">http://ebid.korail.com</a></p>
		                    <span>◎ 한국철도공사 전자조달시스템 홈페이지 좌측 [업체등록]에서 업체등록, 인증서등록</span>
		                    <span>※ 나라장터(G2B) 국가종합전자조달 연계로 별도 제출자료 없음.</span>
		                </div>
		                
		                <div class="add_area area_2">
		                    <p>인천국제공항 - <a href="http://ebid.airport.kr" target="_blank">http://ebid.airport.kr</a></p>
		                    <span>◎ 나라장터(G2B) 국가종합전자조달 연계 운영. 나라장터 등록업체는 별도 등록절차없이 로그인 가능</span>
		                </div>
		                
		                <div class="add_area area_2">
		                    <p>한국철도시설공단 - <a href="http://ebid.krnetwork.or.kr" target="_blank">http://ebid.krnetwork.or.kr</a></p>
		                    <span>◎ 한국철도시시설공단 전자조달시스템 좌측 [사업자등록번호] 입력 후 지문 로그인</span>
		                    <span>※ 나라장터(G2B) 국가종합전자조달 지문등록업체에 한함.</span>
		                </div>
		                
		                <div class="add_area area_2">
		                    <p>대부분의 입찰집행 기관과 사이트는 나라장터와 연계되므로 반드시 나라장터 등록 및 정보 확인 후 타 입찰집행 기관 등록</p>
		                    <p>구비서류의 경우 G2B연계자료로 대체하고 있으나 필요시 제출 할 수 있음</p>
		                    <p>특별한 경우 제외하고 각 입찰집행 기관 홈페이지에서 업체 등록 후 인증서 및 지문등록 확인 후  입찰업무 가능함</p>
		                </div>
		            </div>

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