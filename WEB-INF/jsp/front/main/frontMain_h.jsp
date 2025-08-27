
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
	<link rel="stylesheet" href="${resourcePrefix}/css/New_MR.css" type="text/css" />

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
<div class="Layout01">

	<!--[Top]-->
	<jsp:include page="/WEB-INF/jsp/common/layout/includeFrontTop.jsp" />
	<!--[Top End]-->

	<!--[Content]-->
	<div class="Middle">

		<!--[Left]-->
		<div class="Main_left_n">

			<!--[최신낙찰정보 slide]-->
			<div class="Main_body01_div_n">
				<div id="successBidContainer" style="position: relative; float:left; top: 0px; left: 0px; width: 379px; height: 16px;">
					<div u="slides" style="cursor: move; position: absolute; left: 0px; top: 0px; width: 379px; height: 13px; overflow: hidden;">
					<c:choose>
						<c:when test="${!empty successBidList }">
									<c:forEach var="successBid" items="${successBidList }" varStatus="successBidStatus" >
										<c:if test="${successBid.companyName ne '부산평화건설(주)' and successBid.companyName ne '부산평화건설 주식회사'}">
										<div class="fl txt_pad2">
											<span class="pink"><mr:formatDate type="long" value="${successBid.openBidTime }" pattern="yyyy.MM.dd" default="-"/></span>
											<span class="white"><a href="/successbid/detail.do?number=${successBid.number }">${successBid.noticeName }</a></span>
											<span class="pink">${successBid.companyName }</span>
											<span class="pink"><fmt:formatNumber value="${successBid.resultPrice }" pattern="#,###" /></span>
											<span class="pink">
												<c:if test="${!empty successBid.confirmRateString }">
													${successBid.confirmRateString }%
												</c:if>
											</span>
										</div>
										</c:if>
									</c:forEach>
						</c:when>
						<c:otherwise>
							<div class="fl txt_pad2">
								<span class="white">최신낙찰 정보가 없습니다.</span>
							</div>
						</c:otherwise>
					</c:choose>
					</div>
				</div>
				<div class="fr main_more2_btn"><a href="/successbid.do"><img src="${resourcePrefix}/images/main/mr_body_topbtn.png" alt="더보기" /></a></div>
				<div class="clear"></div>
			</div>
			<!--[최신낙찰정보 end]-->

			<!--[Image & Search]-->
			<div class="Main_body02_div">

				<!--[Image]-->
				<div id="rollingBanner">
				
					<div id="rollingBannerContainer" style="position: relative; top: 0px; left: 0px; width: 606px; height: 197px; overflow: hidden; ">
					
						<div u="slides" style="cursor: move; position: absolute; left: 0px; top: 0px; width: 606px; height: 197px; overflow: hidden;">
							<div><img u="image" src="${resourcePrefix}/images/main/mr_main_img01.jpg" /></div>
							<div><img u="image" src="${resourcePrefix}/images/main/mr_main_img02.jpg" /></div>
							<div><img u="image" src="${resourcePrefix}/images/main/mr_main_img03.jpg" /></div>
						</div>
						
				        <!-- bullet navigator container -->
				        <div u="navigator" class="jssorb05" style="position: absolute; top:0px; left:20px;">
				            <!-- bullet navigator item prototype -->
				            <div u="prototype" style="position: absolute; width: 10px; height: 9px;"></div>
				        </div>
			        	<!-- Bullet Navigator Skin End -->
					
					</div>
				</div>
				<!--[Image end]-->

				<!--[Search]-->
				<div class="Main_bodysearch_div">

					<div class="fl">
						<form id="searchForm" method="get" >
							<div class="div_margin div_margin5">
								<select name="searchType">
									<option value="noticeName">공고명</option>
									<option value="noticeNumber">공고번호</option>
								</select>
								<input name="searchKeyword" type="text" style="width:270px;" />
							</div>
							<div class="div_margin">
								<select id="searchPage">
									<option value="/bidding.do">입찰정보</option>
									<option value="/successbid.do">낙찰정보</option>
								</select>
	
								<span style="margin-left:30px;">
									<input type="radio" name="searchDateType" id="searchDateType_0" value="1Y" />
									<label for="searchDateType_0">전체(최근1년)</label>
								</span>
								<span style="margin-left:30px;">
									<input type="radio" name="searchDateType" id="searchDateType_1" value="1W" checked />
									<label for="searchDateType_1">결과내검색</label>
								</span>
							</div>
						</form>
					</div>

					<div class="fl main_search_btn01">
						<a href="#" class="btn_go_search"><img src="${resourcePrefix}/images/common/mr_btn_search.gif" alt="검색" /></a>
					</div>
					<div class="clear"></div>

				</div>
				<!--[Search end]-->
			</div>
			<!--[Image & Search end]-->

			<!--[Notice]-->
			<div class="Main_body03_div">
				<div class="Main_body03_div01 main_more_btn fr">
					<a href="/front/board/noti.do"><img src="${resourcePrefix}/images/common/mr_btn_more.gif" alt="더보기" /></a>
				</div>

				<div class="Main_body03_div02 clear">
					<table width="100%">
						<caption>
							공지사항 목록
						</caption>

						<tbody>
							<c:choose>
								<c:when test="${!empty boardList }">
									<c:forEach var="board" items="${boardList }" varStatus="boardStatus">
										<tr>
											<td class="Main_notice_tit">
												<a href="/front/board/board_NotiView.do?no=${board.no }">
													<c:if test="${fn:length(board.subject)>37}">
														${fn:substring(board.subject,0,36)}..
													</c:if>
													<c:if test="${fn:length(board.subject)<=37}">
														${board.subject}
													</c:if>
												</a>
											</td>
											<td width="13%"><c:out value="${board.day}"/></td>
										</tr>
									</c:forEach>
								</c:when>
								<c:otherwise>
									<tr>
										<td class="Main_notice_tit" colspan="2" align="center">등록된 공지사항이 없습니다.</td>
									</tr>
								</c:otherwise>
							</c:choose>
						</tbody>
						
						

					</table>
				</div>
			</div>
			<!--[Notice end]-->

			<!--[bid info]-->
			<div class="Main_body04_div">
				<div class="Main_body03_div01 main_more_btn fr">
					<a href="/bidding.do"><img src="${resourcePrefix}/images/common/mr_btn_more2.gif" alt="더보기" /></a>
				</div>

				<div class="Main_body03_div02 clear">
					<table width="100%">
						<caption>
							최신입찰 정보 목록
						</caption>
						
						<colgroup>
							<col width="88%" />
							<col width="12%" />
						</colgroup>

						<tbody>
						<c:choose>
							<c:when test="${!empty biddingList }">
								<c:forEach var="bidding" items="${biddingList }" varStatus="biddingStatus" >
									<tr>
										<td class="tit_hig">
											<!-- 공고 아이콘 -->
											<mr:noticeIcon contractMethod="${bidding.contractMethod }"
															noticeType="${bidding.noticeType }"
															bidType="${bidding.bidType }"
															explainLimit="${bidding.explainLimit }"
															coWorkAccept="${bidding.coWorkAccept }"
															coWorkAcceptClose="${bidding.coWorkAcceptClose }"/>
											<a href="/bidding/detail.do?number=${bidding.number }">[나라장터] ${bidding.noticeName }</a></td>
										<td width="10%"><mr:formatDate type="long" value="${bidding.inputTime }" pattern="yyyy.MM.dd" default="-"/></td>
									</tr>
								</c:forEach>
							</c:when>
							<c:otherwise>
								<tr>
									<td class="tit_hig" colspan="2">최신입찰 정보가 없습니다.</td>
								</tr>
							</c:otherwise>
						</c:choose>
						</tbody>

					</table>
				</div>
			</div>
			<!--[bid info end]-->

			<!--[quick menu]-->
			<div class="Main_body05_div">
				<table width="100%">

					<tbody>
						<tr>
							<td class="main_quick_btn" align="center">
								<a href="/front/addition/qualification_01.do"><img src="${resourcePrefix}/images/main/mr_btn_body01.gif" alt="적격심사표" /></a>
							</td>
							<td align="center" width="1%"><img src="${resourcePrefix}/images/main/mr_dotline2.gif" align="absmiddle" /></td>
							<td class="main_quick_btn" align="center">
								<a href="/front/addition/category_01.do"><img src="${resourcePrefix}/images/main/mr_btn_body02.gif" alt="경영상태 비율표" /></a>
							</td>
							<td align="center" width="1%"><img src="${resourcePrefix}/images/main/mr_dotline2.gif" align="absmiddle" /></td>
							<td class="main_quick_btn" align="center">
								<a href="/front/addition/g2bEnter_01.do"><img src="${resourcePrefix}/images/main/mr_btn_body03.gif" alt="비회원조달청정보등록" /></a>
							</td>
							<td align="center" width="1%"><img src="${resourcePrefix}/images/main/mr_dotline2.gif" align="absmiddle" /></td>
							<td class="main_quick_btn" align="center">
								<a href="/front/addition/certificate.do"><img src="${resourcePrefix}/images/main/mr_btn_body04.gif" alt="조달청인증서등록방법" /></a>
							</td>
						</tr>
					</tbody>

				</table>
			</div>
			<!--[quick menu info end]-->

		</div>
		<!--[Left end]-->

		<!--[Body]-->
		<div class="Main_body_n">
			<c:choose>
				<c:when test="${!isFrontLogin }">
				<!--[Login]-->
				<div class="Main_login_div">
					<div class="Main_login_box01">
						<form name="loginForm" id="loginForm" method="post" action="/loginAction.do" >
							<div class="Main_login_box02">
								<div class="fb deepgray div_margin3">
									<span class="div_margin4">아이디</span>
									<span><input name="j_username" id="j_username" type="text" style="width:180px; height:15px; border:#666666 solid 1px;" /></span>
								</div>
								<div class="fb deepgray">
									<span>비밀번호</span>
									<span><input name="j_password" id="j_password" type="password" style="width:180px; height:15px; border:#666666 solid 1px;" /></span>
								</div>
							</div>
						</form>
						
						<div class="Main_login_box03 Main_login_btn">
							<a href="#" class="btn_login"><img src="${resourcePrefix}/images/common/mr_btn_login.gif" alt="로그인" /></a>
						</div>
						<div class="Main_login_box04 clear">
							<span class="deepgray fon_siz"><input name="idSaveCheck" id="idSaveCheck" type="checkbox" value="" /> 아이디·비밀번호 저장</span>
							<span class="deepgray2 fon_siz">ㅣ</span>
							<span class="deepgray fon_siz"><a href="/join/intro.do">회원가입</a></span>
							<span class="deepgray2 fon_siz">ㅣ</span>
							<span class="deepgray fon_siz"><a href="/findId.do">아이디·비밀번호 찾기</a></span>
						</div>
					</div>
				</div>
				<!--[Login end]-->
	
				</c:when>
				<c:otherwise>					
					<!-- /* 포인트 부분추가 시작 */ -->

					<!--[Login 로그인 후 정보]
					<div class="Main_login_div02">
						<div class="Main_login_box01_1">
							<div class="Main_login_box01_2 div_margin6">
								<span class="blue2 fb">${frontUser.mpCName }(${frontUser.mpId })</span> 님 환영합니다.
							</div>
							<div class="Main_login_box01_3 div_margin6">
								회원님의 낙찰을 기원 합니다!
							</div>
							<div class="Main_login_box01_4 div_margin6">
								<span class="fon_siz"><a href="/mypage/myinfo.do">회원정보수정</a></span>
								<span class="fon_siz">ㅣ</span>
								<span class="fon_siz"><a href="/logout.do">로그아웃</a></span>
							</div>
		
						</div>
					</div>
					-->
					<!--[Login end]-->

					<!--[Login 로그인 후 정보]-->
					<div class="Main_login_div02_new" style="font: 12px Dotum,'돋움', tahoma,sans-serif,arial,verdana;">
						<div class="Main_login_box01_1_new">
							<div class="Main_login_box01_2 div_margin6" style="margin-top:5px">
								<c:set var="userStr" value="${frontUser.mpCName }(${frontUser.mpId })"/>
								<span class="blue2 fb" title="${userStr}">${fn:substring(userStr,0,15)}<c:if test="${fn:length(userStr)>15}">...</c:if></span> 님 환영합니다.
							</div>                            
                            <div class="Main_login_box01_3 div_margin6">
								회원님의 낙찰을 기원 합니다!
							</div>
							<div class="Main_login_box01_4" style="margin-bottom:2px;">
								<span class="fon_siz"><a href="/mypage/myinfo.do">회원정보수정</a></span>
								<span class="fon_siz">ㅣ</span>
								<span class="fon_siz"><a href="/logout.do">로그아웃</a>
								<c:if test="${frontUser.serverSeq eq '4'}">
								<p>유료사용기간:${frontUser.mpPayStartDt}~${frontUser.mpPayEndDt}</p>
								</c:if>
								</span>
							</div>
							<div class="Main_login_box01_5" style="float:left">
								<span class="fon_siz" style="color:blue;">누적 ${empty pointInfo.tmi_tpoint ? '0':pointInfo.tmi_tpoint} P</span>
								<span class="fon_siz">ㅣ</span>
								<span class="fon_siz" style="color:red;">현재 ${empty pointInfo.tmi_point ? '0':pointInfo.tmi_point} P</span>
							</div>
							<div style="float:left">
								<button class="button orange small" onclick="javascript:fn_send_List();">사용</button>
								<button class="button rosy small" onclick="javascript:fn_point_List();">조회</button>
								<%-- 
								<button class="button orange small" onclick="javascript:fn_send_pointpage();">구사용</button>
								<button class="button rosy small" onclick="javascript:fn_point_listpage();">구조회</button>
								--%>
							</div>  
                            <form name="p_frm" id="p_frm" method="post" action="">
                                <input type="hidden" name="lid" id="lid" value="${frontUser.mpId }" />
                            </form>
                            <%--
                            <div style="clear:both;margin:0px;padding:0px;">
                                <iframe src="http://www.mrbid1.com/point/index?lid=${frontUser.mpId }" frameborder='no' scrolling='no' marginwidth='0' marginheight='0' width='285' height='23' style="position:relative;z-index:0"></iframe>
                            </div>
                             --%>
						</div>
					</div>
					<!--[Login end]-->

					<!-- /* 포인트 부분추가 끝 */ -->

				</c:otherwise>
			</c:choose>

			<!--[Left Content]-->
			<div class="Main_left01_div">
				<table width="100%" class="main_left01">

					<tbody>
						<tr>
							<td class="main_left_btn01">
								<a href="/analysis/competitor.do"><img src="${resourcePrefix}/images/main/mr_btn_left01_n.gif" alt="경쟁사투찰분석" /></a>
							</td>
							<td class="main_left_btn01">
								<a href="/analysis/ranking.do"><img src="${resourcePrefix}/images/main/mr_btn_left02_n.gif" alt="1순위업체투찰분석" /></a>
							</td>
						</tr>
						<tr>
							<td class="main_left_btn01">
								<a href="/analysis/organ.do"><img src="${resourcePrefix}/images/main/mr_btn_left03_n.gif" alt="발주처낙찰분석" /></a>
							</td>
							<td class="main_left_btn01">
								<a href="/analysis/myBidding.do"><img src="${resourcePrefix}/images/main/mr_btn_left04_n.gif" alt="나의투찰분석" /></a>
							</td>
						</tr>
					</tbody>

				</table>

				<table width="100%" class="main_left01">

					<tbody>
						<tr>
							<td class="main_left_btn02 tbd" width="123">
								<a href="http://ezh.kr/mr5548/" target="_blank"><img src="${resourcePrefix}/images/main/mr_btn_left05_n.gif" alt="PC원격 지원요청" /></a>
							</td>
							<td class="main_left_btn02 tbd" width="123">
								<a href="/front/board/faq.do"><img src="${resourcePrefix}/images/main/mr_btn_left06_n.gif" alt="자주하는질문" /></a>
							</td>
							<td class="main_left_btn02" width="123">
								<a href="/front/board/boardChargeCU.do"><img src="${resourcePrefix}/images/main/mr_btn_left07_n.gif" alt="이용안내" /></a>
							</td>
						</tr>
					</tbody>

				</table>

				<!--[고객지원센터]-->
				<div class="Main_left02_div_n"></div>
				<!--[고객지원센터 end]-->

				<table width="100%" class="main_left01">

					<tbody>
						<tr>
							<td rowspan="2">
								<!--[배너롤링 및 해당페이지 링크]-->
								<div id="bannerContainer" style="position: relative; top: 0px; left: 0px; width: 185px; height: 63px;">
									<div u="slides" style="cursor: move; position: absolute; left: 0px; top: 0px; width: 185px; height: 63px; overflow: hidden;">
										<div><a href="/front/intro/infomation_01.do"><img u="image" src="${resourcePrefix}/images/main/mr_banner_left0102.gif" alt="회원사 미래를 책임질만한 경력" /></a></div>
										<div><a href="/front/intro/infomation_02.do"><img u="image" src="${resourcePrefix}/images/main/mr_banner_left01.gif" alt="미래입찰의 분석시스템" /></a></div>
										<div><a href="/front/intro/infomation_03.do"><img u="image" src="${resourcePrefix}/images/main/mr_banner_left0103.gif" alt="미래입찰과 365일 함께해야할 일정" /></a></div>
									</div>
								</div>
							</td>
							<td>
								<span style="cursor:pointer;" onmouseover="popup('on')" onmouseout="popup('off')"><img src="${resourcePrefix}/images/main/mr_banner_left02.gif" alt="벤처기업인증서" /></span>
								<div class="Main_in_div01_n">
									<div id="view" class="Main_mark_View">
										<img src="${resourcePrefix}/images/main/mr_kibo_mark_view.gif" alt="벤처기업인증서" />
									</div>
								</div>
							</td>
						</tr>
						<tr>
							<td>
								<span style="cursor:pointer;" onmouseover="popup('on_add')" onmouseout="popup('off_add')"><img src="${resourcePrefix}/images/main/mr_banner_left03.gif" alt="이노비즈인증서" /></span>
								<div class="Main_in_div02_n">
									<div id="view2" class="Main_mark_View">
										<img src="${resourcePrefix}/images/main/mr_innobiz.gif" alt="이노비즈인증서" />
									</div>
								</div>
							</td>
						</tr>
						<tr>
							<td>
								<!--[기업광고 팝업 / 참조:기업광고-팝업.html]-->
								<a href="#" class="btn_mrbid_corporate_advertisement_popup"><img src="${resourcePrefix}/images/main/mr_banner_left04.gif" alt="미래입찰기업광고" /></a>
							</td>
							<td>
								<a href="http://www.signkorea.com/service/mrbid1.htm" target="_blank"><img src="${resourcePrefix}/images/main/mr_banner_left06.gif" alt="공인인증서 20%할인" /></a>
							</td>
						</tr>
						<tr>
							<td>
								<a href="/front/addition/kiscon_01.do"><img src="${resourcePrefix}/images/main/mr_banner_left05.gif" alt="키스콘신고" /></a>
							</td>
							<td>
								<a href="http://aff.g2brating.co.kr/affiliate/affs_index.do?param=mrbid1" target="_blank"><img src="${resourcePrefix}/images/main/mr_banner_left07.gif" alt="기업신용평가 신청 10%할인" /></a>
							</td>
						</tr>
					</tbody>

				</table>

				<div class="Main_left0201_div_n"></div>

				<div class="Main_left03_div">
					<div class="Main_left_down01_n">
						<span><a href="http://www.mrbid1.co.kr/down/AdbeRdr80_ko_KR.exe"><img src="${resourcePrefix}/images/main/mr_down_left01_n.gif" alt="아크로벳" /></a></span>
						<span><img src="${resourcePrefix}/images/main/mr_dotline.gif" /></span>
						<span><a href="http://www.mrbid1.co.kr/down/PowerPointViewer.exe"><img src="${resourcePrefix}/images/main/mr_down_left02_n.gif" alt="파워포인트" /></a></span>
						<span><img src="${resourcePrefix}/images/main/mr_dotline.gif" /></span>
						<span><a href="http://www.mrbid1.co.kr/down/office2003-KB918425-FullFile-KOR.exe"><img src="${resourcePrefix}/images/main/mr_down_left03_n.gif" alt="엑셀" /></a></span>
						<span><img src="${resourcePrefix}/images/main/mr_dotline.gif" /></span>
						<span><a href="http://www.mrbid1.co.kr/down/wdviewer-e.exe"><img src="${resourcePrefix}/images/main/mr_down_left04_n.gif" alt="MS워드" /></a></span>
						<span><img src="${resourcePrefix}/images/main/mr_dotline.gif" /></span>
						<span><a href="http://www.mrbid1.co.kr/down/HwpViewer2007.exe"><img src="${resourcePrefix}/images/main/mr_down_left05_n.gif" alt="한글" /></a></span>
					</div>

					<div class="Main_left_down02_n">
						<%-- <a href="http://www.anselm.co.kr" target="_blank"><img src="${resourcePrefix}/images/main/mr_banner_left09.gif" alt="홈페이지 제작, 그룹웨어, 인사시스템, 정보제공 시스템 및 각종 솔루션 제공 (주)안셈" /></a> --%>
					</div>
				</div>
			</div>
			<!--[Left Content end]-->

		</div>
		<!--[Body end]-->

		<div class="clear"></div>
	</div>
	<!--[Content End]-->

	<!--[Banner]-->
	<div class="Main_banner">
		<div class="Main_banner_div01_n">

			<div id="Main_banner01" class="Main_banner01" style="position: relative; top: 0px; left: 0px; width: 1000px; height: 48px; overflow: hidden;">
			
		        <div u="slides" style="cursor: move; position: absolute; left: 0px; top: 0px; width: 950px; height: 48px; overflow: hidden;">
					<div><a href="http://www.g2b.go.kr/" target="_blank"><img u="image" src="${resourcePrefix}/images/main/mr_main_banner01.gif" /></a></div>
					<div><a href="http://www.c-market.net/" target="_blank"><img u="image" src="${resourcePrefix}/images/main/mr_main_banner02.gif" /></a></div>
					<div><a href="http://ebid.kra.co.kr/" target="_blank"><img u="image" src="${resourcePrefix}/images/main/mr_main_banner03.gif" /></a></div>
					<div><a href="http://ebid.lx.or.kr/" target="_blank"><img u="image" src="${resourcePrefix}/images/main/mr_main_banner04.gif" /></a></div>
					<div><a href="http://ebid.lh.or.kr/" target="_blank"><img u="image" src="${resourcePrefix}/images/main/mr_main_banner05.gif" /></a></div>
					<div><a href="http://www.d2b.go.kr/" target="_blank"><img u="image" src="${resourcePrefix}/images/main/mr_main_banner06.gif" /></a></div>
					<div><a href="http://www.pps.go.kr/" target="_blank"><img u="image" src="${resourcePrefix}/images/main/mr_main_banner07.gif" /></a></div>
					<div><a href="http://bid.kogas.or.kr/" target="_blank"><img u="image" src="${resourcePrefix}/images/main/mr_main_banner08.gif" /></a></div>
					<div><a href="http://ebid.ex.co.kr/" target="_blank"><img u="image" src="${resourcePrefix}/images/main/mr_main_banner09.gif" /></a></div>
					<div><a href="http://ebiz.khnp.co.kr/" target="_blank"><img u="image" src="${resourcePrefix}/images/main/mr_main_banner010.gif" /></a></div>
					<div><a href="http://www.kwater.or.kr/" target="_blank"><img u="image" src="${resourcePrefix}/images/main/mr_main_banner011.gif" /></a></div>
					<div><a href="http://srm.kepco.net/" target="_blank"><img u="image" src="${resourcePrefix}/images/main/mr_main_banner012.gif" /></a></div>
					<div><a href="http://ebid.korail.com/" target="_blank"><img u="image" src="${resourcePrefix}/images/main/mr_main_banner013.gif" /></a></div>
					<div><a href="http://ebid.krnetwork.or.kr/" target="_blank"><img u="image" src="${resourcePrefix}/images/main/mr_main_banner014.gif" /></a></div>
					<div><a href="https://www.power-ec.com/" target="_blank"><img u="image" src="${resourcePrefix}/images/main/mr_main_banner015.gif" /></a></div>
					<div><a href="http://silkroad.kt.co.kr/" target="_blank"><img u="image" src="${resourcePrefix}/images/main/mr_main_banner016.gif" /></a></div>
					<div><a href="http://www.cgbest.co.kr/" target="_blank"><img u="image" src="${resourcePrefix}/images/main/mr_main_banner017.gif" /></a></div>
					<div><a href="http://www.molit.go.kr/" target="_blank"><img u="image" src="${resourcePrefix}/images/main/mr_main_banner018.gif" /></a></div>
					<div><a href="http://www.elec.or.kr/" target="_blank"><img u="image" src="${resourcePrefix}/images/main/mr_main_banner019.gif" /></a></div>
					<div><a href="http://www.cak.or.kr/" target="_blank"><img u="image" src="${resourcePrefix}/images/main/mr_main_banner020.gif" /></a></div>
					<div><a href="http://www.kira.or.kr/" target="_blank"><img u="image" src="${resourcePrefix}/images/main/mr_main_banner021.gif" /></a></div>
					<div><a href="http://www.kmcca.or.kr/" target="_blank"><img u="image" src="${resourcePrefix}/images/main/mr_main_banner022.gif" /></a></div>
					<div><a href="http://www.fma.or.kr/" target="_blank"><img u="image" src="${resourcePrefix}/images/main/mr_main_banner023.gif" /></a></div>
					<div><a href="http://www.kosca.or.kr/" target="_blank"><img u="image" src="${resourcePrefix}/images/main/mr_main_banner024.gif" /></a></div>
					<div><a href="http://www.efc.co.kr/" target="_blank"><img u="image" src="${resourcePrefix}/images/main/mr_main_banner025.gif" /></a></div>
					<div><a href="http://www.kenca.or.kr/" target="_blank"><img u="image" src="${resourcePrefix}/images/main/mr_main_banner026.gif" /></a></div>
					<div><a href="http://www.ecfc.co.kr/" target="_blank"><img u="image" src="${resourcePrefix}/images/main/mr_main_banner027.gif" /></a></div>
					<div><a href="http://www.arex.or.kr/" target="_blank"><img u="image" src="${resourcePrefix}/images/main/mr_main_banner028.gif" /></a></div>
					<div><a href="http://www.kscfc.co.kr/" target="_blank"><img u="image" src="${resourcePrefix}/images/main/mr_main_banner029.gif" /></a></div>
					<div><a href="http://www.kocea.or.kr/" target="_blank"><img u="image" src="${resourcePrefix}/images/main/mr_main_banner030.gif" /></a></div>
					<div><a href="http://www.kfsa.or.kr/" target="_blank"><img u="image" src="${resourcePrefix}/images/main/mr_main_banner031.gif" /></a></div>
					<div><a href="http://www.sw.or.kr/" target="_blank"><img u="image" src="${resourcePrefix}/images/main/mr_main_banner032.gif" /></a></div>
		        </div>
			</div>
		</div>
	</div>
	<!--[Banner end]-->

	<!--[Copyright]-->
	<jsp:include page="/WEB-INF/jsp/common/layout/includeFrontFooter.jsp" />
	<!--[Copyright end]-->
	
