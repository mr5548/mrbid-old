<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/WEB-INF/jsp/common/layout/includeCommon.jsp" %>
<%--
/**
 * 사용자 포인트조회
 * @since 2015.11.09
 * @version 1.0
 * @see
 * <pre>
 *  == 개정이력(Modification Information) ==
 *   수정일      		수정자           수정내용
 *  -------    		--------    ---------------------------
 * </pre>
 */
--%>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<body>
<!--[검색옵션]-->
<form name="searchForm" id="searchForm" action="/myPointList.do">
<input type="hidden" name="excelYn" id="excelYn" />
<input type="hidden" name="searchLocal" id="searchLocal" />
<input type="hidden" name="searchLicenseSort" id="searchLicenseSort" />
<input type="hidden" name="pageIndex" id="pageIndex" value="${paginationInfo.currentPageNo }" />
<input type="hidden" name="searchTplType" value="${search.searchTplType}"/>
<input name="startTimeInfo" id="startTimeInfo" type="hidden" value="${search.startTimeInfo }" />
<input name="endTimeInfo" id="endTimeInfo" type="hidden" value="${search.endTimeInfo }" />
<input name="periodKey" id="periodKey" type="hidden" value="${search.periodKey }" />
						
<ul class="tab">
 	<li ${empty search.periodKey ? 'class="on"':''}><a href="javascript:searchTimePeriodList('');">전체</a></li>
  	<li ${search.periodKey eq '1W' ? 'class="on"':''}><a href="javascript:searchTimePeriodList('1W');">1주일</a></li>
 	<li ${search.periodKey eq '1M' ? 'class="on"':''}><a href="javascript:searchTimePeriodList('1M');">1개월</a></li>
 	<li ${search.periodKey eq '3M' ? 'class="on"':''}><a href="javascript:searchTimePeriodList('3M');">3개월</a></li>
 	<li ${search.periodKey eq '6M' ? 'class="on"':''}><a href="javascript:searchTimePeriodList('6M');">6개월</a></li>
 	<li ${search.periodKey eq '12M' ? 'class="on"':''} class="last"><a href="javascript:searchTimePeriodList('12M');">12개월</a></li>
