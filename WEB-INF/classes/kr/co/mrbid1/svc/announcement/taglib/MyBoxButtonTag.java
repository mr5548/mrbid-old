package kr.co.mrbid1.svc.announcement.taglib;

import java.io.IOException;

import javax.servlet.jsp.JspException;
import javax.servlet.jsp.JspWriter;
import javax.servlet.jsp.tagext.TagSupport;

import org.apache.commons.lang.StringUtils;

public class MyBoxButtonTag extends TagSupport {

	private static final long serialVersionUID = -6590818770714571043L;

	private final String LINK_URL_SUCCESS_BID_DETAIL = "/successbid/detail.do";
	
	private final String IMAGE_PATH_BTN_SUCCESS_BID = "http://www.mrbid1.co.kr/resources/front/images/common/mr_btn_effect.gif";
	private final String IMAGE_PATH_BTN_REQUEST = "http://www.mrbid1.co.kr/resources/front/images/common/mr_s1_icon16.gif";
	private final String IMAGE_PATH_BTN_BID = "http://www.mrbid1.co.kr/resources/front/images/common/mr_s1_icon17.gif";
	private final String IMAGE_PATH_BTN_CALCULATOR = "http://www.mrbid1.co.kr/resources/front/images/common/mr_s1_icon18.gif";
	
	private String isResult;
	
	private String companyName; //낙찰업체명(2019-8-6)
	
	private Integer number;
	
	// 투찰 마감일
	private Long closeBidTime;
	// 입찰 마감일
	private Long openBidTime;
	
	private Integer noticeOrgan;
	private Integer mbResult;
	private String requestCheck; //투찰실 신청버튼 유무
	
	private String mpAskSer;

	private String bidScript;
	public String getRequestCheck() {
		return requestCheck;
	}

	public void setRequestCheck(String requestCheck) {
		this.requestCheck = requestCheck;
	}

	private String bidG2BScript;
	private String requestScript;
	private String calculatorScript;
	
	private boolean admin;
	
	/* (non-Javadoc)
	 * @see javax.servlet.jsp.tagext.TagSupport#doStartTag()
	 */
	@Override
	public int doStartTag() throws JspException {
		
		try {
			JspWriter out = pageContext.getOut();
			StringBuffer sb = new StringBuffer();
			
			sb.append("<span>");
			
			// 결과 등록이 완료된 경우
			/*if (StringUtils.equals(isResult, "Y")) {
				
				String linkUrl = LINK_URL_SUCCESS_BID_DETAIL + "?number=" + number;
				
				sb.append("<a href=\"" + linkUrl + "\">");
				sb.append("<img src=\"" + IMAGE_PATH_BTN_SUCCESS_BID + "\" alt=\"개찰결과보기\" />");
				sb.append("</a>");
				
			} else {
				
				long currentDate = System.currentTimeMillis() / 1000;
				
				// 투찰 되지 않은 경우
				//if (closeBidTime > currentDate || true) {
				if (closeBidTime > currentDate) {
					
					// 나라장터인 경우
					if (isG2B()) {

						// 투찰 버튼 설정
						sb.append(makeImage(IMAGE_PATH_BTN_BID, bidG2BScript));
						
					// 나라장터가 아닌 경우
					} else {
						// 신청 버튼 설정
						sb.append(makeImage(IMAGE_PATH_BTN_REQUEST, requestScript));
						
						// 투찰 버튼 설정
						sb.append(makeImage(IMAGE_PATH_BTN_BID, bidScript));
					}
				} 
				
				// 입찰 마감일이 지나지 않은 경우
				if (openBidTime > currentDate
						&& StringUtils.equals(mpAskSer, "ser_bidin")
						&& admin) {

					// 신청 버튼 설정
					sb.append(makeImage(IMAGE_PATH_BTN_CALCULATOR, calculatorScript));
					
				}
			}*/
			
			long currentDate = System.currentTimeMillis() / 1000;
			
			// 결과 등록이 완료된 경우
			// 재입찰,유찰,취소인경우 표시 안되도록 조건 추가(2019-8-6)
            if (StringUtils.equals(isResult, "Y")&&(!companyName.equals("재입찰")&&!companyName.equals("유찰")&&!companyName.equals("취소"))) {
				
				String linkUrl = LINK_URL_SUCCESS_BID_DETAIL + "?number=" + number;
				
				sb.append("<a href=\"" + linkUrl + "\">");
				sb.append("<img src=\"" + IMAGE_PATH_BTN_SUCCESS_BID + "\" alt=\"개찰결과보기\" />");
				sb.append("</a>");
				
				//2019.8.6 이차장 요청, 투찰마감시간 비교해서 표시
				if (closeBidTime > currentDate) {
					
					// 나라장터인 경우
					if (isG2B()) {
						// 투찰 버튼 설정
						sb.append("&nbsp;"+makeImage(IMAGE_PATH_BTN_BID, bidG2BScript));
					// 나라장터가 아닌 경우
					} else {
						//분석공고 상세화면에서 투찰실 신청체크한 경우만 표시함,2017-02-15
						if(requestCheck.equals("Y")){
						// 신청 버튼 설정
						sb.append("&nbsp;"+makeImage(IMAGE_PATH_BTN_REQUEST, requestScript));
						}
						
						// 투찰 버튼 설정
						sb.append("&nbsp;"+makeImage(IMAGE_PATH_BTN_BID, bidScript));
					}
				}
			}else {
				
				// 투찰 되지 않은 경우
				//if (closeBidTime > currentDate || true) {
				if (closeBidTime > currentDate) {
					
					// 나라장터인 경우
					if (isG2B()) {

						// 투찰 버튼 설정
						sb.append(makeImage(IMAGE_PATH_BTN_BID, bidG2BScript));
						
					// 나라장터가 아닌 경우
					} else {
						//분석공고 상세화면에서 투찰실 신청체크한 경우만 표시함,2017-02-15
						if(requestCheck.equals("Y")){
						// 신청 버튼 설정
						sb.append(makeImage(IMAGE_PATH_BTN_REQUEST, requestScript));
						}
						
						// 투찰 버튼 설정
						sb.append("&nbsp;"+makeImage(IMAGE_PATH_BTN_BID, bidScript));
					}
				} 
				
				// 입찰 마감일이 지나지 않은 경우
				if (openBidTime > currentDate
						&& StringUtils.equals(mpAskSer, "ser_bidin")
						&& admin) {

					// 신청 버튼 설정
					sb.append(makeImage(IMAGE_PATH_BTN_CALCULATOR, calculatorScript));
					
				}
			}

			sb.append("</span>");
			
			out.print(sb.toString());
			return SKIP_BODY;	
		} catch (IOException ex) {
			throw new JspException(ex.toString(), ex);
		}
	}
	
