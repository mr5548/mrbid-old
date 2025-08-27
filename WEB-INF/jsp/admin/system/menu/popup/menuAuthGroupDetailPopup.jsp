<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/WEB-INF/jsp/common/layout/includeCommon.jsp" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
	<jsp:include page="/WEB-INF/jsp/common/layout/includeAdminHead.jsp" />
	<link rel="stylesheet" href="/resources/admin/css/Popup_ad.css" type="text/css" />
</head>

<body>

<div class="ad_common_popup">

	<div class="ad_common_popupcont">

		<div style="margin-bottom:20px;">
			<table width="100%" class="table03">
				<caption>
					목록
				</caption>

				<colgroup>
					<col style="width:20%;"/>
					<col style="width:20%"/>
					<col style="width:auto;"/>
					<col style="width:10%;"/>
				</colgroup>


				<thead>
					<tr>
						<th scope="col">코드</th>
						<th scope="col">그룹</th>
						<th scope="col">그룹설명</th>
						<th scope="col">회원수</th>
					</tr>
				</thead>

				<tbody>
						<tr>
							<td>${menuAuthGroup.menuAuthGrpSeq }</td>
							<td>${menuAuthGroup.menuAuthGrpNm }</td>
							<td>${menuAuthGroup.menuAuthGrpDesc }</td>
							<td><span class="btn_delete_menuAuth">삭제</span></td>
						</tr>
				</tbody>

			</table>
		</div>

		<!--[내용]-->
		<div class="ad_popcont_div">

			<!--[Local Map]-->
			<div class="localmap_box">

				<span class="fl cur"><img src="${resourcePrefix}/images/common/an_btn_leftclose.gif" alt="메뉴닫기" /></span><!--[펼쳤을때]-->
				<!--<span class="fl cur"><img src="images/common/an_btn_leftopen.gif" alt="메뉴펼치기" /></span>--><!--[접혔을때]-->

				<div class="localmap">그룹 회원 목록</div>
				<div class="clear"></div>

			</div>
			<!--[Local Map End]-->


			<div class="ad_popcont_scro" style="height:230px;">

				<div>
					<table width="100%" class="table03">
						<caption>
							목록
						</caption>

						<colgroup>
							<col style="width:20%;"/>
							<col style="width:20%"/>
							<col style="width:auto;"/>
							<col style="width:10%;"/>
							<col style="width:10%;"/>
						</colgroup>


						<thead>
							<tr>
								<th scope="col">회원타입</th>
								<th scope="col">회원아이디</th>
								<th scope="col">회원명</th>
								<th scope="col">등록일시</th>
								<th scope="col">등록일</th>
							</tr>
						</thead>

						<tbody>
							<%
								for (int i = 0; i < 100; i++) {
							%>
								<tr>
									<td>${menuAuthGroup.menuAuthGrpSeq }</td>
									<td>${menuAuthGroup.menuAuthGrpNm }</td>
									<td>${menuAuthGroup.menuAuthGrpDesc }</td>
									<td>${menuAuthGroup.menuAuthGrpDesc }</td>
									<td>${menuAuthGroup.menuAuthGrpDesc }</td>
								</tr>
							<%
								}
							%>
						</tbody>

					</table>
				</div>

			</div>

		</div>
		<!--[내용 end]-->

		<!--[팝업 닫기 버튼]-->
		<div class="ad_popup_close">
			<a href="/admin/system/menu/group.do" class="btn31 btnBase31"><span>목록</span></a>
			<a href="/admin/system/menu/group/form.do?menuAuthGrpSeq=${menuAuthGroup.menuAuthGrpSeq }" class="btn31 btnBase31"><span>수정</span></a>
			<a href="#" class="btn31 btnBase31 btn_delete_auth_group"><span>삭제</span></a>
			<a href="#" class="btn31 btnBase31 btn_close_popup"><span>닫기</span></a>
		</div>
		<!--[팝업 닫기 버튼 end]-->

	</div>

</div>

<!-- Script Defined -->
<jsp:include page="/WEB-INF/jsp/common/layout/includeScript.jsp" />

<script type="text/javascript">
$(document).ready(function() {
	
	// 삭제 버튼 바인딩
	$('.btn_delete_auth_group').bind('click', function(e) {
		e.preventDefault();
		
		var menuAuthGrpSeq = '${menuAuthGroup.menuAuthGrpSeq }';
		
		ASM.ajax.post('/admin/system/menu/group/delete.json', {
			data : {
				menuAuthGrpSeq : menuAuthGrpSeq
			},
			before : function() {
				return confirm('삭제 하시겠습니까?')	;
			},
			success : function(data, process) {
				ASM.send('/admin/system/menu/group.do');
			}
		});
	});
	
	// 닫기 버튼 바인딩
	$('.btn_close_popup').bind('click', function(e) {
		e.preventDefault();
		
		self.close();
	});
});
</script>
</body>
</html>
