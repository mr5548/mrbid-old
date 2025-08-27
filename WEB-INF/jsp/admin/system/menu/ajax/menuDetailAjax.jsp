<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/WEB-INF/jsp/common/layout/includeCommon.jsp" %>

<!--[Content area]-->
<div class="cont_box">

	<!--[Table content area]-->
	<div class="table_box">

		<form name="menuForm" id="menuForm" method="post" action="/admin/system/menu/update.do">
			<input name="menuSeq" class="menuSeq" type="hidden" value="${menu.menuSeq }" >

			<table width="100%" class="table06">
				<caption>메뉴 정보</caption>
				<colgroup>
					<col width="15%" />
					<col width="" />
					<col width="15%" />
					<col width="" />
				</colgroup>
				<tbody>
					<tr>
						<td class="tbg">메뉴명</td>
						<td class="thb">
							<input name="menuNm" type="text" value="${menu.menuNm }" style="width:98%;">
						</td>
						<td class="tbg">상위메뉴</td>
						<td class="thb">${menu.uppMenuNm }</td>
					</tr>
					<tr>
						<td class="tbg">URL</td>
						<td class="thb" colspan="3">
							<input name="menuUrl" type="text" value="${menu.menuUrl }" style="width:98%;">
						</td>
					</tr>
					<tr>
						<td class="tbg">설명</td>
						<td class="thb" colspan="3">
							<textarea name="menuDesc" style="width:98%; height:40px;">${menu.menuDesc }</textarea>
						</td>
					</tr>
					<tr>
						<td class="tbg">이미지1 경로</td>
						<td class="thb" colspan="3">
							<input type="text" name="menuImgPath1" value="${menu.menuImgPath1 }" style="width:98%;" />
						</td>
					</tr>
					<tr>
						<td class="tbg">이미지2 경로</td>
						<td class="thb" colspan="3">
							<input type="text" name="menuImgPath2" value="${menu.menuImgPath2 }" style="width:98%;" />
						</td>
					</tr>
					<tr>
						<td class="tbg">이미지3 경로</td>
						<td class="thb" colspan="3">
							<input type="text" name="menuImgPath3" value="${menu.menuImgPath3 }" style="width:98%;" />
						</td>
					</tr>
					<tr>
						<td class="tbg">이미지4 경로</td>
						<td class="thb" colspan="3">
							<input type="text" name="menuImgPath4" value="${menu.menuImgPath4 }" style="width:98%;" />
						</td>
					</tr>
					<tr>
						<td class="tbg"><label for="gnbYn">GNB여부</label></td>
						<td class="thb">
							<input type="checkbox" name="gnbYn" id="gnbYn" value="Y" <c:if test="${menu.gnbYn eq 'Y' }">checked</c:if> />
						</td>
						<td class="tbg"><label for="lnbYn">LNB여부</label></td>
						<td class="thb">
							<input type="checkbox" name="lnbYn" id="lnbYn" value="Y" <c:if test="${menu.lnbYn eq 'Y' }">checked</c:if> />
						</td>
					</tr>
					<tr>
						<td class="tbg"><label for="atvYn">활성여부</label></td>
						<td class="thb">
							<input type="checkbox" name="atvYn" id="atvYn" value="Y" <c:if test="${menu.atvYn eq 'Y' }">checked</c:if> />
						</td>
						<td class="tbg"><label for="lnbYn">사용서버</label></td>
						<td class="thb">
							<select name="server_seq">
							    <option value="0" ${empty menu.serverSeq or menu.serverSeq eq '0' ? "selected":""}>공통</option>
								<option value="1" ${menu.serverSeq eq '1' ? "selected":""}>www.mrbid1.co.kr</option>
								<option value="4" ${menu.serverSeq eq '4' ? "selected":""}>test.x.x</option>
							</select>
						</td>
					</tr>
				</tbody>
	
			</table>
		
		</form>

	</div>
	<!--[Table content area end]-->

	<!--[Button]-->
	<div style="margin:auto; padding-top:10px; widtd:100px; text-align:center;">
		<a href="#" class="btn27 btnBase27 btn_save_menu"><span>수정</span></a>
		<a href="#" class="btn27 btnGray27 btn_delete_menu"><span>삭제</span></a>
	</div>
	<!--[Button end]-->

	<hr style="margin-top:20px;margin-bottom:20px;" />

	<!--[Table content area]-->
	<div class="table_box">

		<div class="fb fl" style="margin-bottom:10px; padding-left:10px;">※ 관련 URL</div>
		<div class="clear"></div>

		<table width="100%" class="table01" id="tb_menu_url">
			<caption>관련 URL리스트</caption>

			<colgroup>
				<col style="width:40%;"/>
				<col style="width:auto;"/>
				<col style="width:10%;"/>
			</colgroup>

			<thead>
				<tr>
					<th scope="col">URL</th>
					<th scope="col">설명</th>
					<th scope="col"></th>
				</tr>
			</thead>

			<tbody>
				<tr>
					<td>
						<input type="text" class="menuUrl" style="width:90%; margin-top:5px; margin-bottom:5px;" />
					</td>
					<td>
						<input type="text" class="menuUrlDesc" style="width:90%; margin-top:5px; margin-bottom:5px;" />
					</td>
					<td>
						<a href="#" class="btn_add_menu_url">등록</a>
					</td>
				</tr>
				<c:forEach var="menuUrl" items="${menuUrlList }" varStatus="menuUrlStatus">
					<tr>
						<td>
							<input type="hidden" class="menuUrlSeq" value="${menuUrl.menuUrlSeq }" />
							${menuUrl.menuUrl }
						</td>
						<td>${menuUrl.menuUrlDesc }</td>
						<td><a href="#" class="btn_delete_menu_url" >삭제</a></td>
					</tr>
				</c:forEach>
			</tbody>

		</table>

	</div>
	<!--[Table content area end]-->


	<hr style="margin-top:20px;margin-bottom:20px;" />

	<!--[Table content area]-->
	<div class="table_box">

		<div class="fb fl" style="margin-bottom:10px; padding-left:10px;">※ 권한 설정</div>
		<div class="clear"></div>

		<table width="100%" class="table01">
			<caption>
				게시판 리스트
			</caption>

			<colgroup>
				<col style="width:45%;"/>
				<col style="width:45%;"/>
				<col style="width:10%;"/>
			</colgroup>

			<thead>
				<tr>
					<th scope="col">그룹명</th>
					<th scope="col">권한명</th>
					<th scope="col"></th>
				</tr>
			</thead>

			<tbody>
				<tr>
					<td>
						<select class="menuAuthGrpSeq" style="width:90%; margin-top:5px; margin-bottom:5px;">
							<c:forEach var="commonCode" items="${menuAuthGroupSelect }" varStatus="menuAuthStatus">
								<option value="${commonCode.code }">${commonCode.name }</option>
							</c:forEach>
						</select>
					</td>
					<td>
						<select class="menuAuthCode" style="width:90%; margin-top:5px; margin-bottom:5px;">
							<c:forEach var="commonCode" items="${menuAuthSelect }" varStatus="menuAuthStatus">
								<option value="${commonCode.code }">${commonCode.name }</option>
							</c:forEach>
						</select>
					</td>
					<td>
						<a href="#" class="btn_add_menu_auth_mapping">등록</a>
					</td>
				</tr>
				<c:forEach var="menuAuthGrpMapping" items="${menuAuthGrpMappingList }" varStatus="menuAuthGrpMappingStatus">
					<tr>
						<td>
							<input type="hidden" class="menuAuthGrpSeq" value="${menuAuthGrpMapping.menuAuthGrp_Seq }"/>
							<input type="hidden" class="menuAuthCode" value="${menuAuthGrpMapping.menuAuthCd }"/>
							${menuAuthGrpMapping.menuAuthGrpNm }
						</td>
						<td>${menuAuthGrpMapping.menuAuthNm }</td>
						<td>
							<a href="#" class="btn_del_menu_auth_mapping">삭제</a>
						</td>
					</tr>
				</c:forEach>
			</tbody>

		</table>

	</div>
	<!--[Table content area end]-->

