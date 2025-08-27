package kr.co.mrbid1.svc.member.service;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.HashSet;
import java.util.List;
import java.util.Map;

import javax.annotation.Resource;

import anselm.core.collection.ParamMap;
import anselm.core.collection.ResultDataList;
import anselm.core.collection.ResultDataMap;
import anselm.core.process.exception.ProcessResultException;
import kr.co.mrbid1.cmm.code.domain.CommonCode;
import kr.co.mrbid1.cmm.mvc.service.MrbidAbstractService;


















import kr.co.mrbid1.svc.announcement.helper.AnnouncementHelper;
import kr.co.mrbid1.svc.common.service.LocalInfoService;
import kr.co.mrbid1.svc.license.service.LicenseService;

import org.apache.commons.lang.StringUtils;
import org.apache.commons.lang.math.NumberUtils;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Propagation;
import org.springframework.transaction.annotation.Transactional;


@Service("rivalMemberService")
public class RivalMemberService extends MrbidAbstractService {
	
	@Resource(name = "announcementHelper")
	private AnnouncementHelper announcementHelper;
	
	/**
	 * 경쟁사 중복 확인
	 * @param paramMap
	 * @return
	 */
	public boolean isDuplicationCompany(ParamMap paramMap) {
		System.out.println(paramMap);
		Integer cnt = mrbidSql.count("RivalMember.isDuplicationCompany", paramMap); 
		
		return cnt != null && cnt > 0;
	}
	
	/**
	 * 경쟁사 중복 확인
	 * @param paramMap
	 * @return
	 */
	public boolean isDuplicationCompanyWeb(ParamMap paramMap) {
		Integer cnt = mrbidSql.count("RivalMember.isDuplicationCompanyWeb", paramMap); 
		
		return cnt != null && cnt > 0;
	}
	
	/**
	 * 경쟁사 목록 조회
	 * @param paramMap
	 * @return
	 */
	public ResultDataList getRivalList(ParamMap paramMap) {
		ResultDataList list =  mrbidSql.list("RivalMember.getRivalMemberList", paramMap);
		for(ResultDataMap row : list){
			if(NumberUtils.isNumber(row.getString("mpBusyNum"))){
				row.put("bidCount", mrbidSql.count("RivalMember.getBidCount", row));
			}else{
				mrbidSql.update("RivalMember.updateBizNumByNotice", row);
			}
			row.put("successBidCount", mrbidSql.count("RivalMember.getSuccessBidCount", row));
		}

		return list;
	}
	
	/**
	 * 경쟁사 목록 조회
	 * @param paramMap
	 * @return
	 */
	public ResultDataList getRivalList2(ParamMap paramMap) {
		ResultDataList list =  mrbidSql.list("RivalMember.getRivalMemberList2", paramMap);
		for(ResultDataMap row : list){
			if(StringUtils.isNotEmpty(row.getString("indstrytyCd"))){
				ResultDataMap  categoryNm = mrbidSql.one("RivalMember.getRivalCategoryNm", row); //중복제거
				String st = categoryNm.getString("categoryNm");
				String [] ar = st.split("\\^");
				HashSet<String> hs = new HashSet<String>();
				
				for(String str2 : ar ) {
					hs.add(str2);
				}
				
				row.put("categoryNm", hs);
			}
			
			//2023.07.07 영업팀요청, 사업자번호 필수 검색(속도지연으로 방법변경)
			paramMap.setParameter("mp_busy_num",row.get("mpBusyNum"));
			paramMap.setParameter("mp_c_name",row.get("mpCName"));
			paramMap.setParameter("mp_president",row.get("mpPresident"));
			ResultDataList list2 =  mrbidSql.list("RivalMember.getRivalMemberListSub", paramMap);
			for(ResultDataMap row2 : list2){
				row.put("mpBusyNum2",row2.getString("mpBusyNum2"));
				row.put("mpStat",row2.getString("mpStat"));
				row.put("serverSeq",row2.getString("serverSeq"));
				row.put("salesManager2",row2.getString("salesManager2"));
			}
			//row.put("bidCount", mrbidSql.count("RivalMember.getBidCount", row));
			//row.put("successBidCount", mrbidSql.count("RivalMember.getSuccessBidCount", row));
		}

		return list;
	}


