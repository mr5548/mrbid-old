
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/WEB-INF/jsp/common/layout/includeCommon.jsp" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<%-- <%if("www.mrbid1.com".equals(request.getServerName())){%>
<meta http-equiv="refresh" content="0;url=http://www.mrbid1.co.kr" />
<%} %> --%>
<head>
	<jsp:include page="/WEB-INF/jsp/common/layout/includeFrontHead.jsp" />
	<link rel="stylesheet" href="${resourcePrefix}/css/Main_MR.css" type="text/css" />
	<link rel="stylesheet" href="${resourcePrefix}/css/New_MR.css?after20220426" type="text/css" />

	<!--[인증서]-->
	<script type="text/javascript" language="javascript"> 
	<!--
	function popup(arg){
		if(arg=='on'){
			view.style.visibility = 'visible';
			//view.style.pixelTop = event.clientY+15;
			//view.style.pixelLeft = event.clientX+10;
		}else if( arg == 'on_add' ) {
			view2.style.visibility = 'visible';
		}else{
			view.style.visibility = 'hidden';
			view2.style.visibility = 'hidden';
		}		
	}
	//-->
	</script>
	<!--//[인증서]-->
	<!--/* 포인트 부분추가 시작 */ -->
	<script type="text/javascript">
		function fn_send_pointpage() {
			$("#p_frm")
				.attr({ "method": "post", "target": "_self", "action": "http://www.mrbid1.com/point/send" })
				.submit();
		}

		function fn_point_listpage() {
			$("#p_frm")
				.attr({ "method": "post", "target": "_self", "action": "http://www.mrbid1.com/point/point_list" })
				.submit();
		}
	</script>
	<!--/* 포인트 부분추가 끝 */ -->

    <!-- Bullet Navigator Skin Begin -->
    <style>
        /* jssor slider bullet navigator skin 05 css */
        /*
        .jssorb05 div           (normal)
        .jssorb05 div:hover     (normal mouseover)
        .jssorb05 .av           (active)
        .jssorb05 .av:hover     (active mouseover)
        .jssorb05 .dn           (mousedown)
        */
        .jssorb05 div, .jssorb05 div:hover, .jssorb05 .av {
            background: url(/resources/front/images/main/mr_mainimg_control.gif) no-repeat;
            overflow: hidden;
            cursor: pointer;
        }

        .jssorb05 div {
            background-position: 0px 0px;
        }

        .jssorb05 div:hover, .jssorb05 .av:hover {
            background-position: 0px 0px;
        }

        .jssorb05 .av {
            background-position: -10px 0px;
        }

        .jssorb05 .dn, .jssorb05 .dn:hover {
            background-position: 0px 0px;
        }
		
		/* 포인트 부분추가 시작 */
		.Main_login_box01_1_new {  /* 추가시킴  */
	        width:269px;
	        padding:5px 0 0 0;
	        margin:auto;
        }
        .Main_login_div02_new { /* 추가시킴  */
	        height:/*90px;*/ 88px;
	        padding-top:2px;
	        background:url(${resourcePrefix}/images/main/mr_loginbg2_new.png) left top no-repeat;
        }
		/* 포인트 부분추가 끝 */
		/*broupdate{position: fixed; display: block; top: 0px; left: 0px; width: 100%; padding: 10px 0 10px 0; background: #000;filter:alpha(opacity=80); opacity:0.8; -moz-opacity:0.8; z-index: 99999; cursor: pointer; color: white; margin-top: 33px; font-family:'Nanum Gothic', Dotum; font-size:11px; text-align: center;}
        broupdate a{color: white; text-decoration: none; -o-transition: color .2s ease-out, background 0.2s ease-in;
-ms-transition: color .2s ease-out, background 0.2s ease-in; -moz-transition: color .2s ease-out, background 0.2s ease-in; -webkit-transition: color .2s ease-out, background 0.2s ease-in;
transition: color .2s ease-out, background 0.2s ease-in;}

broupdate a:hover{color: #3399cc;}*/
    </style>
