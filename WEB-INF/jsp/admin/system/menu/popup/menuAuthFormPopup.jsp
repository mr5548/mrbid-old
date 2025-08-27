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

		<!--[내용]-->
		<div class="ad_popcont_div">

			<div class="ad_popcont_scro">
			
				<form name="menuAuthForm" id="menuAuthForm" method="post" action="/admin/system/menu/auth/insert.do" >

					<div>
						<table width="100%" class="table03">
							<caption>
								목록
							</caption>
	
							<colgroup>
								<col style="width:20%;"/>
								<col style="width:20%"/>
								<col style="width:auto;"/>
							</colgroup>
	
	
							<thead>
								<tr>
									<th scope="col">코드</th>
									<th scope="col">권한</th>
									<th scope="col">설명</th>
								</tr>
							</thead>
	
							<tbody>
								<tr>
									<td>
										<input type="text" name="menuAuthCd" />
									</td>
									<td>
										<input type="text" name="menuAuthNm" />
									</td>
									<td>
										<input type="text" name="menuAuthDesc" style="width:95%;" />
									</td>
								</tr>
							</tbody>
	
						</table>
					</div>

				</form>

			</div>

		</div>
		<!--[내용 end]-->

		<!--[팝업 닫기 버튼]-->
		<div class="ad_popup_close">
			<a href="/admin/system/menu/auth/form.do" class="btn31 btnBase31 btn_save_menu_auth"><span>저장</span></a>
			<a href="/admin/system/menu/auth/form.do" class="btn31 btnBase31 btn_cancel"><span>취소</span></a>
			<a href="#" class="btn31 btnBase31 btn_close_popup"><span>닫기</span></a>
		</div>
		<!--[팝업 닫기 버튼 end]-->

	</div>

</div>

<!-- Script Defined -->
<jsp:include page="/WEB-INF/jsp/common/layout/includeScript.jsp" />

<script type="text/javascript">
$(document).ready(function() {
	
	// 저장 버튼 바인딩
	$('.btn_save_menu_auth').bind('click', function(e) {
		e.preventDefault();
		
		ASM.ajax.post('/admin/system/menu/auth/insert.json', {
			formSelector : '#menuAuthForm',
			before : function() {
				return confirm('등록 하시겠습니까?')	;
			},
			success : function(data, process) {
				ASM.send('/admin/system/menu/auth.do');
			}
		});
	});
	
	// 취소 버튼 바인딩
	$('.btn_cancel').bind('click', function(e) {
		e.preventDefault();
		
		history.back();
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