	/**
	 * 경쟁사 목록 개수
	 * @param paramMap
	 * @return
	 */
	public int getRivalListTotalCount(ParamMap paramMap) {
		return mrbidSql.count("RivalMember.getRivalMemberListTotalCount", paramMap);
	}
	
	/**
	 * 경쟁사 목록 개수
	 * @param paramMap
	 * @return
	 */
	public int getRivalListTotalCount2(ParamMap paramMap) {
		return mrbidSql.count("RivalMember.getRivalMemberListTotalCount2", paramMap);
	}


	/**
	 * 경쟁사 정보검색
	 * @param paramMap
	 * @return
	 */
	public  ResultDataMap getRivalInfo(ParamMap paramMap) {
		ResultDataMap result =  mrbidSql.one("RivalMember.getRivalInfo", paramMap);
		String mpBusyNum = result.getString("mpBusyNum");
		
		//낙찰횟수 조회
		if(StringUtils.isBlank(mpBusyNum) || !StringUtils.isNumeric(mpBusyNum)){
			
			if(StringUtils.isNotBlank( result.getString("mpCName")) && StringUtils.isNotBlank( result.getString("mpPresident"))){
				mrbidSql.update("RivalMember.updateBizNumByNotice", result);
			}
			
		} else{
			result.put("bidCount", mrbidSql.count("RivalMember.getBidCount", result));

		}
		
		result.put("successBidCount", mrbidSql.count("RivalMember.getSuccessBidCount", result));
		
		return result;
	}
	
	/**
	 * 경쟁사 정보검색
	 * 2023.03.13
	 * @param paramMap
	 * @return
	 */
	public  ResultDataMap getRivalInfo2(ParamMap paramMap) {
		ResultDataMap result =  mrbidSql.one("RivalMember.getRivalInfo2", paramMap);
		
		//낙찰횟수 조회
		result.put("bidCount", mrbidSql.count("RivalMember.getBidCount", result));
		result.put("successBidCount", mrbidSql.count("RivalMember.getSuccessBidCount", result));
		return result;
	}
	
	public  ResultDataMap getRivalInfoPop2(ParamMap paramMap) {
		ResultDataMap result =  mrbidSql.one("RivalMember.getRivalInfo2", paramMap);
		return result;
	}


	/**
	 * 경쟁사 기본정보 수정
	 * @param paramMap
	 * @return
	 */
	@Transactional(propagation = Propagation.REQUIRED)	
	public void updateTCompanyInfoNew(ParamMap paramMap) {
		
		//경쟁사 기본정보 수정
		mrbidSql.update("RivalMember.updateTCompanyInfoNew", paramMap);
		
		//memo insert
		if(StringUtils.isNotBlank(paramMap.getString("memo"))){
			mrbidSql.insert("RivalMember.insertMemo", paramMap);
		}
	}
	
	/**
	 * 경쟁사 기본정보 수정
	 * @param paramMap
	 * @return
	 */
	@Transactional(propagation = Propagation.REQUIRED)	
	public void updateTCompanyInfoNew2023(ParamMap paramMap) {
		
		//경쟁사 기본정보 수정
		mrbidSql.update("RivalMember.updateTCompanyInfoNew2023", paramMap);
		
		//memo insert
		if(StringUtils.isNotBlank(paramMap.getString("memo"))){
			mrbidSql.insert("RivalMember.insertMemo", paramMap);
		}
	}
	
	@Transactional(propagation=Propagation.REQUIRED)
	public void memoSmsSend(ParamMap paramMap) {
		mrbidSql.insert("AnalysisMng.insertMyboxSms2", paramMap);
	}
	
	public ResultDataMap getAdminPhone(ParamMap paramMap) {
		return mrbidSql.one("RivalMember.getAdminPhone", paramMap);
	}
	