</head>
<body>
<!--[if lt IE 8]>
<div id="broupdate" style="position: fixed; display: block; top: 0px; left: 0px; width: 100%; height:50px; padding: 10px 0 0 0; background: #000;filter:alpha(opacity=80); opacity:0.8; -moz-opacity:0.8; z-index: 99999; cursor: pointer; color: white; font-family:'Nanum Gothic', Dotum; font-size:11px; text-align: center;">
<p style="height:30px"><font color="#FFA500">[알림] 미래입찰연구소는 Internet Explorer 9 (IE9) 이상 환경에 최적화되어 있습니다. Internet Explorer를 <a href="http://windows.microsoft.com/ko-kr/internet-explorer/download-ie" target="_blank">업그레이드</a>하시거나 <a href="http://browsehappy.com/" target="_blank">다른 웹 브라우저</a>를 설치하시기 바랍니다.</p>
<p style="height:20px;width:80%;text-align:right"><font color="#FFA500"><a href="javascript:broupdateClose()">닫기</a></font></p>
</div>
<![endif]-->
<div id="index" class="Layout01">

	<div id="wrap">

	<!--[Top]-->
	<jsp:include page="/WEB-INF/jsp/common/layout/includeFrontTopNew.jsp" />
	<!--[Top End]-->

	<!--[Content]-->
	<div id="contents" class="Middle">
	
		<!-- visual -->
        <div id="rollingBanner" class="visual_box">
        
            <div id="rollingBannerContainer" class="visual">
                <div u="slides" class="visual_area">
                    <div><img src="${resourcePrefix}/images/main/visual_txt.png" alt="(주)미래입찰연구소는 최상의 정보제공을 위해 항상 노력하고 있습니다. 더욱 편리하고 강력해진 지능과 함께 최고의 노하우를 담았습니다."/></div>
                </div>
            </div>
        </div> <!-- //visual_box -->
        
        <div class="cont_box">
        
        	<!-- 최신낙찰정보 -->
        	<div class="Main_body01_div_n bid_01">
            	<p class="tit">최신낙찰정보</p>
				<div id="successBidContainer" class="bid_cont">
					<div u="slides" class="box">
						<c:forEach var="successBid" items="${successBidList }" varStatus="successBidStatus" >
							<c:if test="${successBid.companyName ne '부산평화건설(주)' and successBid.companyName ne '부산평화건설 주식회사'}">
							<div>
								<span class="deta"><mr:formatDate type="long" value="${successBid.openBidTime }" pattern="yyyy.MM.dd" default="-"/></span>
								<span class="link"><a href="/successbid/detail.do?number=${successBid.number }">${successBid.noticeName }</a></span>
								<span class="business">${successBid.companyName }</span>
								<%-- <span class="pink"><fmt:formatNumber value="${successBid.resultPrice }" pattern="#,###" /></span>
								<span class="pink">
									<c:if test="${!empty successBid.confirmRateString }">
										${successBid.confirmRateString }%
									</c:if>
								</span> --%>
							</div>
							</c:if>
						</c:forEach>
					</div>
				</div>
				<!--<div class="fr main_more2_btn"><a href="/successbid.do"><img src="resources/front/images/main/mr_body_topbtn.png" alt="더보기" /></a></div>-->
            </div> <!-- //Main_body01_div_n bid_01 -->
            
            <div class="cont cont_01">
            	<c:choose>
				<c:when test="${!isFrontLogin }">
				<div class="box_area login_box">
                    <p class="tit">Login</p>
                    <!--[Login]-->
                    <div class="Main_login_div login_area">
                        <form name="loginForm" id="loginForm" method="post" action="/loginAction.do" >
                        <div>
                            <span class="s_tit">아이디</span>
                            <span><input name="j_username" id="j_username" type="text" /></span>
                        </div>
                        <div>
                            <span class="s_tit">비밀번호</span>
                            <span><input name="j_password" id="j_password" type="password" /></span>
                        </div>
                        </form>

                        <div class="bottom_box">
                            <span><input name="idSaveCheck" id="idSaveCheck" type="checkbox" value="" /> 아이디, 비밀번호 저장</span>
                        </div>
                        <div>
                            <a href="#" class="btn_login"><img src="resources/front/images/common/mr_btn_login.gif" alt="로그인" /></a>
                            <a href="/join/intro.do"><img src="resources/front/images/common/mr_btn_member.gif" alt="회원가입" /></a>
                            <a href="/findId.do"><img src="resources/front/images/common/mr_btn_idpw.gif" alt="ID/PW찾기" /></a>
                        </div>
                    </div> <!-- //Main_login_div login_area -->
                    <!--[Login end]-->
                </div> <!-- //login_box -->
				</c:when>
				<c:otherwise>	
				<div class="box_area login_box member_box">
                    <p class="tit">회원정보</p>
                    <!-- 21.10.14 추가 -->
                    <c:if test="${stockInfo.endYn eq 'N'}">
                    <a class="btn_roulette" href="/mybox/event.do"><img src="resources/front/images/main/btn_roulette.gif" alt="주식룰렛바로가기" /></a>
                    </c:if>
                    <div class="Main_login_div login_area member_area">
			            <div class="tit_box">
			            <c:set var="userStr" value="${frontUser.mpCName }"/><%--(${frontUser.mpId }) --%>
			            <span title="${userStr}" class="member">${fn:substring(userStr,0,15)}<c:if test="${fn:length(userStr)>15}">...</c:if></span> 님 환영합니다.</div>
                        
                        <div class="bullet">
                            <c:set var="colorCss" value="color_4"/>
                            <c:if test="${userPointInfo.tmi_point>userPointInfo.tmi_prePoint}">
	                        	<c:set var="colorCss" value="color_3"/>
	                        </c:if>
	                        
	                        <c:choose>
	                        	<c:when test="${userPointInfo.tmi_point < 0}">
	                        	<span class="${colorCss}"><strong>P>0</strong>(0P/0%)</span>
	                        	</c:when>
	                        	<c:when test="${userPointInfo.tmi_prePoint>0}">          		
	                        	<span class="${colorCss}"><strong>P><fmt:formatNumber value="${empty userPointInfo.tmi_point ? '0':userPointInfo.tmi_point}" pattern="#,###" /></strong>(<fmt:formatNumber value="${userPointInfo.tmi_point-userPointInfo.tmi_prePoint}" pattern="#,###" />P/<fmt:formatNumber value="${(userPointInfo.tmi_point-userPointInfo.tmi_prePoint)/(userPointInfo.tmi_point+userPointInfo.tmi_prePoint) * 100}" pattern="#.##"/>%)</span>
	                        	</c:when>
	                        	<c:otherwise>
	                        	<span class="${colorCss}"><strong>P><fmt:formatNumber value="${empty userPointInfo.tmi_point ? '0':userPointInfo.tmi_point}" pattern="#,###" /></strong>(0P / 0%)</span>
	                        	</c:otherwise>
	                        </c:choose>
	                        
                            
                            <!--<span class="color_4"><strong>P> 2,060</strong>(-1,000원/0.96%)</span>-->
                        </div>
                        
                        <%-- <div class="bullet">
                            <span class="color_1">누적 <fmt:formatNumber value="${empty pointInfo.tmi_tpoint ? '0':pointInfo.tmi_tpoint}" pattern="#,###" /> P</span>
                            <span class="color_2">현재 <fmt:formatNumber value="${empty pointInfo.tmi_point ? '0':pointInfo.tmi_point}" pattern="#,###" />  P</span>
                        </div> --%>
                        <div>
                            <button class="button btn" onclick="javascript:fn_send_List();">포인트사용</button>
                            <button class="button btn" onclick="javascript:fn_point_List();">포인트조회</button>
                        </div>  
                        <form name="p_frm" id="p_frm" action="" method="post">
                            <input name="lid" id="lid" type="hidden" value="${frontUser.mpId }">
                        </form>
                        <div class="bullet">회원님의 낙찰을 기원 합니다!</div>
                        <div>
                            <a href="/mypage/myinfo.do"><img src="resources/front/images/common/btn_member_re.gif" alt="회원정보수정" /></a>
                            <a href="/logout.do"><img src="resources/front/images/common/btn_logout.gif" alt="로그아웃" /></a>
                        </div>
                    </div> <!-- //Main_login_div member_area -->
                </div> <!-- //member_box -->
				</c:otherwise>
				</c:choose>
                
                <div class="box_area search_box">
                    <p class="tit">빠르고 편리한 검색</p>
                    <p class="s_tit">믿을수있는 미래입찰연구소와 함께하세요!</p>
                    
					<div class="search_area">
						<form id="searchForm" method="get" >
                            <span class="radio_01">
                                <input type="radio" name="searchDateType" id="searchDateType_0" value="1Y" />
                                <label for="searchDateType_0">전체(최근1년)</label>
                            </span>
                            <span>
                                <input type="radio" name="searchDateType" id="searchDateType_1" value="1W" checked />
                                <label for="searchDateType_1">결과내검색</label>
                            </span>
							<div>
								<select class="select_01" name="searchType">
									<option value="noticeName">공고명</option>
									<option value="noticeNumber">공고번호</option>
								</select>
								<select id="searchPage">
									<option value="/bidding.do">입찰정보</option>
									<option value="/successbid.do">낙찰정보</option>
								</select>
								<input class="txt" name="searchKeyword" type="text" />
							</div>
						</form>
					</div>

					<div>
						<a href="#" class="btn_go_search"><img src="resources/front/images/common/mr_btn_search_main.gif" alt="검색" /></a>
					</div>

                </div> <!-- //search_box -->
                
                <div class="box_area notice_box">
                    <p class="tit">최신입찰정보</p>

                    <div class="btn_more">
                        <a href="/bidding.do"><img src="resources/front/images/common/mr_btn_more2.gif" alt="더보기" /></a>
                    </div>
    
                    <div class="notice_tb">
                        <table width="100%">
                            <caption>최신입찰 정보 목록</caption>
                            
                            <colgroup>
                                <col width="85%" />
                                <col width="15%" />
                            </colgroup>
    
                            <tbody>
                                <c:forEach var="bidding" items="${biddingList}"  end="4" varStatus="biddingStatus" >
									<tr>
										<td>
											<!-- 공고 아이콘 -->
											<a href="/bidding/detail.do?number=${bidding.number }">[나라장터] <c:if test="${fn:length(bidding.noticeName)>25}">
											${fn:substring(bidding.noticeName,0,24)}..
										</c:if><c:if test="${fn:length(bidding.noticeName)<=25}">
											${bidding.noticeName}
										</c:if></a>
											<mr:noticeIcon contractMethod="${bidding.contractMethod }"
															noticeType="${bidding.noticeType }"
															bidType="${bidding.bidType }"
															explainLimit="${bidding.explainLimit }"
															coWorkAccept="${bidding.coWorkAccept }"
															coWorkAcceptClose="${bidding.coWorkAcceptClose }"/>
										</td>
										<td class="date"><mr:formatDate type="long" value="${bidding.inputTime }" pattern="yyyy.MM.dd" default="-"/></td>
									</tr>
								</c:forEach>
								<c:if test="${empty biddingList}">
                                <tr>
                                    <td colspan="2">최신입찰 정보가 없습니다.</td>
                                </tr>
                            	</c:if>
                            </tbody>
    
                        </table>
                    </div> <!-- //notice_tb -->
                </div> <!-- //notice_box  -->
                
            </div> <!-- //cont_01-->
            
            <div class="cont cont_02">
            	<div class="box_area notice_box bg_r">
                    <p class="tit">공지사항</p>
                    <div class="btn_more">
                        <a href="/front/board/noti.do"><img src="resources/front/images/common/mr_btn_more.gif" alt="더보기" /></a>
                    </div>

                    <div class="notice_tb">
                        <table width="100%">
                            <caption>공지사항 목록</caption>
    
                            <tbody>
                                <c:forEach var="board" items="${boardList }" varStatus="boardStatus">
                                <tr>
                                    <td><a href="/front/board/board_NotiView.do?no=${board.no }">
                                    	<c:if test="${fn:length(board.subject)>25}">
											${fn:substring(board.subject,0,24)}...
										</c:if>
										<c:if test="${fn:length(board.subject)<=25}">
											${board.subject}
										</c:if>
                                    </a></td>
                                    <td class="date"><c:out value="${board.day}"/></td>
                                </tr>
                                </c:forEach>
                            </tbody>
    
                        </table>
                    </div> <!-- //notice_tb -->

                </div> <!-- //notice_box  -->
                
                <div class="box_area btn_box">
                	<ul>
                    	<li class="btn_left"><a href="/front/addition/qualification_01.do"><img src="resources/front/images/main/mr_btn_body01.gif" alt="적격심사표" /><p>적격심사표</p></a></li>
                        <li><a href="/front/addition/category_06.do?tab=2015"><img src="resources/front/images/main/mr_btn_body02.gif" alt="경영상태 비율표" /><p>경영상태 비율표</p></a></li>
                        <li class="btn_left"><a class="line" href="/front/addition/g2bEnter_01.do"><img src="resources/front/images/main/mr_btn_body03.gif" alt="비회원조달청정보등록" /><p>비회원조달<br>청정보등록</p></a></li>
                        <li><a class="line" href="/front/addition/certificate.do"><img src="resources/front/images/main/mr_btn_body04.gif" alt="조달청인증서등록방법" /><p>조달청인증서<br>등록방법</p></a></li>
                	</ul>
                </div> <!-- //btn_box  -->
                
                <div class="box_area banner_box">
                	<div class="top_box">
                    	<ul>
                        	<li class="pr_10">
								<span style="cursor:pointer;" onmouseover="popup('on')" onmouseout="popup('off')"><img src="resources/front/images/main/mr_banner_left02.gif" alt="벤처기업인증서" /></span>
								<div class="Main_in_div01_n">
									<div id="view" class="Main_mark_View">
										<img src="resources/front/images/main/mr_kibo_mark_view.png" height="596px" alt="벤처기업인증서" />
									</div>
								</div>
                            </li>
                            <li>
								<span style="cursor:pointer;" onmouseover="popup('on_add')" onmouseout="popup('off_add')"><img src="resources/front/images/main/mr_banner_left03.gif" alt="이노비즈인증서" /></span>
								<div class="Main_in_div02_n">
									<div id="view2" class="Main_mark_View">
										<img src="resources/front/images/main/mr_innobiz.png" alt="이노비즈인증서" />
									</div>
								</div>
                            </li>
                        </ul>
                    </div> <!-- //top_box -->
                    
                    <!--[배너롤링 및 해당페이지 링크]-->
                    <div id="bannerContainer" class="banner_area">
                        <div u="slides" class="banner">
                            <div><a href="/front/intro/infomation_01.do"><img u="image" src="resources/front/images/main/mr_banner_left0102.gif" alt="회원사 미래를 책임질만한 경력" /></a></div>
                            <div><a href="/front/intro/infomation_02.do"><img u="image" src="resources/front/images/main/mr_banner_left01.gif" alt="미래입찰의 분석시스템" /></a></div>
                            <div><a href="/front/intro/infomation_03.do"><img u="image" src="resources/front/images/main/mr_banner_left0103.gif" alt="미래입찰과 365일 함께해야할 일정" /></a></div>
                        </div>
                    </div>
                    
                    <!-- <div id="bannerContainer2" class="banner_area">
                        <div u="slides" class="banner">
                            <div><a href="/front/intro/infomation_01.do"><img u="image" src="resources/front/images/main/banner_01.jpg" alt="회원사 미래를 책임질만한 경력" /></a></div>
                            <div><a href="/front/intro/infomation_02.do"><img u="image" src="resources/front/images/main/banner_02.jpg" alt="미래입찰의 분석시스템" /></a></div>
                        </div>
                    </div> -->
                    
                </div> <!-- //banner_box  -->
            </div> <!-- //cont_02-->
            
            <div class="cont_03">
            	<p class="tit">미래분석실</p>
                
                <ul>
                	<li class="btn_01"><strong>경쟁사투찰분석</strong><p>경쟁사 투찰성량을 분석합니다.</p><a href="/analysis/competitor.do">바로가기</a></li>
                    <li class="btn_02"><strong>1순위업체투찰분석</strong><p>1순위업체 투찰을 분석합니다.</p><a href="/analysis/ranking.do">바로가기</a></li>
                    <li class="btn_03"><strong>발주처낙찰분석</strong><p>발주처 낙찰을 분석합니다.</p><a href="/analysis/organ.do">바로가기</a></li>
                    <li class="btn_04"><strong>나의투찰분석</strong><p>나의투찰을 분석합니다.</p><a href="/analysis/myBidding.do">바로가기</a></li>
                </ul>
            
            </div> <!-- //cont_03-->
            
        </div> <!-- //cont_box -->
        
        <div class="bottom">
        	<p class="bottom_bg"></p>
            
            <div class="bottom_area">
            
            	<div class="left_area">
                	<div class="left_top">
                    	<div class="line_box">
                            <p class="tit">고객지원센터</p>
                            <div>
                                <p><b>평일</b> 09:00 ~ 18:00</p>
                                <strong>031.484.8878, 8848</strong>
                            </div>
                        </div> <!-- //line_box-->
                    </div> <!-- //left_top-->
                    
                	<div class="left_bottom">
                    	<p class="tit">입금계좌안내 <span>예금주 : 주식회사 미래입찰연구소</span></p>
                        <ul>
                        	<li>국민 : 226401-04-227772</li>
                        	<li>농협 : 301-0055-0172-51</li>
                        	<li>기업 : 457-038158-04-019</li>
                        </ul>
                    </div> <!-- //left_bottom-->
                </div> <!-- //left_area-->
                
            	<div class="right_area">
                	<div class="right_top">
                    	<ul>
                        	<li><a class="icon_01" href="#"><img src="resources/front/images/main/icon_01.gif" alt="미래입찰 기업광고"><p>미래입찰 기업광고</p></a></li>
                        	<li><a class="icon_02" href="/front/addition/kiscon_01.do"><img src="resources/front/images/main/icon_02.gif" alt="키스콘 신고"><p>키스콘 신고<span>건설업체의 경쟁력을 강화</span></p></a></li>
                        	<li><a class="icon_03" href="http://www.signkorea.com/service/mrbid1.htm" target="_blank"><img src="resources/front/images/main/icon_03.gif" alt="공인인증서 20%할인"><p>공인인증서 20%할인<!-- <span>1GB USB증정</span> --></p></a></li>
                        	<li><a class="icon_04" href="http://aff.g2brating.co.kr/affiliate/affs_index.do?param=mrbid1" target="_blank"><img src="resources/front/images/main/icon_04.gif" alt="기업신용평가 10%할인"><p>기업신용평가 10%할인<span>회원사 공공기관제출용</span></p></a></li>
                        </ul>
                    </div> <!-- //right_top-->

                	<div class="right_bottom">
                    	<div class="cont cont_01">
                        	<p class="tit">뷰어다운로드</p>
                            <ul>
                            	<li><a href="http://www.mrbid1.co.kr/down/AdbeRdr80_ko_KR.exe">아크로벳</a></li>
                            	<li><a href="http://www.mrbid1.co.kr/down/PowerPointViewer.exe">파워포인트</a></li>
                            	<li><a href="http://www.mrbid1.co.kr/down/office2003-KB918425-FullFile-KOR.exe">엑셀</a></li>
                            	<li><a href="http://www.mrbid1.co.kr/down/wdviewer-e.exe">MS워드</a></li>
                            	<li><a href="http://www.mrbid1.co.kr/down/HwpViewer2007.exe">한글</a></li>
							</ul>
                        </div> <!-- //cont_01-->
                    	<div class="cont cont_02">
                        	<p class="tit">고객센터</p>
                            <ul>
                            	<li><a href="http://ezh.kr/mr5548/">PC원격 요청</a></li>
                            	<li><a href="/front/board/faq.do">자주하는 질문</a></li>
                            	<li><a href="/front/board/boardChargeCU.do">이용안내</a></li>
							</ul>
                        </div> <!-- //cont_02-->
                    </div> <!-- //right_bottom-->
                </div> <!-- //right_area-->
            	
            </div> <!-- //bottom_area-->
        </div> <!-- //bottom-->
        
        <!-- 201103 왼쪽 카카오배너 -->
        <div class="banner_box3">
        	<div class="banner03_area">
                <img src="/resources/front/images/main/mr_banner_kakao.gif" alt="카카오톡친구추가" />
                <div id="kakao-talk-channel-add-button" data-channel-public-id="_vINLs" data-size="large" data-support-multiple-densities="true" style="text-align:center"></div>
            </div>
        </div>
        <!-- //카카오배너 끝 -->
        
        <!-- 18.10.23 오른쪽 한일배너 -->
        <div class="banner_box2" >
            <div id="bannerContainer2" class="banner_area">
                        <div u="slides" class="banner">
                            <div><a target="_blank" href="http://www.bestal.co.kr"><img u="image" src="resources/front/images/main/banner_01.jpg" alt="회원사 미래를 책임질만한 경력" /></a></div>
                            <div><a target="_blank" href="http://www.bestal.co.kr"><img u="image" src="resources/front/images/main/banner_02.jpg" alt="미래입찰의 분석시스템" /></a></div>
                        </div>
                    </div>
            </div> <!-- //banner_box2-->
        <!-- 한일배너 끝 -->
        
        <!--[Banner]-->
        <div class="Main_banner new_banner">
            <div class="Main_banner_div01_n new_banner_area">
    
                <div id="Main_banner01" class="Main_banner01 banner_box">
                    <div u="slides" class="banner_area">
                        <div><a href="http://www.g2b.go.kr/" target="_blank"><img u="image" src="resources/front/images/main/mr_main_banner01.gif" /></a></div>
                        <div><a href="http://www.c-market.net/" target="_blank"><img u="image" src="resources/front/images/main/mr_main_banner02.gif" /></a></div>
                        <div><a href="http://ebid.kra.co.kr/" target="_blank"><img u="image" src="resources/front/images/main/mr_main_banner03.gif" /></a></div>
                        <div><a href="http://ebid.lx.or.kr/" target="_blank"><img u="image" src="resources/front/images/main/mr_main_banner04.gif" /></a></div>
                        <div class="last"><a href="http://ebid.lh.or.kr/" target="_blank"><img u="image" src="resources/front/images/main/mr_main_banner05.gif" /></a></div>
                        <div><a href="http://www.d2b.go.kr/" target="_blank"><img u="image" src="resources/front/images/main/mr_main_banner06.gif" /></a></div>
                        <div><a href="http://www.pps.go.kr/" target="_blank"><img u="image" src="resources/front/images/main/mr_main_banner07.gif" /></a></div>
                        <div><a href="http://bid.kogas.or.kr/" target="_blank"><img u="image" src="resources/front/images/main/mr_main_banner08.gif" /></a></div>
                        <div><a href="http://ebid.ex.co.kr/" target="_blank"><img u="image" src="resources/front/images/main/mr_main_banner09.gif" /></a></div>
                        <div class="last"><a href="http://ebiz.khnp.co.kr/" target="_blank"><img u="image" src="resources/front/images/main/mr_main_banner010.gif" /></a></div>
                        <div><a href="http://www.kwater.or.kr/" target="_blank"><img u="image" src="resources/front/images/main/mr_main_banner011.gif" /></a></div>
                        <div><a href="http://srm.kepco.net/" target="_blank"><img u="image" src="resources/front/images/main/mr_main_banner012.gif" /></a></div>
                        <div><a href="http://ebid.korail.com/" target="_blank"><img u="image" src="resources/front/images/main/mr_main_banner013.gif" /></a></div>
                        <div><a href="http://ebid.krnetwork.or.kr/" target="_blank"><img u="image" src="resources/front/images/main/mr_main_banner014.gif" /></a></div>
                        <div class="last"><a href="https://www.power-ec.com/" target="_blank"><img u="image" src="resources/front/images/main/mr_main_banner015.gif" /></a></div>
                        <div><a href="http://silkroad.kt.co.kr/" target="_blank"><img u="image" src="resources/front/images/main/mr_main_banner016.gif" /></a></div>
                        <div><a href="http://www.cgbest.co.kr/" target="_blank"><img u="image" src="resources/front/images/main/mr_main_banner017.gif" /></a></div>
                        <div><a href="http://www.molit.go.kr/" target="_blank"><img u="image" src="resources/front/images/main/mr_main_banner018.gif" /></a></div>
                        <div><a href="http://www.elec.or.kr/" target="_blank"><img u="image" src="resources/front/images/main/mr_main_banner019.gif" /></a></div>
                        <div class="last"><a href="http://www.cak.or.kr/" target="_blank"><img u="image" src="resources/front/images/main/mr_main_banner020.gif" /></a></div>
                        <div><a href="http://www.kira.or.kr/" target="_blank"><img u="image" src="resources/front/images/main/mr_main_banner021.gif" /></a></div>
                        <div><a href="http://www.kmcca.or.kr/" target="_blank"><img u="image" src="resources/front/images/main/mr_main_banner022.gif" /></a></div>
                        <div><a href="http://www.fma.or.kr/" target="_blank"><img u="image" src="resources/front/images/main/mr_main_banner023.gif" /></a></div>
                        <div><a href="http://www.kosca.or.kr/" target="_blank"><img u="image" src="resources/front/images/main/mr_main_banner024.gif" /></a></div>
                        <div class="last"><a href="http://www.efc.co.kr/" target="_blank"><img u="image" src="resources/front/images/main/mr_main_banner025.gif" /></a></div>
                        <div><a href="http://www.kenca.or.kr/" target="_blank"><img u="image" src="resources/front/images/main/mr_main_banner026.gif" /></a></div>
                        <div><a href="http://www.ecfc.co.kr/" target="_blank"><img u="image" src="resources/front/images/main/mr_main_banner027.gif" /></a></div>
                        <div><a href="http://www.arex.or.kr/" target="_blank"><img u="image" src="resources/front/images/main/mr_main_banner028.gif" /></a></div>
                        <div><a href="http://www.kscfc.co.kr/" target="_blank"><img u="image" src="resources/front/images/main/mr_main_banner029.gif" /></a></div>
                        <div class="last"><a href="http://www.kocea.or.kr/" target="_blank"><img u="image" src="resources/front/images/main/mr_main_banner030.gif" /></a></div>
                        <div><a href="http://www.kfsa.or.kr/" target="_blank"><img u="image" src="resources/front/images/main/mr_main_banner031.gif" /></a></div>
                        <div><a href="http://www.sw.or.kr/" target="_blank"><img u="image" src="resources/front/images/main/mr_main_banner032.gif" /></a></div>
                    </div>
                </div>
                <div class="btn_box">
                	<a class="pre" href="#"><img src="resources/front/images/main/btn_pre.gif" alt="이전"></a>
                	<a class="next" href="#"><img src="resources/front/images/main/btn_next.gif" alt="다음"></a>
                </div>
            </div>
        </div> 	<!-- //Banner end -->

	</div> <!-- //Content -->
	
	<div id="footer">
    	<div class="btn_box">
        	<ul class="btn_area">
            	<li><a href="/front/intro/stipulation.do">이용약관</a></li>
            	<li><a class="txt" href="/front/intro/privacy.do">개인정보취급방침</a></li>
            	<li><a href="/front/intro/infomation_01.do">회사소개</a></li>
            	<li><a href="/front/intro/visit.do">찾아오시는 길</a></li>
        	</ul>
        </div> <!-- //btn_box -->
        
        <div class="copyright_box">
        	<!-- <h2><img src="resources/front/images/common/logo_bottom.jpg" alt="(주)미래입찰연구소"></h2> -->
        	<%-- <div style="padding-top:25px"><img src="${resourcePrefix}/images/common/logo_bottom2.png" width="80" height="80" alt="(주)미래입찰연구소(비드톡)"></div> //2022.4.26 사장님요청: 제거--%>
            <div class="copyright_area">
            	<p>경기도 의왕시 이미로 40(포일동, 인덕원아이티밸리디동 815호)</p>
                <p><span class="pr_20">상호명 : 주식회사 미래입찰연구소</span><span>대표자 : 오영문학</span><span>Tel : 031-484-8878</span><span>Fax : 0303-3444-3891</span></p>
                <p><span class="pr_20">사업자등록번호 : 134-86-66478</span><span>통신판매업신고번호 : 제 2014-경기의왕-00217호</span><span>E-mail : mr5548@nate.com</span></p>
                <p>Copyright(c) 주식회사 미래입찰연구소. All Rights reserved.</p>
            </div>
            <div class="select">
                <select onchange="var index = this.selectedIndex; open(this.options[index].value,'',''); this.blur();">
                    <option selected="selected">관련사이트</option>
                    <option value="http://www.cgbest.co.kr/">건설공제조합</option>
                    <option value="http://www.molit.go.kr/portal.do">국토교통부</option>
                    <option value="http://www.elec.or.kr/front/">대한전기협회</option>
                    <option value="http://www.cak.or.kr">대한건설협회</option>
                    <option value="http://www.kira.or.kr">대한건축사협회</option>
                    <option value="http://www.kmcca.or.kr">대한설비건설협회</option>
                    <option value="http://www.fma.or.kr">대한시설물유지협회</option>
                    <option value="http://www.kosca.or.kr">대한전문건설협회</option>
                    <option value="http://www.efc.co.kr/">엔지니어링공제조합</option>
                    <option value="http://www.kenca.or.kr/2011/index.jsp">한국엔지니어링협회</option>
                    <option value="http://www.ecfc.co.kr/">전기공사공제조합</option>                
                    <option value="http://www.kepic.or.kr/">전력산업기술기준</option>
                    <option value="http://www.kscfc.co.kr">전문건설공제조합</option>
                    <option value="http://www.kocea.or.kr">한국건설기술인협회</option>
                    <option value="http://www.ekffa.or.kr/">한국소방공사협회</option>
                    <option value="http://www.kfsa.or.kr">한국소방안전협회</option>
                    <option value="http://www.sw.or.kr">한국소프트웨어 산업협회 </option>      
                    <option value="http://www.keca.or.kr">한국전기공사협회</option>
                    <option value="http://www.kesco.or.kr/">한국전기안전공사</option>
                    <option value="http://srm.kepco.net/">한국전력공사 </option>
                    <option value="http://www.keea.or.kr/">한국전력기술인협회</option>
                    <option value="http://www.kepri.re.kr/">한전전력연구원 </option>
                    <option value="http://www.kica.or.kr">한국정보통신공사협회</option>
                    <option value="http://www.kiiee.or.kr/">한국조명전기설비학회 </option>
