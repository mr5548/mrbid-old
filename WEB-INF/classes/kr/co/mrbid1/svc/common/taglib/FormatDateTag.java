package kr.co.mrbid1.svc.common.taglib;

import org.apache.commons.lang.StringUtils;
import org.apache.commons.lang.time.DateFormatUtils;

import anselm.core.taglib.support.FormatDateSupport;


public class FormatDateTag extends FormatDateSupport  {

	private static final long serialVersionUID = -1443675232884692514L;

	private String view;

	public void setView(String view) {
		this.view = view;
	}

	@Override
	protected String getDate(Integer date, String def, String pattern) {
		if (date == null || date == 0) {
			return StringUtils.defaultString(def, "");
		}
		return DateFormatUtils.format(Long.valueOf(date) * 1000, pattern);
	};
	
	@Override
	protected String getDate(Long date, String def, String pattern) {
		if (date == null || date == 0) {
			return StringUtils.defaultString(def, "");
		}
		return DateFormatUtils.format(date * 1000, pattern);
	};
	
	@Override
	protected String getDefaultFormat() {
		return "yyyyMMddHHmmss";
	}

	@Override
	protected String getDefaultPattern() {
		if (StringUtils.equals(view, "simple")) {
			return "MM/dd HH:mm";
		} else if(StringUtils.equals(view, "nowDate")){
			return "yyyy-MM-dd";
		} else{
			return "yyyy/MM/dd HH:mm";
		}
	}
	
}
