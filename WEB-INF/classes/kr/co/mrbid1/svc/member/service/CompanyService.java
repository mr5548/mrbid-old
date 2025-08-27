package kr.co.mrbid1.svc.member.service;

import anselm.core.collection.ParamMap;
import anselm.core.collection.ResultDataList;
import kr.co.mrbid1.cmm.mvc.service.MrbidAbstractService;

import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Propagation;
import org.springframework.transaction.annotation.Transactional;

@Service("companyService")
public class CompanyService extends MrbidAbstractService {

	/**
	 * 사업자 번호로 업체가 포함되어 있는지 확인한다.
	 * 
	 * @param companyNumber 사업자번호
	 * @return
	 */
	public boolean hasCompanyByCompanyNumber(String companyNumber) {
		return getCompanyCountByCompanyNumber(companyNumber) > 0;
	}
	
	/**
	 * 사업자 번호로 업체 개수를 조회한다.
	 * 
	 * @param companyNumber 사업자번호
	 * @return
	 */
	public int getCompanyCountByCompanyNumber(String companyNumber) {
		
		ParamMap paramMap = new ParamMap();
		paramMap.setParameter("companyNumber", companyNumber);
		
		return getCompanyCount(paramMap);
	}
	
	/**
	 * 업체 개수를 조회한다.
	 * 
	 * @param paramMap
	 * @return
	 */
	public int getCompanyCount(ParamMap paramMap) {
		return mrbidSql.count("Company.getCompanyInfoCount", paramMap);
	}
	
	/**
	 * 신규 업체를 등록한다.
	 * 
	 * @return
	 */
	@Transactional(propagation = Propagation.REQUIRED)
	public int insertCompanyInfo(ParamMap paramMap) {
		return mrbidSql.insert("Company.insertCompanyInfo", paramMap);
	}
	
	/**
	 * 업체 정보를 수정한다.
	 * 
	 * @return
	 */
	@Transactional(propagation = Propagation.REQUIRED)
	public int updateCompanyInfo(ParamMap paramMap) {
		return mrbidSql.update("Company.updateCompanyInfo", paramMap);
	}

	/**
	 * 업체 목록 조회
	 * 
	 * @param paramMap
	 * @return
	 */
	public ResultDataList getCompanyList(ParamMap paramMap) {
	//	return mrbidSql.list("Company.getCompanyList", paramMap);
		return mrbidSql.list("RivalMember.getRivalMemberList", paramMap);
		
	}

	/**
	 * 업체 목록 개수 조회
	 * 
	 * @param paramMap
	 * @return
	 */
	public int getCompanyListTotalCount(ParamMap paramMap) {
		//return mrbidSql.count("Company.getCompanyListTotalCount", paramMap);
		return mrbidSql.count("RivalMember.getRivalMemberListTotalCount", paramMap);
	}
	
}
