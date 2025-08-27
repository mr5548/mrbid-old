package kr.co.mrbid1.svc.license.service;

import anselm.core.collection.ParamMap;
import anselm.core.collection.ResultDataList;
import kr.co.mrbid1.cmm.mvc.service.MrbidAbstractService;
import kr.co.mrbid1.svc.license.type.LicensePartType;

import org.apache.commons.lang.StringUtils;
import org.springframework.stereotype.Service;

@Service("licenseService")
public class LicenseService extends MrbidAbstractService {
	
	/**
	 * 파트별 라이센스 목록을 조회한다.
	 * 
	 * @param part
	 * @return
	 */
	public ResultDataList getLicenseDetailListByPart(LicensePartType licenseType) {
		
		ParamMap paramMap = new ParamMap();
		paramMap.setParameter("part", licenseType.getCode());
		
		return mrbidSql.list("License.getLicenseDetailListByPart", paramMap);
	}

	/**
	 * 파트별 라이센스 목록을 조회한다.
	 * 
	 * @param part
	 * @return
	 */
	public ResultDataList getLicenseListByPart(LicensePartType licenseType) {
		
		ParamMap paramMap = new ParamMap();
		paramMap.setParameter("part", licenseType.getCode());
		
		return mrbidSql.list("License.getLicenseListByPart", paramMap);
	}
	
	/**
	 * 라이센스 코드 배열로 파트별 라이센스 목록을 조회한다.
	 * 
	 * @param announcementType
	 * @param partArr
	 * @param licenseArr
	 * @return
	 */
	public ResultDataList getLicenseListByPartLicenseCodeArr(LicensePartType licenseType, String[] licenseCodeArr) {
		
		if (licenseCodeArr == null) return null;
		
		ParamMap paramMap = new ParamMap();
		paramMap.setParameter("part", licenseType.getCode());
		paramMap.setParameter("licenseCodeArr", licenseCodeArr);
		
		return mrbidSql.list("License.getLicenseListByPart", paramMap);
	}
	
	/**
	 * part 배열과 license 배열 정보를 가지고 해당 되는 타입의 라이센스 String을 조회한다.
	 * 
	 * @param announcementType
	 * @param partArr
	 * @param licenseArr
	 * @return
	 */
	public String getLicenseStringByPartLicenseCodeArr(LicensePartType licenseType, String[] partArr, String[] licenseCodeArr) {

		if (partArr == null || licenseCodeArr == null) return null;
		
		StringBuffer resultSb = new StringBuffer();
		
		for (int i = 0; i < partArr.length; i++) {
			
			// 동일한 타입인 경우
			if (StringUtils.equals(licenseType.getCode(), partArr[i])) {
				if (resultSb.length() > 0) {
					resultSb.append("/");
				}
				
				resultSb.append(licenseCodeArr[i]);
			}
		}
		
		return resultSb.toString();
	}
	
	/**
	 * 파트별 라이센스 실제이름 목록을 조회한다.
	 * 
	 * @param part
	 * @return
	 */
	public ResultDataList getLicenseNameListByPart(LicensePartType licenseType) {
		
		ParamMap paramMap = new ParamMap();
		paramMap.setParameter("part", licenseType.getCode());
		
		return mrbidSql.list("License.getLicenseNameListByPart", paramMap);
	}
	
	/**
	 * 라이센스 카테고리 조회
	 * 
	 * @param part
	 * @return
	 */
	public ResultDataList getLicenseCategoryList(ParamMap paramMap) {
		return mrbidSql.list("License.getLicenseCategoryList", paramMap);
	}
	
	/**
	 * 카테고리별 라이센스 목록 조회
	 * 
	 * @param part
	 * @return
	 */
	public ResultDataList getLicenseListByCategory(ParamMap paramMap) {
		return mrbidSql.list("License.getLicenseListByCategory", paramMap);
	}
	
	/**
	 * 라이센스 검색
	 * 
	 * @param part
	 * @return
	 */
	public ResultDataList getSearchLicenseList(ParamMap paramMap) {
		return mrbidSql.list("License.getSearchLicenseList", paramMap);
	}

}
