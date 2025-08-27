<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/WEB-INF/jsp/common/layout/includeCommon.jsp" %>

<!--[Table content area]-->
<div class="table_box">

	<form name="menuForm" id="menuForm" method="post" action="/admin/system/menu/insert.do">

		<table width="100%" class="table06">
			<caption>
				게시판 글쓰기
			</caption>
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
						<input name="menuNm" type="text" style="width:98%;">
					</td>
					<td class="tbg">상위메뉴</td>
					<td class="thb">
						<c:choose>
							<c:when test="${!empty param.uppMenuSeq }" >
								<input type="hidden" name="uppMenuSeq" value="${param.uppMenuSeq }" />
								${param.uppMenuNm }
							</c:when>
							<c:otherwise>
								※ Root 메뉴로 등록 됩니다.
							</c:otherwise>
						</c:choose>
					</td>
				</tr>
				<tr>
					<td class="tbg">URL</td>
					<td class="thb" colspan="3">
						<input name="menuUrl" type="text" style="width:98%;">
					</td>
				</tr>
				<tr>
					<td class="tbg">설명</td>
					<td class="thb" colspan="3">
						<textarea name="menuDesc" style="width:98%; height:40px;"></textarea>
					</td>
				</tr>
				<tr>
					<td class="tbg">이미지1 경로</td>
					<td class="thb" colspan="3">
						<input type="text" name="menuImgPath1" style="width:98%;" />
					</td>
				</tr>
				<tr>
					<td class="tbg">이미지2 경로</td>
					<td class="thb" colspan="3">
						<input type="text" name="menuImgPath2" style="width:98%;" />
					</td>
				</tr>
				<tr>
					<td class="tbg">이미지3 경로</td>
					<td class="thb" colspan="3">
						<input type="text" name="menuImgPath3" style="width:98%;" />
					</td>
				</tr>
				<tr>
					<td class="tbg">이미지4 경로</td>
					<td class="thb" colspan="3">
						<input type="text" name="menuImgPath4" style="width:98%;" />
					</td>
				</tr>
				<tr>
					<td class="tbg"><label for="gnbYn">GNB여부</label></td>
					<td class="thb">
						<input type="checkbox" name="gnbYn" id="gnbYn" value="Y" />
					</td>
					<td class="tbg"><label for="lnbYn">LNB여부</label></td>
					<td class="thb">
						<input type="checkbox" name="lnbYn" id="lnbYn" value="Y" />
					</td>
				</tr>
				<tr>
					<td class="tbg"><label for="atvYn">활성여부</label></td>
					<td class="thb" colspan="3">
						<input type="checkbox" name="atvYn" id="atvYn" value="Y" />
					</td>
				</tr>
			</tbody>

		</table>
		
	</form>

</div>
<!--[Table content area end]-->

<!--[Button]-->
<div style="margin:auto; padding-top:10px; widtd:100px; text-align:center;">
	<c:choose>
		<c:when test="${!empty menu }">
			<a href="#" class="btn27 btnBase27 btn_save_menu"><span>수정</span></a>
		</c:when>
		<c:otherwise>
			<a href="#" class="btn27 btnBase27 btn_save_menu"><span>등록</span></a>
		</c:otherwise>
	</c:choose>
</div>
<!--[Button end]-->

<script type="text/javascript">
$(document).ready(function() {

	// 저장 버튼 바인딩
	$('.btn_save_menu').bind('click', function(e) {
		e.preventDefault();
		
		ASM.ajax.post('/admin/system/menu/insert.json', {
			formSelector : '#menuForm',
			before : function() {
				return confirm('저장 하시겠습니까?')	;
			},
			success : function(data, process) {

				var ref = $('#jstree_menu').jstree(true);
				ref.refresh();
				
			}
		});
	});
	
});
</script>