</div>
<!--[Content area end]-->

<script type="text/javascript">
$(document).ready(function() {

	// 삭제 버튼 바인딩
	$('.btn_delete_menu').bind('click', function(e) {
		e.preventDefault();

		var menuSeq = '${menu.menuSeq }';
		
		ASM.ajax.post('/admin/system/menu/delete.json', {
			data : {
				menuSeq : menuSeq
			},
			before : function() {
				return confirm('삭제 하시겠습니까?');
			},
			success : function(data, process) {

				var ref = $('#jstree_menu').jstree(true);
				ref.refresh();
				
				$('#menu_detail_container').empty();
			}
		});
		
	});
	
	// 저장 버튼 바인딩
	$('.btn_save_menu').bind('click', function(e) {
		e.preventDefault();
		
		ASM.ajax.post('/admin/system/menu/update.json', {
			formSelector : '#menuForm',
			before : function() {
				return confirm('수정 하시겠습니까?');
			},
			success : function(data, process) {

				var ref = $('#jstree_menu').jstree(true);
				ref.refresh();
				
			},
			validate : {
				rules : {
					menuUrl : {
						required: true
					}
				},
				messages : {
					menuUrl : {
						required : 'URL을 입력해주세요.'
					}
				}
			}
		});
	});
	
	// 메뉴 URL 등록 버튼 바인딩
	$('.btn_add_menu_url').bind('click', function(e) {
		e.preventDefault();

		var menuSeq = '${menu.menuSeq }';
		var menuUrl = $('.menuUrl').val();
		var menuUrlDesc = $('.menuUrlDesc').val();
		var defUrlYn = $('.defUrlYn:checked').val() || 'N';
		
		ASM.ajax.post('/admin/system/menu/url/insert.json', {
			data : {
				menuSeq : menuSeq,
				menuUrl : menuUrl,
				menuUrlDesc : menuUrlDesc,
				defUrlYn : defUrlYn
			},
			before : function() {
				return confirm('URL을 등록 하시겠습니까?');
			},
			success : function(data) {
				
				var $tr = $('<tr />');
				
				$tr.append($('<td />').text(menuUrl));
				$tr.append($('<td />').text(menuUrlDesc));
				$tr.append($('<td />').text('삭제'));

				$tr.appendTo('#tb_menu_url tbody');

				$('.menuUrl').val('');
				$('.menuUrlDesc').val('');
			}
		});
	});
	
	// URL 삭제 버튼 바인딩
	$('.btn_delete_menu_url').bind('click', function(e) {
		e.preventDefault();
		
		var $tr = $(this).parents('tr:first');
		var menuSeq = '${menu.menuSeq }';
		var menuUrlSeq = $tr.find('.menuUrlSeq').val();
		
		ASM.ajax.post('/admin/system/menu/url/delete.json', {
			data : {
				menuSeq : menuSeq,
				menuUrlSeq : menuUrlSeq
			},
			before : function() {
				return confirm('URL을 삭제 하시겠습니까?');
			},
			success : function(data) {
				$tr.remove();
			}
		});
		
	});
	
	// 메뉴 권한 등록 버튼 바인딩
	$('.btn_add_menu_auth_mapping').bind('click', function(e) {
		e.preventDefault();
		
		var menuSeq = '${menu.menuSeq }';
		var menuAuthGrpSeq = $('.menuAuthGrpSeq').val();
		var menuAuthCode = $('.menuAuthCode').val();
		
		ASM.ajax.post('/admin/system/menu/mapping/insert.json', {
			data : {
				menuSeq : menuSeq,
				menuAuthGrpSeq : menuAuthGrpSeq,
				menuAuthCode : menuAuthCode
			},
			success : function(data) {
				
			}
		});
	});
	//메뉴권한 삭제 바인딩
	$('.btn_del_menu_auth_mapping').bind('click', function(e) {
		e.preventDefault();
		
		var $tr = $(this).parents('tr:first');
		var menuSeq = '${menu.menuSeq }';
		var menuAuthGrpSeq = $tr.find('.menuAuthGrpSeq').val();
		var menuAuthCode = $tr.find('.menuAuthCode').val();

		
		ASM.ajax.post('/admin/system/menu/mapping/delete.json', {
			data : {
				menuSeq : menuSeq,
				menuAuthGrpSeq : menuAuthGrpSeq,
				menuAuthCode : menuAuthCode
			},
			success : function(data) {
				$tr.remove();
			}
		});
	});
});
</script>
