<%
 /**
  * @File Name : code.jsp
  * @Description : 부가서비스_업체별 나라장터 코드번호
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
                    <li><a href="/front/addition/bid_01_01.do"><span>국방부</span></a></li><li class="current"><a class="m_left" href="/front/addition/bid_02_01.do"><span>나라장터</span></a></li><li><a class="m_left" href="/front/addition/bid_03_01.do"><span>수력원자력</span></a></li><li><a class="m_left" href="/front/addition/bid_04_01.do"><span>토지주택공사</span></a></li><li><a class="m_left" href="/front/addition/bid_05_01.do"><span>한국도로공사</span></a></li><li><a class="m_left" href="/front/addition/bid_06_01.do"><span>한국전력공사</span></a></li>
                </ul>
            </div>
            
            <ul class="tab_s tab_s01">
                <li class="first"><a href="/front/addition/bid_02_01.do">이용자등록</a></li> <li><a class="on" href="/front/addition/bid_02_02.do">입찰방법</a></li> <li class="last"><a href="/front/addition/bid_02_03.do">공동수급협정</a></li>
            </ul>
            
            <div class="clear"></div>
            <!--[Tab end]-->
            
            <div class="add_box">
               	<div class="add_area area_2">
                	<p class="tit">지문투찰 (2011.4.18 공고게시분부터 외자/비축/리스 업무도 지문입찰 확대 적용)</p>
                    <p class="s_tit">지문로그인</p>
                    <span>컴퓨터에 지문보안토큰을 연결한 후 로그인 작업 수행</span>
                    <img class="b_n" src="${resourcePrefix}/images/07service/img065.gif" alt="" /><br /><br />
                    <ul>
                    	<li><strong>인증서로그인</strong> 클릭하면 JRE 등 보안프로그램 확인하고 인증서선택창이 팝업</li>
                    	<li><span class="under">예외적용 로그인시에는 지문인식 신원확인 예외적용 로그인에 체크하고 로그인 → 예외적용 로그인하여 투찰할 경우에는 개인인증서 필요</span><br />- 범용인증서 선택후 예외적용 개인인증서 선택창 나옴</li>
                    	<li>인증서위치를 <span class="under">바이오토큰</span>선택</li>
                    	<li><strong>바이오토큰</strong>을 선택하면 <strong>제조사/모델명</strong> 선택 화면이 팝업<br />- 해당 지문보안토큰 구동프로그램설치여부 및 버전 확인</li>
                    	<li>지문보안토큰에 지문등록한 손가락의 지문을 인식</li>
                    </ul>
                    <img class="b_n" src="${resourcePrefix}/images/07service/img066.gif" alt="" />
                    <ul>
                    	<li><strong>바이오 보안토큰 비밀번호</strong> 입력 → 바이오 보안토큰 비밀번호를 분실한 경우에는 보안토큰비밀번호 초기화<strong>(00000000으로 초기화)</strong></li>
                    	<li><strong>보안토큰비밀번호초기화 경로</strong> → e-고객센터⇒이용지원⇒지문보안 전자입찰⇒8.보안토큰비밀번호초기화 를 통해 초기화</li>
                    	<li><strong>바이오 보안토큰의 사업자범용인증서 선택</strong>하여 확인 → 사업자범용인증서가 없다면 인증서 복사해야함.</li>
                    	<li><strong>인증서복사 경로</strong> → e-고객센터⇒이용지원⇒지문보안 전자입찰⇒6.인증서복사를 통해 인증기관 사이트에서 인증서 삭제 및 복사 가능</li>
                    	<li>로그인된 화면 → <strong>지문인식 로그인하면 30분동안 다수의 입찰서를 제출 가능</strong><br />- 로그인담당자 옆에 로그아웃 생성<br />- 조달업체업무화면으로 변경<br />- 문서함의 받은문서함<br />- 화면우측상단에 ○○○님이 보여짐</li>
                    </ul>
                    <p>로그인 방식 확인 방법</p>
                    <span>경로 : 업체 로그인⇒나의나라장터⇒지문보안토큰⇒예외입찰/제안신청내역<br />현재 로그인한 방식 확인 가능<br />- <strong>지문인증</strong>방식으로 로그인<br />- <strong>신원확인 예외적용</strong>방식으로 로그인<br />- <strong>PC저장인증서</strong>방식으로 로그인</span>
                    <img class="b_n" src="${resourcePrefix}/images/07service/img067.gif" alt="" />
                </div>
                
               	<div class="add_area area_2">
                    <p class="s_tit">투찰 (입찰정보⇒시설⇒공고현황⇒공고검색하여 투찰)</p>
                    <img class="b_n" src="${resourcePrefix}/images/07service/img068.gif" alt="" />
                    <ul>
                    	<li>해당 공고 검색하여 "지문투찰"클릭</li>
                    	<li>해당 공고에서 시스템으로 제한하는 지역과 면허 등의 조건을 충족해야 투찰 가능</li>
                    </ul>
                    <p>경영상태 평가방법 선택</p>
                    <span>→ <span class="under">행정안전부 기준의 협정체결하지 않은 단독입찰자의 경우만 해당</span></span>
                    <span>→ <span class="under">현재 로그인한 방식 확인 가능</span></span>
                    <span>→ PQ심사 대상건일때에는 협정서/입찰서 작성시 경영상태 평가방식이 비활성화</span>
                    <span><strong>- 재무비율에 의한 평가, 신용평가등급에 의한 평가, 종합평가방법에 의한 평가 중 선택하여 저장</strong></span>
                    <img class="b_n" src="${resourcePrefix}/images/07service/img069.gif" alt="" />
               </div>

               	<div class="add_area area_2">
                    <p class="s_tit">시설공사 입찰서</p>
                    <img class="b_n" src="${resourcePrefix}/images/07service/img070.gif" alt="" />
                    <ul>
                    	<li>&lt;유의&gt; PC저장문서가 없어 송신후 출력 불가 → <strong>입찰서 작성 시에만 출력 가능</strong></li>
                    	<li><strong>입찰금액</strong>에 숫자로 금액을 입력하면 우측에 <strong>한글금액</strong>이 자동으로 표시됨 → 입찰금액 숫자 입력 후 <strong>한글금액이 자동표기되지 않을 경우 새로고침(F5) 후 다시 입력</strong></li>
                    	<li><strong>입찰보증금 지급각서</strong> (입찰보증금 면제대상자에게만 적용)</li>
                    	<li><strong>불공정행위 여부 확약서</strong> (경쟁입찰 참가자에게만 적용)</li>
                    	<li><strong>입찰 및 계약체결의 제한에 대한 각서</strong> (지방계약법 적용 대상공사)</li>
                    	<li>내역입찰인 경우 문서명, 파일을 찾아 첨부해 넣고 반드시 "추가" 클릭</li>
                    	<li><strong>[첨부문서]</strong> → 해당 공고문 확인<span class="blod">- 첨부 총파일 용량 : 24 MB<br />- 개별 최대 용량 : 4 MB<br />- 첨부 개수 제한 : 없음</span></li>
                    	<li>입찰서 작성후 "출력", "송신" 클릭</li>
                    </ul>
               </div>

               	<div class="add_area area_2">
                    <p class="s_tit">시설공사입찰서 송신 과정</p>
                    <img class="b_n" src="${resourcePrefix}/images/07service/img071.gif" alt="" />
                    <ul>
                    	<li><strong>[확인 사항]</strong><span>- <span class="under">입찰서 제출후에는 공동수급협정서를 제출 또는 승인할 수 없으므로 협정서 제출 예정업체는 공동수급협정서 승인 이후에 투찰 요망</span> <strong>(근거 : 전자입찰 특별유의서 제9조 2항)</strong></span></li>
                    	<li><strong>[투찰금액 확인]</strong><span>- 입찰서 상에 입력한 <strong>투찰금액</strong> 확인<br />- <strong>투찰금액/기초금액 비율</strong> 확인</span></li>
                    	<li><strong>PC저장함 삭제</strong><span>- <span class="under">송신 후 출력 불가</span> → <strong>입찰서 작성 시에만 출력 가능</strong></span></li>
                    	<li><strong>[추첨번호 선택]</strong><span>- <strong>2개 칸을 선택</strong>하고 "추첨번호전송" 클릭<br />- 입찰참가자들이 선택한 번호를 집계하여 예정가격 산정의 기준이 되는 추첨예가를 결정<br />- 선택되는 번호는 입찰참가자가 및 발주처에서 사전에 알 수 없음</span></li>
                    	<li><strong>[입찰자 신원확인 안내]</strong> 메시지<span>- 지문인식으로 개인 신원확인 대신함</span></li>
                    	<li><strong>[입찰서 송신 확인]</strong> 메시지</li>
                    	<li><strong>전자입찰 송수신 상세이력 조회</strong> 확인</li>
                    </ul>
               </div>

               	<div class="add_area area_2">
                    <p class="s_tit">전자입찰 송수신 상세이력 조회 확인</p>
                    <img class="b_n" src="${resourcePrefix}/images/07service/img072.gif" alt="" />
                    <ul>
                    	<li>경로 : 문서함 ⇒ 보낸문서함</li>
                    	<li>입찰서, 협정서 등 전송일시 및 문서상태 확인 가능</li>
                    	<li>정상송신 : 문서상태가 수신확인</li>
                    	<li>경로 : e-고객센터⇒법령정보⇒나라장터운영규정⇒전자입찰특별유의서</li>
                    	<li><strong>입찰취소신청</strong> → <strong>전자입찰특별유의서</strong> 제8조에 의거 <strong>『전자입찰취소신청서』</strong>를 작성하여 발주처 담당자께 개찰일시 이전까지 제출</li>
                    </ul>
               </div>

            </div>
			
		</div> <!-- //content_box -->
	
	</div><!-- content -->
	
	</div><!-- wrap -->
	
	<!--[Copyright]-->
	<jsp:include page="/WEB-INF/jsp/common/layout/includeFrontFooterNew.jsp" />			
	<!--[Copyright end]-->

</div><!-- index -->

</body>
</html>