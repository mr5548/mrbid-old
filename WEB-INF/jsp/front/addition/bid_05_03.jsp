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
                    <li><a href="/front/addition/bid_01_01.do"><span>국방부</span></a></li><li><a class="m_left" href="/front/addition/bid_02_01.do"><span>나라장터</span></a></li><li><a class="m_left" href="/front/addition/bid_03_01.do"><span>수력원자력</span></a></li><li><a class="m_left" href="/front/addition/bid_04_01.do"><span>토지주택공사</span></a></li><li class="current"><a class="m_left" href="/front/addition/bid_05_01.do"><span>한국도로공사</span></a></li><li><a class="m_left" href="/front/addition/bid_06_01.do"><span>한국전력공사</span></a></li>
                </ul>
            </div>
            <ul class="tab_s tab_s01">
                <li class="first"><a href="/front/addition/bid_05_01.do">이용자등록</a></li> <li><a href="/front/addition/bid_05_02.do">입찰방법</a></li> <li class="last"><a class="on" href="/front/addition/bid_05_03.do">공동수급협정</a></li>
            </ul>
			<div class="clear"></div>	
			 <!--[Tab end]-->
			 
			 <div class="add_box">
               	<div class="add_area area_2">
                    <p class="s_tit">공동수급협정서 작성</p>
                    <span><strong>참고: &lt;공동수급협정서 공동이행 작성 화면&gt;</strong></span>
                    <img class="b_n" src="${resourcePrefix}/images/07service/img0228.gif" alt="" />
                    
                    <span><strong>참고: &lt;공동수급협정서 분담이행 작성 화면&gt;</strong></span>
                    <img class="b_n" src="${resourcePrefix}/images/07service/img0229.gif" alt="" />

                    <span><strong>참고: &lt;공동수급협정서 공동분담이행 작성 화면&gt;</strong></span>
                    <img class="b_n" src="${resourcePrefix}/images/07service/img0230.gif" alt="" />

                    <p>개요</p>
                    <span>공동수급이 필수이거나 허용된 건에 대해 입찰참가 신청서를 제출하고 나서 공동수급협정서를 작성한다.<br />공동수급 대상업체들은 우리 공사 전자조달 시스템으로 로그인 후 해당 공동수급협정서를 확인하고 전자서명을 한다. 공동수급협정서를 작성한 대표업체는 다른 참여업체들의 전자서명이 완료된 후에 전자서명이 가능하고 비로소 공동수급협정서가 제출되게 된다. 입찰참가 기간내에 전자서명을 완료하지 못 할 시에는 입찰에 참여 할 수 없다. 대표업체가 전자서명이 완료된 후에는 협정서의 재작성이나 단독참여로의 전환이 불가능 하다.구성원으로 입찰에 참여하고자 하는 업체는 공동수급협정서를 별도로 작성하지 않고 대표업체가 작성한 협정서에 동의만 하면 됨으로 대표업체가 협정서를 작성한 이후에 공동수급협정서 보기를 실행하고 서명한다.</span>

                    <p>주요 관리 항목</p>
                    <span>1. 공고번호<br />2. 공고일자<br />3. 공고명<br />4. 첨부서류<br />5. 입찰진행순서</span>

                    <p>기타</p>
                    <span>공동이행의 경우 출자비율은 합해서 100%가 되어야 한다. 구성원 업체 지정은 업체명의 검색 버튼을 클릭하여 선택 후 지정한다. 공동수급업체를 추가 시 <b>&lt;추가&gt;</b>버튼을 클릭하여 추가 후 업체를 지정한다.<br /><strong>참고: &lt;공동수급협정서 작성 후 입찰공고 상세조회 화면&gt;</strong></span>
                    <img class="b_n" src="${resourcePrefix}/images/07service/img0231.gif" alt="" />

                    <span><strong>참고: &lt;공동수급 구성원 부적격 알림 메시지&gt;</strong></span>
                    <img class="b_n" src="${resourcePrefix}/images/07service/img0232.gif" alt="" />
               </div>

               	<div class="add_area area_2">
                    <p class="s_tit">공동수급협정서 보기</p>
                    <span><strong>참고: &lt;구성업체 공동수급협정서 보기 화면&gt;</strong></span>
                    <img class="b_n" src="${resourcePrefix}/images/07service/img0233.gif" alt="" />

                    <span><strong>참고: &lt;대표업체 공동수급협정서 보기 화면&gt;</strong></span>
                    <img class="b_n" src="${resourcePrefix}/images/07service/img0234.gif" alt="" />

                    <p>개요</p>
                    <span>대표업체가 공동수급업체를 잘 못 지정한 경우나 단독으로 참여를 원하는 경우 대표업체가 공동수급협정서 보기 화면에서 인증여부를 확인하고 공동수급협정서를 재작성 하는 기능과 단독참여의 기능을 사용할 수 있다. 대표업체가 서명 후엔 재작성이나 단독참여를 할 수 없다. 구성원업체는 재작성이나 단독참여를 할 수 없으며 공동수급협정서 보기에서 전자서명만 하면 된다.</span>

                    <p>주요 관리 항목</p>
                    <span>1. 입찰개요<br />2. 공동이행/분담내역</span>
               </div>

               	<div class="add_area area_2">
                    <p class="s_tit">공동수급협정서 서명</p>
                    <span><strong>참고: &lt;구성업체 공동수급협정서 서명 완료 화면&gt;</strong></span>
                    <img class="b_n" src="${resourcePrefix}/images/07service/img0235.gif" alt="" />

                    <span><strong>참고: &lt;대표업체 공동수급협정서 서명 화면&gt;</strong></span>
                    <img class="b_n" src="${resourcePrefix}/images/07service/img0236.gif" alt="" />
                    <p>개요</p>
                    <span>공동수급협정서 전자서명 시 구성원 업체가 먼저 서명 한 후 대표업체가 전자서명을 해야 된다. 공동수급협정서 보기 화면에서 내용이 맞는지 확인 한 후 전자서명을 한다. 인증여부의 미승인은 아직 전자서명이 완료되지 않은 상태이다.</span>

                    <p>주요 관리 항목</p>
                    <span>1. 입찰개요<br />2. 공동이행/분담내역<br />3. 인증여부<br />4. 전자서명<br />5. 부적격업체차단</span><br />

                    <p>기타</p>
                    <span>구성원업체는 입찰참가신청서 및 공동수급협정서를 작성하면 안된다. 대표업체가 공동수급협정서를 작성하지 않으면 구성원이 전자서명을 할 수 없다. 대표업체가 단독으로 입찰참가를 하면 전자서명이 되어 공동으로 변경 할 수 없다. 구성원 업체가 부적격 업체면 전자서명시 입찰참가제한이 되며, 예외신청을 할 수 있다.</span><br />

                    <span><strong>참고: &lt;전자서명 시 인증서 선택화면&gt;</strong></span>
                    <img class="b_n" src="${resourcePrefix}/images/07service/img0237.gif" alt="" />

                    <span><strong>참고: &lt;구성원업체 전자서명시 부적격 차단&gt;</strong></span>
                    <img class="b_n" src="${resourcePrefix}/images/07service/img0238.gif" alt="" />

                    <span><strong>참고: &lt;대표업체 전자서명시 구성원업체 중 부적격 업체 알림 메시지&gt;</strong></span>
                    <img class="b_n" src="${resourcePrefix}/images/07service/img0239.gif" alt="" />
               </div>

            </div>
			
		</div><!-- content_box -->
	
	</div><!-- content -->
	
	<!--[Copyright]-->
	<jsp:include page="/WEB-INF/jsp/common/layout/includeFrontFooterNew.jsp" />			
	<!--[Copyright end]-->
	
	</div><!-- wrap -->

</div><!-- index -->

</body>
</html>