package kr.co.mrbid1.svc.common.helper;

import java.util.ArrayList;
import java.util.List;

import javax.annotation.Resource;

import kr.co.mrbid1.cmm.code.domain.CommonCode;
import kr.co.mrbid1.cmm.menu.service.MenuAuthGroupService;
import kr.co.mrbid1.cmm.menu.service.MenuAuthService;
import kr.co.mrbid1.svc.common.service.LocalInfoService;
import kr.co.mrbid1.svc.license.service.LicenseService;
import kr.co.mrbid1.svc.license.type.LicensePartType;
import kr.co.mrbid1.svc.organization.service.OrganizationService;
import kr.co.mrbid1.svc.payment.service.PaymentService;
import kr.co.mrbid1.svc.staff.service.AdminStaffService;
import anselm.core.collection.ResultDataList;
import anselm.core.collection.ResultDataMap;

public class SelectBoxHelper {

	@Resource(name = "adminStaffService")
	protected AdminStaffService adminStaffService;

	@Resource(name = "localInfoService")
	protected LocalInfoService localInfoService;

	@Resource(name = "licenseService")
	protected LicenseService licenseService;
	
	@Resource(name = "paymentService")
	protected PaymentService paymentService;
	
	@Resource(name = "organizationService")
	protected OrganizationService organizationService;
	
	@Resource(name = "menuAuthService")
	protected MenuAuthService menuAuthService;

	@Resource(name = "menuAuthGroupService")
	protected MenuAuthGroupService menuAuthGroupService;
	
    /**
     * 기관 목록을 조회한다.
     * 
     * @return
     */
    public List<CommonCode> getOrganizationList() {
    	return convertResultDataToList(organizationService.getNoticeOrganList(), "organKey", "organName");
    }

    /**
     * 분석 담당자 목록을 조회한다.
     * 
     * @return
     */
    public List<CommonCode> getAnalysisManagerList() {
    	return convertResultDataToList(adminStaffService.getAnalysisManagerSimpleList(), "idx", "name");
    }

    /**
     * 업무 담당자 목록을 조회한다.
     * 
     * @return
     */
    public List<CommonCode> getBusinessManagerList() {
    	return convertResultDataToList(adminStaffService.getBusinessManagerSimpleList(), "idx", "name");
    }

    /**
     * 라이센스 상세 목록을 조회한다.
     * 
     * @param licensePartType
     * @return
     */
    public List<CommonCode> getLicenseDetailList(String part) {
    	return getLicenseDetailList(part, false);
    }

    /**
     * 라이센스 상세 목록을 조회한다.
     * 
     * @param licensePartType
     * @return
     */
    public List<CommonCode> getLicenseDetailList(String part, boolean defVal) {
    	return getLicenseDetailList(LicensePartType.valueOf(part), defVal);
    }

    /**
     * 라이센스 상세 목록을 조회한다.
     * 
     * @param licensePartType
     * @return
     */
    public List<CommonCode> getLicenseDetailList(LicensePartType licensePartType) {
    	return getLicenseDetailList(licensePartType, true);
    }
    
    /**
     * 라이센스 상세 목록을 조회한다.
     * 
     * @param part
     * @return
     */
    public List<CommonCode> getLicenseDetailList(LicensePartType licensePartType, boolean defVal) {
    	
    	List<CommonCode> codes =  convertResultDataToList(licenseService.getLicenseDetailListByPart(licensePartType), "code", "licenseName");
    	
    	if (defVal) {
    		codes.add(0, new CommonCode("", "면허선택"));
    	}
    	
    	return codes;
    }
    
    public List<CommonCode> getLicenseDetailList2(LicensePartType licensePartType) {
    	
    	List<CommonCode> codes =  convertResultDataToList(licenseService.getLicenseDetailListByPart(licensePartType), "licenseName", "licenseName");
    	codes.add(0, new CommonCode("", "전체"));
    	return codes;
    }

    /**
     * 라이센스 목록을 조회한다.
     * 
     * @param licensePartType
     * @return
     */
    public List<CommonCode> getLicenseList(String part) {
    	return getLicenseList(part, false);
    }

