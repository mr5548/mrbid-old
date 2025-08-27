package kr.co.mrbid1.svc.analysis.service;

import java.text.DecimalFormat;
import java.util.ArrayList;
import java.util.Calendar;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import javax.annotation.Resource;

import kr.co.mrbid1.cmm.mvc.service.MrbidAbstractService;
import kr.co.mrbid1.cmm.security.helper.LoginUserHelper;
import kr.co.mrbid1.svc.announcement.service.MyInfoService;
import kr.co.mrbid1.svc.member.service.MemberService;

import org.apache.commons.collections.CollectionUtils;
import org.apache.commons.lang.StringUtils;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Propagation;
import org.springframework.transaction.annotation.Transactional;

import anselm.core.collection.ParamMap;
import anselm.core.collection.ResultDataList;
import anselm.core.collection.ResultDataMap;
import anselm.core.process.exception.ProcessDataDuplicateException;
import anselm.core.process.exception.ProcessDataNotEqualCountException;

@Service("analysisCompanyService")
public class AnalysisCompanyService extends MrbidAbstractService {
	
	@Resource(name = "memberService")
	private MemberService memberService;

	@Resource(name = "loginUserHelper")
	private LoginUserHelper loginUserHelper;
	
	@Resource(name = "myInfoService")
	protected MyInfoService myInfoService;
	
	/**
	 * 분석 관리 업체 목록 조회
	 * 
	 * @param paramMap
	 * @return
	 */
	public ResultDataList getAnalysisCompanyManageList(ParamMap paramMap) {
		paramMap.put("memberType", "manage");
		ResultDataList companyList =  mrbidSql.list("AnalysisCompany.getAnalysisCompanyList", paramMap);
		appendMyInfo(companyList, paramMap); //맞춤정보 자동공고이관 유무확인
		return appendAnalysisCompanyMyBoxCountList(companyList, paramMap);
	}
	
	/**
	 * 분석 관리 업체 목록 총개수 조회
	 * 
	 * @param paramMap
	 * @return
	 */
	public Integer getAnalysisCompanyManageListTotalCount(ParamMap paramMap) {
		paramMap.put("memberType", "manage");
		return mrbidSql.count("AnalysisCompany.getAnalysisCompanyListTotalCount", paramMap);
	}
	
	/**
	 * 분석 신규 업체 목록 조회
	 * 
	 * @param paramMap
	 * @return
	 */
	public ResultDataList getAnalysisCompanyNewList(ParamMap paramMap) {
		paramMap.put("memberType", "new");
		ResultDataList companyList =  mrbidSql.list("AnalysisCompany.getAnalysisCompanyList", paramMap);
		
		return appendAnalysisCompanyMyBoxCountList(companyList, paramMap);
	}
	
	/**
	 * 분석 신규 업체 목록 총개수 조회
	 * 
	 * @param paramMap
	 * @return
	 */
	public Integer getAnalysisCompanyNewListTotalCount(ParamMap paramMap) {
		paramMap.put("memberType", "new");
		return mrbidSql.count("AnalysisCompany.getAnalysisCompanyListTotalCount", paramMap);
	}

	/**
	 * 분석 업체 정보 조회시 마이박스 관련 정보를 추가 설정하기 위한 메서드
	 * - 신규 / 관리 업체 기능을 외부(Controller)에서는 별도로 제공하기 위함
	 * - 공통기능은 상기 메서드를 이용하여 private으로 정의 
	 * - 상황에 따라 getAnalysisCompanyManageList / getAnalysisCompanyNewList 통합 가능성에 대해서도 검토 필요
	 * - 다만 추후 규격이 어떻게 달라질지 모르므로 외부 공개는 신규 / 관리가 분리되어야 함.
	 * 
	 * @param companyList
	 * @return
	 */
	private ResultDataList appendAnalysisCompanyMyBoxCountList(ResultDataList companyList, ParamMap paramMap) {

		ResultDataList myBoxCountList = null;
		
		// 마이박스 카운트 정보 조회
		if (CollectionUtils.isNotEmpty(companyList)) {

			List<Integer> numberList = new ArrayList<Integer>();
			
			for (ResultDataMap company : companyList) {
				numberList.add(company.getInteger("mpNum"));
			}
			
			ParamMap myBoxParamMap = new ParamMap();
			myBoxParamMap.setParameter("mbUserNumList", numberList);
			myBoxParamMap.setParameter("startTime", paramMap.getLong("startTime"));
			myBoxParamMap.setParameter("endTime", paramMap.getLong("endTime"));
			
			myBoxCountList = mrbidSql.list("AnalysisCompany.getAnalysisCompanyMyBoxCountList", myBoxParamMap);
			
			// 공고 정보와 개수 정보를 병합
			if (CollectionUtils.isNotEmpty(myBoxCountList)) {

				for (ResultDataMap company : companyList) {
					for (ResultDataMap myBoxCount : myBoxCountList) {
						
						if (StringUtils.equals(company.getString("mpNum"), myBoxCount.getString("mbUserNum"))) {
							
							Integer totalMyboxCnt = myBoxCount.getInteger("totalMyboxCnt", 0); // 마이박스 총개수
							Integer priceChkCnt = myBoxCount.getInteger("priceChkCnt", 0); // 가격 제시 개수
							Integer memoChkCnt = myBoxCount.getInteger("memoChkCnt", 0); // 메모 등록 개수
							
							company.put("totalMyboxCnt", totalMyboxCnt); 
							company.put("priceChkCnt", priceChkCnt);
							company.put("memoChkCnt", memoChkCnt);
							
						}
					}
				}
			}
		}
		
		return companyList;
	}
	
