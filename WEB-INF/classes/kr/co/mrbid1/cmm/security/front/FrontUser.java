/*
 * ------------------------------------------------------------------------------
 * @Project       : 교원 크리에티브 D1 프로젝트
 * @Source        : DYSUserDetails.java
 * @Description   : 
 * @Author        : 신희영
 * @Version       : v1.0
 * Copyright(c) 2013 LG CNS All rights reserved
 *------------------------------------------------------------------------------
 *                  변         경         사         항                       
 *------------------------------------------------------------------------------
 *    DATE     AUTHOR                      DESCRIPTION                        
 * ----------  ------  --------------------------------------------------------- 
 * 2013. 10. 30. 신희영  신규 규현
 *------------------------------------------------------------------------------
 */
package kr.co.mrbid1.cmm.security.front;

import java.util.ArrayList;
import java.util.Collection;
import java.util.List;

import org.springframework.security.core.GrantedAuthority;
import org.springframework.security.core.authority.SimpleGrantedAuthority;
import org.springframework.security.core.userdetails.UserDetails;

import anselm.core.collection.ResultDataMap;

public class FrontUser implements UserDetails {
	private static final long serialVersionUID = 5876739845733877592L;

	ResultDataMap frontUserInfo;
	
	public FrontUser(ResultDataMap frontUserInfo) {
		this.frontUserInfo = frontUserInfo;
	}

	@Override
	public Collection<GrantedAuthority> getAuthorities() {
		List<GrantedAuthority> authorities = new ArrayList<GrantedAuthority>();
		authorities.add(new SimpleGrantedAuthority("ROLE_USER"));
		return authorities;
	}

	@Override
	public String getPassword() {
		return frontUserInfo != null ? frontUserInfo.getString("mpPw") : null;
	}

	@Override
	public String getUsername() {
		return frontUserInfo != null ? frontUserInfo.getString("mpId") : null;
	}

	@Override
	public boolean isAccountNonExpired() {
		return true;
	}

	@Override
	public boolean isAccountNonLocked() {
		return true;
	}

	@Override
	public boolean isCredentialsNonExpired() {
		return true;
	}

	@Override
	public boolean isEnabled() {
		return true;
	}

	public ResultDataMap getFrontUserInfo() {
		return frontUserInfo;
	}

	public void setFrontUserInfo(ResultDataMap frontUserInfo) {
		this.frontUserInfo = frontUserInfo;
	}

}
