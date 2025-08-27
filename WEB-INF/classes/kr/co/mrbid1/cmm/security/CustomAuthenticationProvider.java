package kr.co.mrbid1.cmm.security;

import javax.annotation.Resource;

import kr.co.mrbid1.cmm.security.service.LoginService;

import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.springframework.security.authentication.UsernamePasswordAuthenticationToken;
import org.springframework.security.authentication.dao.DaoAuthenticationProvider;
import org.springframework.security.core.AuthenticationException;
import org.springframework.security.core.userdetails.UserDetails;

public class CustomAuthenticationProvider extends DaoAuthenticationProvider {

	protected Logger logger = LogManager.getLogger(getClass().getCanonicalName());

	@Resource(name = "loginService")
	private LoginService loginService;
	
	@Override
	protected void additionalAuthenticationChecks(UserDetails userDetails,
			UsernamePasswordAuthenticationToken authentication) throws AuthenticationException {
		
		logger.debug("target password : " + authentication.getCredentials());
		logger.debug("check password : " + userDetails.getPassword());

		super.additionalAuthenticationChecks(userDetails, authentication);
	}
}
