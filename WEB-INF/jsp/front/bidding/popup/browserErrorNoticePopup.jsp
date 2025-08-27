<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/WEB-INF/jsp/common/layout/includeCommon.jsp" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
	<jsp:include page="/WEB-INF/jsp/common/layout/includeFrontHead.jsp" />
	<link rel="stylesheet" href="/resources/front/css/Popup_MR.css" type="text/css" />
</head>

<body>

<div class="mr_common_popup new_popup">

	<div class="mr_common_popupcont popup_cont">

		<!--[타이틀]-->
		<div class="mr_popuptitle p_tit">투찰오류시 해결방법 : 브라우저 버전안내</div>
		<!--[타이틀 end]-->

<script type="text/javascript">
function click_item2(id)
{
    document.getElementById("tabs04_01").style.display = 'none';
    document.getElementById("tabs04_02").style.display = 'none';
	document.getElementById("tabs04_03").style.display = 'none';
    document.getElementById("tabs04_0"+id).style.display = 'block';        

    document.getElementById("Image01").src = '${resourcePrefix}/images/common/mr_tab_sum01_off.gif';
    document.getElementById("Image02").src = '${resourcePrefix}/images/common/mr_tab_sum02_off.gif';
	document.getElementById("Image03").src = '${resourcePrefix}/images/common/mr_tab_sum03_off.gif';
    if (id == '4') id = '1';
    document.getElementById("Image0"+id).src = '${resourcePrefix}/images/common/mr_tab_sum0'+id+'_on.gif';
}
</script>

		<!--[텝메뉴]-->
		<div class="tabs04 tab">
			<a href="javascript:click_item2('1');"><img src="${resourcePrefix}/images/common/mr_tab_sum01_on.gif" name="Image01" id="Image01" /></a>
			<a href="javascript:click_item2('2');"><img src="${resourcePrefix}/images/common/mr_tab_sum02_off.gif" name="Image02" id="Image02" /></a>
			<a href="javascript:click_item2('3');"><img src="${resourcePrefix}/images/common/mr_tab_sum03_off.gif" name="Image03" id="Image03" /></a>
		</div>
		<!--[텝메뉴 end]-->


		<!--[브라우저 버전확인]-->
		<div id='tabs04_01' style='display:block;' class="popup_box">
			<div class="content_ico_div5 s_tit">브라우저 버전 안내</div>

			<!-- <div class="div_margin13 contentbox_div05_02 fb">
				1. 브라우저 상단 메뉴 도움말 클릭
			</div> -->
			<div class="p_txt"><strong>1</strong> 브라우저 상단 메뉴 도움말 클릭</div>

			<!-- <div class="txt_pad4 div_margin13 div_margin11"> -->
			<div class="p_img">
				<img src="${resourcePrefix}/images/04mybidroom/guide/topmenu01.gif" />
			</div>

			<br /><!-- <br /> -->

			<!-- <div class="div_margin13 contentbox_div05_02 fb">
				2. Internet Explorer 정보 클릭
			</div> -->
			<div class="p_txt"><strong>2</strong> Internet Explorer 정보 클릭</div>

			<!-- <div class="txt_pad4 div_margin13 div_margin11"> -->
			<div class="p_img">
				<img src="${resourcePrefix}/images/04mybidroom/guide/menu01_02.gif" />
			</div><br />

			<!-- <div class="div_margin13 fb">
				☞ Internet Explorer 6인 경우
			</div> -->
			<div class="p_txt">▶ Internet Explorer 6인 경우</div>

			<!-- <div class="txt_pad4 div_margin13 div_margin11"> -->
			<div class="p_img">
				<img src="${resourcePrefix}/images/04mybidroom/guide/explorer_version.gif" />
			</div><br />

			<!-- <div class="div_margin13 fb">
				☞ Internet Explorer 7인 경우
			</div> -->
			<div class="p_txt">▶ Internet Explorer 7인 경우</div>

			<!-- <div class="txt_pad4 div_margin13 div_margin11"> -->
			<div class="p_img">
				<img src="${resourcePrefix}/images/04mybidroom/guide/explorer_version7.gif" />
			</div>
		</div>
		<!--[브라우저 버전확인 end]-->

		<!--[Explorer6인경우 투찰오류해결방법]-->
		<div id='tabs04_02' style='display:none;' class="popup_box">
			<div class="content_ico_div5 s_tit">브라우저 설정 오류 해결 방법(Explorer 6)</div>

			<!-- <div class="div_margin13 contentbox_div05_02 fb">
				1-1. 브라우저 상단 메뉴에서 도구 메뉴를 클릭
			</div> -->
			<div class="p_txt"><strong>1-1</strong> 브라우저 상단 메뉴에서 도구 메뉴를 클릭</div>

			<!-- <div class="txt_pad4 div_margin13 div_margin11"> -->
			<div class="p_img">
				<img src="${resourcePrefix}/images/04mybidroom/guide/topmenu02.gif" />
			</div>

			<br /><!-- <br /> -->

			<!-- <div class="div_margin13 contentbox_div05_02 fb">
				1-2. 인터넷옵션 클릭
			</div> -->
			<div class="p_txt"><strong>1-2</strong> 인터넷옵션 클릭</div>

			<%-- <div class="txt_pad4 div_margin13 div_margin11"> --%>
			<div class="p_img">
				<img src="${resourcePrefix}/images/04mybidroom/guide/menu02_02.gif" />
			</div>
			

			<br /><!-- <br /> -->

			<!-- <div class="div_margin13 contentbox_div05_02 fb">
				2-1. 인터넷옵션창 상단 일반 탭메뉴에서 쿠키삭제 버튼 클릭하여 쿠키 삭제
			</div> -->
			<div class="p_txt"><strong>2-1</strong> 인터넷옵션창 상단 일반 탭메뉴에서 쿠키삭제 버튼 클릭하여 쿠키 삭제</div>

			<!-- <div class="txt_pad4 div_margin13 div_margin11"> -->
			<div class="p_img">
				<img src="${resourcePrefix}/images/04mybidroom/guide/option01_01.gif" />
			</div>
			<!-- <div class="txt_pad4 div_margin13 div_margin11"> -->
			<div class="p_img">
				<img src="${resourcePrefix}/images/04mybidroom/guide/option01_01_2.gif" />
			</div>

			<br /><!-- <br /> -->

			<!-- <div class="div_margin13 contentbox_div05_02 fb">
				2-2. 파일삭제 버튼 클릭
			</div> -->
			<div class="p_txt"><strong>2-2</strong> 파일삭제 버튼 클릭</div>

			<!-- <div class="txt_pad4 div_margin13 div_margin11"> -->
			<div class="p_img">
				<img src="${resourcePrefix}/images/04mybidroom/guide/option01_02.gif" />
			</div>

			<!-- <div class="div_margin13 fb">
				☞ 오프라인 항목을 모두 삭제 체크하고 확인
			</div> -->
			<div class="p_txt">▶ 오프라인 항목을 모두 삭제 체크하고 확인</div>

			<!-- <div class="txt_pad4 div_margin13 div_margin11"> -->
			<div class="p_img">
				<img src="${resourcePrefix}/images/04mybidroom/guide/option01_02_2.gif" />
			</div>

			<br /><!-- <br /> -->

			<!-- <div class="div_margin13 contentbox_div05_02 fb">
				3-1. 인터넷옵션창 상단 고급 탭메뉴를 클릭하여 URL을 항상 UTF-8로 보냄(다시 시작해야 함) 항목에 체크를 하지 않는다.
			</div> -->
			<div class="p_txt"><strong>3-1</strong> 인터넷옵션창 상단 고급 탭메뉴를 클릭하여 URL을 항상 UTF-8로 보냄(다시 시작해야 함) 항목에 체크를 하지 않는다.</div>

			<!-- <div class="txt_pad4 div_margin13 div_margin11"> -->
			<div class="p_img">
				<img src="${resourcePrefix}/images/04mybidroom/guide/option02.gif" />
			</div>

			<br /><!-- <br /> -->

			<!-- <div class="div_margin13 contentbox_div05_02 fb">
				4-1. 인터넷옵션창 상단 개인정보 탭메뉴를 클릭하여 고급버튼을 클릭.
			</div> -->
			<div class="p_txt"><strong>4-1</strong> 인터넷옵션창 상단 개인정보 탭메뉴를 클릭하여 고급버튼을 클릭.</div>

			<!-- <div class="txt_pad4 div_margin13 div_margin11"> -->
			<div class="p_img">
				<img src="${resourcePrefix}/images/04mybidroom/guide/option03.gif" />
			</div>

			<br /><!-- <br /> -->

			<!-- <div class="div_margin13 contentbox_div05_02 fb">
				4-2. 자동 쿠키 처리 덮어쓰기에 체크.
			</div> -->
			<div class="p_txt"><strong>4-2</strong> 자동 쿠키 처리 덮어쓰기에 체크.</div>

			<div class="div_margin13" style="line-height:18px;">
				&nbsp;&nbsp;&nbsp;제1사 쿠키 - 적용 선택.<br />
				&nbsp;&nbsp;&nbsp;제3사 쿠키 - 적용선택.<br />
				&nbsp;&nbsp;&nbsp;항상 세션에 쿠키 허용 체크.
			</div>

			<!-- <div class="txt_pad4 div_margin13 div_margin11"> -->
			<div class="p_img">
				<img src="${resourcePrefix}/images/04mybidroom/guide/option03_02.gif" />
			</div>

			<br /><!-- <br /> -->

			<!-- <div class="div_margin13 contentbox_div05_02 fb">
				5-1. 인터넷옵션창 상단 보안 탭메뉴를 클릭하여 신뢰할수 있는 사이트를 선택.<br />
				중앙 우측에 있는 사이트 버튼을 클릭
			</div> -->
			<div class="p_txt"><strong>5-1</strong> 인터넷옵션창 상단 보안 탭메뉴를 클릭하여 신뢰할수 있는 사이트를 선택.<br />중앙 우측에 있는 사이트 버튼을 클릭</div>

			<!-- <div class="txt_pad4 div_margin13 div_margin11"> -->
			<div class="p_img">
				<img src="${resourcePrefix}/images/04mybidroom/guide/option04.gif" />
			</div>

			<br /><!-- <br /> -->

			<!-- <div class="div_margin13 contentbox_div05_02 fb">
				5-2. 홈페이지 주소를 기입하고 추가 버튼을 클릭하여 등록(발주처 사이트도 등록)<br />
				※ 하단 이 영역에 있는 모든 사이트에 대해 서버 확인(https:) 항목에 체크하지 않는다.
			</div> -->
			<div class="p_txt"><strong>5-2</strong> 홈페이지 주소를 기입하고 추가 버튼을 클릭하여 등록(발주처 사이트도 등록)<br />※ 하단 이 영역에 있는 모든 사이트에 대해 서버 확인(https:) 항목에 체크하지 않는다.</div>

			<div class="div_margin13" style="line-height:18px;">
				&nbsp;&nbsp;&nbsp;① 홈페이지 주소 등록
			</div>

			<!-- <div class="txt_pad4 div_margin13 div_margin11"> -->
			<div class="p_img">
				<img src="${resourcePrefix}/images/04mybidroom/guide/option04_kordic.gif" />
			</div>

			<div class="div_margin13" style="line-height:18px;">
				&nbsp;&nbsp;&nbsp;② 발주처 홈페이지 주소 등록
			</div>

			<!-- <div class="txt_pad4 div_margin13 div_margin11"> -->
			<div class="p_img">
				<img src="${resourcePrefix}/images/04mybidroom/guide/option04_g2b.gif" />
			</div>

			<br /><!-- <br /> -->

			<!-- <div class="div_margin13 contentbox_div05_02 fb">
				5-3. 사용자 지정 수준 버튼 클릭
			</div> -->
			<div class="p_txt"><strong>5-3</strong> 사용자 지정 수준 버튼 클릭</div>

			<!-- <div class="txt_pad4 div_margin13 div_margin11"> -->
			<div class="p_img">
				<img src="${resourcePrefix}/images/04mybidroom/guide/option04_01.gif" />
			</div>

			<br /><br />

			<!-- <div class="div_margin13 contentbox_div05_02 fb">
				5-4. 보안 설정 항목 중 다른 도메인 간의 하위 프레임 탐색 - 사용.<br />
				도메인 간의 데이터 소스 액세스 - 사용을 선택<br />
				확인 버튼을 클릭하여 설정을 저장
			</div> -->
			<div class="p_txt"><strong>5-4</strong> 보안 설정 항목 중 다른 도메인 간의 하위 프레임 탐색 - 사용.<br />도메인 간의 데이터 소스 액세스 - 사용을 선택<br />확인 버튼을 클릭하여 설정을 저장</div>

			<!-- <div class="txt_pad4 div_margin13 div_margin11"> -->
			<div class="p_img">
				<img src="${resourcePrefix}/images/04mybidroom/guide/option04_03.gif" />
			</div>

			<div class="div_margin13 fb" style="line-height:18px;">
				&nbsp;&nbsp;&nbsp;※ 설정 세부 항목
			</div>

			<!-- <div class="txt_pad4 div_margin13 div_margin11"> -->
			<div class="p_img">
				<img src="${resourcePrefix}/images/04mybidroom/guide/explorer6_option2.gif" />
			</div>

			<br /><!-- <br /> -->

			<!-- <div class="div_margin13 contentbox_div05_02 fb">
				6. 확인 버튼을 클릭하여 변경한 설정을 적용하고 열려있는 인터넷창을 모두 닫는다.
			</div> -->
			<div class="p_txt"><strong>6</strong> 확인 버튼을 클릭하여 변경한 설정을 적용하고 열려있는 인터넷창을 모두 닫는다.</div>
		</div>
		<!--[Explorer6인경우 투찰오류해결방법 end]-->

		<!--[Explorer7인경우 투찰오류해결방법]-->
		<div id='tabs04_03' style='display:none;' class="popup_box">
			<div class="content_ico_div5 s_tit">
				브라우저 설정 오류 해결 방법(Explorer 7)
			</div>

			<!-- <div class="div_margin13 contentbox_div05_02 fb">
				1-1. 브라우저 상단 메뉴에서 도구 메뉴를 클릭
			</div> -->
			<div class="p_txt"><strong>1-1</strong> 브라우저 상단 메뉴에서 도구 메뉴를 클릭</div>

			<!-- <div class="fl txt_pad4 div_margin13 div_margin11"> -->
			<div class="fl p_img">
				<img src="${resourcePrefix}/images/04mybidroom/guide/topmenu02.gif" />
			</div>
			<!-- <div class="fl txt_pad4 div_margin13 div_margin11"> -->
			<div class="fl p_img">
				또는
			</div>
			<!-- <div class="fl txt_pad4 div_margin13 div_margin11"> -->
			<div class="fl p_img">
				<img src="${resourcePrefix}/images/04mybidroom/guide/topmenu02_2.gif" />
			</div>
			<div class="clear"></div>

			<br /><!-- <br /> -->

			<!-- <div class="div_margin13 contentbox_div05_02 fb">
				1-2. 인터넷옵션 클릭
			</div> -->
			<div class="p_txt"><strong>1-2</strong> 인터넷옵션 클릭</div>

			<!-- <div class="fl txt_pad4 div_margin13 div_margin11"> -->
			<div class="fl p_img">
				<img src="${resourcePrefix}/images/04mybidroom/guide/menu02_02.gif" />
			</div>
			<!-- <div class="fl txt_pad4 div_margin13 div_margin11"> -->
			<div class="fl p_img">
				또는
			</div>
			<!-- <div class="fl txt_pad4 div_margin13 div_margin11"> -->
			<div class="fl p_img">
				<img src="${resourcePrefix}/images/04mybidroom/guide/menu02_02_2.gif" />
			</div>
			<div class="clear"></div>

			<br /><!-- <br /> -->

			<!-- <div class="div_margin13 contentbox_div05_02 fb">
				2-1. 인터넷옵션창 상단 일반 탭메뉴 클릭 -> 삭제버튼 클릭
			</div> -->
			<div class="p_txt"><strong>2-1</strong> 인터넷옵션창 상단 일반 탭메뉴 클릭 -> 삭제버튼 클릭</div>

			<!-- <div class="txt_pad4 div_margin13 div_margin11"> -->
			<div class="p_img">
				<img src="${resourcePrefix}/images/04mybidroom/guide/ex7_01_1.gif" />
			</div>

			<br /><!-- <br /> -->

			<!-- <div class="div_margin13 contentbox_div05_02 fb">
				2-2. 파일삭제 버튼 클릭하여 파일 삭제
			</div> -->
			<div class="p_txt"><strong>2-2</strong> 파일삭제 버튼 클릭하여 파일 삭제</div>

			<!-- <div class="txt_pad4 div_margin13 div_margin11"> -->
			<div class="p_img">
				<img src="${resourcePrefix}/images/04mybidroom/guide/ex7_01_1_1.gif" />
			</div>

			<!-- <div class="txt_pad4 div_margin13 div_margin11"> -->
			<div class="p_img">
				<img src="${resourcePrefix}/images/04mybidroom/guide/ex7_01_1_2.gif" />
			</div>

			<!-- <div class="div_margin13 fb" style="line-height:18px;">
				&nbsp;&nbsp;&nbsp;☞ 오프라인 항목에 체크하여 모두 삭제
			</div> -->
			<div class="p_txt" style="line-height:18px;">&nbsp;&nbsp;&nbsp;▶ 오프라인 항목에 체크하여 모두 삭제</div>

			<!-- <div class="txt_pad4 div_margin13 div_margin11"> -->
			<div class="p_img">
				<img src="${resourcePrefix}/images/04mybidroom/guide/ex7_01_1_3.gif" />
			</div>

			<br /><!-- <br /> -->

			<!-- <div class="div_margin13 contentbox_div05_02 fb">
				3-1. 인터넷옵션창 상단 고급 탭메뉴를 클릭 -> UTF-8 URL 보내기 항목에 체크를 하지 않는다.
			</div> -->
			<div class="p_txt"><strong>3-1</strong> 인터넷옵션창 상단 고급 탭메뉴를 클릭 -> UTF-8 URL 보내기 항목에 체크를 하지 않는다.</div>

			<!-- <div class="txt_pad4 div_margin13 div_margin11"> -->
			<div class="p_img">
				<img src="${resourcePrefix}/images/04mybidroom/guide/ex7_02.gif" />
			</div>

			<br /><!-- <br /> -->

			<!-- <div class="div_margin13 contentbox_div05_02 fb">
				4-1. 인터넷옵션창 상단 개인정보 탭메뉴를 클릭 -> 고급버튼을 클릭.
			</div> -->
			<div class="p_txt"><strong>4-1</strong> 인터넷옵션창 상단 개인정보 탭메뉴를 클릭 -> 고급버튼을 클릭.</div>

			<!-- <div class="txt_pad4 div_margin13 div_margin11"> -->
			<div class="p_img">
				<img src="${resourcePrefix}/images/04mybidroom/guide/ex7_03_01.gif" />
			</div>

			<br /><!-- <br /> -->

			<!-- <div class="div_margin13 contentbox_div05_02 fb">
				4-2. 자동으로 쿠키 처리 안 함에 체크
			</div> -->
			<div class="p_txt"><strong>4-2</strong> 자동으로 쿠키 처리 안 함에 체크</div>

			<div class="div_margin13" style="line-height:18px;">
				&nbsp;&nbsp;&nbsp;현재 사이트의 쿠키 - 허용 선택.<br />
				&nbsp;&nbsp;&nbsp;링크된 사이트의 쿠키 - 허용 선택.<br />
				&nbsp;&nbsp;&nbsp;항상 세션에 쿠키 허용 체크.
			</div>

			<!-- <div class="txt_pad4 div_margin13 div_margin11"> -->
			<div class="p_img">
				<img src="${resourcePrefix}/images/04mybidroom/guide/ex7_03_01_1.gif" />
			</div>

			<br /><!-- <br /> -->

			<!-- <div class="div_margin13 contentbox_div05_02 fb">
				5-1. 인터넷옵션창 상단 보안 탭메뉴를 클릭 -> 신뢰할수 있는 사이트를 선택.<br />
				중앙 우측에 있는 사이트 버튼을 클릭
			</div> -->
			<div class="p_txt"><strong>5-1</strong> 인터넷옵션창 상단 보안 탭메뉴를 클릭 -> 신뢰할수 있는 사이트를 선택.<br />중앙 우측에 있는 사이트 버튼을 클릭</div>

			<!-- <div class="txt_pad4 div_margin13 div_margin11"> -->
			<div class="p_img">
				<img src="${resourcePrefix}/images/04mybidroom/guide/ex7_04_01.gif" />
			</div>

			<br /><!-- <br /> -->

			<!-- <div class="div_margin13 contentbox_div05_02 fb">
				5-2. 홈페이지 주소를 기입하고 추가 버튼을 클릭하여 등록(발주처 사이트도 등록)<br />
				※ 하단 이 영역에 있는 모든 사이트에 대해 서버 확인(https:) 필요 항목에 체크하지 않는다.
			</div> -->
			<div class="p_txt"><strong>5-2</strong> 홈페이지 주소를 기입하고 추가 버튼을 클릭하여 등록(발주처 사이트도 등록)<br />※ 하단 이 영역에 있는 모든 사이트에 대해 서버 확인(https:) 필요 항목에 체크하지 않는다.</div>

			<div class="div_margin13" style="line-height:18px;">
				&nbsp;&nbsp;&nbsp;① 홈페이지 주소 등록
			</div>

			<!-- <div class="txt_pad4 div_margin13 div_margin11"> -->
			<div class="p_img">
				<img src="${resourcePrefix}/images/04mybidroom/guide/ex7_04_01_kordic.gif" />
			</div>

			<div class="div_margin13" style="line-height:18px;">
				&nbsp;&nbsp;&nbsp;② 발주처 홈페이지 주소 등록<br /><br />
				&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;- 발주처가 나라장터인 경우
			</div>

			<!-- <div class="txt_pad4 div_margin13 div_margin11"> -->
			<div class="p_img">
				<img src="${resourcePrefix}/images/04mybidroom/guide/ex7_04_01_kordic.gif" />
			</div>

			<br /><!-- <br /> -->

			<!-- <div class="div_margin13 contentbox_div05_02 fb">
				5-3. 사용자 지정 수준 버튼 클릭
			</div> -->
			<div class="p_txt"><strong>5-3</strong> 사용자 지정 수준 버튼 클릭</div>

			<!-- <div class="txt_pad4 div_margin13 div_margin11"> -->
			<div class="p_img">
				<img src="${resourcePrefix}/images/04mybidroom/guide/ex7_04_02.gif" />
			</div>

			<br /><!-- <br /> -->

			<!-- <div class="div_margin13 contentbox_div05_02 fb">
				5-4. 보안 설정 항목 중 다른 도메인 간의 하위 프레임 탐색 - 사용.
			</div> -->
			<div class="p_txt"><strong>5-4</strong> 보안 설정 항목 중 다른 도메인 간의 하위 프레임 탐색 - 사용.</div>

			<div class="div_margin13" style="line-height:18px;">
				&nbsp;&nbsp;&nbsp;도메인 간의 데이터 소스 액세스 - 사용.<br />
				&nbsp;&nbsp;&nbsp;IFRAME에서 프로그램 및 파일 실행 - 사용.<br />
				&nbsp;&nbsp;&nbsp;서명 안 된 ActiveX 컨트롤 다운로드 -확인.<br />
				&nbsp;&nbsp;&nbsp;서명된 ActiveX 컨트롤 다운로드 - 사용<br /><br />
				&nbsp;&nbsp;&nbsp;(아래 "설정 세부 항목 이미지" 참조)
			</div>

			<!-- <div class="txt_pad4 div_margin13 div_margin11"> -->
			<div class="p_img">
				<img src="${resourcePrefix}/images/04mybidroom/guide/ex7_04_02_1.gif" />
			</div>

			<!-- <div class="div_margin13 fb" style="line-height:18px;"> -->
			<div class="p_txt" style="line-height:18px;">
				&nbsp;&nbsp;&nbsp;※ 설정 세부 항목
			</div>

			<!-- <div class="txt_pad4 div_margin13 div_margin11"> -->
			<div class="p_img">
				<img src="${resourcePrefix}/images/04mybidroom/guide/ex7_04_02_2.gif" />
			</div>

			<br /><!-- <br /> -->

			<!-- <div class="div_margin13 contentbox_div05_02 fb">
				6. 확인 버튼을 클릭하여 변경한 설정을 적용하고 열려있는 인터넷창을 모두 닫는다.
			</div> -->
			<div class="p_txt"><strong>6</strong> 확인 버튼을 클릭하여 변경한 설정을 적용하고 열려있는 인터넷창을 모두 닫는다.</div>
		</div>
		<!--[Explorer7인경우 투찰오류해결방법 end]-->


		<!--[팝업 닫기 버튼]-->
		<div class="mr_popup_close popup_close">
			<!-- <a href="#" class="btn31 btnGray31"><span>닫기</span></a> -->
			<a href="javascript:window.close();" class="btn"><span>닫기</span></a>
		</div>
		<!--[팝업 닫기 버튼 end]-->

	</div>

</div>

</body>
</html>