	/**
	 * 맞춤정보 자동공고이관 유무
	 * @param companyList
	 * @param paramMap
	 * @return
	 */
	private ResultDataList appendMyInfo(ResultDataList companyList, ParamMap paramMap) {
		// 맞춤 정보 조회
		if (CollectionUtils.isNotEmpty(companyList)) {
			for (ResultDataMap company : companyList) {
				int ckAuto = 0;
				paramMap.setParameter("userNum",company.getString("mpNum"));
				
				for(int i=1; i<=5; i++){
					ResultDataMap myInfo = myInfoService.getMyInfoListByNumber(paramMap, i);
					if(myInfo!=null) {
						if("Y".equals(myInfo.getString("autoMove"))){
							ckAuto++;
						}
					}
				}
				
				if(ckAuto>0){
					company.put("autoMove", "Y"); 
				}else{
					company.put("autoMove", "N"); 
				}
			}
		}
		
		return companyList;
	}
	
	/**
	 * 내 분석 업체 수정
	 * - 등록 구간이 명확하지 않아 update 메서드만 제공
	 * - 내부에서 등록 여부 판단 후 처리
	 * - 회원 대 관리자는 반드시 1대1이여야 함
	 * 
	 * @param request
	 * @param model
	 * @return
	 */
	public void updateMyAnalysisCompany(ParamMap paramMap) {
		Integer resCnt = 0;
		Integer myCnt = 0;
		
/*		// 기존 등록 여부 확인
		myCnt = mrbidSql.count("AnalysisCompany.getMyAnalysisCompanyCount", paramMap);
		
		// 등록된 경우 담당자 업데이트
		if (myCnt > 0) {
			
			resCnt = mrbidSql.update("AnalysisCompany.updateMyAnalysisCompany", paramMap);
			
		// 미등록된 경우 담당자 등록
		} else {
			
			resCnt = mrbidSql.insert("AnalysisCompany.insertMyAnalysisCompany", paramMap);
			
		}
		
		if (resCnt != 1) {
			throw new ProcessDataNotEqualCountException("처리 건수가 상이 합니다.");
		}
		
*/			//delete후 insert
			mrbidSql.delete("AnalysisCompany.deleteMyAnalysisCompany", paramMap);
			
			if(StringUtils.isNotBlank(paramMap.getString("adminIdx"))){
				mrbidSql.insert("AnalysisCompany.insertMyAnalysisCompany", paramMap);
			}
	}
	
