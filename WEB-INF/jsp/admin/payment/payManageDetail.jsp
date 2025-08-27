<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/WEB-INF/jsp/common/layout/includeCommon.jsp" %>
<%--
/**
 * 
 * 결제관리목록 > 결제정보 등록
 * 낙찰현황의 데이터를 기본으로 한다. 
 * 결제는 분할등록 가능하다.
 * @author yeomisuk
 * @since 2014. 9. 15.
 * @version 1.0
 * @see
 * <pre>
 *  == 개정이력(Modification Information) ==
 *   
 *   수정일      수정자           수정내용
 *  -------    --------    ---------------------------
 *   2014. 9. 16.  yeomisuk          최초 생성
 * </pre>
 */
--%>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
<jsp:include page="/WEB-INF/jsp/common/layout/includeAdminHead.jsp" />
</head>

<body>
<table class="layout">

<tr>
    <td class="lay_td01" valign="top" colspan="2">

        <!--[Top]-->
        <jsp:include page="/WEB-INF/jsp/common/layout/includeAdminTop.jsp" />
        <!--[Top End]-->

    </td>
</tr>

<tr>
    <td class="lay_td02" valign="top">
        <!--[Left]-->
        <jsp:include page="/WEB-INF/jsp/common/layout/includeAdminLnb.jsp" />
        <!--[Left End]-->
    </td>


    <td class="lay_td03" valign="top">
        <!--[body]-->
        <div class="body">

			<!--[navi]-->
			<jsp:include page="/WEB-INF/jsp/common/layout/includeAdminNavi.jsp" />
			<!--[navi End]-->

			<!--[Title]-->
			<div class="body_ico_title body_cont_title body_cont_line">${menuInfo.name}</div>
			<div class="body_cont_line2"></div>
			<!--[Title End]-->

            <!--[Content area]-->
            <div class="cont_box">
		        <form name="listForm" id="listForm" method="post" action="/admin/payment/payManageList.do">
		        	<input type="hidden" name="pageIndex" value="${search.pageIndex}" />
		        	<input type="hidden" name="searchMpStat" value="${search.searchMpStat}" />
		        	<input type="hidden" name="searchStartDay" value="${search.searchStartDay}" />
		        	<input type="hidden" name="searchEndDay" value="${search.searchEndDay}" />
		        	<input type="hidden" name="recordCountPerPage" value="${search.recordCountPerPage}" />
		        	<input type="hidden" name="seq" id="seq" value="${search.seq}" />
		        </form>
	
                <!--[Table content area]-->
                <div class="table_box">
					<form name="modifyForm" id="modifyForm" method="post">
			        <!-- 낙찰(BP_bid_nakchal) table key -->
			        <input type="hidden" name="ref_seq" value="${resultMap.seq}" />

					<div style="margin-bottom:10px;"  >
					
                    <table width="100%" class="table06">
                    <caption>
                    	결제관리
                    </caption>

                    <colgroup>
                    <col style="width:15%;"/>
                    <col style="width:auto;"/>
                    <col style="width:15%;"/>
                    <col style="width:auto;"/>
                    <col style="width:auto;"/>
                    <col style="width:auto;"/>
                    <col style="width:auto;"/>
                    <col style="width:auto;"/>
                    </colgroup>

                    <tbody>
                    <tr>
                        <td class="tbg">업체명</td>
                        <td colspan="4">
                        	<a href="/admin/member/approved/clientDetail.do?mpNum=${resultMap.mpNum }" target="_blank;">${resultMap.companyName }</a>
                        </td>
                        <td>
                        	<input type="checkbox" name="percent_yn" value="Y" ${resultMap.percentYn eq 'Y' ? "checked":""}/> 0.1%
                        </td>
                        <td class="tbg">완료여부</td>
                        <td>
                        	<select name="status" style="width:100px">
							    <option value="0" ${resultMap.status eq '0' ? "selected":"" }>미완료</option>
								<option value="1" ${resultMap.status eq '1' ? "selected":"" }>입금완료</option>
								<option value="2" ${resultMap.status eq '2' ? "selected":"" }>법)입금완료</option>
								<option value="3" ${resultMap.status eq '3' ? "selected":"" }>법조치</option>
								<option value="4" ${resultMap.status eq '4' ? "selected":"" }>공사포기</option>
								<option value="5" ${resultMap.status eq '5' ? "selected":"" }>수금불가</option>							
							</select>
                        </td>
                    </tr>
                     <tr>
                        <td class="tbg">영업자</td>
                        <td class="txt_pad" colspan="3">${resultMap.mpBidinManager} </td>
                        <td class="tbg">분석자</td>
                        <td class="txt_pad" colspan="3">${resultMap.bidManager }
                        	<c:if test="${(adminStaff.idNum eq '0927' or adminStaff.idNum eq '0879' or adminStaff.idNum eq '0873') and (!empty resultMap.myboxNum)}">
								<font color="red">√</font>
								<c:if test="${adminStaff.idNum eq '0927'}">${resultMap.caseCode}</c:if>
							</c:if>
                        </td>
                    </tr>
                    <tr>
                        <td class="tbg">전화번호</td>
                        <td class="txt_pad">${resultMap.mpPTel}</td>
                        <td class="tbg">팩스번호</td>
                        <td class="txt_pad">${resultMap.mpManagerFax}</td>
                        <td class="tbg">담당자핸드폰</td>
                        <td class="txt_pad" colspan="3">${resultMap.mpManagerHp}</td>
                    </tr>
                    <tr>
                        <td class="tbg">접수일자(낙찰일)</td>
                        <td class="txt_pad">${resultMap.nakchalDate}</td>
                        <td class="tbg">공고일자</td>
                        <td class="txt_pad">${resultMap.inputTime}</td>
                        <td class="tbg">낙찰공고번호</td>
                        <td class="txt_pad" colspan="3">${resultMap.noticeNumber}</td>
                    </tr>
                    <tr>
                        <td class="tbg">낙찰금액(VAT포함)</td>
                        <td colspan="3"><fmt:formatNumber value="${resultMap.nakchalPrice}" type="number"/>원</td>
                        <td class="tbg">계약성공보수</td>
                        <td colspan="3">
                        	금액:<fmt:formatNumber value="${resultMap.successBidAmt+resultMap.successBidAmtVat}" type="number"/>원 ( 보수율 :${resultMap.bidper}% )
                        	<%-- <input type="hidden" name="successBid_amt" value="${resultMap.successBidAmt}" /> --%>
                         </td>
                    </tr>
                    <tr>
                        <td class="tbg">공고명</td>
                        <td colspan="3">${resultMap.noticeName}</td>
                        <td class="tbg">발주처</td>
                        <td colspan="3">${resultMap.organOrder}</td>
                    </tr>
                    <tr>
                        <td class="tbg">계약내용</td>
                        <td colspan="7">
                        <textarea rows=2" cols="100%" name="memo">${resultMap.memo}</textarea>
                        </td>
                    </tr>
                   <%-- <tr>
                        <td class="tbg">할인성공보수</td>
                        <td colspan="5">
                        	<div>
                        	금액:<fmt:formatNumber value="${resultMap.discountSuccessBidAmt}" type="number"/>원 ( 보수율 :${resultMap.discountSuccessBidRate}% )
                        	<input type="hidden" name="discountSuccessBid_amt" id="discountSuccessBid_amt"  class="amt" style="width:150px;" value="${resultMap.discountSuccessBidAmt}"/>
                        	<input type="hidden" name="discountSuccessBid_rate" id="discountSuccessBid_rate"  style="width:30px;text-align: right;" value="${resultMap.discountSuccessBidRate}" maxlength="3"/>
                        	</div>
                       </td>
                    </tr> --%>
                   <tr>
                        <td class="tbg">수금 메모</td>
                        <td colspan="7">
							<div id="memoList">
							<c:forEach items="${memoList}" var="row">
								<div id="memo${row.seq}">
									<div style="margin-bottom:10px; padding-right:10px;width:180px;float: left;" class="txt_l">
									${row.registDate} ${row.staff_nm} 
									<c:if test="${adminStaff.idx eq row.idx}">
									<a href="javascript:fnMemoDelete(${row.seq})">[삭제]</a>
									</c:if>
									</div>
									<div style='float: left;width:60%;'>${row.memo}</div>
									<div style="clear: both;"></div>
								</div>
							</c:forEach>
							</div>
							<textarea rows="2" cols="100%" name="bill_memo"></textarea> 
                        </td>
                    </tr>
                    <tr>
                        <td class="tbg">낙찰공문</td>
                        <td class="txt_pad"><input type="text" name="notice_date"  class="calendar" value="${resultMap.noticeDate}" maxlength="10"/></td>
                        <td class="tbg">성공보수</td>
                        <td class="txt_pad"><input type="text" name="pay_date"  class="calendar" value="${resultMap.payDate}" maxlength="10"/></td>
                        <td class="tbg">계산서발송</td>
                        <td class="txt_pad"><input type="text"  name="bill_date"  class="calendar" value="${resultMap.billDate}" maxlength="10"/></td>
                        <td class="tbg">수금예정일</td>
                        <td class="txt_pad"><input type="text"  name="due_date"  class="calendar" value="${resultMap.dueDate}" maxlength="10"/></td>
                    </tr>
                 </tbody>
            </table>
            </div>
			<div style="margin:auto; padding-top:10px; width:100%;text-align: center;">
				<a href="#" class="btn27 btnGreen27 btn_modify_bill"><span>저장</span></a>
				<a href="#" class="btn27 btnGray27 btn_list"><span>목록</span></a>
			</div>
           
			<div style="margin-top:10px;"  >
				<table width="100%" class="table01" id="account_info">
                    <caption>
                    	결제관리 수금정보
                    </caption>

                    <colgroup>
                    <col style="width:auto;"/>
                    <col style="width:auto;"/>
                    <col style="width:auto;"/>
                    <col style="width:auto;"/>
                    <col style="width:auto;"/>
                    <col style="width:auto;"/>
                    <col style="width:auto;"/>
                    <col style="width:auto;"/>
                    <col style="width:50px;"/>
                    </colgroup>
                    <thead>
 					<tr>
                    	<th>수금담당자</th>
                    	<th>수금일</th>
                    	<th>수금예정금액</th>
                    	<th>수금액</th>
                    	<th>성공보수료 할인일자</th>
                    	<th>할인금액</th>
                    	<th>할인사유</th>
                    	<th>미수금</th>
                    	<th>관리</th>
                    </tr>
                    </thead>
                    <tbody>
                    <tr>
                        <td class="txt_pad">
                        	<input type="hidden" name="billSeq" value="" class="billSeq"/>
		                    <select name="receive_admin_idx" id="receive_admin_idx">
		                        <option value="" label="-미정-" />
		                        <c:forEach var="manager" items="${staffList}" varStatus="status">
		                            <option value="${manager.idx}" label="${manager.name}" />
		                        </c:forEach>
		                    </select>
                        </td>
                       	<td class="txt_pad"><input type="text" name="account_date"  id="account_date" class="calendar"  value="${row.accountDate}" maxlength="10" /></td>
                        <td class="txt_pad"><input type="text" name="successBid_amt"  class="amt input_price"  value="<fmt:formatNumber value="${empty resultMap.receiveAmt ? resultMap.successBidAmt+resultMap.successBidAmtVat:resultMap.receiveAmt}" type="number"/>" onkeyup="fnReceiveSet()"/>
                        </td>
                        <td class="txt_pad"><input type="text" name="account_amt"  class="amt input_price"  value="${row.accountAmt}" onkeyup="fnReceiveSet()"/></td>
                        <td class="txt_pad"><input type="text" name="discount_date" class="calendar"  value="${row.discountDate}" maxlength="10" /></td>
                        <td class="txt_pad"><input type="text" name="discountSuccessBid_amt"  class="amt input_price"  value="${row.discountSuccessBidAmt }" onkeyup="fnReceiveSet()"/></td>
                        <td class="txt_pad"><input type="text" name="discount_memo"  value="${row.memo}"/></td>
                        <td class="txt_pad"><input type="text" name="receive_amt"  class="amt input_price"  value="${row.receiveAmt}"/></td>
                        <td class="txt_pad">
                        	<a href="#" class="btn_modify"><img src="${resourcePrefix }/images/common/btn_save_s.gif" alt="저장" /></a> 
                        </td>
                    </tr>
					<c:forEach items="${resultList}" var="row" varStatus="rowIndex">
                    <tr>
                        <td class="txt_pad">
	                        <c:forEach var="manager" items="${staffList}" varStatus="status">
	                            <c:if test="${manager.idx == row.receiveAdminIdx}">${manager.name}</c:if>
	                        </c:forEach>
                        </td>
                       	<td class="txt_pad"><fmt:formatDate value="${row.accountDate}" pattern="yyyy-MM-dd"/></td>
                        <td class="txt_pad"><fmt:formatNumber value="${row.successBidAmt}" type="number"/></td>
                        <td class="txt_pad"><fmt:formatNumber value="${row.accountAmt}" type="number"/></td>
                        <td class="txt_pad"><fmt:formatDate value="${row.discountDate}" pattern="yyyy-MM-dd"/></td>
                        <td class="txt_pad"><fmt:formatNumber value="${row.discountSuccessBidAmt}" type="number"/></td>
                        <td class="txt_pad">${row.memo}</td>
                        <td class="txt_pad"><fmt:formatNumber value="${row.receiveAmt}" type="number"/></td>
                        <td class="txt_pad">
                        	<a href="#" class="btn_row_del" data="${row.seq}" data2="${row.accountAmt}"><img src="${resourcePrefix }/images/common/btn_del_s.gif" alt="삭제" /></a> 
                        </td>
                    </tr>
					</c:forEach>
                    </tbody>
                  </table>
                </div>
        		</form>
				</div>
                <!--[Table content area end]-->
                
            <!--[Button]-->
            <!-- <div style="margin:auto; padding-top:10px; width:100%;text-align: center;">
             	<a href="#" class="btn27 btnRed27 btn_add"><span>결제정보 추가</span></a>
                <a href="#" class="btn27 btnBase27 btn_modify"><span>저장</span></a>
                <a href="#" class="btn27 btnGray27 btn_list"><span>목록</span></a>
            </div> -->
            <!--[Button end]-->
			
			<!-- 포인트관련 작업 시작 -->
			<div style="margin-top:30px;"  >
			* 지급된 포인트가 이미 사용신청/사용완료 일경우, 해당 포인트에 대한 수정/삭제가 불가능합니다.( 사용신청일 경우에는 취소처리 후, 처리가능) 
				<table width="100%" class="table01" id="point_info">
                    <caption>
                    	포인트지급
                    </caption>

                    <colgroup>
                    <col style="width:50px;"/>
                    <col style="width:150px;"/>
                    <col style="width:90px;"/>
                    <col style="width:150px;"/>
                    <col style="width:200px;"/>
                    <col style="width:auto;"/>
                    <col style="width:150px;"/>
                    </colgroup>
                    <thead>
 					<tr>
                    	<th>번호</th>
                    	<th>수금액</th>
                    	<th>적립율</th>
                    	<th>지급포인트</th>
                    	<th>지급일시</th>
                    	<th>메모</th>
                    	<th>관리</th>
                    </tr>
                    </thead>
                    <tbody>
					<c:forEach items="${pointList}" var="row" varStatus="rowIndex">
                    <tr>
                       	<td class="txt_pad">${rowIndex.count}</td>
                        <td class="txt_pad"><input type="text" name="tpl_cash_${rowIndex.index}" id="tpl_cash_${rowIndex.index}" class="amt"  value="${row.tplCash}"/></td>
                        <td class="txt_pad">
                        <select name="tpl_rate_${rowIndex.index}" id="tpl_rate_${rowIndex.index}" onchange="javascript:change_cash_point('${rowIndex.index}');">
                        <option value="0" <c:if test="${empty row.tplRate or row.tplRate eq '0.0'}">selected</c:if> >0.0</option>
		                <option value="0.1" <c:if test="${row.tplRate eq '0.1'}">selected</c:if>>0.1</option>
		                <option value="0.2" <c:if test="${row.tplRate eq '0.2'}">selected</c:if>>0.2</option>
		                <option value="0.3" <c:if test="${row.tplRate eq '0.3'}">selected</c:if>>0.3</option>
		                <option value="0.4" <c:if test="${row.tplRate eq '0.4'}">selected</c:if>>0.4</option>
		                <option value="0.5" <c:if test="${row.tplRate eq '0.5'}">selected</c:if>>0.5</option>
		                <option value="0.6" <c:if test="${row.tplRate eq '0.6'}">selected</c:if>>0.6</option>
		                <option value="0.7" <c:if test="${row.tplRate eq '0.7'}">selected</c:if>>0.7</option>
		                <option value="0.8" <c:if test="${row.tplRate eq '0.8'}">selected</c:if>>0.8</option>
		                <option value="0.9" <c:if test="${row.tplRate eq '0.9'}">selected</c:if>>0.9</option>
		                <option value="1.0" <c:if test="${row.tplRate eq '1.0'}">selected</c:if>>1.0</option>
		                <option value="1.5" <c:if test="${row.tplRate eq '1.5'}">selected</c:if>>1.5</option>
		                <option value="2.0" <c:if test="${row.tplRate eq '2.0'}">selected</c:if>>2.0</option>
		                <option value="2.5" <c:if test="${row.tplRate eq '2.5'}">selected</c:if>>2.5</option>
		                <option value="3.0" <c:if test="${row.tplRate eq '3.0'}">selected</c:if>>3.0</option>
                        </select>
                        </td>
                        <td class="txt_pad"><input type="text" id="tpl_point_${rowIndex.index}" name="tpl_point_${rowIndex.index}"  class="number_only" style="ime-mode:disable;" onclick="javascript:change_rate('${rowIndex.index}');" value="${row.tplPoint}"/></td>
                        <td class="txt_pad">${row.tplRegdateStr}</td>
                        <td class="txt_pad"><input type="text" id="tpl_record_memo_${rowIndex.index}" name="tpl_record_memo_${rowIndex.index}" value="${row.tplRecordMemo}" maxlength="150" style="width:300px;" /></td>
                        <td class="txt_pad">
                        	<a href="javascript:fn_point_write('2','${row.tplIdx}','${rowIndex.index}');" class="" data="${row.billSeq}"><img src="${resourcePrefix }/images/common/btn_modify_s.gif" alt="수정" /></a>
                        	<a href="javascript:fn_point_write('3','${row.tplIdx}','${rowIndex.index}')" class="" data="${row.billSeq}"><img src="${resourcePrefix }/images/common/btn_del_s.gif" alt="삭제" /></a> 
                        </td>
                    </tr>
					</c:forEach>
					<tr>
                       	<td class="txt_pad"></td>
                        <td class="txt_pad"><input type="text" name="tpl_cash_s" id="tpl_cash_s"  class="amt" onclick="javascript:change_rate('s');" style="ime-mode:disable;" value=""/></td>
                        <td class="txt_pad">
                        <select name="tpl_rate_s" id="tpl_rate_s" onchange="javascript:change_cash_point('s');">
                        <option value="0" selected >0.0</option>
		                <option value="0.1">0.1</option>
		                <option value="0.2">0.2</option>
		                <option value="0.3">0.3</option>
		                <option value="0.4">0.4</option>
		                <option value="0.5">0.5</option>
		                <option value="0.6">0.6</option>
		                <option value="0.7">0.7</option>
		                <option value="0.8">0.8</option>
		                <option value="0.9">0.9</option>
		                <option value="1.0">1.0</option>
		                <option value="1.5">1.5</option>
		                <option value="2.0">2.0</option>
		                <option value="2.5">2.5</option>
		                <option value="3.0">3.0</option>
                        </select>
                        </td>
                        <td class="txt_pad"><input type="text" name="tpl_point_s"  id="tpl_point_s" value="" maxlength="10" style="ime-mode:disable;" class="number_only"/></td>
                        <td class="txt_pad"></td>
                        <td class="txt_pad"><input type="text" id="tpl_record_memo_s" name="tpl_record_memo_s" value="" maxlength="150" style="width:300px;" /></td>
                        <td class="txt_pad">
                        	<a href="javascript:fn_point_write('1','','');" class="" data=""><img src="${resourcePrefix }/images/common/btn_save_s.gif" alt="등록" /></a>
                        </td>
                    </tr>
                    </tbody>
                  </table>
                </div>
			<%--
			<div style="clear:both;margin-top:40px;padding:0px;">           
                <iframe src="http://www.mrbid1.com/point/cash_send_point?tpl_pay_seq=${resultList[0].seq}&fk_tpl_mpNum=${result.mpNum}" frameborder='no' scrolling='yes' marginwidth='0' marginheight='0' width='100%' height='200' style="position:relative;z-index:0"></iframe>
            </div>  
             --%>
			<!-- 포인트관련 작업 끝 -->
			</div>
            <!--[Content area end]-->

        </div>
        <!--[body End]-->
    </td>