<!--               </select>
                <select onchange="var index = this.selectedIndex; open(this.options[index].value,'',''); this.blur();">
                    <option selected="selected">전자입찰사이트</option> -->
                    <option value="http://www.g2b.go.kr">G2B(나라장터)</option>
                    <option value="http://www.c-market.net/">C.market</option>
                    <option value="http://www.d2b.go.kr">국방부조달본부</option>
                    <option value="http://ebid.lh.or.kr">한국토지주택공사</option>
                    <option value="http://ebid.lx.or.kr">한국국토정보공사</option>
                    <option value="http://ebid.kra.co.kr/">마사회 </option>
                    <option value="http://ebid.airport.kr/">인천국제공항공사 </option>
                    <option value="http://www.pps.go.kr">조달청</option>
                    <option value="http://bid.kogas.or.kr">한국가스공사</option>
                    <option value="http://ebid.ex.co.kr/ebid/jsps/index.html">한국도로공사</option>
                    <option value="http://ebiz.khnp.co.kr">한국수력원자력(주)</option>
                    <option value="http://ebid.kwater.or.kr">한국수자원공사</option>
                    <option value="http://srm.kepco.net/">한국전력공사</option>
                    <option value="http://ebid.korail.com/">한국철도공사 </option>
                    <option value="http://ebid.krnetwork.or.kr/eprocm01/main.jsp">한국철도시설공단 </option>
                    <option value="http://www.power-ec.com ">한전케이디엔(주)</option>
                    <option value="http://silkroad.kt.co.kr">한국통신공사</option>
               </select>
           </div>
        </div> <!-- //copyright_box -->
    </div> <!-- //footer -->

	</div> <!-- //warp -->
    	
