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
                <li class="first"><a href="/front/addition/bid_06_01.do">이용자등록</a></li> <li><a href="/front/addition/bid_06_02.do">입찰방법</a></li> <li class="last"><a class="on" href="/front/addition/bid_06_03.do">공동수급협정</a></li>
            </ul>
			<div class="clear"></div>	
			<!--[Tab end]-->
			
			 <div class="add_box">
			 
			 	<div class="add_area area_2">
			 		<p class="s_tit">공동수급협정서 작성</p>

               		<span><strong class="number">1</strong> 공고목록(로그인 후 화면)에서 자신이 입찰하고자 하는 목록의 공고명을 클릭합니다.</span>
                    <img class="b_n" src="${resourcePrefix}/images/07service/img0132.gif" alt="" /><br /><br />
                    
                    <span><strong class="number">2</strong> 공고목록상세화면에서 공동수급작성을 클릭합니다. 공동수급이 불가능일 경우와 입찰상태가 입찰신청이 아닐 경우에는 작성할 수 없으므로 공동수급 버튼이 나타나지 않도록 되어있습니다. 응찰자는 공동이행방식과 분담이행방식 각각 한번씩 공동수급을 할 수 있습니다.</span>
                    <img class="b_n" src="${resourcePrefix}/images/07service/img0133.gif" alt="" /><br /><br />
                    
                    <span><strong class="number">3</strong> 공동수급화면에서 검색버튼을 클릭해서 참여업체를 검색하여 참여업체란에 업체명과 대표자명을 입력합니다.</span>
                    <img class="b_n" src="${resourcePrefix}/images/07service/img0134.gif" alt="" /><br /><br />
                    
                    <span><strong class="number">4</strong> 참여업체 검색화면에서 찾고자 하는 업체명을 입력하고 검색버튼을 클릭합니다.</span>
                    <img class="b_n" src="${resourcePrefix}/images/07service/img0135.gif" alt="" /><br /><br />
                    
                    <span><strong class="number">5</strong> 참여업체 검색화면에 많은 업체목록이 나타나면 그 중에 자신이 원하는 업체를 선택버튼을 클릭하여서 선택합니다.</span>
                    <img class="b_n" src="${resourcePrefix}/images/07service/img0136.gif" alt="" />
                    <p>참여사 검색되지 않는 경우</p>
                    <span>참여사 단독으로 입찰 신청한 경우<br />참여사가 다른 회사와 공동수급한 경우<br />참여사가 발주회사(한전,중부발전,남부발전단위)에 등록되지 않거나 등록되었다 하더라도 승인받지 않았을 경우<br />검색오류 (예를 들어 '(주)세이브'를 검색하는데 '주식회사세이브'라고 입력하거나 '세이브(주)' 혹은 '세이브주식회사'라고 입력했을 경우 → '세이브'라고 회사명을 입력하고 검색한다.)</span><br />
                    
                    <span><strong class="number">6</strong> 입력 필드를 모두 채우고 작성 버튼을 클릭합니다.</span>
                    <div class="area_3">
                        <ul>
                            <li><strong>공동이행</strong> : 지분율,은행명,예금주명,계좌번호를 모두 입력</li>
                            <li><strong>분담이행</strong> : 분담내용,은행명,예금주명,계좌번호를 모두 입력 분담내용은 예를 들어 대표사가 전기,참여사가 소방일경우 대표사의 분담내용에는 전기,참여사는 소방이라고 입력한다.</li>
                        </ul>
                    </div>
                    <img class="b_n" src="${resourcePrefix}/images/07service/img0137.gif" alt="" />
                    <span><strong>위 네모 부분의 지분율 부분이 분담이행일 경우에는 분담내용을 입력하는 부분으로 바뀝니다.</strong></span><br />
                    
                    <span><strong class="number">7</strong> 공동수급작성 확인 화면에서 확인 버튼을 클릭합니다.</span>
                    <img class="b_n" src="${resourcePrefix}/images/07service/img0138.gif" alt="" /><br /><br />
                    
                    <span><strong class="number">8</strong> 위 7에서 확인을 클릭하여 반드시 전자서명을 합니다. 인증서를 선택합니다.(다른 인증서가 보일 때는 하드디스크를 클릭합니다.)</span>
                    <img class="b_n" src="${resourcePrefix}/images/07service/img0139.gif" alt="" /><br /><br />
                    
                    <span><strong class="number">9</strong> 패스워드(8자리 이상)를 입력하신후 OK를 클릭하시면 됩니다.</span>
                    <img class="b_n" src="${resourcePrefix}/images/07service/img0140.gif" alt="" /><br /><br />
                    
                    <span><strong class="number">10</strong> 알람메세지가 뜨면 확인버튼을 클릭합니다.</span>
                    <img class="b_n" src="${resourcePrefix}/images/07service/img0141.gif" alt="" /><br /><br />
                    
                    <span><strong class="number">11</strong> 확인버튼을 클릭하면 공동수급 화면으로 이동합니다.</span><br />

               		<span><strong class="number">12</strong> 자신이 작성한 공동수급협정서를 확인하면 미제출(공동 또는 이행)로 나올 것입니다.</span>
			 	</div>
			 	
			 	<div class="add_area area_2">
			 		<p class="s_tit">공동수급협정서 승인(참여업체:을사 승인)</p>

               		<span><strong class="number">1</strong> 참여업체가 로그인을 합니다.</span><br />
               		
               		<span><strong class="number">2</strong> <b>공사입찰에 마우스를 가져가면 메뉴가 나타나고 공동수급메뉴를 클릭합니다.</b></span>
                    <img class="b_n" src="${resourcePrefix}/images/07service/img0142.gif" alt="" /><br /><br />
                    
                    <span><strong class="number">3</strong> 공동수급목록에서 공동수급상태의 미승인(공동)을 클릭합니다.</span>
                    <img class="b_n" src="${resourcePrefix}/images/07service/img0143.gif" alt="" />
                    <span>공동수급참여형태에는 대표업체와 참여업체가 있고 공동수급의 미승인은 참여업체가 아직 승인을 하지 않았다는 것이고 제출이라고 나오는 것은 대표업체가 이미 공동수급협정서를 제출했다는 것입니다.그리고 미승인(공동)에서 (공동)은 공동이행방식을 말합니다. 미승인일 경우 클릭하면 승인페이지로 넘어가고 제출일 경우에 클릭하면 공동수급협정서를 볼 수 있습니다.</span><br />
                    
                    <span><strong class="number">4</strong> 승인 버튼을 클릭합니다.</span>
                    <img class="b_n" src="${resourcePrefix}/images/07service/img0144.gif" alt="" /><br /><br />
                    
                    <span><strong class="number">5</strong> 전자서명을 합니다. 인증서를 선택합니다.(다른 인증서가 보일 때는 하드디스크를 클릭합니다.)</span>
                    <img class="b_n" src="${resourcePrefix}/images/07service/img0145.gif" alt="" /><br /><br />
                    
                    <span><strong class="number">6</strong> 패스워드(8자리 이상)를 입력 하신 후 OK를 클릭하시면 됩니다.</span>
                    <img class="b_n" src="${resourcePrefix}/images/07service/img0140.gif" alt="" /><br /><br />
                    
                    <span><strong class="number">7</strong> 알람 메세지가 뜨면 확인 버튼을 클릭합니다.</span>
                    <img class="b_n" src="${resourcePrefix}/images/07service/img0146.gif" alt="" /><br /><br />
                    
                    <span><strong class="number">8</strong> 확인 버튼이 클릭되면 공동수급목록으로 이동됩니다.</span><br />

               		<span><strong class="number">9</strong> 자신이 승인한 공동수급협정서를 확인하면 승인(공동 또는 이행)상태로 나올 것입니다.</span>
			 	</div>
			 	
			 	<div class="add_area area_2">
			 		<p class="s_tit">공동수급협정서 제출(대표업체:갑사 제출)</p>
                    <span>공동수급 협정서를 제출하는 방법은 아래와 같이 두가지가 있습니다.</span>
                    
                    <p>입찰신청하면서 제출</p>
                    <span><strong>대표사가 작성한 공동수급협정서를 <b>참여사가 승인 했을때 대표사가 입찰신청을 하면</b> 공동수급협정서가 제출되지 않았다면 공동수급협정서를 제출하겠느냐고 확인을 합니다. 이 때 같이 제출하겠다고 하면 입찰신청서와 함께 공동수급협정서가 같이 제출됩니다. <b>→ 이 방법을 권하는 바입니다.</b></strong></span>
                    
                    <p>별도로 제출</p>
                    <span>다소 복잡한 방법으로 아래의 설명을 참조하십시오. 또한 <strong>공동수급협정서 제출 후 반드시 입찰신청을 별도로 하셔야 합니다.</strong></span><br />

               		<span><strong class="number">1</strong> 대표사가 로그인을 합니다.</span><br />

               		<span><strong class="number">2</strong> 공사입찰에 마우스를 가져가면 메뉴가 나타나고 공동수급메뉴를 클릭합니다.</span>
                    <img class="b_n" src="${resourcePrefix}/images/07service/img0142.gif" alt="" /><br /><br />

               		<span><strong class="number">3</strong> 공동수급목록에서 공동수급상태의 미제출(공동)을 클릭합니다.</span>
                    <img class="b_n" src="${resourcePrefix}/images/07service/img0147.gif" alt="" />
                    <span>공동수급참여형태에는 대표업체와 참여업체가 있고 공동수급상태에 제출이라고 나오는 것은 대표업체가 이미 공동수급협정서를 제출했다는 것입니다. 미제출이라는 것은 아직 대표업체가 공동수급 협정서를 제출하지 않았다는 것입니다. 그리고 미제출(공동)에서 (공동)은 공동이행방식을 말합니다. 미제출일 경우 클릭하면 제출페이지로 넘어가고 제출일 경우에 클릭하면 공동수급협정서를 볼 수 있습니다.</span><br />

               		<span><strong class="number">4</strong> 공동수급제출화면에서 제출버튼을 클릭합니다.</span>
                    <img class="b_n" src="${resourcePrefix}/images/07service/img0148.gif" alt="" /><br /><br />

               		<span><strong class="number">5</strong> 전자서명을 합니다. 인증서를 선택합니다.(다른 인증서가 보일 때는 하드디스크를 클릭합니다.)</span>
                    <img class="b_n" src="${resourcePrefix}/images/07service/img0145.gif" alt="" /><br /><br />

               		<span><strong class="number">6</strong> 패스워드(8자리 이상)를 입력 하신 후 OK를 클릭하시면 됩니다.</span>
                    <img class="b_n" src="${resourcePrefix}/images/07service/img0140.gif" alt="" /><br /><br />

               		<span><strong class="number">7</strong> 알람메세지가 뜨면 확인버튼을 클릭합니다.</span>
                    <img class="b_n" src="${resourcePrefix}/images/07service/img0149.gif" alt="" /><br /><br />

               		<span><strong class="number">8</strong> 확인 버튼을 클릭하면 공고목록으로 이동됩니다.</span><br />

               		<span><strong class="number">9</strong> 자신이 제출한 공동수급협정서를 확인하면 제출(공동 또는 이행)로 나올 것입니다.</span>
			 	</div>
			 
			 </div><!-- add_box -->
		
		</div><!-- content_box -->
	
	</div><!-- content -->
	
	<!--[Copyright]-->
	<jsp:include page="/WEB-INF/jsp/common/layout/includeFrontFooterNew.jsp" />			
	<!--[Copyright end]-->
	
	</div><!-- wrap -->

</div><!-- index -->