</ul> <!-- //tab -->
<!--[검색옵션 end]-->
<div class="table_box">
        <c:if test="${!empty search.periodKey}">
        <div class="tb_top">
		<p>${search.startTimeInfo} ~ ${search.endTimeInfo} 까지의 내역</p>
		</div>
		</c:if>
		<div class="tb_top">
         <p><b><font color="red">분석금액 포인트</font>는  검색조건을 <font color="red">'분석금액'</font>으로 선택하시면 확인하실수 있습니다</b></p>
         <div>  검색조건:            
             <select name="searchTpl_category" id="searchTpl_category" class="select" onchange="javascript:goBiddingList1(1)">
				<option value="전체" selected>전체</option>
				<optgroup label="적립">
				<option value="회원가입" ${search.searchTpl_category eq '회원가입' ? "selected":""}>회원가입</option>
				<option value="수수료납부" ${search.searchTpl_category eq '수수료납부' ? "selected":""}>수수료납부</option>
				<option value="출석" ${search.searchTpl_category eq '출석' ? "selected":""}>출석</option>
				<option value="분석금액" ${search.searchTpl_category eq '분석금액' ? "selected":""}>분석금액</option>
				<option value="소개포인트" ${search.searchTpl_category eq '소개포인트' ? "selected":""}>소개포인트</option>
				<option value="룰렛" ${search.searchTpl_category eq '룰렛' ? "selected":""}>룰렛</option>
				</optgroup>
				<optgroup label="사용">
				<option value="수수료할인" ${search.searchTpl_category eq '수수료할인' ? "selected":""}>수수료할인</option>
				<option value="상품권" ${search.searchTpl_category eq '상품권' ? "selected":""}>상품권</option>
				<option value="응모권" ${search.searchTpl_category eq '응모권' ? "selected":""}>응모권</option>
				<option value="기프티콘" ${search.searchTpl_category eq '기프티콘' ? "selected":""}>기프티콘</option>
				<option value="쇼핑몰" ${search.searchTpl_category eq '쇼핑몰' ? "selected":""}>쇼핑몰</option>
				</optgroup>
             </select>
         </div>
     </div>
     
     <table width="100%" class="table010 tb_10">
         <caption>목록</caption>
         <colgroup>
             <col width="15%"/>
             <col width="10%"/>
             <col width="15%"/>
             <col width=""/>
             <col width="10%"/>
             <col width="10%"/>
             <col width="10%"/>
         </colgroup>

         <thead>
             <tr>
                 <th scope="col" class="bod_l">적립일</th>
                 <th scope="col">유형</th>
                 <th scope="col">구분</th>
                 <th scope="col">포인트내역</th>
                 <th scope="col">적립포인트</th>
                 <th scope="col">사용포인트</th>
                 <th scope="col" class="bod_r">처리현황</th>
             </tr>
         </thead>
         <tbody>
             <c:forEach items="${resultList}" var="result" varStatus="status">
             <c:if test="${result.tplCategory != '3년만료'}">
			 <tr>
				<td class="bod_l">${result.tplRegdateStr}</td>
				<td>${result.tplType eq '1' ? "적립":"사용"}</td>
				<td>
					<c:choose>
					<c:when test="${fn:indexOf(result.tplCategory,'이행')>-1}">이행율</c:when>
					<c:otherwise>${result.tplCategory}</c:otherwise>
					</c:choose>
				</td>
				
				<!-- 적립/사용내용 -->
				<c:choose>
					<c:when test="${fn:indexOf(result.tplCategory,'이행')>-1}">
						<td class="txt_l">
						<c:if test="${!empty result.tplEtc}">
						${fn:substring(result.tplCategory,8,10)}월 이행율 <c:if test="${!empty result.tplEa}">(${result.tplEa}%)</c:if>
						<button type="button" class="button orange small" onclick="javascript:goMybox('${result.tplCategory}')">이행율 상세조회</button>
						<br/>(${result.tplEtc})
						</c:if>
						<c:if test="${empty result.tplEtc}">
						${fn:substring(result.tplCategory,8,10)}월 ${result.tplTxt}
						<button type="button" class="button orange small" onclick="javascript:goMybox('${result.tplCategory}')">이행율 상세조회</button>
						</c:if>
						</td>
					</c:when>
					<c:when test="${result.tplCategory eq '회원가입'}"><td title="${result.inputDt} 가입을 감사합니다.">신규가입</td></c:when>
					<c:when test="${result.tplCategory eq '수수료납부'}">
						<c:if test="${!empty result.tplEtc}">
						<%-- <td class="txt_l" title='${result.openBidTime} "${result.noticeName}" 낙찰을 축하합니다'>
						<a href="/successbid/detail.do?number=${result.tplEa}">${result.inputDt} 수수료납부 <c:if test="${!empty result.tplEtc}">(${result.tplEtc})</c:if></a>
						</td> --%>
						<td>${result.inputDt} 수수료납부</td>
						</c:if>
						<c:if test="${empty result.tplEtc}">
						<td title='낙찰을 축하합니다'>${result.tplTxt}</td>
						</c:if>
					</c:when>
					<c:when test="${result.tplCategory eq '상품권'}">
						<td <c:if test="${result.tplState eq '2'}">title="발송되었습니다"</c:if> <c:if test="${result.tplState eq '1'}">title="발송준비중입니다"</c:if>>
						<c:if test="${!empty result.tplEa}">${result.inputDt} 상품권 ${result.tplEa}매</c:if>
						<c:if test="${empty result.tplEa}">${result.tplTxt}</c:if>
						<br/>신청자:${result.tplRecordName}, 휴대전화:${result.tplRecordHp}
						<br/>주소:(${result.tplRecordZip}) ${result.tplRecordAddress1} ${result.tplRecordAddress2}
						</td>
					</c:when>
					<c:when test="${result.tplCategory eq '기프티콘'}">
					<td <c:if test="${result.tplState eq '2'}">title="발송되었습니다"</c:if> <c:if test="${result.tplState eq '1'}">title="발송준비중입니다"</c:if>>${result.tplTxt}<br/> (
					<c:forTokens var="giftNm" items="${result.tplEa}" delims="," varStatus="subSta">
						<c:forTokens var="giftNm2" items="${giftNm}" delims="_" varStatus="subSta2">
						    <c:if test="${subSta2.index eq 0}">
						    	<c:if test="${giftNm2 eq '1'}">커피</c:if>
								<c:if test="${giftNm2 eq '2'}">치킨</c:if>
								<c:if test="${giftNm2 eq '3'}">피자</c:if>
								<c:if test="${giftNm2 eq '4'}">베스킨라빈스</c:if>
								<c:if test="${giftNm2 eq '5'}">던킨</c:if>
								<c:if test="${giftNm2 eq '6'}">배달의민족</c:if>
								<c:if test="${giftNm2 eq '7'}">파리바게트</c:if>
								<c:if test="${giftNm2 eq '8'}">스타벅스</c:if>
								<c:if test="${giftNm2 eq '9'}">올리브영</c:if>
						    </c:if>
						    <c:if test="${subSta2.index eq 1}">${giftNm2 }</c:if>
						    
						</c:forTokens>
						<c:if test="${!subSta.last}">,</c:if>
					</c:forTokens>
					)
					</td>
					</c:when>
					<c:when test="${result.tplCategory eq '쇼핑몰'}">
					<td <c:if test="${result.tplState eq '2'}">title="발송되었습니다"</c:if> <c:if test="${result.tplState eq '1'}">title="발송준비중입니다"</c:if>>${result.tplTxt} (
						<c:forTokens var="giftNm2" items="${result.tplEa}" delims="_" varStatus="subSta2">
						    ${giftNm2}<c:if test="${subSta2.index eq 1}">개</c:if>
						</c:forTokens>
						<c:if test="${!subSta.last}"></c:if>
					)
					</td>
					</c:when>
					<c:otherwise>
					<td>${result.tplTxt}</td>
					</c:otherwise>
				</c:choose>
				<!--// 적립/사용내용 -->
				
				<td><c:if test="${result.tplType eq '1'}">${result.tplPoint>0 ? "(+)":""}<fmt:formatNumber value="${result.tplPoint}" pattern="#,###" /></c:if></td>
				<td><c:if test="${result.tplType eq '2'}">${result.tplPoint>0 ? "(-)":""}<fmt:formatNumber value="${result.tplPoint}" pattern="#,###" /></c:if></td>
				<td class="bod_r">
					<c:if test="${result.tplState eq '0'}"><span style="color:#8A2BE2;font-weight: bold;">신청완료</span></c:if>
					<c:if test="${result.tplState eq '1'}"><span style="color:#20B2AA;font-weight: bold;">처리중</span></c:if>
					<c:if test="${result.tplState eq '2'}"><span style="color:red;font-weight: bold;">처리완료</span></c:if>
					<c:if test="${result.tplState eq '3'}"><span style="color:#6495ED;font-weight: bold;">취소신청</span></c:if>
				</td>
			</tr>
			</c:if>
		</c:forEach>
		<c:if test="${empty resultList}">
			<tr>
				<td colspan="7">검색된 내용이 없습니다.</td>
			</tr>
		</c:if>
         </tbody>

     </table>