</div> <!-- //index -->
<div id="dialog" style="display:none;background-color: #FFFFFF;overflow: hidden">
	<div>
	<img src="/resources/front/images/event/cm20000215.jpg" width="533px" height="246px"/>
	</div>
	<!-- <div style="height:600px;text-align:left;">-->
		<div style="padding:5px;font:bold 20px tahoma;height:300px;text-align:left;overflow: auto">
			<table width="100%" class="table010">
			<tr style="background-color:#F7F7ED;text-align:center"><th scope="col">경품</th><th scope="col">회원사</th></tr>
			<c:forEach items="${eventInfo}" var="result" varStatus="status">
			<tr>
				<td>${result.giveaway}</td>
				<td>
					<c:choose>
					<c:when test='${fn:indexOf(result.mpCName,"주식회사") != -1}'>
					<c:set var="tempstr" value='${fn:replace(result.mpCName,"주식회사","")}'/>
		            주식회사${fn:substring(tempstr,0,fn:length(tempstr)/2)}***
					</c:when>
					<c:when test='${fn:indexOf(result.mpCName,"(주)") != -1}'>
					<c:set var="tempstr" value='${fn:replace(result.mpCName,"(주)","")}'/>
		            (주)${fn:substring(tempstr,0,fn:length(tempstr)/2)}***
					</c:when>
					<c:when test='${fn:indexOf(result.mpCName,"(유)") != -1}'>
					<c:set var="tempstr" value='${fn:replace(result.mpCName,"(유)","")}'/>
		            (유)${fn:substring(tempstr,0,fn:length(tempstr)/2)}***
					</c:when>
					<c:when test='${fn:indexOf(result.mpCName,"(합)") != -1}'>
					<c:set var="tempstr" value='${fn:replace(result.mpCName,"(합)","")}'/>
		            (합)${fn:substring(tempstr,0,fn:length(tempstr)/2)}***
					</c:when>
					<c:when test='${fn:indexOf(result.mpCName,"(합자)") != -1}'>
					<c:set var="tempstr" value='${fn:replace(result.mpCName,"(합자)","")}'/>
		            (합자)${fn:substring(tempstr,0,fn:length(tempstr)/2)}***
					</c:when>
					<c:otherwise>
					${fn:substring(result.mpCName,0,fn:length(result.mpCName)/2)}***
					</c:otherwise>
					</c:choose>
				</td>
			</tr>
			</c:forEach>
			</table>
		
			<p class="hed_tit" style="background:url(/resources/front/images/event/btn_title.png) left top no-repeat;background-size: 25px;padding-top:3px;padding-left:30px;border-bottom: 1px solid #7DB200;margin-top:25px;font-size:14px">
			주의사항
			</p>
		
			<div style="margin-top:5px;padding-left:30px">
			  <dl>
			    <dt style="margin-top:15px;font-size:13px">경품배송</dt>
			    <dd style="font-size:11px">- 2016.3.2(수) 부터 담당자 통화후 순차적 배송할 예정입니다</dd>
			    <dt style="margin-top:15px;font-size:13px">이벤트문의</dt>
			    <dd style="font-size:11px">- 담당자: 임유정대리 (031)418-5717 , 박소희주임(031)484-8878</dd>
			    <dt style="margin-top:15px;font-size:11px">* 제세공과금 22% 별도(본인부담)</dt>
			  </dl> 
			  <p style="margin-top:15px;font-size:11px;text-align:right"><a href="javascript:kill_event();">오늘그만보기</a></p>
			</div>
		</div>