</div>

<%--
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
	<!-- </div>   -->

</div>
 --%>
 <%--
<div id="dialog2" style="display:none;background-color: #FFFFFF;overflow: hidden">
	<div>
	<img src="/resources/front/images/event/cm20000215.jpg" width="533px" height="246px"/>
	</div>
	<!-- <div style="height:600px;text-align:left;">-->
	<jsp:useBean id="toDay" class="java.util.Date" />
    <fmt:formatDate var="toDayStr" value="${toDay}" pattern="yyyy-MM-dd" />
		<div style="padding:5px;font:bold 20px tahoma;height:300px;text-align:left;overflow: auto">
			<table width="100%" class="table010">
			<tr style="background-color:#F7F7ED;text-align:center"><th scope="col">경품</th><th scope="col">회원사</th></tr>
			<tr>
			<td>30만원 백화점상품권</td>
			<td>(주)인우***</td>
			</tr>
			<tr>
			<td>30만원 백화점상품권</td>
			<td>정원***</td>
			</tr>
			<tr>
			<td>20만원 백화점상품권</td>
			<td>세기***</td>
			</tr>
			<tr>
			<td>20만원 백화점상품권</td>
			<td>(주)조은***</td>
			</tr>
			<tr>
			<td>10만원 백화점상품권</td>
			<td>삼영***</td>
			</tr>
			<tr>
			<td>10만원 백화점상품권</td>
			<td>(주)신세***</td>
			</tr>
			<tr>
			<td>10만원 백화점상품권</td>
			<td>영일***</td>
			</tr>
			<tr>
			<td>자이글</td>
			<td>신동***</td>
			</tr>
			<tr>
			<td>자이글</td>
			<td>(주)현성***</td>
			</tr>
			<tr>
			<td>자이글</td>
			<td>제이***</td>
			</tr>
			<tr>
			<td>커피머신기</td>
			<td>백두***</td>
			</tr>
			<tr>
			<td>커피머신기</td>
			<td>(주)다산***</td>
			</tr>
			<c:forEach items="${eventPointInfo}" var="result" varStatus="status">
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
			    <dd style="font-size:11px">- 2016.6.1(수) 부터 담당자 통화후 순차적 배송할 예정입니다</dd>
			    <dt style="margin-top:15px;font-size:13px">이벤트문의</dt>
			    <dd style="font-size:11px">- 담당자: 임유정대리 (031)418-5717 , 박소희주임(031)484-8878</dd>
			  </dl> 
			  <p style="margin-top:15px;font-size:11px;text-align:right"><a href="javascript:kill_event();">오늘그만보기</a></p>
			</div>
		</div>
	<!-- </div>   -->

</div>
 --%>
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
    var rollingBanner = new $JssorSlider$("rollingBannerContainer", {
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
    });
	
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
        $SlideWidth: 115,
        $SlideHeight: 45,
        $SlideSpacing: 5,
        $DisplayPieces: 8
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