package kr.co.mrbid1.cmm.security.admin;

import java.util.ArrayList;
import java.util.Collection;
import java.util.List;

import org.springframework.security.core.GrantedAuthority;
import org.springframework.security.core.authority.SimpleGrantedAuthority;
import org.springframework.security.core.userdetails.UserDetails;

import anselm.core.collection.ResultDataMap;

public class AdminStaff implements UserDetails {

	private static final long serialVersionUID = 3521219978332996207L;
	
	ResultDataMap adminStaffInfo;
	
	public AdminStaff(ResultDataMap adminStaffInfo) {
		this.adminStaffInfo = adminStaffInfo;
	}
	
	@Override
	public Collection<? extends GrantedAuthority> getAuthorities() {
		List<GrantedAuthority> authorities = new ArrayList<GrantedAuthority>();
		authorities.add(new SimpleGrantedAuthority("ROLE_USER"));
		return authorities;
	}

	@Override
	public String getPassword() {
		return adminStaffInfo != null ? adminStaffInfo.getString("password") : null;
	}

	@Override
	public String getUsername() {
		return adminStaffInfo != null ? adminStaffInfo.getString("idNum") : null;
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

	public ResultDataMap getAdminStaffInfo() {
		return adminStaffInfo;
	}

	public void setAdminStaffInfo(ResultDataMap adminStaffInfo) {
		this.adminStaffInfo = adminStaffInfo;
	}

}