	/**
	 * 경쟁사 기본정보 신규등록
	 * @param paramMap
	 * @return
	 */
	@Transactional(propagation = Propagation.REQUIRED)	
	public void insertTCompanyInfoNew(ParamMap paramMap) {
		
		//경쟁사 기본정보 수정
		mrbidSql.update("RivalMember.insertTCompanyInfoNew", paramMap);
		
		//memo insert
		if(StringUtils.isNotBlank(paramMap.getString("memo"))){
			mrbidSql.insert("RivalMember.insertMemo", paramMap);
		}
	}
	
	
	/**
	 * 경쟁사 기본정보 신규등록
	 * @param paramMap
	 * @return
	 */
	@Transactional(propagation = Propagation.REQUIRED)	
	public void insertTCompanyInfoNewWeb(ParamMap paramMap) {
		
		//경쟁사 기본정보 수정
		mrbidSql.update("RivalMember.insertTCompanyInfoNewWeb", paramMap);
		
		//memo insert
		/*if(StringUtils.isNotBlank(paramMap.getString("memo"))){
			mrbidSql.insert("RivalMember.insertMemo", paramMap);
		}*/
	}
	
	/**
	 * 경쟁사 기본정보 신규등록(전기)
	 * @param paramMap
	 */
	@Transactional(propagation = Propagation.REQUIRED)	
	public void updateTCompanyInfoNew2(ParamMap paramMap) {
		
		//경쟁사 기본정보 수정
		mrbidSql.update("RivalMember.updateTCompanyInfoNew2", paramMap);
	}
	
	/**
	 * 경쟁사 삭제
	 * @param paramMap
	 */
	@Transactional(propagation = Propagation.REQUIRED)	
	public void deleteTCompanyInfoNew(ParamMap paramMap) {
		
		//경쟁사 기본정보 수정
		mrbidSql.delete("RivalMember.deleteTCompanyInfoNew", paramMap);
		
		//memo insert
	    mrbidSql.delete("RivalMember.deleteMpNumMemo", paramMap);
	}
	
	@Transactional(propagation = Propagation.REQUIRED)	
	public void deleteTCompanyInfoNewWeb(ParamMap paramMap) {
		
		//경쟁사 기본정보 수정
		mrbidSql.delete("RivalMember.deleteTCompanyInfoNewWeb", paramMap);
		
		//memo insert
	    //mrbidSql.delete("RivalMember.deleteMpNumMemo", paramMap);
	}


	/**
	 * 경쟁사 메모등록
	 * @param paramMap
	 * @return
	 */
	@Transactional(propagation = Propagation.REQUIRED)	
	public boolean insertMemo(ParamMap paramMap) {
		// TODO Auto-generated method stub
		return mrbidSql.insert("RivalMember.insertMemo", paramMap) > 0 ? true :false;
	}


	public ResultDataList getMemoList(ParamMap paramMap) {
		// TODO Auto-generated method stub
		return mrbidSql.list("RivalMember.getMemoList", paramMap);
	}
	
	public int getMemoCount(ParamMap paramMap) {
		// TODO Auto-generated method stub
		return mrbidSql.count("RivalMember.getMemoCount", paramMap);
	}

	/**
	 * 경쟁사 메모 delete
	 * @param paramMap
	 * @return
	 */
	@Transactional(propagation = Propagation.REQUIRED)	
	public void deleteMemo(ParamMap paramMap) {
		 mrbidSql.insert("RivalMember.deleteMemo", paramMap);
	}

	/**
	 * rankList를 파싱한 정보를 받아서 사업자번호 update
	 * @param joinCompanyList
	 */
	@Transactional(propagation = Propagation.REQUIRED)	
	public void updateBiznum(ResultDataList joinCompanyList) {
		for(ResultDataMap row : joinCompanyList){
			mrbidSql.update("RivalMember.updateBizNum", row);
		}
		
	}
	
	/**
	 * 경쟁사관리 > 지역, 면허기준 입찰공고
	 * @param paramMap
	 * @return
	 */
	public ResultDataList getRivalInfoNotice(ParamMap paramMap){
		ResultDataList noticeList = mrbidSql.list("RivalMember.getRivalInfoNotice", paramMap); //지역,면허 입찰공고
		return noticeList;
	}