	/**
	 * 분석 업체 정보 수정
	 * 
	 * @param request
	 * @param model
	 * @return
	 */
	public void updateAnalysisCompanyInfo(ParamMap paramMap) {
		
		// 회원 정보 조회
		ResultDataMap member = memberService.getMember(paramMap);
		
		mrbidSql.update("AnalysisCompany.updateAnalysisCompanyMember", paramMap);
		
		// 회원 아이디 설정
		paramMap.put("memberIdx", member.getString("mpId"));
		paramMap.put("serverSeq", member.getString("serverSeq"));
		
		// 분석 업체 결제 등록
		if (getAnalysisNewPayInfo(paramMap) == null) {
			// 분석 업체 결제 등록
			mrbidSql.insert("AnalysisCompany.insertAnalysisNewPayInfo", paramMap);
			
		} else {
			// 분석 업체 결제 수정
			mrbidSql.update("AnalysisCompany.updateAnalysisNewPayInfo", paramMap);
		}
		
		//회원사별 요율 히스토리 저장
		mrbidSql.insert("AnalysisCompany.insertAnalysisNewPayInfoHst", paramMap);
		
		// 분석 업체 서비스 등록
		if (getAnalysisService(paramMap) == null) {
			// 분석 업체 서비스 등록
			mrbidSql.insert("AnalysisCompany.insertAnalysisService", paramMap);
			
		} else {
			// 분석 업체 서비스 정보 수정
			mrbidSql.update("AnalysisCompany.updateAnalysisService", paramMap);
			
		}
	}

	/**
	 * 분석 업체 결제 조회
	 * 
	 * @param paramMap
	 * @return
	 */
	public ResultDataMap getAnalysisNewPayInfo(ParamMap paramMap) {
		return mrbidSql.one("AnalysisCompany.getAnalysisNewPayInfo", paramMap);
	}
	
	/**
	 * 분석 업체 서비스 조회
	 * 
	 * @param paramMap
	 * @return
	 */
	public ResultDataMap getAnalysisService(ParamMap paramMap) {
		return mrbidSql.one("AnalysisCompany.getAnalysisService", paramMap);
	}
	
	/**
	 * 분석 업체 자산 정보 조회(경영상태)
	 * 
	 * @param paramMap
	 * @return
	 */
	public ResultDataMap getAnalysisCompanyAsset(ParamMap paramMap) {
		return mrbidSql.one("AnalysisCompany.getAnalysisCompanyAsset", paramMap);
	}
	
	/**
	 * 분석 업체 년도별실적 조회
	 * 
	 * @param paramMap
	 * @param priodYear : 기간(몇년간)
	 * @return
	 */
	public ResultDataList getAnalysisCompanyResult(ParamMap paramMap, int priodYear) {
		Calendar today = Calendar.getInstance();
		
		today.add(Calendar.YEAR, priodYear);
	
		int year = today.get(Calendar.YEAR);
		
		paramMap.setParameter("searchYear", year);


		return mrbidSql.list("AnalysisCompany.getAnalysisCompanyResult", paramMap);
	}

	/**
	 * 분석 업체 경영상태 및 년도별실적 업데이트
	 * 
	 * @param request
	 * @param model
	 * @return
	 */
	@Transactional(propagation=Propagation.REQUIRED)
	public void updateAnalysisCompanyAsset(ParamMap paramMap) {
		
		//경영상태 update
		mrbidSql.update("AnalysisCompany.updateAnalysisCompanyAsset", paramMap);
		
		//년도별 실적 갱신
		Calendar today = Calendar.getInstance();
		
		today.add(Calendar.YEAR, -5);
	
		int year = today.get(Calendar.YEAR);
		for(int idx=0 ; idx < 5 ; idx++){
			if(paramMap.getLong("year_"+(year+idx)) != null ){
				ParamMap mpdifyParamMap = new ParamMap();
				mpdifyParamMap.setParameter("mpNum", paramMap.getInteger("mpNum"));
				mpdifyParamMap.setParameter("year",year+idx);
				mpdifyParamMap.setParameter("result", paramMap.getLong("year_"+(year+idx)));
				
				mrbidSql.delete("AnalysisCompany.deleteCompanyResult", mpdifyParamMap);
				mrbidSql.insert("AnalysisCompany.insertCompanyResult", mpdifyParamMap);
			}
		}
		
	}
	
	/**
	 * 분석 업체 계약 목록 조회
	 * 
	 * @param paramMap
	 * @return
	 */
	public ResultDataList getAnalysisCompanyContractList(ParamMap paramMap) {
		return mrbidSql.list("AnalysisCompany.getAnalysisCompanyContractList", paramMap);
	}
	
	/**
	 * 분석 업체 계약 정보 등록
	 * 
	 * @param request
	 * @param model
	 * @return
	 */
	public void insertAnalysisCompanyContract(ParamMap paramMap) {

		ResultDataMap adminStaff = loginUserHelper.getAdminStaffInfo();
		paramMap.put("regAdminIdx", adminStaff.getString("idx"));
		
		Integer resCnt = 0;
		resCnt = mrbidSql.insert("AnalysisCompany.insertAnalysisCompanyContract", paramMap);
		
		if (resCnt != 1) {
			throw new ProcessDataNotEqualCountException("처리 건수가 상이 합니다.");
		}
	}
	
