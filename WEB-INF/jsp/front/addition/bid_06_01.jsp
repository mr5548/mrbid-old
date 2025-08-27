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
                <li class="first"><a class="on" href="/front/addition/bid_06_01.do">이용자등록</a></li> <li><a href="/front/addition/bid_06_02.do">입찰방법</a></li> <li class="last"><a href="/front/addition/bid_06_03.do">공동수급협정</a></li>
            </ul>
			<div class="clear"></div>	
			<!--[Tab end]-->
			
			<div class="add_box">
               	<div class="add_area area_2">
                    <p class="s_tit">업체회원</p>
                    <span>[공급업체 포탈(SRM)업체 및 회원 등록절차_조달청등록 업체]<br />작성일자 : 2016년 4월 25일</span>

                    <p>전체과정</p>
                    <img class="b_n" src="${resourcePrefix}/images/07service/img0150.gif" alt="" />
                    <span>1. 한국전력 공급업체 포탈(SRM) 사이트에 접속<br />2. 관련 소프트웨어(보안,인증서) 설치(최초 접속 시 자동 설치됨)<br />3. 업체 및 회원정보 공급업체 포탈에 등록<br />4. 전자인증서 등록 또는 발급<br />5. 로그인<br />6. 등록사항변경<br />7. 제한입찰참가자격 정보 승인<br />8. 에러 발생시 문의</span><br />
               
               		<span><strong class="number">1-1</strong> 자신의 PC에서 인터넷 익스플로러를 실행시킵니다.</span><br />
               		<span><strong class="number">1-2</strong> 인터넷 익스플로러의 주소란에 (http://srm.kepco.net)을 입력합니다.</span><br />
               		<span><strong class="number">2-1</strong> 보안관련 소프트웨어가 설치되어 있지 아니한 경우 처음 사이트에 접속하는 경우에 아래와 같은 메시지가 나타납니다.</span>
                    <img class="b_n" src="${resourcePrefix}/images/07service/img0151.gif" alt="" />
                    <span>확인을 클릭하면 다음과 같은 화면이 다운로드 가능한 화면이 나옵니다.</span>
                    <img class="b_n" src="${resourcePrefix}/images/07service/img0202.gif" alt="" />
                    <span>Client Download 를 클릭하여 다운로드 하고 해당 파일을 실행합니다.</span>
                    <img class="b_n" src="${resourcePrefix}/images/07service/img0203.gif" alt="" />
                    <span>위의 화면과 같이 설치를 진행합니다.</span><br />

               		<span><strong class="number">2-2</strong> 인증서 관리 소프트웨어가 설치된 경우 로그인 버튼을 누른 팝업창에서 공인인증서 로그인 버튼을 누르면 설치 화면이 나타납니다.</span>
                    <img class="b_n" src="${resourcePrefix}/images/07service/img0204.gif" alt="" />
                    <img class="b_n" src="${resourcePrefix}/images/07service/img0205.gif" alt="" />
                    <span>확인을 클릭하면 파일 다운로드가 가능한 창이 나타납니다.</span>
                    <img class="b_n" src="${resourcePrefix}/images/07service/img0206.gif" alt="" />
                    <span>설치 버튼을 클릭하여 설치를 진행합니다.</span><br />

               		<span><strong class="number">3-1</strong> 회원가입 클릭</span>
                    <img class="b_n" src="${resourcePrefix}/images/07service/img0207.gif" alt="" /><br /><br />

               		<span><strong class="number">3-2</strong> 회원 선택 화면에서 업체회원 클릭</span>
                    <img class="b_n" src="${resourcePrefix}/images/07service/img0208.gif" alt="" /><br /><br />

               		<span><strong class="number">3-3</strong> 약관 동의</span>
                    <img class="b_n" src="${resourcePrefix}/images/07service/img0209.gif" alt="" /><br /><br />

               		<span><strong class="number">3-4</strong> 업체 등록확인을 위한 법인번호 및 사업자등록번호 입력</span>
                    <img class="b_n" src="${resourcePrefix}/images/07service/img0210.gif" alt="" />
                    <span>업체 법인번호와 사업자 등록번호와 주민등록번호를 입력한 후 업체회원등록 버튼을 클릭하면 공급업체 포탈에 아직 등록되지 않은 경우에는 3.5의 업체정보입력 화면이 보여지고, 등록된 경우에는 3.6.2 의 회원정보 입력화면이 보여집니다.</span><br />

               		<span><strong class="number">3-5</strong> 업체 정보 입력</span>
                    <img class="b_n" src="${resourcePrefix}/images/07service/img0211.gif" alt="" />
                    <span>업체 기본정보 입력사항</span><br />
                    <table width="100%" class="table08 tb_08">
                        <colgroup>
                            <col width="" />
                            <col width="" />
                        </colgroup>
                        <tbody>
                            <tr>
                              <th>A. 대표자이동전화</th>
                              <td class="txt_l">대표자 이동전화를 입력하시면 됩니다.</td>
                            </tr>
                            <tr>
                              <th>B. 업종, 업태</th>
                              <td class="txt_l">업종과 업태는 업체의 업종과 업태를 기술하시면 됩니다.</td>
                            </tr>
                            <tr>
                              <th>C. 전년도 매출액</th>
                              <td class="txt_l">원(\) 단위로 숫자로 입력하여 주십시오.</td>
                            </tr>
                            <tr>
                              <th>D. 전년도 영업이익</th>
                              <td class="txt_l">원(\) 단위로 숫자로 입력하여 주십시오.</td>
                            </tr>
                            <tr>
                              <th>E. 업체 이메일</th>
                              <td class="txt_l">업체의 대표 이메일을 입력하여 주십시오.</td>
                            </tr>
                            <tr>
                              <th>F. 국제위치번호</th>
                              <td class="txt_l">카탈로그 시스템에 등록하려는 업체이면서 국제위치번호가 있는 경우에 입력하여 주십시오.</td>
                            </tr>
                            <tr>
                              <th>G. 실시간 조달청정보</th>
                              <td class="txt_l">조달청에 등록되어있는 정보를 실시간으로 내려받으실 수 있습니다.</td>
                            </tr>
                        </tbody>
                    </table><br />

               		<span><strong class="number">3-6</strong> 회원정보 입력</span><br />

               		<span><strong class="number">3-6-1</strong> 업체정보를 입력하고 회원 정보를 입력하는 경우 (업체와 회원을 최초로 공급업체 포탈에 등록하는 경우)</span>
                    <img class="b_n" src="${resourcePrefix}/images/07service/img0212.gif" alt="" /><br /><br />
                    <table width="100%" class="table08 tb_08">
                        <colgroup>
                        <col width="10%" />
                            <col width="" />
                        </colgroup>
                        <tbody>
                            <tr>
                                <th>A. ID</th>
                                <td class="txt_l">사용하고자 하는 ID는 영문자, 숫자를 조합하여 10자리까지 가능하며 ID를 입력하고 버튼을 누르시면 ID를 사용할 수 있는지 확인 가능합니다. 사용하고자 반드시 중복여부를 확인하여 사용할 수 있는 ID를 입력하여 주십시오. 중복체크 화면은 아래와 같습니다.</td>
                            </tr>
                        </tbody>
                    </table><br />
                    
                    <img class="b_n" src="${resourcePrefix}/images/07service/img0213.gif" alt="" /><br /><br />
                    <table width="100%" class="table08 tb_08">
                        <colgroup>
                        <col width="" />
                            <col width="" />
                        </colgroup>
                        <tbody>
                            <tr>
                                <th>B. 비밀번호</th>
                                <td class="txt_l">사용하시고자 하는 비밀번호를 5 ~ 10자 사이의 문자 혹은 숫자로 입력하여 주십시오.</td>
                            </tr>
                            <tr>
                                <th>C. 비밀번호 확인</th>
                                <td class="txt_l">입력하신 비밀번호를 확인하기 위해 다시 한번 비밀번호를 입력하여 주십시요.</td>
                            </tr>
                        </tbody>
                    </table><br /><br />

               		<span><strong class="number">3-6-2</strong> 업체정보의 입력 없이 회원 정보를 입력하는 경우 (이미 공급업체 포탈에 업체가 등록되어 회원만 새로 등록하는 경우)</span>
                    <img class="b_n" src="${resourcePrefix}/images/07service/img0214.gif" alt="" /><br /><br />
                    <span>이미 업체가 등록된 경우에는 등록된 업체의 정보가 보여지고 회원 정보만 새로 입력하시면 됩니다.<br />실시간 조달청정보 버튼을 클릭하시면 조달청에 등록되어있는 정보를 실시간으로 내려받으실 수 있습니다.</span><br />
                    <img class="b_n" src="${resourcePrefix}/images/07service/img0215.gif" alt="" />
                    <span>사용하고자 하는 ID는 영문자, 숫자를 조합하여 10자리까지 가능하며 ID를 입력하고 버튼을 누르시면 ID를 사용할 수 있는지 확인 가능합니다. 업체에서 기존에 입찰 사용하시던 아이디가 존재할 경우 재사용가능합니다. (단, 조달청에서 연계된 회원이 사용하고있는 ID는 재사용불가합니다.)</span><br />
                    
               		<span><strong class="number">3-7</strong> 업체 및 회원 정보 확인</span>
                    <img class="b_n" src="${resourcePrefix}/images/07service/img0216.gif" alt="" />
                    <span>회원등록을 위하여 입력하신 업체 정보와 회원 정보들이 한 화면에서 모두 확인하실 수 있습니다.<br />입력하신 사항들이 정확하게 입력되었는지를 반드시 확인하시고, 만약 정확하게 입력되었다면 저장버튼을 눌러주시고, 수정하셔야 될 부분이 있다면 돌아가기 버튼을 눌러주시기 바랍니다.<br />반드시 저장 버튼을 누르시고, 등록신청이 완료되었다는 다음 화면이 나타나야만 업체와 회원의 등록신청이 이루어지게 됩니다. 그렇지 않다면 회원님이 입력하신 사항은 저장되지 않습니다.</span><br />

               		<span><strong class="number">4-1</strong> 이미 한국정보인증의 1등급 범용 인증서를 보유하고 있거나 이에 상응하는 타 기관의 인증서를 가지고 있는 경우 회원관리 > 인증서관리 메뉴를 선택해 주세요. 타기관인증서 등록을 선택해 주세요.</span>
                    <img class="b_n" src="${resourcePrefix}/images/07service/img0217.gif" alt="" />
                    <span>입력하신 아이디와 비밀번호가 등록된 회원님의 그것과 일치한다면 한국정보인증의 인증서 선택 화면이 나타납니다. 등록하시고자 하는 인증서를 선택하시고, 인증서의 비밀번호를 입력하신 후 확인 버튼을 눌러주십시오.</span>
                    <img class="b_n" src="${resourcePrefix}images/07service/img0218.gif" alt="" />
                    <span>아래와 같은 결과 화면이 나타난다면 인증서가 정상적으로 등록됩니다. 이제 위에서 선택하신 인증서로 로그인을 하시면 공급업체 포탈을 사용하실 수 있습니다.</span><br />

               		<span><strong class="number">4-2</strong> 인증서를 가지고 있지 않은 경우 공급업체 포탈의 최초 화면에서 인증관리를 클릭하여 주십시오.</span>
                    <img class="b_n" src="${resourcePrefix}/images/07service/img0219.gif" alt="" /><br /><br />

               		<span><strong class="number">5</strong> 로그인</span>
                    <img class="b_n" src="${resourcePrefix}/images/07service/img0220.gif" alt="" />
                    <span>오른쪽 상단의 로그인을 클릭하세요. 로그인 팝업창에서 업체 회원를 선택하시고, 등록하신 ID와 비밀번호를 입력하신 후 로그인 버튼을 눌러 주십시오.</span><br />

               		<span><strong class="number">6-1</strong> 조달청 가입회원인 경우</span>
                    <span>주소, 대표자정보 및 업체 정보와 개인정보의 대부분이 조달청 등록정보이므로 개인이 수정하실 수 없습니다.<br />조달청에 방문하시어 수정요청 하셔야 합니다.<br />SRM에서 입력한 사항은 개인정보수정에서 변경가능합니다.</span><br />

               		<span><strong class="number">6-2</strong> 조달청 가입회원이 아닌 경우</span>
                    <span>SRM에서 입력한 사항은 개인정보수정에서 변경가능합니다.</span><br />

               		<span><strong class="number">6-3</strong> 실시간 조달청정보</span>
                    <span>업체회원으로 로그인 후 회원정보 수정 ->업체기본정보 화면에서 실시간 조달청정보 버튼을 클릭시 조달청에 등록되어있는 정보를 실시간으로 내려받으실 수 있습니다.</span><br />

               		<span><strong class="number">7</strong> 관리자의 업체 제한입찰참가자격 정보 승인</span>
                    <span>제한경쟁입찰 참가자격 승인공문 사본(무정전 자격포함)<br />(무정전면허는 전기공사면허를 소지한 업체만 신청가능합니다.)</span>
                    <div class="area_3">※ 공사 및 용역업체중에서 무정전면허를 소지한 업체는 한전 및 전력그룹사 인근 지사에 제출<br />※ 공사 제한입찰참가자격(복도체, 4도체, 6도체, 터널, 발전정비, 변전소건설)을 소지한 업체는 한전의 경우 관할 본부, 경인건설처, 중부건설처, 남부건설처, 제주특별지사로 제출하고, 전력그룹사의 경우에는 전력그룹사 본사로 제출</div><br />

               		<span><strong class="number">8</strong> 에러발생시 문의</span>
                    <span>전자조달시스템 에러 발생시 문의 061-345-1247~8<br />공인인증서 관련 에러 발생시 문의 061-345-1249</span>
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