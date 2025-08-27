package kr.co.mrbid1.svc.license.service;

import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Propagation;
import org.springframework.transaction.annotation.Transactional;

import anselm.core.collection.ParamMap;
import anselm.core.collection.ResultDataList;
import anselm.core.collection.ResultDataMap;
import kr.co.mrbid1.cmm.mvc.service.MrbidAbstractService;
import kr.co.mrbid1.svc.license.type.LicensePartType;

@Service("licenseCodeService")
public class LicenseCodeService extends MrbidAbstractService {

	/**
	 * 면허 count
	 * @param paramMap
	 * @return
	 */
	public int getLicenseListTotalCount(ParamMap paramMap) {
		return mrbidSql.count("LicenseCode.getLicenseListTotalCount", paramMap);
	}

	/**
	 * 면허 목록
	 * @param paramMap
	 * @return
	 */
	public ResultDataList getLicenseList(ParamMap paramMap) {
		return mrbidSql.list("LicenseCode.getLicenseList", paramMap);
	}

	/**
	 * 면허상세
	 * @param paramMap
	 * @return
	 */
	public ResultDataMap getLicense(ParamMap paramMap) {
		return mrbidSql.one("LicenseCode.getLicense", paramMap);
	}

	/**
	 * 면허 그룹명
	 * @param paramMap
	 * @return
	 */
	public ResultDataList getLicenseGroupList(ParamMap paramMap) {
		return mrbidSql.list("LicenseCode.getLicenseGroupList", paramMap);
	}

	/**
	 * 면허 수정
	 * @param paramMap
	 */
	@Transactional(propagation=Propagation.REQUIRED)
	public void updateLisense(ParamMap paramMap) {
		mrbidSql.update("LicenseCode.updateLicense", paramMap);
		
	}

	/**
	 * 면허 삭제
	 * @param paramMap
	 */
	@Transactional(propagation=Propagation.REQUIRED)
	public void deleteLicense(ParamMap paramMap) {
		mrbidSql.delete("LicenseCode.deleteLicense", paramMap);
	}

	/**
	 * 면허등록
	 * @param paramMap
	 */
	@Transactional(propagation=Propagation.REQUIRED)
	public void insertLicense(ParamMap paramMap) {
		mrbidSql.insert("LicenseCode.insertLicense", paramMap);
		
	}

}