	/**
	 * 분석 업체 계약 정보 수정
	 * 
	 * @param request
	 * @param model
	 * @return
	 */
	public void updateAnalysisCompanyContract(ParamMap paramMap) {
		Integer resCnt = 0;
		resCnt = mrbidSql.update("AnalysisCompany.updateAnalysisCompanyContract", paramMap);
		
		if (resCnt != 1) {
			throw new ProcessDataNotEqualCountException("처리 건수가 상이 합니다.");
		}
	}
	
	/**
	 * 분석 업체 계약 정보 삭제
	 * 
	 * @param request
	 * @param model
	 * @return
	 */
	public void deleteAnalysisCompanyContract(ParamMap paramMap) {
		Integer resCnt = 0;
		resCnt = mrbidSql.delete("AnalysisCompany.deleteAnalysisCompanyContract", paramMap);
		
		if (resCnt != 1) {
			throw new ProcessDataNotEqualCountException("처리 건수가 상이 합니다.");
		}
	}
	
	/**
	 * 분석 업체 종목 목록 조회
	 * 
	 * @param paramMap
	 * @return
	 */
	public ResultDataList getAnalysisCompanyLicenseInfoList(ParamMap paramMap) {
		return mrbidSql.list("AnalysisCompany.getAnalysisCompanyLicenseInfoList", paramMap);
	}
	
	/**
	 * 분석 업체 종목 정보 등록
	 * 
	 * @param request
	 * @param model
	 * @return
	 */
	public void insertAnalysisCompanyLicenseInfo(ParamMap paramMap) {
		Integer resCnt = 0;
		resCnt = mrbidSql.insert("AnalysisCompany.insertAnalysisCompanyLicenseInfo", paramMap);
		
		if (resCnt != 1) {
			throw new ProcessDataNotEqualCountException("처리 건수가 상이 합니다.");
		}
	}
	
	/**
	 * 분석 업체 종목 정보 수정
	 * 
	 * @param request
	 * @param model
	 * @return
	 */
	public void updateAnalysisCompanyLicenseInfo(ParamMap paramMap) {
		Integer resCnt = 0;
		resCnt = mrbidSql.update("AnalysisCompany.updateAnalysisCompanyLicenseInfo", paramMap);
		
		if (resCnt != 1) {
			throw new ProcessDataNotEqualCountException("처리 건수가 상이 합니다.");
		}
	}
	
	/**
	 * 분석 업체 종목 정보 삭제
	 * 
	 * @param request
	 * @param model
	 * @return
	 */
	public void deleteAnalysisCompanyLicenseInfo(ParamMap paramMap) {
		Integer resCnt = 0;
		resCnt = mrbidSql.delete("AnalysisCompany.deleteAnalysisCompanyLicenseInfo", paramMap);
		
		if (resCnt != 1) {
			throw new ProcessDataNotEqualCountException("처리 건수가 상이 합니다.");
		}
	}
	
	/**
	 * 분석 업체 면허 목록 조회
	 * 
	 * @param paramMap
	 * @return
	 */
	public ResultDataList getAnalysisCompanyLicenseList(ParamMap paramMap) {
		return mrbidSql.list("AnalysisCompany.getAnalysisCompanyLicenseList", paramMap);
	}
	/**
	 * 분석 업체 면허 정보 등록
	 * 
	 * @param request
	 * @param model
	 * @return
	 */
	public void insertAnalysisCompanyLicense(ParamMap paramMap) {
		Integer resCnt = 0;
		resCnt = mrbidSql.insert("AnalysisCompany.insertAnalysisCompanyLicense", paramMap);
		
		if (resCnt != 1) {
			throw new ProcessDataNotEqualCountException("처리 건수가 상이 합니다.");
		}
	}
	
	/**
	 * 분석 업체 면허 정보 수정
	 * 
	 * @param request
	 * @param model
	 * @return
	 */
	public void updateAnalysisCompanyLicense(ParamMap paramMap) {
		Integer resCnt = 0;
		resCnt = mrbidSql.update("AnalysisCompany.updateAnalysisCompanyLicense", paramMap);
		
		if (resCnt != 1) {
			throw new ProcessDataNotEqualCountException("처리 건수가 상이 합니다.");
		}
	}
	
