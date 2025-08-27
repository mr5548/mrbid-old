package kr.co.mrbid1.cmm.security.admin;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.springframework.security.authentication.BadCredentialsException;
import org.springframework.security.authentication.InternalAuthenticationServiceException;
import org.springframework.security.core.AuthenticationException;
import org.springframework.security.web.authentication.SimpleUrlAuthenticationFailureHandler;

public class AdminStaffLoginPostFailureHandler extends SimpleUrlAuthenticationFailureHandler {

	protected Logger logger = LogManager.getLogger(getClass().getCanonicalName());

	@Override
	public void onAuthenticationFailure(HttpServletRequest request, HttpServletResponse response,
			AuthenticationException exception) throws IOException, ServletException {

		logger.debug("Admin Staff Login Fail...", exception);
		String reqRstTypeCd = null;
		
		if (exception instanceof InternalAuthenticationServiceException) {
			reqRstTypeCd = "SYS0040002";
		} else if (exception instanceof BadCredentialsException){
			reqRstTypeCd = "SYS0040003";
		}
		
		request.setAttribute("reqRstTypeCd", reqRstTypeCd);
		request.setAttribute("j_username", request.getParameter("j_username"));
		request.setAttribute("j_password", request.getParameter("j_password"));

		super.onAuthenticationFailure(request, response, exception);
	}
	
}