    /**
     * 라이센스 목록을 조회한다.
     * 
     * @param licensePartType
     * @return
     */
    public List<CommonCode> getLicenseList(String part, boolean defVal) {
    	return getLicenseList(LicensePartType.valueOf(part), defVal);
    }

    /**
     * 라이센스 목록을 조회한다.
     * 
     * @param licensePartType
     * @return
     */
    public List<CommonCode> getLicenseList(LicensePartType licensePartType) {
    	return getLicenseList(licensePartType, false);
    }
    
    /**
     * 라이센스 목록을 조회한다.
     * 
     * @param part
     * @return
     */
    public List<CommonCode> getLicenseList(LicensePartType licensePartType, boolean defVal) {
    	
    	String nameKey = "";
    	
    	if (licensePartType == LicensePartType.facilities) {
    		nameKey = "category";
    	} else {
    		nameKey = "grpNo";
    	}
    	
    	List<CommonCode> codes =  convertResultDataToList(licenseService.getLicenseListByPart(licensePartType), "code", nameKey);
    	
    	if (defVal) {
    		codes.add(0, new CommonCode("", "업종선택"));
    	}
    	
    	return codes;
    }

    /**
     * 시도 지역 정보 목록을 조회한다.
     * 
     * @return
     */
    public List<CommonCode> getLocalSidoList() {
    	return convertResultDataToList(localInfoService.getLocalSidoSimpleList(), "code", "local1");
    }

    /**
     * 시군구 지역 정보 목록을 조회한다.
     * 
     * @param sido 시도명
     * @return
     */
    public List<CommonCode> getLocalSigunguList(String sido) {
    	return convertResultDataToList(localInfoService.getLocalSigunguSimpleList(sido), "code", "local2");
    }
    
    /**
     * 시군구 지역 정보 목록을 조회한다.
     * 
     * @param sido 시도명
     * @return
     */
    public List<CommonCode> getLocalSigunguList2(String sido) {
    	return convertResultDataToList(localInfoService.getLocalSigunguSimpleList2(sido), "code", "local2");
    }
    
    /**
     * 지역 정보 목록을 검색한다.
     * 
     * @param sido 지역명
     * @return
     */
    public List<CommonCode> getLocal2SimpleList(String local) {
    	return convertResultDataToList(localInfoService.getLocal2SimpleList(local), "code", "local1");
    }
    
    /**
     * 지역 정보 목록을 검색한다.
     * 
     * @param sido 지역명
     * @return
     */
    public List<CommonCode> getLocal2SimpleListByBidding(String local) {
    	return convertResultDataToList(localInfoService.getLocal2SimpleList(local), "code", "local3");
    }

    /**
     * 상품 목록을 조회한다.
     * 
     * @return
     */
    public List<CommonCode> getProductList() {
    	return convertResultDataToList(paymentService.getProductSimpleList(), "item", "item");
    }

    /**
     * 상품 목록을 조회한다.
     * 
     * @return
     */
    public List<CommonCode> getMenuAuthList() {
    	return convertResultDataToList(menuAuthService.getMenuAuthList(null), "menuAuthCd", "menuAuthNm");
    }

    /**
     * 상품 목록을 조회한다.
     * 
     * @return
     */
    public List<CommonCode> getMenuAuthGroupList() {
    	return convertResultDataToList(menuAuthGroupService.getMenuAuthGrpList(null), "menuAuthGrpSeq", "menuAuthGrpNm");
    }
	
    /**
     * ResultData를 CommonCode로 변경 한다.
     * 
     * @param list ResultDataList
     * @param name CommonCode의 name이 담긴 key
     * @param code CommonCode의 code가 담긴 key
     * @return
     */
    private List<CommonCode> convertResultDataToList(ResultDataList list, String code, String name) {
    	List<CommonCode> codeList = new ArrayList<CommonCode>();
    	
    	for (ResultDataMap map : list) {
    		codeList.add(new CommonCode(map.getString(code), map.getString(name)));
    	}
    	
    	return codeList;
    }
}