	/**
	 * 분석 업체 면허 정보 삭제
	 * 
	 * @param request
	 * @param model
	 * @return
	 */
	public void deleteAnalysisCompanyLicense(ParamMap paramMap) {
		Integer resCnt = 0;
		resCnt = mrbidSql.delete("AnalysisCompany.deleteAnalysisCompanyLicense", paramMap);
		
		if (resCnt != 1) {
			throw new ProcessDataNotEqualCountException("처리 건수가 상이 합니다.");
		}
	}

	/**
	 * 분석 업체 미낙찰 목록 조회
	 * 
	 * @param paramMap
	 * @return
	 */
	public ResultDataList getAnalysisCompanyBidNotList(ParamMap paramMap) {
		return mrbidSql.list("AnalysisCompany.getAnalysisCompanyBidNotList", paramMap);
	}
	
	/**
	 * 분석 업체 미낙찰 금액 조회
	 * 
	 * @param paramMap
	 * @return
	 */
	public String getAnalysisCompanyBidNotListTotalPrice(ParamMap paramMap) {
		return mrbidSql.string("AnalysisCompany.getAnalysisCompanyBidNotListTotalPrice", paramMap);
	}
	
	/**
	 * 분석 업체 미낙찰 정보 등록
	 * 
	 * @param request
	 * @param model
	 * @return
	 */
	public void insertAnalysisCompanyBidNot(ParamMap paramMap) {
		Integer resCnt = 0;
		resCnt = mrbidSql.insert("AnalysisCompany.insertAnalysisCompanyBidNot", paramMap);
		
		if (resCnt != 1) {
			throw new ProcessDataNotEqualCountException("처리 건수가 상이 합니다.");
		}
	}
	
	/**
	 * 미낙찰 등록
	 * @param paramMap
	 */
	public void insertAnalysisCompanyBidNotNew(ParamMap paramMap) {
		
		String[] checkBox = paramMap.getParameterValues("nackChalData");
		String[] phoneArr = null;
		if(paramMap.getParameter("phoneStr")!=null){
			phoneArr = paramMap.getParameter("phoneStr").split(",");
		}
		DecimalFormat df = new DecimalFormat("###,###");
		
		if(checkBox != null){
			for(String splitStr : checkBox){
				String[] data = StringUtils.splitPreserveAllTokens(splitStr, "&");
				
				ParamMap insertMap = new ParamMap();
				for(String dataMapStr : data){
					String[] map = StringUtils.splitPreserveAllTokens(dataMapStr, "=");
					insertMap.setParameter(map[0], map[1]);
				}
				// 이미 등록된 건인지 체크
				if(mrbidSql.count("AnalysisMng.preCheckAnalysisSuccessBidStatus", insertMap) > 0){
					throw new ProcessDataDuplicateException("공고번호 "+insertMap.getString("noticeNumber")+"는 이미 낙찰 등록된 공고입니다.");
				}
				mrbidSql.insert("AnalysisMng.insertAnalysisSuccessBidStatus", insertMap);
				
				String trMsg = "낙찰:"+df.format(insertMap.getInteger("nakchalPrice"))+" "+insertMap.getParameter("bidManager")+" "+insertMap.getParameter("companyName")+" "+insertMap.getParameter("license");
				
				
				//낙찰문자보내기(2019-11-18)
				insertMap.setParameter("trMsg",trMsg);
				insertMap.setParameter("trCallback","0314848878");
				for(String phoneStr : phoneArr){
					insertMap.setParameter("trPhone",phoneStr);
					mrbidSql.insert("AnalysisMng.insertMyboxSms", insertMap);
				}
			}
			
		}else{
			// 이미 등록된 건인지 체크
			if(mrbidSql.count("AnalysisMng.preCheckAnalysisSuccessBidStatus", paramMap) > 0){
				throw new ProcessDataDuplicateException("이미 낙찰 등록된 공고입니다.");
			}
			mrbidSql.insert("AnalysisMng.insertAnalysisSuccessBidStatus", paramMap);
			
			String trMsg = "낙찰:"+df.format(paramMap.getInteger("nakchalPrice"))+" "+paramMap.getParameter("bidManager")+" "+paramMap.getParameter("companyName")+" "+paramMap.getParameter("license");
			
			//낙찰문자보내기(2019-11-18)
			paramMap.setParameter("trMsg",trMsg);
			paramMap.setParameter("trCallback","0314848878");
			
			for(String phoneStr : phoneArr){
				paramMap.setParameter("trPhone",phoneStr);
				mrbidSql.insert("AnalysisMng.insertMyboxSms", paramMap);
			}
		}
		
		
	}
	
	
	/**
	 * 분석 업체 미낙찰 정보 수정
	 * 
	 * @param request
	 * @param model
	 * @return
	 */
	public void updateAnalysisCompanyBidNot(ParamMap paramMap) {
		Integer resCnt = 0;
		resCnt = mrbidSql.update("AnalysisCompany.updateAnalysisCompanyBidNot", paramMap);
		
		if (resCnt != 1) {
			throw new ProcessDataNotEqualCountException("처리 건수가 상이 합니다.");
		}
	}
	
