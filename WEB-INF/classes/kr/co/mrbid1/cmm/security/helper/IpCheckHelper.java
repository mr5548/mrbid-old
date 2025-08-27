package kr.co.mrbid1.cmm.security.helper;

import java.util.List;

import javax.servlet.http.HttpServletRequest;

import org.apache.commons.lang.StringUtils;

import anselm.core.util.IpUtil;

public class IpCheckHelper {

	private boolean check;
	private String serverIp;
	private List<String> allowAdminIpList;

	public void setCheck(boolean check) {
		this.check = check;
	}

	public void setAllowAdminIpList(List<String> allowAdminIpList) {
		this.allowAdminIpList = allowAdminIpList;
	}

	/**
	 * Admin에 허용된 Ip인지 확인한다.
	 * 
	 * @param request
	 * @return
	 */
	public boolean isAllowAdminIp(HttpServletRequest request) {
		return isAllowAdminIp(IpUtil.getIpFromRequest(request));
	}
	
	/**
	 * Admin에 허용된 Ip인지 확인한다.
	 * 
	 * @param ip
	 * @return
	 */
	public boolean isAllowAdminIp(String clientIp) {
		
		if (!check) return true;
		
		if (allowAdminIpList != null) {
			for (String allowAdminIp : allowAdminIpList) {
				if (StringUtils.startsWithIgnoreCase(allowAdminIp, clientIp)) {
					return true;
				}
			}
		}
		
		return false;
	}
}
