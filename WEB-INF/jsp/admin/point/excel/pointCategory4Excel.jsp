<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/WEB-INF/jsp/common/layout/includeCommon.jsp" %>
<%@ page import="anselm.core.collection.ResultDataMap" %>
<%--
/**
 * 포인트사용현황 엑셀
 * @version 1.0
 * @see
 * <pre>
 *  == 개정이력(Modification Information) ==
 *   수정일      		수정자           수정내용
 *  -------    		--------    ---------------------------
 * </pre>
 */
--%>
<%
	ResultDataMap adminName = (ResultDataMap)request.getAttribute("adminStaff");
	excelSetting(response,  "포인트지급현황");
%>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
<%-- <jsp:include page="/WEB-INF/jsp/common/layout/includeExcelHead.jsp" />
</head> --%>
<meta http-equiv='Content-Type' content='application/vnd.ms-excel; charset=utf-8'/>
<!-- <meta http-equiv="Content-Type" content="text/html; charset=utf-8" /> -->
<title>관리자페이지_포인트지급현황</title>

<style>
/* 웹폰트 적용 */
@import url(http://fonts.googleapis.com/earlyaccess/nanumgothic.css);

* { padding:0; margin:0; }

/* reset style [start] */
html, body, div, span, object, iframe, h1, h2, h3, h4, h5, h6, p, blockquote, pre, a, abbr, address, big, cite, code, href, del, dfn, em, font, img, ins, q, s, samp, small, strike, strong, sub, sup, tt, var, b, u, i, dl, dt, dd, ol, ul, li, fieldset, form, label, legend, table, caption, tbody, tfoot, thead, tr, th, td { margin:0; padding:0; border:0; } /* vertical-align: baseline; outline: 0;  */


body { line-height:16px; font-size:12px; color:#555; font-family:"Nanum Gothic", "Tahoma", "Dotum", "Arial", "sans-serif"; transform:scale(0.5)}

ol, ul, li { list-style:none;}
blockquote, q { quotes:none;}

ul, li, a, img { margin: 0; padding: 0;}
ins { text-decoration:none;}
del { text-decoration:line-through;}

table { border-spacing:0; border-collapse: collapse;}
address,caption,cite,code,dfn,em,th,var { font-style:normal; font-weight:normal;} /*  */
legend { display:block; overflow:hidden; position:absolute;left:0; top:-5000px; visibility:hidden; height:0; width:0; font-size:0;}
fieldset { border:0 none;}
caption { visibility:hidden; width:0; height:0; font-size:0; line-height: 0;}
select, input, textarea { padding-left:5px; height:20px; font-size:12px; color:#555;  border: 1px solid #707070; }


input, select, th, td { margin: 0; padding: 0; vertical-align: middle;}
img, label	{ vertical-align: middle;}
img	{ border:0; }
input[type=radio] {border:0;}
input[type=checkbox] {border:0;}

a { vertical-align: middle; text-decoration: none;}
.clear { clear:both;}

p, th, td { line-height:24px;}
.hidden {position:absolute; top:-9999px; height:0; width:0; overflow:hidden; visibility:hidden;}

@font-face { /* 나눔고딕 Regular */
  font-family: 'Nanum Gothic';
  font-style: normal;
  font-weight: 400;
  src: url(//fonts.gstatic.com/ea/nanumgothic/v5/NanumGothic-Regular.eot);
  src: url(//fonts.gstatic.com/ea/nanumgothic/v5/NanumGothic-Regular.eot?#iefix) format('embedded-opentype'),
       url(//fonts.gstatic.com/ea/nanumgothic/v5/NanumGothic-Regular.woff2) format('woff2'),
       url(//fonts.gstatic.com/ea/nanumgothic/v5/NanumGothic-Regular.woff) format('woff'),
       url(//fonts.gstatic.com/ea/nanumgothic/v5/NanumGothic-Regular.ttf) format('truetype');
}
@font-face { /* 나눔고딕 Bold */
  font-family: 'Nanum Gothic';
  font-style: normal;
  font-weight: 700;
  src: url(//fonts.gstatic.com/ea/nanumgothic/v5/NanumGothic-Bold.eot);
  src: url(//fonts.gstatic.com/ea/nanumgothic/v5/NanumGothic-Bold.eot?#iefix) format('embedded-opentype'),
       url(//fonts.gstatic.com/ea/nanumgothic/v5/NanumGothic-Bold.woff2) format('woff2'),
       url(//fonts.gstatic.com/ea/nanumgothic/v5/NanumGothic-Bold.woff) format('woff'),
       url(//fonts.gstatic.com/ea/nanumgothic/v5/NanumGothic-Bold.ttf) format('truetype');
}
@font-face { /* 나눔고딕 ExtraBold */
  font-family: 'Nanum Gothic';
  font-style: normal;
  font-weight: 800;
  src: url(//fonts.gstatic.com/ea/nanumgothic/v5/NanumGothic-ExtraBold.eot);
  src: url(//fonts.gstatic.com/ea/nanumgothic/v5/NanumGothic-ExtraBold.eot?#iefix) format('embedded-opentype'),
       url(//fonts.gstatic.com/ea/nanumgothic/v5/NanumGothic-ExtraBold.woff2) format('woff2'),
       url(//fonts.gstatic.com/ea/nanumgothic/v5/NanumGothic-ExtraBold.woff) format('woff'),
       url(//fonts.gstatic.com/ea/nanumgothic/v5/NanumGothic-ExtraBold.ttf) format('truetype');
}




/********************************************************************************************************************************************/


.top_box			{ margin-bottom:40px; }
.top_box:after		{ clear:both; display:block; content:""; }
h1					{ float:left; width:auto; margin:40px 0 40px 40px; color: #444; font: bold 50px "Nanum Gothic", "Tahoma", "Dotum", "Arial", "sans-serif"; }
.top_box table		{ float:right; width:1000px; height:150px; font-size:15px; border:1px solid #444; }
.top_box table th	{ padding:10px 0; font-weight:bold; border-right:1px solid #444; border-bottom:1px solid #444; height:50px;}
.top_box table td	{ text-align:center; border-right:1px solid #444; }

.cont_box			{ margin-bottom:10px; padding:10px 0; }
.table_top:after	{ clear:both; display:block; content:""; }
.tb_left			{ float:left; padding:10px; font-weight:bold; font-size:14px; border:dotted 1px #555; }
.tb_left span		{ display:inline-block; padding-left:150px; }
.tb_right			{ float:right; padding-right:5px; font-size:14px; }
.table00			{ width:1200px;font-size:12px; }
.table00 td			{ fheight:50px; }
.table01			{ font-size:12px; }
.table01 th			{ height:50px; padding:5px; color:#fff; font-weight:bold; border-right:solid 1px #fff; border-bottom:solid 1px #fff; background-color:#555; }
.table01 td			{ height:80px; padding:5px; text-align:center; border-right:solid 1px #fff; border-bottom:solid 1px #fff; background-color:#eee; }
.table01 td.number	{ font-weight:bold; } 
.table01 td.txt_r	{ text-align:right; }
.table01 .total		{ font-weight:bold; }
.table01 .total td	{ border:none; background-color:#ffeac1; }

.bottom_box			{ margin-top:50px; padding:5px; text-align:right; font-weight:bold; font-size:14px; background-color:#ffeac1; }
.bottom_box strong	{ padding-left:300px; color:#ff0e0e; }
</style>

</head>
<jsp:useBean id="now" class="java.util.Date" />
<body>
	
	<div class="table_box" >
        <table class="table00" width="933px" style='border-collapse:collapse;table-layout:fixed;width:701pt;'>
            <thead>
            	<tr style="height:100px">
            	<!-- <th colspan="6"><h1>포인트 지급현황</h1></th> -->
            	<!-- <th colspan="10"><img src="http://www.mrbid1.co.kr/resources/admin/images/common/20230302_2.jpg"/></th> -->
            	<th colspan="10"><img src="http://www.mrbid1.co.kr/resources/admin/images/common/20230302_renew.jpg"/></th>
            	<!-- <th colspan="10"><img src="/resources/admin/images/common/20230302_renew.jpg"/></th> -->
            	</tr>
            	<!-- <tr>
            	    <th rowspan="2" colspan="6"><h1>포인트 지급현황</h1></th>
                	<th style="border:solid 1px #444;height:50px;">&nbsp;</th>
                	<th style="font-weight:bold; font-size:14px;border:solid 1px #444;width:200px">담당</th>
                	<th style="font-weight:bold; font-size:14px;border:solid 1px #444;width:200px">과장</th>
                	<th style="font-weight:bold; font-size:14px;border:solid 1px #444;width:200px">대표이사</th>
                </tr>
                <tr>
                	<td style="border:solid 1px #444;font-weight:bold; font-size:14px;text-align:center;height:100px;">결<br /><br />재</td>
                    <td style="border:solid 1px #444;width:200px">&nbsp;</td>
                    <td style="border:solid 1px #444;">&nbsp;</td>
                    <td style="border:solid 1px #444;">&nbsp;</td>
                </tr> -->
                <tr>
            	    <th colspan="10">&nbsp;</th>
                </tr>
                <tr>
            	    <th colspan="10" style="text-align:right;">일자 :  <fmt:formatDate value="${now}" pattern="yyyy/MM/dd"/></th>
                </tr>
            </thead>
        </table>
    </div>

	<div class="cont_box">
    	<div class="table_box">
            <table class="table01" width="933px" style='border-collapse:collapse;table-layout:fixed;width:100%'>
            	<colgroup>
                	<col width="5%" />
                	<col width="10%" />
                	<col width="15%" />
                	<col width="10%" />
                	<col width="10%" />
                	<col width="10%" />
                	<col width="300px" />
                	<col width="10%" />
                	<col width="10%" />
                	<col width="10%" />
                </colgroup>
                
                <thead>
                	<tr>
                    	<th scope="col" rowspan="2" style="height:50px">연번</th>
                    	<th scope="col" rowspan="2">접수일자</th>
                    	<th colspan="4">업체현황</th>
                    	<th colspan="4" style="width:600px">포인트</th>
                    </tr>
                    <tr>
                    	<th scope="col">업체명</th>
                    	<th scope="col">대표자</th>
                    	<th scope="col">신청자</th>
                    	<th scope="col">핸드폰번호</th>
                    	<th scope="col" style="width:300px">지급구분</th>
                    	<th scope="col" style="width:200px">현재포인트</th>
                    	<th scope="col" style="width:200px">신청포인트</th>
                    	<th scope="col" style="width:200px">잔액포인트</th>
                    </tr>
                </thead>
                <tbody>
                	<c:set var="sumPoint" value="0"/>
                	<c:forEach items="${resultList}" var="result" varStatus="status">
                	<c:set var="sumPoint" value="${sumPoint+result.tplPoint}"/>
                	<tr>
                    	<td class="number">${status.count}</td>
                    	<td>${result.tplRegdateStr}</td>
                    	<td>${result.tmiName}</td>
                    	<td>${result.mpPresident}</td>
                    	<td>${result.tplRecordName}</td>
                    	<td>${result.tplRecordHp}
                    	    <c:if test="${!empty result.tplRecordZip}"><br/>(${result.tplRecordZip})${result.tplRecordAddress1}&nbsp;${result.tplRecordAddress2}</c:if>
                    		<c:if test="${result.tplCategory eq '쇼핑몰'}">
									<br/><font color="green">(주문정보: ${result.tplEa})</font>
									</c:if>
                    		</td>
                    	<td style="width:300px;word-breadk;break-all;">${result.tplCategory}
                    	<c:if test="${result.tplCategory eq '기프티콘'}">
									<br/>(<c:forTokens var="giftNm" items="${result.tplEa}" delims="," varStatus="subSta">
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
										    <c:if test="${subSta2.index eq 1}">${giftNm2 }
										    </c:if>
										    
										</c:forTokens>
										<c:if test="${!subSta.last}">,</c:if>
									</c:forTokens>)
									</c:if>
                    	</td>
                    	<td class="txt_r">
                    	<c:choose>
	                    		<c:when test="${empty result.tplPrePoint}">
	                    		<fmt:formatNumber value="${result.tplPoint+result.tmiPoint}" pattern="#,###" />
	                    		</c:when>
	                    		<c:otherwise>
	                    		<fmt:formatNumber value="${result.tplPrePoint}" pattern="#,###" />
	                    		</c:otherwise>
	                    	</c:choose>
                    	</td>
                    	<td class="txt_r"><fmt:formatNumber value="${result.tplPoint}" pattern="#,###" /></td>
                    	<td class="txt_r">
	                    	<c:choose>
	                    		<c:when test="${empty result.tplPrePoint}">
	                    		<fmt:formatNumber value="${result.tmiPoint}" pattern="#,###" />
	                    		</c:when>
	                    		<c:when test="${result.tplType eq '1'}">
	                    		<fmt:formatNumber value="${result.tplPrePoint+result.tplPoint}" pattern="#,###" />
	                    		</c:when>
	                    		<c:when test="${result.tplType eq '2'}">
	                    		<fmt:formatNumber value="${result.tplPrePoint-result.tplPoint}" pattern="#,###" />
	                    		</c:when>
	                    	</c:choose>
                    	</td>
                    </tr>
                    </c:forEach>
                    <tr class="total">
                    	<td colspan="9">총 신 청 금 액</td>
                    	<td><fmt:formatNumber value="${sumPoint}" pattern="#,###" /></td>
                    </tr>
                </tbody>
            </table>
        </div>
    </div> <!-- //cont_box -->
    
</body>
</html>