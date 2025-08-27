package kr.co.mrbid1.cmm.security.admin;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;

import kr.co.mrbid1.cmm.security.helper.IpCheckHelper;
import kr.co.mrbid1.cmm.security.service.LoginService;

import org.apache.commons.lang.StringUtils;
import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.springframework.security.core.userdetails.UserDetails;
import org.springframework.security.core.userdetails.UserDetailsService;
import org.springframework.security.core.userdetails.UsernameNotFoundException;
import org.springframework.util.Assert;

import anselm.core.collection.ParamMap;
import anselm.core.collection.ResultDataMap;
import anselm.core.util.IpUtil;
import anselm.spring.security.servlet.HttpServletHolder;

public class AdminStaffLoginService implements UserDetailsService {

	protected Logger logger = LogManager.getLogger(getClass().getCanonicalName());

	@Resource(name = "loginService")
	private LoginService loginService;
	
	@Resource(name = "ipCheckHelper")
	private IpCheckHelper ipCheckHelper;

	/*@Resource(name = "passwordEncoder")
	private SHA512Encoder sha512Encoder;

	@Value("${enc.salt}")
	private String salt;*/

	@Override
	public UserDetails loadUserByUsername(String username) throws UsernameNotFoundException {
		
		logger.debug("load admin staff : " + username);
		
		Assert.hasText(username);

		ParamMap paramMap = new ParamMap();
		
		paramMap.addParameter("idNum", username);
		
		ResultDataMap resultMap = loginService.getAdminStaff(paramMap);
		
		if (resultMap == null) {
			return null;
		}
		
		logger.debug("idx : " + resultMap.get("idx"));
		logger.debug("idNum : " + resultMap.get("idNum"));
		logger.debug("password : " + resultMap.get("password"));
		logger.debug("level : " + resultMap.get("level"));
		logger.debug("name : " + resultMap.get("name"));
		
		HttpServletRequest request = HttpServletHolder.getHttpServletRequest();
		String serverIp = request.getServerName()+":"+request.getServerPort();
		logger.debug("SERVER-IP : " + serverIp);
		if("192.168.0.87:81".equals(serverIp) || "www.bidcontrol.co.kr:80".equals(serverIp) || "bidcontrol.co.kr:80".equals(serverIp)){
			resultMap.put("serverSeq","4"); //비드컨트롤
		}else{
			resultMap.put("serverSeq","1"); //미래입찰연구소
		}
		
		return new AdminStaff(resultMap);
	}
}