</tr>

<tr>
    <td class="lay_td04" valign="top" colspan="2">
        <!--[Footer]-->
        <jsp:include page="/WEB-INF/jsp/common/layout/includeAdminFooter.jsp" />
        <!--[Footer End]-->
    </td>
</tr>

</table>
<!-- <div id="dialog" title="업체메모등록">
  <textarea rows="10" cols="35" id="memo"></textarea>
</div> -->

<form name="frm" id="frm" method="post" action="">
    <input type="hidden" id="tpl_pay_seq" name="tpl_pay_seq" value="${resultMap.seq}" />
    <input type="hidden" id="mpNum" name="mpNum" value="${resultMap.mpNum}" />
    <input type="hidden" id="lid" name="lid" value="${resultMap.mpId}" />
    <input type="hidden" id="tmi_point" name="tmi_point" value="" />
    <input type="hidden" id="tpl_point_send" name="tpl_point_send" value="" />
    <input type="hidden" id="tpl_record_memo" name="tpl_record_memo" value="" />
    <input type="hidden" id="tpl_cash" name="tpl_cash" value="" />
    <input type="hidden" id="tpl_rate" name="tpl_rate" value="" />
    <input type="hidden" id="tpl_idx" name="tpl_idx" value="" />
    <input type="hidden" id="ing_chk" name="ing_chk" value="" />
    <input type="hidden" id="tpl_category" name="tpl_category" value="수수료납부" />    
    <input type="hidden" id="tpl_state" name="tpl_state" value="2" /><!--처리완료-->
    <input type="hidden" id="tpl_point" name="tpl_point" value="" />
    <input type="hidden" id="send_type" name="send_type" value=""/>
    <input type="hidden" id="tpl_etc" name="tpl_etc" value="낙찰금액의 ${resultList[0].discountSuccessBidRate}% ${resultList[0].pstatus}"/>
    <input type="hidden" id="tpl_ea" name="tpl_ea" value="${resultList[0].keyBaseTable}"/>
