package kr.co.mrbid1.svc.announcement.taglib;

import java.io.IOException;

import javax.servlet.jsp.JspException;
import javax.servlet.jsp.JspWriter;
import javax.servlet.jsp.tagext.TagSupport;

import org.apache.commons.lang.StringUtils;

public class NoticeIconTag extends TagSupport {

	/**
	 * 
	 */
	private static final long serialVersionUID = -419610351206669390L;

	private Integer contractMethod; // 계약방법
	private Integer noticeType; // 공고타입
	private Integer bidType; // 입찰타입
	private Integer explainLimit; // 현필여부
	private String coWorkAccept; // 공동수급협정서접수여부
	private Integer coWorkAcceptClose; // 공동수급협정서마감일시
	private Integer lastNumber; // 정정 공고인 경우 마지막 공고 번호
	private String noticeOrgan; // 발주처
	
	/* (non-Javadoc)
	 * @see javax.servlet.jsp.tagext.TagSupport#doStartTag()
	 */
	@Override
	public int doStartTag() throws JspException {

		// image
		// - 수의	: /resources/front/images/common/mr_s1_icon01.gif
		// - 공동	: /resources/front/images/common/mr_s1_icon02.gif
		// - 견적	: /resources/front/images/common/mr_s1_icon03.gif
		// - 지명	: /resources/front/images/common/mr_s1_icon04.gif
		// - 직찰	: /resources/front/images/common/mr_s1_icon05.gif
		// - New	: /resources/front/images/common/mr_s1_icon06.gif
		// - 정정	: /resources/front/images/common/mr_s1_icon07.gif
		// - 취소	: /resources/front/images/common/mr_s1_icon08.gif
		// - 차수	: /resources/front/images/common/mr_s1_icon09.gif
		// - 연기	: /resources/front/images/common/mr_s1_icon010.gif
		// - 공의	: /resources/front/images/common/mr_s1_icon011.gif
		// - 공가	: /resources/front/images/common/mr_s1_icon012.gif
		// - 현필	: /resources/front/images/common/mr_s1_icon013.gif
		// - 낙찰	: /resources/front/images/common/mr_s1_icon014.gif
		// - 시담	: /resources/front/images/common/mr_s1_icon015.gif
		// - 여성   : /resources/front/images/common/mr_s1_icon016.gif
		// - 현장필	: /resources/front/images/common/mr_s2_icon01.gif
		// - 급		: /resources/front/images/common/mr_s2_icon02.gif
		// - 정		: /resources/front/images/common/mr_s2_icon03.gif
		// - 의무	: /resources/front/images/common/mr_s2_icon04.gif
		
		try {
			JspWriter out = pageContext.getOut();
			StringBuffer sb = new StringBuffer();
			
			if (contractMethod.intValue() >= 22 && contractMethod.intValue() <= 24
					|| contractMethod.intValue() == 59
					|| contractMethod.intValue() == 60
					|| contractMethod.intValue() == 62
					|| contractMethod.intValue() == 102
					|| contractMethod.intValue() == 104
					|| contractMethod.intValue() == 121) {
				
				sb.append("<span><img style=\"vertical-align:text-bottom\" src=\"/resources/front/images/common/mr_s1_icon01.gif\" alt=\"수의\" /></span>");
				
			} 
			
			if (contractMethod.intValue() == 171 || contractMethod.intValue() == 124) {
				
				sb.append("<span><img style=\"vertical-align:text-bottom\" src=\"/resources/front/images/common/mr_s1_icon016.gif\" alt=\"여성\" /></span>");
				
			}else if (contractMethod.intValue() == 13) {
				
				sb.append("<span><img style=\"vertical-align:text-bottom\" src=\"/resources/front/images/common/mr_s1_icon04.gif\" alt=\"지명\" /></span>");
				
			}
			
/*			else if ((contractMethod.intValue() >= 13 && contractMethod.intValue() <= 14 )
					|| (contractMethod.intValue() >= 39 && contractMethod.intValue() <= 43 )
					|| (contractMethod.intValue() >= 78 && contractMethod.intValue() <= 80)) {
				
				sb.append("<span><img src=\"/resources/front/images/common/mr_s1_icon08.gif\" alt=\"취소\" /></span>");
				
			}
*/			
			// 입찰정보타입
			if (!isPrevNotice()) {
				if (noticeType == 2) {
					sb.append("<span><img style=\"vertical-align:text-bottom\" src=\"/resources/front/images/common/mr_s1_icon08.gif\" alt=\"취소\" /></span>");
				} else if (noticeType == 1) {
					sb.append("<span><img style=\"vertical-align:text-bottom\" src=\"/resources/front/images/common/mr_s1_icon07.gif\" alt=\"정정\" /></span>");
				} else if (noticeType == 3) {
					sb.append("<span><img style=\"vertical-align:text-bottom\" src=\"/resources/front/images/common/mr_s1_icon010.gif\" alt=\"연기\" /></span>");
				}
			}
			
			// 입찰 종류
			if (!isPrevNotice()) {
				if (bidType == 1) {
					//sb.append("<span><img src=\"/resources/front/images/common/mr_s1_icon0.gif\" alt=\"전자\" /></span>");
				} else if (bidType == 2) {
					sb.append("<span><img style=\"vertical-align:text-bottom\" src=\"/resources/front/images/common/mr_s1_icon05.gif\" alt=\"방문(직찰)\" /></span>");
				}
			}
			
			// 역경매 여부
			if (contractMethod == 123) {
				
//				sb.append("<span><img src=\"/resources/front/images/common/mr_s1_icon0.gif\" alt=\"역경매\" /></span>");
				
			}
			
			// 현필 여부
			if (!isPrevNotice()) {
				if (explainLimit == 1) {
					sb.append("<span><img style=\"vertical-align:text-bottom\" src=\"/resources/front/images/common/mr_s1_icon013.gif\" alt=\"현필\" /></span>");
				}
			}
			
			// 공급도급표시 여부
			if (!isPrevNotice()) {
				if (StringUtils.equals(coWorkAccept, "분담")
						|| StringUtils.equals(coWorkAccept, "이행")
						|| StringUtils.equals(coWorkAccept, "가능")) {
					
					sb.append("<span><img style=\"vertical-align:text-bottom\" src=\"/resources/front/images/common/mr_s1_icon02.gif\" alt=\"공동도급\" /></span>");
					
				}
			}
	
			out.print(sb.toString());
			return SKIP_BODY;	
		} catch (IOException ex) {
			throw new JspException(ex.toString(), ex);
		}
	}

	/**
	 * 정정 공고 여부
	 * 
	 * @return
	 */
	private boolean isPrevNotice() {
		return lastNumber != null && lastNumber > 0 && !StringUtils.equals(noticeOrgan, "7");
	}
	public void setContractMethod(Integer contractMethod) {
		this.contractMethod = contractMethod;
	}
	public void setNoticeType(Integer noticeType) {
		this.noticeType = noticeType;
	}
	public void setBidType(Integer bidType) {
		this.bidType = bidType;
	}
	public void setExplainLimit(Integer explainLimit) {
		this.explainLimit = explainLimit;
	}
	public void setCoWorkAccept(String coWorkAccept) {
		this.coWorkAccept = coWorkAccept;
	}
	public void setCoWorkAcceptClose(Integer coWorkAcceptClose) {
		this.coWorkAcceptClose = coWorkAcceptClose;
	}
	public void setLastNumber(Integer lastNumber) {
		this.lastNumber = lastNumber;
	}
	public void setNoticeOrgan(String noticeOrgan) {
		this.noticeOrgan = noticeOrgan;
	}
}