	/**
	 * 분석 업체 미낙찰 정보 삭제
	 * 
	 * @param request
	 * @param model
	 * @return
	 */
	public void deleteAnalysisCompanyBidNot(ParamMap paramMap) {
		Integer resCnt = 0;
		resCnt = mrbidSql.delete("AnalysisCompany.deleteAnalysisCompanyBidNot", paramMap);
		
		if (resCnt != 1) {
			throw new ProcessDataNotEqualCountException("처리 건수가 상이 합니다.");
		}
	}
	
	/**
	 * 분석 업체 낙찰 목록 조회
	 * 
	 * @param paramMap
	 * @return
	 */
	public ResultDataList getAnalysisCompanyBidList(ParamMap paramMap) {
		return mrbidSql.list("AnalysisCompany.getAnalysisCompanyBidList", paramMap);
	}
	
	/**
	 * 분석 업체 낙찰 정보 등록
	 * 
	 * @param request
	 * @param model
	 * @return
	 */
	public void insertAnalysisCompanyBid(ParamMap paramMap) {
		Integer resCnt = 0;
		resCnt = mrbidSql.insert("AnalysisCompany.insertAnalysisCompanyBid", paramMap);
		
		if (resCnt != 1) {
			throw new ProcessDataNotEqualCountException("처리 건수가 상이 합니다.");
		}
	}
	
	/**
	 * 분석 업체 낙찰 정보 수정
	 * 
	 * @param request
	 * @param model
	 * @return
	 */
	public void updateAnalysisCompanyBid(ParamMap paramMap) {
		Integer resCnt = 0;
		resCnt = mrbidSql.update("AnalysisCompany.updateAnalysisCompanyBid", paramMap);
		
		if (resCnt != 1) {
			throw new ProcessDataNotEqualCountException("처리 건수가 상이 합니다.");
		}
	}
	
	/**
	 * 분석 업체 낙찰 정보 삭제
	 * 
	 * @param request
	 * @param model
	 * @return
	 */
	public void deleteAnalysisCompanyBid(ParamMap paramMap) {
		Integer resCnt = 0;
		resCnt = mrbidSql.delete("AnalysisCompany.deleteAnalysisCompanyBid", paramMap);
		
		if (resCnt != 1) {
			throw new ProcessDataNotEqualCountException("처리 건수가 상이 합니다.");
		}
	}

	/**
	 * 경쟁사 관리 목록 조회
	 * 
	 * @param paramMap
	 * @return
	 */
	public ResultDataList getAnalysisCompetitorsList(ParamMap paramMap) {
		return mrbidSql.list("AnalysisCompany.getAnalysisCompetitorsList", paramMap);
	}
	
	/**
	 * 경쟁사 관리 목록 총개수 조회
	 * 
	 * @param paramMap
	 * @return
	 */
	public Integer getAnalysisCompetitorsListTotalCount(ParamMap paramMap) {
		return mrbidSql.count("AnalysisCompany.getAnalysisCompetitorsListTotalCount", paramMap);
	}
	
	/**
	 * 경쟁사 관리 수정
	 * 
	 * @param paramMap
	 * @return
	 */
	public void updateAnalysisCompetitors(ParamMap paramMap) {
		mrbidSql.update("AnalysisCompany.updateAnalysisCompetitors", paramMap);
	}

	/**
	 * 통화 이력 등록
	 * @param paramMap
	 */
	public void insertCallHistory(ParamMap paramMap) {
		mrbidSql.delete("AnalysisCompany.insertCallHistory", paramMap);
	}
}