</div>
<jsp:include page="/WEB-INF/jsp/common/layout/includeScript.jsp" />
<script type="text/javascript" src="/resources/js/lib/slider-master/js/jssor.js"></script>
<script type="text/javascript" src="/resources/js/lib/slider-master/js/jssor.slider.js"></script>
<script type="text/javascript">
$(document).ready(function() {
	//이벤트
	<%--
	<c:if test="${!empty eventInfo}">
	if(getCookie('event')!='Y'){
	$( "#dialog" ).dialog({
		modal: false,		
		minWidth: 600,
		height:600,
	      autoOpen: true,
	      show: {
	        effect: "fade",
	        duration: 1000
	      },
	      hide: {
	        effect: "fade",
	        duration: 1000	        
	      }
	    });
	}
	</c:if>
	--%>
	
	//포인트 응모권 이벤트
	<%--<c:if test="${!empty eventPointInfo}">
	if(getCookie('event')!='Y'){
	$( "#dialog2" ).dialog({
		modal: false,		
		minWidth: 600,
		height:600,
	      autoOpen: true,
	      show: {
	        effect: "fade",
	        duration: 1000
	      },
	      hide: {
	        effect: "fade",
	        duration: 1000	        
	      }
	    });
	}
	</c:if>--%>
	/*********************************************************************
	* popup호출
	*********************************************************************/
	
	<c:forEach items="${popupList}" var="result" varStatus="status">
	if(ASM.getCookie("mrpopup${result.no}")!='Y'){
	ASM.open('/board/popup/preview.do?no=${result.no}', {
		width : '${result.width}',
		height : '${result.height}',
		scrollbars : 'yes',
		target : 'popup${status.count}',
		left:'${status.count*100}',
		top:'${status.count*100}'
	});
	}
	</c:forEach>
	
	/* ASM.open('/board/popup/preview.do?no=25', {
		width : '600',
		height : '800',
		scrollbars : 'yes',
		target : 'popup${status.count}',
		left:'${status.count*100}',
		top:'${status.count*100}'
	}); */

	/*********************************************************************
	* 광고영역 배너 세팅
	*********************************************************************/
    var successBidContainer = new $JssorSlider$("successBidContainer", {
        $AutoPlay: true,
        $PlayOrientation: 2,
        $DragOrientation: 2
    });
	
	/*********************************************************************
	* 상단 기본 배너 세팅
	*********************************************************************/
    /* var rollingBanner = new $JssorSlider$("rollingBannerContainer", {
        $AutoPlay: true,
        $AutoPlaySteps: 1,
        $AutoPlayInterval: 3000,
        $PauseOnHover: 1,
        $SlideWidth: 606,
        $SlideHeight: 167,
        $SlideDuration: 500,
        $DisplayPieces: 1,
        $PlayOrientation: 1,
        $DragOrientation: 1,
        $SlideshowOptions: {
            $Class: $JssorSlideshowRunner$,
            $Transitions: [
               { $Duration: 1200, $Opacity: 2 }
            ],
            $TransitionsOrder: 1,
            $ShowLink: true
        },
        $BulletNavigatorOptions: {
            $Class: $JssorBulletNavigator$,
            $ChanceToShow: 2,
            $SpacingX: 1,
            $Orientation: 1
        }
    }); */
	
	/*********************************************************************
	* 광고영역 배너 세팅
	*********************************************************************/
     var bannerContainer = new $JssorSlider$("bannerContainer", {
        $AutoPlay: true,
        $PlayOrientation: 2,
        $DragOrientation: 2
    });
    
	/*********************************************************************
	* 하단 배너 세팅
	*********************************************************************/
     var Main_banner01 = new $JssorSlider$("Main_banner01", {
        $AutoPlay: true,
        $AutoPlaySteps: 1,
        $AutoPlayInterval: 1000, // milliseconds
        $PauseOnHover: 1,
        $SlideWidth: 160,
        $SlideHeight: 45,
        $SlideSpacing: 5,
        $DisplayPieces: 8
    });
	
     var bannerContainer2 = new $JssorSlider$("bannerContainer2", {
         $AutoPlay: true,
         $PlayOrientation: 2,
         $DragOrientation: 2
     });
	
	/*********************************************************************
	* 기타 스크립트 세팅
	*********************************************************************/
	// 비밀번호 입력 버튼 바인딩
	$('input[name=j_password]').bind('keydown', function(e) {
		if (e.keyCode == 13) {
			e.preventDefault();
			
			$('#loginForm').submit();
		}
	});
	
	// 로그인 버튼 바인딩
	$('.btn_login').bind('click', function(e) {
		e.preventDefault();
		
		$('#loginForm').submit();
	});
	
	// 미래입찰 기업 광고 버튼 클릭 이벤트
	$('.btn_mrbid_corporate_advertisement_popup').bind('click', function(e) {
		e.preventDefault();
		
		ASM.open('/main/advertisement.do', {
			width : 597,
			height : 596
		});
	});
	
	// 검색 버튼 바인딩
	$('.btn_go_search').bind('click', function(e) {
		e.preventDefault();
		
		var searchPage = $('#searchPage').val();
		
		$('#searchForm').prop('action', searchPage);
		$('#searchForm').submit();
	});
	
	// 저장된 쿠키값을 가져와서 ID 칸에 넣어준다. 없으면 공백으로 들어감.
    var userInputId = getCookie("userInputId");
    $("#j_username").val(userInputId); 
     
    if($("#j_username").val() != ""){ // 그 전에 ID를 저장해서 처음 페이지 로딩 시, 입력 칸에 저장된 ID가 표시된 상태라면,
        $("#idSaveCheck").attr("checked", true); // ID 저장하기를 체크 상태로 두기.
    }
    
    $("#idSaveCheck").change(function(){ // 체크박스에 변화가 있다면,
        if($("#idSaveCheck").is(":checked")){ // ID 저장하기 체크했을 때,
            var userInputId = $("#j_username").val();
            setCookie("userInputId", userInputId, 365); // 7일 동안 쿠키 보관
            
            var userInputPass = $("#j_password").val();
            setCookie("userInputPass", userInputPass, 365); // 7일 동안 쿠키 보관
        }else{ // ID 저장하기 체크 해제 시,
        	deleteCookie("userInputId");
        	deleteCookie("userInputPass");
        }
    });
    // ID 저장하기를 체크한 상태에서 ID를 입력하는 경우, 이럴 때도 쿠키 저장.
    $("#j_username").keyup(function(){ // ID 입력 칸에 ID를 입력할 때,
        if($("#idSaveCheck").is(":checked")){ // ID 저장하기를 체크한 상태라면,
            var userInputId = $("#j_username").val();
            setCookie("userInputId", userInputId, 365); // 7일 동안 쿠키 보관
            
            var userInputPass = $("#j_password").val();
            setCookie("userInputPass", userInputPass, 365); // 7일 동안 쿠키 보관
        }
    });
    
 	// 저장된 쿠키값을 가져와서 PASS 칸에 넣어준다. 없으면 공백으로 들어감.
    var userInputPass = getCookie("userInputPass");
    $("#j_password").val(userInputPass); 
    
    /*
    if($("#j_password").val() != ""){ // 그 전에 PASS를 저장해서 처음 페이지 로딩 시, 입력 칸에 저장된 PASS가 표시된 상태라면,
        $("#passSaveCheck").attr("checked", true); // PASS 저장하기를 체크 상태로 두기.
    }
    
    $("#passSaveCheck").change(function(){ // 체크박스에 변화가 있다면,
        if($("#passSaveCheck").is(":checked")){ // PASS 저장하기 체크했을 때,
            var userInputPass = $("#j_password").val();
            setCookie("userInputPass", userInputPass, 7); // 7일 동안 쿠키 보관
        }else{ // PASS 저장하기 체크 해제 시,
            deleteCookie("userInputPass");
        }
    });
    // PASS 저장하기를 체크한 상태에서 PASS를 입력하는 경우, 이럴 때도 쿠키 저장.
    $("#j_password").keyup(function(){ // PASS 입력 칸에 ID를 입력할 때,
        if($("#passSaveCheck").is(":checked")){ // PASS 저장하기를 체크한 상태라면,
            var userInputPass = $("#j_password").val();
            setCookie("userInputPass", userInputPass, 7); // 7일 동안 쿠키 보관
        }
    });
    */
});