	/**
	 * 이미지 생성
	 * 
	 * @param imagePath
	 * @param onclick
	 * @return
	 */
	private String makeImage(String imagePath , String onclick) {
		StringBuffer sb = new StringBuffer();

		sb.append("<img ");
		sb.append("src=\"" + imagePath + "\" ");
		if (StringUtils.isNotEmpty(onclick)) {
			sb.append("onclick=\"" + onclick + "\" ");
			sb.append("style=\"cursor:pointer;\"");
		}
		sb.append(" />");
		
		return sb.toString();
	}

	/**
	 * 공고기관이 G2B인지 확인
	 * 
	 * @return
	 */
	private boolean isG2B() {
		return noticeOrgan == 1 || noticeOrgan == 2;
	}
	
	/**
	 * 사용자가 투찰확인 했는지 여부
	 * 
	 * @return
	 */
	private boolean isCheckBid() {
		return mbResult == 1 || mbResult == 3;
	}
	
	/**
	 * 사용자가 신청 확인 했는지 여부
	 * 
	 * @return
	 */
	private boolean isCheckRequest() {
		return mbResult == 2 || mbResult == 3;
	}

	public void setIsResult(String isResult) {
		this.isResult = isResult;
	}
	
	public void setNumber(Integer number) {
		this.number = number;
	}

	public void setCloseBidTime(Long closeBidTime) {
		this.closeBidTime = closeBidTime;
	}

	public void setOpenBidTime(Long openBidTime) {
		this.openBidTime = openBidTime;
	}

	public void setNoticeOrgan(Integer noticeOrgan) {
		this.noticeOrgan = noticeOrgan;
	}

	public void setMbResult(Integer mbResult) {
		this.mbResult = mbResult;
	}

	public void setMpAskSer(String mpAskSer) {
		this.mpAskSer = mpAskSer;
	}

	public void setBidScript(String bidScript) {
		this.bidScript = bidScript;
	}

	public void setBidG2BScript(String bidG2BScript) {
		this.bidG2BScript = bidG2BScript;
	}

	public void setRequestScript(String requestScript) {
		this.requestScript = requestScript;
	}

	public void setCalculatorScript(String calculatorScript) {
		this.calculatorScript = calculatorScript;
	}

	public void setAdmin(boolean admin) {
		this.admin = admin;
	}

	public void setCompanyName(String companyName) {
		this.companyName = companyName;
	}
	
	
}
