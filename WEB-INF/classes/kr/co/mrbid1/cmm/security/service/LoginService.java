package kr.co.mrbid1.cmm.security.service;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;

import kr.co.mrbid1.cmm.mvc.service.MrbidAbstractService;
import kr.co.mrbid1.cmm.security.helper.LoginUserHelper;

import org.springframework.stereotype.Service;

import anselm.core.collection.ParamMap;
import anselm.core.collection.ResultDataList;
import anselm.core.collection.ResultDataMap;
import anselm.core.util.IpUtil;
import anselm.spring.security.servlet.HttpServletHolder;

@Service("loginService")
public class LoginService extends MrbidAbstractService {
	

	/**
	 * 관리자 정보 조회
	 * 
	 * @param paramMap
	 * @return
	 */
	public ResultDataMap getAdminStaff(ParamMap paramMap) {
		return mrbidSql.one("Login.getAdminStaff", paramMap);
	}

	/**
	 * 사용자 정보 조회
	 * 
	 * @param paramMap
	 * @return
	 */
	public ResultDataMap getFrontUser(ParamMap paramMap) {
		
		HttpServletRequest request = HttpServletHolder.getHttpServletRequest();
		String serverIp = request.getServerName()+":"+request.getServerPort();
		if("192.168.0.87:81".equals(serverIp) || "115.68.13.92:81".equals(serverIp) || "www.bidcontrol.co.kr:80".equals(serverIp) || "bidcontrol.co.kr:80".equals(serverIp)){
			paramMap.put("server_seq","4"); //비드컨트롤
		}else{
			paramMap.put("server_seq","1"); //미래입찰연구소
		}
		
		paramMap.put("serverLogin",request.getParameter("serverLogin")); //관리자에서 사용자 로그인 처리한 경우("true")
		
		System.out.println("!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!");
		System.out.println(IpUtil.getIpFromRequest(request));
		System.out.println(request.getRemoteAddr());
		System.out.println(request.getRemoteHost());
		System.out.println(request.getRemotePort());
		
		
		return mrbidSql.one("Login.getFrontUser", paramMap);
	}

	/**
	 * 사용자 로그인 이력 목록 조회
	 * @param paramMap
	 * @return
	 */
	public ResultDataList getFrontUserLoginHistoryList(ParamMap paramMap) {
		return mrbidSql.list("Login.getFrontUserLoginHistoryList", paramMap);
	}

	/**
	 * 사용자 로그인 이력 목록 총개수 조회
	 * @param paramMap
	 * @return
	 */
	public Integer getFrontUserLoginHistoryListTotalCount(ParamMap paramMap) {
		return mrbidSql.count("Login.getFrontUserLoginHistoryListTotalCount", paramMap);
	}
	
	/**
	 * 정상적인 로그인 후 최종 로그인 시간 update하기
	 * @param mpNum 
	 * 
	 */
	public void updateLoginTime(Integer mpNum){

		mrbidSql.update("Login.updateLoginCount", mpNum);
	}
	
	/**
	 * 관리자 로그인 확인
	 * @param paramMap
	 * @return
	 */
	public Integer getAdminLoginCount(ResultDataMap paramMap) {
		return mrbidSql.count("Login.getAdminLoginCount", paramMap);
	}
	
	/**
	 * 관리자 로그인(출근 확인)
	 * @param paramMap
	 */
	public void insertAdminLogIn(ResultDataMap paramMap){
		mrbidSql.insert("Login.insertAdminLogIn", paramMap);
	}
}