window.kakaoAsyncInit = function() {
	   Kakao.Channel.createAddChannelButton({
	      container: '#kakao-talk-channel-add-button',
	    });
	    
	    /* Kakao.Channel.addChannel({
	    	  channelPublicId: '_vINLs'
	    	}); */
	 
	  };

	  (function(d, s, id) {
	    var js, fjs = d.getElementsByTagName(s)[0];
	    if (d.getElementById(id)) return;
	    js = d.createElement(s); js.id = id;
	    js.src = 'https://developers.kakao.com/sdk/js/kakao.channel.min.js';
	    fjs.parentNode.insertBefore(js, fjs);
	  })(document, 'script', 'kakao-js-sdk');

function addChannel() {
	  window.kakaoAsyncInit = function() {
		    Kakao.Channel.addChannel({
		      channelPublicId: '_vINLs',
		    })
	  };
  
  (function(d, s, id) {
  var js, fjs = d.getElementsByTagName(s)[0];
  if (d.getElementById(id)) return;
  js = d.createElement(s); js.id = id;
  js.src = 'https://developers.kakao.com/sdk/js/kakao.channel.min.js';
  fjs.parentNode.insertBefore(js, fjs);
})(document, 'script', 'kakao-js-sdk');
}

function broupdateClose(){
	$("#broupdate").hide();
}

function kill_event() {
	setCookie('event', 'Y', 1);
	$( "#dialog" ).dialog("close");
}

function setCookie(cookieName, value, exdays){
    var exdate = new Date();
    exdate.setDate(exdate.getDate() + exdays);
    var cookieValue = escape(value) + ((exdays==null) ? "" : "; expires=" + exdate.toGMTString());
    document.cookie = cookieName + "=" + cookieValue;
}
 
function deleteCookie(cookieName){
    var expireDate = new Date();
    expireDate.setDate(expireDate.getDate() - 1);
    document.cookie = cookieName + "= " + "; expires=" + expireDate.toGMTString();
}
 
function getCookie(cookieName) {
    cookieName = cookieName + '=';
    var cookieData = document.cookie;
    var start = cookieData.indexOf(cookieName);
    var cookieValue = '';
    if(start != -1){
        start += cookieName.length;
        var end = cookieData.indexOf(';', start);
        if(end == -1)end = cookieData.length;
        cookieValue = cookieData.substring(start, end);
    }
    return unescape(cookieValue);
}

function fn_point_List() {
	location.href="/myPointMng.do";
}

function fn_send_List() {
	location.href="/mySendList.do";
}
</script>
</body>
</html>