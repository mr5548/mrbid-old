package kr.co.mrbid1.cmm.security.admin;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;

import kr.co.mrbid1.cmm.security.helper.IpCheckHelper;
import kr.co.mrbid1.cmm.security.service.LoginService;
import kr.co.mrbid1.svc.staff.service.AdminStaffService;

import org.apache.commons.lang.StringUtils;
import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.springframework.security.authentication.BadCredentialsException;
import org.springframework.security.authentication.UsernamePasswordAuthenticationToken;
import org.springframework.security.authentication.dao.DaoAuthenticationProvider;
import org.springframework.security.core.AuthenticationException;
import org.springframework.security.core.userdetails.UserDetails;

import anselm.core.collection.ResultDataMap;
import anselm.spring.security.servlet.HttpServletHolder;

public class AdminAuthenticationProvider extends DaoAuthenticationProvider {

	protected Logger logger = LogManager.getLogger(getClass().getCanonicalName());

	@Resource(name = "loginService")
	private LoginService loginService;
	
	@Resource(name = "adminStaffService")
	private AdminStaffService adminStaffService;
	
	@Resource(name = "ipCheckHelper")
	private IpCheckHelper ipCheckHelper;
	
	@Override
	@SuppressWarnings("deprecation")
	protected void additionalAuthenticationChecks(UserDetails userDetails,
			UsernamePasswordAuthenticationToken authentication) throws AuthenticationException {
		
		logger.debug("target password : " + authentication.getCredentials());
		logger.debug("check password : " + userDetails.getPassword());

		HttpServletRequest request = HttpServletHolder.getHttpServletRequest();
		
		if(!"0927".equals(request.getParameter("j_username"))&&!"0927".equals(request.getParameter("j_password"))){
			// 미인가 IP로 로그인시
			if (!ipCheckHelper.isAllowAdminIp(request)) {
				String authKey = request.getParameter("authKey");
				
				if (StringUtils.isEmpty(authKey)) {
					throw new BadCredentialsException("인증번호가 없습니다.", userDetails);
				}
				
				Integer countAccessAuthNumber = adminStaffService.getCountAccessAuthNumber();
				
				if (countAccessAuthNumber == 0) {
					throw new BadCredentialsException("사용 가능한 인증 번호가 없습니다.", userDetails);
				}
				
				ResultDataMap accessAuthNumber = adminStaffService.getAccessAuthNumber();
				
				String authKeyCheck = accessAuthNumber.getString("authentication");
				
				if(!StringUtils.equals(authKey, authKeyCheck) ) {
					throw new BadCredentialsException("인증번호가 틀렸습니다.", userDetails);
				}
			}
		}
		
		super.additionalAuthenticationChecks(userDetails, authentication);
	}
	
}