</form>

<!-- Script Defined -->
<jsp:include page="/WEB-INF/jsp/common/layout/includeScript.jsp" />
<script src="/resources/js/jquery.maskedinput.js" type="text/javascript"></script> 

<script type="text/javascript">
	$(document).ready( function() {
		//금액 컴마 바인딩
		$('.input_price').formatter({
			type : 'number',
			after : function(e) {
			}
		});
		
		ASM.comp.calendar($("#regDate, #account_date, .calendar"),{showOn: "both"});
	    $("img.ui-datepicker-trigger").attr("style","margin-left:5px; vertical-align:middle; cursor:pointer;"); //이미지버튼 style적용
	    
	    /* $('.number_only').bind('click', function(e) {
	    	if(!ASM.util.isNumeric($(this).val())) {alert("숫자만 입력 가능합니다."); return false;}
	    }); */
	    
	    $(".number_only").keydown(function (e) {
            CheckValue_v($(this), e);
        }).keyup(function (e) {
            CheckValue_v($(this), e);
        }).keypress(function (e) {
            CheckValue_v($(this), e);
        }).css("imeMode", "disabled");
		
	    //형태별 style적용
		$(".calendar").mask("9999-99-99");
	    $(".calendar").attr("style","width:75px;"); 
	    $(".amt").attr("style","text-align: right;width:120px;"); 
	    
		// 결제정보추가 버튼 바인딩
 		$('.btn_add').bind('click', function(e) {
			e.preventDefault();
			var addrow = "<TR>"+$("#account_info tbody tr:last").html()+"</TR>" ;
			console.log(addrow);
			
			$("#account_info tbody").append(addrow);
			
			if($(".calendar").hasClass('hasDatepicker') == true) {
				 $(".calendar").siblings('.ui-datepicker-trigger,.ui-datepicker-apply').remove();
				 $(".calendar")
		            .removeAttr('id')
		            .removeClass('hasDatepicker')
		            .removeData('datepicker')
		            .unbind();
				ASM.comp.calendar($("#regDate, .calendar"),{showOn: "both"});
				$("img.ui-datepicker-trigger").attr("style","margin-left:5px; vertical-align:middle; cursor:pointer;"); //이미지버튼 style적용
		    }
			
			$("#account_info tbody tr:last .btn_row_del").removeAttr('data');
			
			$("#account_info tbody tr:last .calendar").val('');
			$("#account_info tbody tr:last .billSeq").val('');
			 
			//삭제버튼 재바인딩
			$(".btn_row_del").unbind();
			 haddler();
		});
	
 		//결제정보 저장  버튼 바인딩
		$('.btn_modify_bill').bind('click', function(e) {
			e.preventDefault();

			// 삭제 요청
			ASM.ajax.post('/admin/payment/payManage/payManageUpdate2.json', {
				formSelector : '#modifyForm',
				before : function() {
					return confirm('결제정보를 저장 하시겠습니까?');
				},
				success : function(data, processResult) {
					$("#listForm").attr("action","/admin/payment/payManageDetail.do");
					$("#listForm").submit();
				}		
			});

		});
	
		//수금 저장  버튼 바인딩
		$('.btn_modify').bind('click', function(e) {
			e.preventDefault();
			var account_amt = ASM.util.replaceAll($('input[name=account_amt]').val(), ',', '');
	    	var bid_amt = ASM.util.replaceAll($('input[name=successBid_amt]').val(), ',', '');
	    	var discount_amt = ASM.util.replaceAll($('input[name=discountSuccessBid_amt]').val(), ',', '');
	    	var receive_amt = ASM.util.replaceAll($('input[name=receive_amt]').val(), ',', '');
	    	
	    	$('input[name=account_amt]').val(account_amt);
	    	$('input[name=successBid_amt]').val(bid_amt);
	    	$('input[name=discountSuccessBid_amt]').val(discount_amt);
	    	$('input[name=receive_amt]').val(receive_amt);

			ASM.ajax.post('/admin/payment/payManage/save.json', {
				formSelector : '#modifyForm',
				before : function() {
					return confirm('수금정보를 저장 하시겠습니까?');
				},
				success : function(data, processResult) {
					$("#listForm").attr("action","/admin/payment/payManageDetail.do");
					$("#listForm").submit();
				},
				validate : {
					rules : {
						account_date: { required : true, date:true},
						account_amt: { required : true, digits:true},
						supply_amt: { required : true, digits:true},
						receive_amt: { required : true, digits:true},
						receive_admin_idx: { required : true},
						//discountSuccessBid_rate: { required : true}
					}
				}				
			});

		});
		
		//조회
		$('.btn_list').bind('click', function(e) {
			e.preventDefault();
			$("#seq").val('');
			$("#listForm").attr("action","/admin/payment/payManageList.do");
			$("#listForm").submit();
		});
		
	    /* $( "#dialog" ).dialog({
		      autoOpen: false,
		      resizable: false,
		      height:300,
		      modal: true,
		      buttons: {
		        "등록": function() {
		        	fnMemoSubmit();
		            $( this ).dialog( "close" );
		        },
		         "취소": function() {
		          $( this ).dialog( "close" );
		        }
		      }		     
		    });
		 
		// 메모등록 바인딩
	      $( "#memo_btn" ).bind('click', function(e) {
	    	  e.preventDefault();
	       	 $( "#dialog" ).dialog( "open" );
	      }); */
	      
		// 결제정보삭제 버튼 바인딩
		haddler();
		
	});
	
	function CheckValue_v(obj, e) {
        if (e.which == '17' | e.which == '86' || e.which == '8' || e.which == '13' || e.which == '37' || e.which == '39' || e.which == '96' || e.which == '97' || e.which == '98' || e.which == '99' || e.which == '100' || e.which == '101' || e.which == '102' || e.which == '103' || e.which == '104' || e.which == '105' || e.which == '48' || e.which == '49' || e.which == '50' || e.which == '51' || e.which == '52' | e.which == '53' || e.which == '54' || e.which == '55' || e.which == '56' || e.which == '57') {
        }
        else {
            //obj.val('');
        }

        var value = obj.val().match(/[^0-9]/g);
        //if (value != null) {
        obj.val(obj.val().replace(/[^0-9]/g, ''));
        //}
    }
	
	function haddler(){

		// 결제정보삭제 버튼 바인딩
		$('.btn_row_del').bind('click', function(e) {
			e.preventDefault();
			

				if($(this).attr('data')){
					//실제 데이터 삭제해야함.
					var ref_seq = $("input[name='ref_seq']").val();
					var billSeq = $(this).attr('data');
					var account_amt = $(this).attr('data2');
					
					// 삭제 요청
					ASM.ajax.post('/admin/payment/payManage/delete.json', {
						data : {ref_seq:ref_seq,billSeq : billSeq,account_amt:account_amt},
						before : function() {
							return confirm('결제정보를 삭제 하시겠습니까?');
						},
						success : function(data, processResult) {
							$("#listForm").attr("action","/admin/payment/payManageDetail.do");
							$("#listForm").submit();
						}
					});
				}else{
					if($('.btn_row_del').length == 1){
						alert('더이상 삭제할 수 없습니다.');
					}else{
						$(this).parent().parent().remove();	
						
					}
				}
		});

	}
	
	// 수금메모 삭제 요청
	function fnMemoDelete(seq){
  		ASM.ajax.post('/admin/payment/payManage/deleteMemo.json', {
  			data : {
  				seq : seq
			},
			before : function() {
  				return confirm('메모를 삭제 하시겠습니까?');
  			},
   			success : function(data, processResult) {
   				$("#memo"+seq).remove();
  			}
  		});
	}
	
	/* function fnMemoSubmit(){
  		var memo = $("#memo").val();
  		var mpNum = "${result.mpNum}";
 		
  		// 변경 요청
  		ASM.ajax.post('/admin/member/memo/insert.json', {
  			data : {
				mpNum : mpNum,
				memo : memo
			},
			//contentType: "application/x-www-form-urlencoded; charset=UTF-8",
			before : function() {
  				return confirm('메모등록 하시겠습니까?');
  			},
   			success : function(data, processResult) {
  				$("#memoList").html("");
  				$.each(data.memoList, function() {
  					
  							html = "<div id='memo"+this.seq+"'>";
  							html +="<div style='margin-bottom:10px; padding-right:10px;width:180px;float: left;' class='txt_l'>";
  							html +=this.registDate+ this.name ;
  								   
  							if ("${adminStaff.idx}" == this.idx){
  								html +="<a href='javascript:fnMemoDelete("+this.seq+")'>[삭제]</a>";
  							}
  							
  							html +="</div>";
  							html +="<div style='float: left;width:60%;'>"+this.memo+"</div>";
  							html +="<div style='clear: both;'></div>";
  							html +="</div>";
  							
  							$("#memoList").append(html);
  			    });
   			}
  		});
	} */
	
	function fn_point_write(_type, _tpl_idx,_i) {
		if ($("#ing_chk").val() == '1') {
            alert('처리중입니다. 잠시만 기다려주시기 바랍니다.');
        }else {
            if (_type == "1") {
                var result = confirm('등록하시겠습니까?');
            }
            else if(_type == "2") {
                var result = confirm('수정하시겠습니까?\n수정 후 복원되지 않습니다.');
            }
            else if(_type == "3") {
                var result = confirm('삭제하시겠습니까?\n삭제 후 복원되지 않습니다.');
            }

            if (result) {
                    $("#ing_chk").val('1');
                    if (_type == "1") {
                        if ($("#tpl_cash_s").val() == "") {
                            alert("수금액을 입력하시기 바랍니다.");
                            $("#ing_chk").val('');
                            return;
                        }else {
                           if (Left($("#tpl_cash_s").val(), 1) == "0") {
                                alert("수금액 첫숫자는 0이 될수 없습니다.");
                                $("#ing_chk").val('');
                                return;
                           }
                        }

                        if ($("#tpl_rate_s").val() == "" || $("#tpl_rate_s").val() == "0") {
                            alert("적립율을 선택해 주시기 바랍니다.");
                            $("#ing_chk").val('');
                            return;
                        }

                        if ($("#tpl_point_s").val() == "") {
                            alert("지급포인트 입력하시기 바랍니다.");
                            $("#ing_chk").val('');
                            return;
                        }
                        else {
                         if (Left($("#tpl_point_s").val(), 1) == "0") {
                                alert("지급포인트 첫숫자는 0이 될수 없습니다.");
                                $("#ing_chk").val('');
                                return;
                            }
                        }
                        $("#tpl_point_send").val($("#tpl_point_s").val());
                        $("#tpl_cash").val($("#tpl_cash_s").val());
                        $("#tpl_rate").val($("#tpl_rate_s").val());
                        $("#tpl_record_memo").val($("#tpl_record_memo_s").val());
                        $("#tpl_idx").val('');
                    }
                    else {

                        if ($("#tpl_cash_" + _i).val() == "") {
                            alert("수금액을 입력하시기 바랍니다.");
                            $("#ing_chk").val('');
                            return;
                        }
                        else {
                            if (Left($("#tpl_cash_" + _i).val(), 1) == "0") {
                                alert("수금액 첫숫자는 0이 될수 없습니다.");
                                $("#ing_chk").val('');
                                return;
                            }
                        }

                        if ($("#tpl_rate_" + _i).val() == "" || $("#tpl_rate_" + _i).val() == "0") {
                            alert("적립율을 선택해 주시기 바랍니다.");
                            $("#ing_chk").val('');
                            return;
                        }

                        if ($("#tpl_point_" + _i).val() == "") {
                            alert("지급포인트 입력하시기 바랍니다.");
                            $("#ing_chk").val('');
                            return;
                        }
                        else {
                            if (Left($("#tpl_point_" + _i).val(), 1) == "0") {
                                alert("지급포인트 첫숫자는 0이 될수 없습니다.");
                                $("#ing_chk").val('');
                                return;
                            }
                        }

                        $("#tpl_point_send").val($("#tpl_point_" + _i).val());
                        $("#tpl_cash").val($("#tpl_cash_" + _i).val());
                        $("#tpl_rate").val($("#tpl_rate_" + _i).val());
                        $("#tpl_record_memo").val($("#tpl_record_memo_" + _i).val());
                        $("#tpl_idx").val(_tpl_idx);
                    }
                    
                    $("#send_type").val(_type);
                    ASM.ajax.post('/admin/point/pointUpdate.json', {
              			data : $("#frm").serialize(),
               			success : function(data,processResult) {   		
               				$("#ing_chk").val('');
               				$('#listForm').attr("action","/admin/payment/payManageDetail.do");
               				$('#listForm').submit();
              			}
              		});
       	 	}
        }        
    }
    
    function Left(str, n) {
        if (n <= 0)
            return "";
        else if (n > String(str).length)
            return str;
        else
            return String(str).substring(0, n);
    }
    
    function change_cash_point(_idx)
    {
        if (_idx == "s") {
            if ($("#tpl_cash_s").val().length > 0) {
                $("#tpl_point_s").val( parseInt( ($("#tpl_cash_s").val()) * ( parseFloat($("#tpl_rate_s").val()) * 0.01 ) ) );
            }
            else {
                alert('수금액을 입력하시기 바랍니다.');
                return;
            }

        }
        else {
            if ($("#tpl_cash_" + _idx).val().length > 0) {                
                $("#tpl_point_" + _idx).val(parseInt(($("#tpl_cash_" + _idx).val()) * (parseFloat($("#tpl_rate_" + _idx).val()) * 0.01)));
            }
            else {
                alert('수금액을 입력하시기 바랍니다.');
                return;
            }
        }
    }
    
    function change_rate(_idx)
    {
        if (_idx == "s") {           
            $("#tpl_rate_s").val("0");
            $("#tpl_point_s").val("0");
        }
        else {
            $("#tpl_rate_" + _idx).val("0");
            $("#tpl_point_" + _idx).val("0");
        }
    }
    
    //미수금 계산
    function fnReceiveSet(){
    	var account_amt = ASM.util.replaceAll($('input[name=account_amt]').val(), ',', '');
    	var bid_amt = ASM.util.replaceAll($('input[name=successBid_amt]').val(), ',', '');
    	var discount_amt = ASM.util.replaceAll($('input[name=discountSuccessBid_amt]').val(), ',', '');
    	
    	var receive_amt = (bid_amt-discount_amt)-account_amt;
    	var comma_value = receive_amt+ '';
		comma_value = comma_value.replace(/\B(?=(\d{3})+(?!\d))/g, ",");
    	
    	
    	$("input[name=receive_amt]").val(comma_value);
    	
    }

</script>

</body>
</html>
