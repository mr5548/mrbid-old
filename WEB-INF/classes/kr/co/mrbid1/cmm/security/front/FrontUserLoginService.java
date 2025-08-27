package kr.co.mrbid1.cmm.security.front;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;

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

public class FrontUserLoginService implements UserDetailsService {

	protected Logger logger = LogManager.getLogger(getClass().getCanonicalName());

	@Resource(name = "loginService")
	private LoginService loginService;

	@Override
	public UserDetails loadUserByUsername(String username) throws UsernameNotFoundException {
		
		logger.debug("load front user : " + username);
		
		Assert.hasText(username);

		ParamMap paramMap = new ParamMap();
		
		paramMap.addParameter("mpId", username);
		
		ResultDataMap resultMap = loginService.getFrontUser(paramMap);

		if (resultMap == null) {
			return null;
		}

		logger.debug("mpNum : " + resultMap.get("mpNum"));
		//logger.debug("mpId : " + resultMap.get("mpId"));
		//logger.debug("mpPw : " + resultMap.get("mpPw"));
		//logger.debug("mpMemberType : " + resultMap.get("mpMemberType"));
		logger.debug("mpCName : " + resultMap.get("mpCName"));
		logger.debug("mpManagerName : " + resultMap.get("mpManagerName"));
		
		HttpServletRequest request = HttpServletHolder.getHttpServletRequest();
		String serverIp = request.getServerName()+":"+request.getServerPort();
		logger.debug("SERVER-IP : " + serverIp);
		if("192.168.0.87:81".equals(serverIp) ||"115.68.13.92:81".equals(serverIp)|| "www.bidcontrol.co.kr:80".equals(serverIp) || "bidcontrol.co.kr:80".equals(serverIp)){
			resultMap.put("serverSeq","4"); //비드컨트롤
		}else{
			resultMap.put("serverSeq","1"); //미래입찰연구소
		}
		
		resultMap.put("serverLogin",StringUtils.defaultString(request.getParameter("serverLogin"))); //관리자에서 로그인된 경우
		
		return resultMap == null ? null : new FrontUser(resultMap);
	}
}
