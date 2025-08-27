package kr.co.mrbid1.svc.organization.service;

import kr.co.mrbid1.cmm.mvc.service.MrbidAbstractService;

import org.springframework.stereotype.Service;

import anselm.core.collection.ParamMap;
import anselm.core.collection.ResultDataList;
import anselm.core.collection.ResultDataMap;

@Service("organizationService")
public class OrganizationService extends MrbidAbstractService {

	/**
	 * 발주기관 목록을 조회한다.
	 * 
	 * @return
	 */
	public ResultDataList getNoticeOrganList() {
		return mrbidSql.list("Organization.getNoticeOrganList");
	}
	
	/**
	 * 발주기관 정보를 조회한다.
	 * 
	 * @param paramMap
	 * @return
	 */
	public ResultDataMap getNoticeOrgan(ParamMap paramMap) {
		return mrbidSql.one("Organization.getNoticeOrgan", paramMap);
	}
	
	/**
	 * 실수요 기관 목록 조회
	 * 
	 * @return
	 */
	public ResultDataList getNoticeOrganSubList(ParamMap paramMap) {
		return mrbidSql.list("Organization.getNoticeOrganSubList", paramMap);
	}
	
	/**
	 * 실수요 기관 목록 개수 조회
	 * 
	 * @return
	 */
	public int getNoticeOrganSubListTotalCount(ParamMap paramMap) {
		return mrbidSql.count("Organization.getNoticeOrganSubListTotalCount", paramMap);
	}
	
	
}
