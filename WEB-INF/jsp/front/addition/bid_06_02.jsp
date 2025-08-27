<%
 /**
  * @File Name : bid_05_02.jsp
  * @Description : 부가서비스_전자입찰관리지침_주택공사, 도로공사 등록방법 및 투찰하는방법_도로공사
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
            	<p>Home&nbsp;&nbsp;>&nbsp;&nbsp;부가서비스&nbsp;&nbsp;>&nbsp;&nbsp;전자입찰관리지침</p>
            </div>

		</div> <!-- //navi -->
		
		<div class="content_box add_cont">
		
			<!--[Tab]-->
			<div class="tabs03 new_tab tab_08 div_margin11">
                <ul>
                    <li><a href="/front/addition/bid_01_01.do"><span>국방부</span></a></li><li><a class="m_left" href="/front/addition/bid_02_01.do"><span>나라장터</span></a></li><li><a class="m_left" href="/front/addition/bid_03_01.do"><span>수력원자력</span></a></li><li><a class="m_left" href="/front/addition/bid_04_01.do"><span>토지주택공사</span></a></li><li><a class="m_left" href="/front/addition/bid_05_01.do"><span>한국도로공사</span></a></li><li class="current"><a class="m_left" href="/front/addition/bid_06_01.do"><span>한국전력공사</span></a></li>
                </ul>
            </div>
            <ul class="tab_s tab_s01">
                <li class="first"><a href="/front/addition/bid_06_01.do">이용자등록</a></li> <li><a class="on" href="/front/addition/bid_06_02.do">입찰방법</a></li> <li class="last"><a href="/front/addition/bid_06_03.do">공동수급협정</a></li>
            </ul>
			<div class="clear"></div>	
			<!--[Tab end]-->
			
			<div class="add_box">
				
				<div class="add_area area_2">
				
					<p class="s_tit">지문인식입찰 이용절차</p>
                    <span>* 지문인식 신원확인입찰 시행('11.10.4일)이후에는 투찰시 반드시 지문인증으로 하여야 합니다.</span>
                    <img class="b_n" src="${resourcePrefix}/images/07service/img0118.gif" alt="" /><br /><br />

               		<span><strong class="number">1-1</strong> 업체회원선택, 아이디/비밀번호 입력 후 법인인증서 사용시에는 사업자(범용) 인증서를 선택하여 인증서 비밀번호 입력</span>
                    <img class="b_n" src="${resourcePrefix}/images/07service/img0119.gif" alt="" /><br /><br />
                    
               		<span><strong class="number">1-2</strong> 바이오보안토큰(지문인식)을 선택한 경우는 아래와 같이 인증절차를 진행</span>
                    <img class="b_n" src="${resourcePrefix}/images/07service/img0120.gif" alt="" />
                    
                    <p>화면설명</p>
                    <span>1. 지문인증을 하려는 경우 “바이오 보안토큰“을 선택<br />2. 사용하실 지문보안토큰 장치제조사를 확인 후<br />2-1. 클릭하여 구동 프로그램 설치(구동프로그램 미설치된 PC의 경우에만 진행)<br />3. 확인을 클릭<br />4. 보안토큰에서 지문을 인증시작<br />5. 핀번호는 초기 ‘00000000’로 설정, 수정 및 초기화는 해당 토큰업체를 참고<br />6. 등록된 업체의 인증서 클릭 후<br />7. 확인클릭</span><br />

               		<span><strong class="number">1-3</strong> 로그인후 하단의 “자재입찰”버튼 클릭하여 입찰시스템으로 화면전환</span>
                    <img class="b_n" src="${resourcePrefix}/images/07service/img0121.gif" alt="" /><br /><br />
                    
               		<span><strong class="number">2-1</strong> 입찰공고 목록의 공고명을 클릭하여 공고상세보기 화면으로 이동합니다.</span>
                    <img class="b_n" src="${resourcePrefix}/images/07service/img0122.gif" alt="" /><br /><br />

               		<span><strong class="number">2-2</strong> 입찰보증금유형을 선택 하시고, 청렴계약 이행각서, 조세포탈 유무 확인 서약서 등을 체크합니다.  상단 “제출” 버튼을 클릭 합니다.</span>
                    <img class="b_n" src="${resourcePrefix}/images/07service/img0123.gif" alt="" /><br /><br />
                    
                    <span><strong class="number">2-3</strong> 입찰신청시 인증서 선택</span><br />
               		<span><strong class="number">2-3-1</strong> 지문인증으로 로그인 후 30분내에 신청 버튼을 클릭하면 전자서명을 하지 않고 입찰신청을 합니다. (30분이 지났거나 법인인증서로 로그인한 경우에는 3.4.2, 3.4.3을 선택)</span>
                    <img class="b_n" src="${resourcePrefix}/images/07service/img0124.gif" alt="" /><br /><br />
                    
                    <span><strong class="number">2-3-2</strong> 신청 지문인증후 30분이 지났거나 법인인증서로 로그인한 경우에는 신청 버튼을 클릭하면 전자서명 창의 법인 인증서를 선택해서 인증서 암호를 입력하고, 입찰신청을 합니다.</span>
                    <img class="b_n" src="${resourcePrefix}/images/07service/img0125.gif" alt="" /><br /><br />
                    
                    <span><strong class="number">2-4</strong> 입찰신청에 정상적으로 완료되면 좌측메뉴의 입찰참가신청에서 해당 공고를 확인하실 수 있습니다.</span>
                    <img class="b_n" src="${resourcePrefix}/images/07service/img0126.gif" alt="" /><br /><br />
                    
                    <span><strong class="number">3-1</strong> 좌측메뉴의 입찰(투찰)진행을 클릭하고 페이지 이동 후 해당 공고를 선택 한 후 “입찰참여” 버튼을 클릭 합니다.</span>
                    <img class="b_n" src="${resourcePrefix}/images/07service/img0127.gif" alt="" /><br /><br />
                    
                    <span><strong class="number">3-2</strong> 입찰서작성 페이지에서 “지문인식투찰” 버튼을 클릭 합니다.</span>
                    <span>※ 지문예외신청 등록시에는 “제출(개인인증서)” 버튼만 나타납니다.<br />※ 지문예외신청 등록 시에는 “지문인식예외 신청자 투찰” 버튼을 클릭합니다.</span><br />
                    
                    <span><strong class="number">3-3</strong> 지문인증 30분내라면, 투찰 내역을 확인하시고, “제출” 버튼을 클릭하여 서명인증 없이 자동으로 입찰서를 제출합니다.(단, 지문인증은 로그인 및 입찰신청, 입찰서 제출을 제외한 업무에서의 지문인증은 적용 안됨)</span>
                    <img class="b_n" src="${resourcePrefix}/images/07service/img0128.gif" alt="" /><br /><br />
                    
                    <span><strong class="number">3-4</strong> 지문인증 30분 내가 아니라면, 투찰 내역을 확인하시고, 확인(지문인증) 버튼을 클릭하여 지문인증창을 띄웁니다. 지문인식기에 지문을 인증합니다.</span>
                    <img class="b_n" src="${resourcePrefix}/images/07service/img0129.gif" alt="" />
                    <p>화면설명</p>
                    <span>1. 지문인증을 하려는 경우 “바이오 보안토큰“을 선택<br />2. 사용하실 지문보안토큰 장치제조사를 확인 후<br />2-1. 클릭하여 구동 프로그램 설치(구동프로그램 미설치된 PC의 경우에만 진행)<br />3. 확인을 클릭<br />4. 보안토큰에서 지문을 인증시작<br />5. 핀번호는 초기 ‘00000000’로 설정, 수정 및 초기화는 해당 토큰업체를 참고<br />6. 등록된 업체의 인증서 클릭 후<br />7. 확인클릭<br />※ 이후 현재 시간을 기준으로 입찰신청 및 입찰서 제출 시 30분 동안 전자서명 자동처리</span><br />
                    
                    <span><strong class="number">3-5</strong> 지문인증 후 개인 신원 확인이 되면 아래 입찰서 내역을 확인하시고, “제출” 버튼을 클릭전자서명 창에서 법인인증서를 선택해서 입찰서를 제출합니다.</span>
                    <img class="b_n" src="${resourcePrefix}/images/07service/img0130.gif" alt="" /><br /><br />
                    
                    <span><strong class="number">3-6</strong> 투찰이 완료되었다는 메세지를 확인 합니다.</span>
                    <img class="b_n" src="${resourcePrefix}/images/07service/img0131.gif" alt="" /><br /><br />
                    
               		<span><strong class="number">3-7</strong> 좌측메뉴의 입찰(투찰)진행을 클릭하여 페이지 이동 후, 정상적으로 투찰이 완료되면 투찰진행상태가 제출 상태로 조회 됩니다.</span>
                    <img class="b_n" src="${resourcePrefix}/images/07service/img0132.gif" alt="" />
				
				</div>
				
			</div><!-- add_box -->
		
		</div><!-- content_box -->
	
	</div><!-- content -->
	
	<!--[Copyright]-->
	<jsp:include page="/WEB-INF/jsp/common/layout/includeFrontFooterNew.jsp" />			
	<!--[Copyright end]-->
	
	</div><!-- wrap -->

</div><!-- index -->