</div> <!-- //table_box -->
 
 <!--[Paging]-->
 <div class="page">
     <div class="page_box">
         <ui:pagination paginationInfo = "${paginationInfo}" type="front" jsFunction="goBiddingList1"/>
         <div class="clear"></div>
     </div>
 </div>
 <!--[Paging end]-->
</form>

<script type="text/javascript">
$(document).ready(function() {
	
	$('#recordCountPerPage1').bind('change', function(e) {
		goBiddingList(1,1);
	});
	
	$('#recordCountPerPage2').bind('change', function(e) {
		goBiddingList(1,2);
	});
	
	// 엑셀 다운로드 버튼 바인딩
	$('#excel1').bind('click', function(e) {
		e.preventDefault();

		$('#excelYn1').val('Y');
		$("#searchForm1").submit();
	});
	
	// 엑셀 다운로드 버튼 바인딩
	$('#excel2').bind('click', function(e) {
		e.preventDefault();

		$('#excelYn2').val('Y');
		$("#searchForm2").submit();
	});
});

//검색 기간 변경 바인딩
function searchTimePeriodList(value){
		var seperator = '-';

		var startDateStr = '';
		var endDateStr = '';
		
		if (value != '') {
			var endDate = new Date();
			var startDate = new Date();
			
			if (value == '1W') {
				startDate.setDate(startDate.getDate() - 7);
			} else if (value.indexOf('M') > -1) {
				var prev = Number(value.replace('M', ''));
				startDate.setMonth(startDate.getMonth() - prev);
			}
			
			console.log(startDate.getMonth());
			startDateStr += startDate.getFullYear();
			startDateStr += seperator;
			startDateStr += ASM.util.leftPad(startDate.getMonth() + 1, 2, '0');
			startDateStr += seperator;
			startDateStr += ASM.util.leftPad(startDate.getDate(), 2, '0');
			
			endDateStr += endDate.getFullYear();
			endDateStr += seperator;
			endDateStr += ASM.util.leftPad(endDate.getMonth() + 1, 2, '0');
			endDateStr += seperator;
			endDateStr += ASM.util.leftPad(endDate.getDate(), 2, '0');

		}
		
		$('#periodKey').val(value);
		$('#startTimeInfo').val(startDateStr);
		$('#endTimeInfo').val(endDateStr);
		
		
		goBiddingList1(1);
} 


</script>

</body>
</html>