	/**
	 * 업체의(사업자번호) 투찰리스트
	 * @param paramMap
	 * @return
	 */
	public ResultDataList getResultList(ParamMap paramMap) {
		
		//투찰공고 리스트
		ResultDataList noticeList = mrbidSql.list("RivalMember.noticeList", paramMap);
		
		for (ResultDataMap notice : noticeList) {
			/*
			Float resultPrice = notice.getFloat("resultPrice");
			Float basePrice = notice.getFloat("basePrice");
			Float prePrice = notice.getFloat("prePrice");
			Float noticeLowLimit = notice.getFloat("lowLimit");
			Float writePrice = notice.getFloat("writePrice");
			
			//사정율 = 예가/기초금액
			notice.put("confirmRate", announcementHelper.getConfirmRate(basePrice, prePrice));
			notice.put("confirmRateStr", announcementHelper.getConfirmRateString(basePrice, prePrice));
			
			//기초대비율 = 투찰금액/기초금액
			notice.put("basicRate", announcementHelper.getBagicRate(writePrice, basePrice));
			notice.put("basicRateStr", announcementHelper.getBagicRateString(writePrice, basePrice));
			
			//투찰지점 = 투찰금액 / 기초금액 / 하한선 * 100 *100
			notice.put("soldRate", announcementHelper.getSoldRate(writePrice, basePrice, noticeLowLimit));
			notice.put("soldRateStr", announcementHelper.getSoldRateString(writePrice, basePrice, noticeLowLimit));
			
			//사정편차 = abs(투찰지점 - 사정율)
			notice.put("bidDiff", notice.getDouble("soldRate")-notice.getDouble("confirmRate") );
			notice.put("bidDiffStr", String.format("%.4f",  notice.getDouble("soldRate")-notice.getDouble("confirmRate")));
			*/
			
			ResultDataList joinCompanyList = announcementHelper.decodeRankList(notice, notice.getString("rankList"));

			notice.put("joinCompanyCnt", joinCompanyList.size());
			
			//내정보 찾기
			for(ResultDataMap company : joinCompanyList){
				if(StringUtils.equals(company.getString("bizNumber"), paramMap.getString("bizNum")) ){
					Float basePrice = notice.getFloat("basePrice");
					Float prePrice = notice.getFloat("prePrice");

					//순위
					notice.put("position", company.getString("bidGrade"));
					//etc
					notice.put("etc", company.getString("etc"));
					
					//사정율 = 예가/기초금액
					notice.put("confirmRateStr", announcementHelper.getConfirmRateString(basePrice, prePrice));
					
					
					//기초대비율 = 투찰금액/기초금액
					notice.put("basicRateStr", company.getString("trateByBase"));
					
					//투찰지점 = 투찰금액 / 기초금액 / 하한선 * 100 *100 
					notice.put("soldRateStr",  company.getString("rotRateByBase"));
					
					//사정편차 = abs(투찰지점 - 사정율)
					if(notice.getDouble("soldRateStr")!=null && notice.getDouble("confirmRateStr")!=null){
						notice.put("bidDiffStr", String.format("%.4f",  notice.getDouble("soldRateStr")-notice.getDouble("confirmRateStr")));
					}
					
					//투찰금액
					notice.put("writePrice",  company.getLong("bidPrice"));

				}
			}
			
			
		}
		
		
		return noticeList;
	}


	/**
	 * 총투찰 성향 리스트 count
	 * @param paramMap
	 * @return
	 */
	public int getCountNoticeList(ParamMap paramMap) {
		// TODO Auto-generated method stub
		return mrbidSql.count("RivalMember.countNoticeList", paramMap);
	}


	/**
	 * 총투찰 성향 리스트에 조회된 catagory
	 * @param paramMap
	 * @return
	 */
	public ResultDataList getCategoryList(ParamMap paramMap) {
		return mrbidSql.list("RivalMember.noticeCategoryList", paramMap);
	}
	
	public ResultDataList noticeCategoryListPop(ParamMap paramMap) {
		return mrbidSql.list("RivalMember.noticeCategoryListPop", paramMap);
	}


	/**
	 * 총투찰 성향 리스트에 조회된 지역
	 * @param paramMap
	 * @return
	 */
	public ResultDataList getLocalList(ParamMap paramMap) {
		return mrbidSql.list("RivalMember.noticeLocalList", paramMap);
	}
	
	public ResultDataList getLocalListPop(ParamMap paramMap) {
		return mrbidSql.list("RivalMember.noticeLocalListPop", paramMap);
	}
	
	
	/**
	 * 낙찰업체 정보검색
	 * @param paramMap
	 * @return
	 */
	public  ResultDataMap companyInfo(ParamMap paramMap) {
		ResultDataMap result =  mrbidSql.one("RivalMember.companyInfo", paramMap);
		return result;
	}
	
}
