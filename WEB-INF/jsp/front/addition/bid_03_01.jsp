<%
 /**
  * @File Name : bid_03_01.jsp
  * @Description : 부가서비스_전자입찰관리지침_조달청 이용자등록,투찰방법,공동도급_이용자등록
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

<c:set var="menuid" value="007008" />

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

		<!-- <div class="Sub_body01"></div> -->
		<!-- <div class="Sub_body03"> -->

			<%-- <!--[Left]--> 
				<jsp:include page="/WEB-INF/jsp/common/layout/includeFrontLnb.jsp" >
					<jsp:param name="menuid" value="${menuid}"/>
				</jsp:include>			
			<!--[Left end]--> --%>

			<!--[Body]-->
			<!-- <div class="fl Sub_body_cont"> -->

			<!-- <div class="Sub_body015 fr">부가서비스 &gt; 전자입찰관리지침 &gt; 조달청 이용자등록,투찰방법,공동도급 &gt; 이용자등록</div>
				<div class="clear"></div> -->
			
			<%-- <!--[menu navi]-->
				<jsp:include url="/WEB-INF/jsp/include/frontNavi.jsp">
					<jsp:param name="menuid" value="${menuid}"/>
				</jsp:include>			
			<!--[menu navi end]--> --%>

				<!--[Content]-->
				<!-- <div class="txt_pad4"> -->
				<div class="content_box add_cont">

					<!--[Box menu]-->
					<!-- <div class="contentbox_div06 div_margin11 txt_hit">
						<a href="/front/addition/bid_01_01.do"><span>국방부 이용자 등록,투찰방법, 공동도급</span></a>
						<span>&nbsp;l&nbsp;</span>
						<a href="/front/addition/bid_02.do"><span>수자원공사</span></a>
						<span>&nbsp;l&nbsp;</span>
						<a class="fb" href="/front/addition/bid_03_01.do"><span>조달청 이용자등록,투찰방법,공동도급</span></a>
						<span>&nbsp;l&nbsp;</span>
						<a href="/front/addition/bid_04.do"><span>철도시설공단</span></a> 

						<br /><br />

						<a href="/front/addition/bid_05_01.do"><span>주택공사, 도로공사 등록방법 및 투찰하는방법</span></a>
						<span>&nbsp;l&nbsp;</span>
						<a href="/front/addition/bid_06.do"><span>한국가스공사-협정방법</span></a>
						<span>&nbsp;l&nbsp;</span>
						<a href="/front/addition/bid_07_01.do"><span>한국전력 이용자등록,투찰방법,공동도급</span></a>
					</div> -->
					
					<div class="tabs03 new_tab tab_08 div_margin11">
		                <ul>
		                    <li><a href="/front/addition/bid_01_01.do"><span>국방부</span></a></li><li><a class="m_left" href="/front/addition/bid_02_01.do"><span>나라장터</span></a></li><li class="current"><a class="m_left" href="/front/addition/bid_03_01.do"><span>수력원자력</span></a></li><li><a class="m_left" href="/front/addition/bid_04_01.do"><span>토지주택공사</span></a></li><li><a class="m_left" href="/front/addition/bid_05_01.do"><span>한국도로공사</span></a></li><li><a class="m_left" href="/front/addition/bid_06_01.do"><span>한국전력공사</span></a></li>
		                </ul>
		            </div>
					<!--[Box menu end]-->

					<!--[Tab]-->
					<!-- <div class="tabs03">
						<ul>
							<li class="current"><a href="/front/addition/bid_03_01.do"><span>이용자등록</span></a></li>
							<li><a href="/front/addition/bid_03_02.do"><span>투찰하는방법</span></a></li>
							<li><a href="/front/addition/bid_03_03.do"><span>공동수급협정서 작성방법</span></a></li>
							<li><a href="/front/addition/bid_03_04.do"><span>공동수급협정서 승인하는 방법</span></a></li>
						</ul>
					</div> -->
					
					<ul class="tab_s tab_s01">
		                <li class="first"><a class="on" href="/front/addition/bid_03_01.do">이용자등록</a></li> <li><a href="/front/addition/bid_03_02.do">입찰방법</a></li> <li class="last"><a href="/front/addition/bid_03_03.do">공동수급협정</a></li>
		            </ul>
					<div class="clear"></div>
					<!--[Tab end]-->

					<!--[Txt]-->
					<!-- <div class="div_margin9"> -->
					<div class="add_box">

						<%-- <div class="content_ico_div5">
							 조달청 이용자등록
						</div>
						<div class="txt_pad4 div_margin13 div_margin11 txt_hit">
							<img src="${resourcePrefix}/images/07service/img065.gif" alt="" />

							<br /><br />
							1. 나라장터 (www.g2b.go.kr)로 접속 합니다. - 상단에 [ 이용자 등록 ]을 클릭합니다. (로그인하지 마십시오)

							<br /><br /><br />
							<img src="${resourcePrefix}/images/07service/img066.gif" alt="" />

							<br /><br />
							2. 조달업체 이용자를 클릭합니다. 
							<br /><br /><br />
							<img src="${resourcePrefix}/images/07service/img067.gif" alt="" />

							<br /><br />
							3. 경쟁입찰참가자격 등록신청서를 작성합니다. (*는 필수항목입니다.)
							<br /><br /><br />
							<img src="${resourcePrefix}/images/07service/img068.gif" alt="" />

							<br /><br />
							4. 송신하신 후 [ 시행문을 출력 ] 하셔서 조달청으로 보냅니다.
						</div> --%>
						
						<div class="add_area area_2">
		                    <p class="s_tit">지문인식 입찰 개요</p>
		                    <p>시행배경</p>
		                    <span>기획재정부, 감사원 등 대외기관에서 전자입찰 담합방지를 위하여 지문인식 입찰시스템의 도입을 권고함<br />조달청 등 타 공공기관에서는 지문인식 전자입찰시스템을 운영 중 또는 구축 중임</span>
		                    <p>시행목적</p>
		                    <span>비대면 온라인 전자입찰에서 입찰자의 지문정보를 이용하여 신원을 확인하는 것으로, 공인인증서 대여를 통한 대리입찰을 차단함으로써 전자입찰의 투명성 및 공정성을 강화하기 위함</span>
		                    <p>시행일정 : '12.2.1(수) 입찰공고분 부터</p>
		                    <img class="b_n" src="${resourcePrefix}/images/07service/img0162.gif" alt="" />
		
		                    <p>적용대상</p>
		                    <table width="100%" class="table08 tb_08">
		                        <colgroup>
		                            <col width="" />
		                            <col width="" />
		                            <col width="" />
		                        </colgroup>
		                        <thead>
		                            <tr>
		                                <th>구분</th>
		                                <th>적용대상</th>
		                                <th>비고</th>
		                            </tr>
		                        </thead>
		                        <tbody>
		                            <tr>
		                                <td>입찰서 제출</td>
		                                <td>입찰서제출, 가격영향사항제출 등</td>
		                                <td>지문보안토큰만 이용</td>
		                            </tr>
		                            <tr>
		                                <td>전자 서명</td>
		                                <td>수의시담제출, 전자계약서 서명, 공동수급협정서 제출, 기성준공 요청서 제출, 인지세납부확인서 제출, 계좌이체약정서 신청 등</td>
		                                <td>지문보안토큰 또는 범용 법인공인인증서 이용</td>
		                            </tr>
		                        </tbody>
		                    </table>
		
		                    <p>입찰 참가 전 사전 준비 프로세스</p>
		                    <img src="${resourcePrefix}/images/07service/img0163.gif" alt="" />
		                    
		                    <p>공급업체 신규등록 및 변경 관련 시행사항 안내</p>
		                    <span class="under">시행일 : '12.2.1(수) 부터</span>
		                    <span>- 병행운영기간에는 K-Pro에서 업체등록 및 변경함<br />한수원(주) 전자상거래시스템(K-Pro)에서 업체 등록 및 변경은 폐지<br />한수원(주)에서 입찰 또는 계약하고자 하는 국내 공급업체는 조달청에 업체 및 입찰 대리인의 지문을 등록하고, K-Pro에서 회원가입해야 함<br />공급업체는 조달청에 업체 등록시 한수원(주)에 업체 등록까지의 소요 기간이 <span class="under">한수원(주) 및 조달청 업무일자 기준 최소 2일이 소요</span>됨</span>
		                    
		                    <p>지문보안토큰 등록방법</p>
		                    <span>조달청(각 지방조달청 포함)에서 등록이 가능하며 자세한 지문등록 방법은 <span class="under">조달청 홈페이지(www.g2b.go.kr)</span>를 참고하시기 바랍니다.<br />입찰대리인은 조달청에 지문 등록시 한수원(주)에 지문 등록까지의 소요기간이 <span class="under">한수원(주) 및 조달청 업무일자 기준 최소 2일이 소요</span>됨</span>
		               </div>
		
		               	<div class="add_area area_2">
		                    <p class="s_tit">업체등록</p>
		                    <p>업체등록 개요</p>
		                    <span>한수원(주) 전자상거래시스템(K-Pro)에서 업체등록 및 변경 기능은 폐지되며 오직 조달청에서 업체등록 및 변경을 해야만 합니다.<br />한수원(주) 전자상거래시스템(K-Pro)에서는 조달청에 업체등록된 정보를 기준으로 모든 입찰 및 그 외 서비스를 수행합니다.</span>
		
		                    <p>업체등록 방법 안내</p>
		                    <span>한수원(주) 전자상거래시스템(K-Pro) 메인화면 상단의 <b>'업체정보' → '등록/변경 안내'</b>에서 업체등록/변경 안내를 확인할 수 있습니다.</span>
		                    <img src="${resourcePrefix}/images/07service/img0164.gif" alt="" />
		                    <span>※ 자세한 업체등록 방법은 나라장터(www.g2b.go.kr)에서 확인</span>
		
		                    <p>업체등록 정보 보기</p>
		                    <span>한수원(주) 전자상거래시스템(K-Pro) 로그인 후 메인화면 상단의 <b>'업체정보' → '등록정보 보기'</b>에서 업체등록정보를 확인할 수 있습니다(확인만 가능, 변경 불가)</span>
		                    <img src="${resourcePrefix}/images/07service/img0165.gif" alt="" />
		                    <span>※ 조달청에서 업체 등록시 한수원(주)에 업체 등록까지의 소요기간이 <span class="under">한수원(주) 및 조달청 업무일자 기준 최소 2일이 소요</span>됨 </span>
		               </div>
		
		               	<div class="add_area area_2">
		                    <p class="s_tit">지문등록</p>
		                    <p>지문등록 개요</p>
		                    <span>한수원(주) 전자상거래시스템(K-Pro) 전자입찰에 참여하기 위한 대표자 및 입찰대리인은 조달청에 지문등록을 해야 합니다.</span>
		
		                    <p>지문등록 방법</p>
		                    <img class="b_n" src="${resourcePrefix}/images/07service/img0166.gif" alt="" />
		                    <span>※ 조달청에 지문 등록시 한수원(주)에 지문 정보 확인까지의 소요기간이 <span class="under">한수원(주) 및 조달청 업무일자 기준 최소 2일이 소요</span>됨</span>
		
		                    <p>지문등록 현황 조회</p>
		                    <span>자신과 같은 사업자번호(업체정보)를 가진 한수원(주) 전자상거래시스템(K-Pro) 등록회원(개별회원)의 지문등록 여부를 확인할 수 있습니다.<br />한수원(주) 전자상거래시스템(K-Pro) 로그인 후 메인화면 상단의 <b>'업체정보'</b> 클릭 후 화면 좌측메뉴의 <b>'등록회원 지문등록 현황'</b>에서 확인 가능 합니다.<br />조달청 지문 등록 후 <span class="under">지문 등록자의 정보로 한수원(주) 전자상거래시스템(K-Pro)에 회원가입</span> 하셔야만 전자입찰에 참여 하실 수 있습니다.</span>
		                    <img src="${resourcePrefix}/images/07service/img0167.gif" alt="" />
		                    <span>※ 조달청에서 업체 등록시 한수원(주)에 업체 등록까지의 소요기간이 <span class="under">한수원(주) 및 조달청 업무일자 기준 최소 2일이 소요</span>됨 </span>
		               </div>
		
		               	<div class="add_area area_2">
		                    <p class="s_tit">회원가입</p>
		                    <p>회원가입 개요</p>
		                    <span>업체등록 및 지문등록을 완료한 후 한수언(주) 전자상거래시스템(K-Pro) 전자입찰에 참여하기 위해서 <span class="under">대표자 및 입찰대리인 본인의 신원을 이용해 회원가입</span>하셔야 합니다.</span>
		
		                    <p>회원가입 - 실명확인 및 약관 동의</p>
		                    <span>한수원(주) 전자상거래시스템(K-Pro)에 회원으로 가입하기 위해서는 회원실명확인과 이용약고나, 공정거래 이행각서, 개인정보 수집 및 이용, 고유식별정보 수집의 동의가 필요합니다.<br />단, 위국인(외국인 등록번호가 있는 경우)의 경우는 조달청에 먼저 입찰대리인 등록을 하셔야만 한수원(주) 전자상거래에 회원으로 가입하실 수 있습니다.</span>
		                    <img src="${resourcePrefix}/images/07service/img0168.gif" alt="" />
		
		                    <p>회원가입 - 회원정보입력 및 등록</p>
		                    <span>한수원(주) 전자상거래에 회원으로 가입하기 위해서는 회원정보의 모든 빈 칸을 빠짐없이 채우셔야 합니다.<br />휴대폰 번호의 경우 <b>'아이디/비밀번호 찾기'</b>에 사용되므로 정확히 입력하시기 바랍니다.</span>
		                    <img src="${resourcePrefix}/images/07service/img0169.gif" alt="" />
		               </div>
		
		               	<div class="add_area area_2">
		                    <p class="s_tit">로그인</p>
		                    <p>로그인 개요</p>
		                    <span>기존 ID/PW 로그인 방식에 법인인증서로그인 기능을 추가<br />- 바이오보안토큰에 의한 로그인도 인증서로그인 탭에서 가능</span>
		
		                    <p>ID/PW 로그인 방법</p>
		                    <span>좌측 상단의 <b>'아이디 로그인'</b> 탭 클릭 후 ID/PW 입력 후 로그인</span>
		                    <img src="${resourcePrefix}/images/07service/img0170.gif" alt="" />
		
		                    <p>인증서 로그인 방법</p>
		                    <span>좌측 상단의 <b>'인증서 로그인'</b> 탭 클릭 후 회원아이디 입력 후 로그인 클릭 후 법인공인인증서로 로그인</span>
		                    <img src="${resourcePrefix}/images/07service/img0171.gif" alt="" />
		                    <span><b>※ 반드시 지문등록되어 있는 입찰대리인 본인의 아이디로 로그인하셔야 정상적으로 이용하실 수 있습니다. </b></span>
		               </div>
		
		               	<div class="add_area area_2">
		                    <p class="s_tit">법인인증서 신규/갱신 등록</p>
		                    <p>법인인증서 신규/갱신 등록 개요</p>
		                    <span>전자입찰 참가 및 계약사후관리를 위하여 법인인증서(바이오보안토큰포함)를 신규로 등록하거나 인증서 변경시 갱신하셔야 합니다.<br />한수원(주) 전자상거래시스템(K-Pro) 로그인 후 메인화면 좌측 상단의 <b>'인증서관리'</b> 또는 화면 상단의 <b>'업체정보'</b> → 화면 좌측 <b>'인증서 신규/갱신 등록'</b>에서 확인 가능 합니다.</span>
		                    <img class="b_n" src="${resourcePrefix}/images/07service/img0172.gif" alt="" />
		
		                    <p>화면기능설명</p>
		                    <span><strong class="number">1</strong> 기 등록된 인증서의 만료일 확인</span>
		                    <span><strong class="number">2</strong> 인증서 재등록 버튼 클릭 후 확인 버튼 클릭</span>
		                    <span><strong class="number">3</strong> 인증서 창에서 인증서 위치 선택</span>
		                    <span><strong class="number">4</strong> 해당 법인인증서 선택(만료일 확인)</span>
		                    <span><strong class="number">5</strong> 인증서 암호 입력</span>
		                    <span><strong class="number">6</strong> 확인 버튼 클릭(완료)</span>
		               </div>
		
		               	<div class="add_area area_2">
		                    <p class="s_tit">지문인식 예외입찰신청</p>
		                    <p>전자입찰 지문인식 예외신청 개요</p>
		                    <span>지문보안토큰의 장애 발생 또는 손가락 부상 등으로 지문보안토큰을 이용한 전자입찰서 제출이 곤란한 경우에는 지문인식 예외입찰을 신청 할 수 있습니다.<br />지문인식 예외신청은 2회까지 신청가능하며 1회 신청 후 산수원(주) 업무일기준 48시간까지만 예외입찰이 가능합니다.<br />지문인식 예외입찰 2회 초과 시 추가신청은 조달청(각 지방조달청 포함)에 방문하여 기준 신청사항을 초기화 하여야 합니다.<br />단, 조달청(나라장터)에 지문 사용불가로 인해 예외신청을 한 경우에는 한수원(주) 예외신청 절차가 생략 됩니다.</span>
		
		                    <p>전자입찰 지문인식 예외신청 이력 조회</p>
		                    <span>메인화면 상단 <b>'입찰참가'</b> → 화면 좌측 <b>'지문인식예외입찰 신청'</b>에서 회원의 지문인식 예외입찰 신청 이력 및 현황을 조회할 수 있습니다.</span>
		                    <img src="${resourcePrefix}/images/07service/img0173.gif" alt="" />
		
		                    <p>전자입찰 지문인식 예외신청 방법</p>
		                    <span><b>'지문인식예외입찰 신청'</b> 화면에서 <b>'예외신청'</b> 버튼 클릭 후 지문인식 입찰이 불가능한 사유를 선택 후 <b>'예외신청'</b> 버튼 클릭하셔야 합니다.<br />지문인식 예외입찰신청은 개인인증서로 신원확인 후 범용 법인인증서로 서명하셔야 합니다.</span>
		                    <img src="${resourcePrefix}/images/07service/img0174.gif" alt="" />
		               </div>
		
		               	<div class="add_area area_2">
		                    <p class="s_tit">입찰서 제출</p>
		                    <p>지문인식입찰서 제출 개요</p>
		                    <span>기존 법인인증서 입찰서 제출에서 지문인식 입찰서 제출로 변경<br />지문인식 입찰만 가능합니다. 단, 예외입찰 승인 후 입찰자의 개인인증서로 신원확인 및 법인인증서로 입찰서 제출이 가능 합니다.</span>
		                    <img class="b_n" src="${resourcePrefix}/images/07service/img0175.gif" alt="" />
		                    
		                    <p>화면기능설명</p>
		                    <span><strong class="number">1</strong> 입찰서 제출 버튼(지문인식) 클릭 후 "바이오보안토큰" 선택</span>
		                    <span><strong class="number">2</strong> 인증서 창에서 자신의 지문보안토큰 업체 선택</span>
		                    <span><strong class="number">2-1</strong> 2에서 설치여부에 "모듈없음"일 때, "구동프로그램 설치" 클릭 후 설치</span>
		                    <span><strong class="number">3</strong> 확인 버튼 클릭 후 다음 단계 진행</span>
		                    <span><strong class="number">4</strong> 자신의 지문보안토큰에 지문 인증</span>
		                    <span><strong class="number">5</strong> PIN번호 입력 후 확인 버튼 클릭</span>
		                    <span><strong class="number">6</strong> 법인인증서 선택</span>
		                    <span><strong class="number">7</strong> 확인 버튼 클릭(완료)</span>
		
		                    <p>지문인식 예외입찰서 제출 개요</p>
		                    <span>한수원(주) 예외입찰 승인 후 입찰자의 개인인증서로 신원확인 및 범용 법인 공인인증서로 입찰서 제출이 가능합니다(입찰자 개인인증서와 법인 인증서 필요)<br />단, 조달청에 지문등록불가 사유로 (영구)신청한 경우 한수원(주) 예외입찰에 참여 가능 합니다.</span>
		                    <img class="b_n" src="${resourcePrefix}/images/07service/img0176.gif" alt="" />
		
		                    <p>화면기능설명</p>
		                    <span><strong class="number">1</strong> "제출(예외입찰)" 버튼 클릭</span>
		                    <span><strong class="number">2</strong> 인증서 창에서 인증서 위치 선택</span>
		                    <span><strong class="number">3</strong> 개인인증서 선택</span>
		                    <span><strong class="number">4</strong> 인증서 암호 입력</span>
		                    <span><strong class="number">5</strong> 확인 버튼 클릭</span>
		                    <span><strong class="number">6</strong> 인증서 창에서 인증서 위치 선택</span>
		                    <span><strong class="number">7</strong> 법인인증서 선택</span>
		                    <span><strong class="number">8</strong> 인증서 암호 입력</span>
		                    <span><strong class="number">9</strong> 확인 버튼 클릭 후 신청완료</span>
		               </div>
		
		               	<div class="add_area area_2">
		                    <p class="s_tit">계약서 등 전자서명 방법</p>
		                    <p>전자서명 개요</p>
		                    <span>전자서명시 법인인증서 및 바이오보안토큰 방식으로 이용 가능 합니다.</span>
		                    <img class="b_n" src="${resourcePrefix}/images/07service/img0177.gif" alt="" />
		                    
		                    <p>화면기능설명</p>
		                    <span><strong class="number">1</strong> 계약서 서명 버튼 클릭 후 인증서 위치 선택(기존 법인인증도 사용가능)</span>
		                    <span><strong class="number">2</strong> 인증서 창에서 자신의 지문보안토큰 업체 선택</span>
		                    <span><strong class="number">2-1</strong> 2에서 설치여부에 "모듈없음"일 때, "구동프로그램 설치" 클릭 후 설치</span>
		                    <span><strong class="number">3</strong> 확인 버튼 클릭 후 다음 단계 진행</span>
		                    <span><strong class="number">4</strong> 자신의 지문보안토큰에 지문 인증</span>
		                    <span><strong class="number">5</strong> PIN번호 입력 후 확인 버튼 클릭</span>
		                    <span><strong class="number">6</strong> 법인인증서 선택</span>
		                    <span><strong class="number">7</strong> 확인 버튼 클릭(완료)</span>
		               </div>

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