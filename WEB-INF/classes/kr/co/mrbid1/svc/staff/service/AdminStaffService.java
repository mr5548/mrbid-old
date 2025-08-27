package kr.co.mrbid1.svc.staff.service;

import java.util.Calendar;
import java.util.Random;

import javax.annotation.Resource;

import kr.co.mrbid1.cmm.mvc.service.MrbidAbstractService;

import org.apache.commons.lang.StringUtils;
import org.apache.commons.lang.time.DateFormatUtils;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Propagation;
import org.springframework.transaction.annotation.Transactional;

import anselm.core.collection.ParamMap;
import anselm.core.collection.ResultDataList;
import anselm.core.collection.ResultDataMap;
import anselm.core.process.exception.ProcessDataDuplicateException;
import anselm.core.process.exception.ProcessDataNotEqualCountException;
import kr.co.mrbid1.svc.announcement.service.MyBoxService;

@Service("adminStaffService")
public class AdminStaffService extends MrbidAbstractService {
	
	/**
	 * 회원일련번호로 담당자 조회
	 * 
	 * @return
	 */
	public ResultDataMap getAnalysisManagerInfoByMemberNumber(Integer memberNumber) {
		return mrbidSql.one("AdminStaff.getAnalysisManagerInfoByMemberNumber", memberNumber);
	}
	
	/**
	 * 분석 담당자 간단 목록 조회
	 * 
	 * @return
	 */
	public ResultDataList getAnalysisManagerSimpleList() {
		return mrbidSql.list("AdminStaff.getAnalysisManagerSimpleList");
	}

	/**
	 * 분석 담당자 정보 조회
	 * 
	 * @param paramMap
	 * @return
	 */
	public ResultDataMap getAnalysisManagerInfo(ParamMap paramMap) {
		return mrbidSql.one("AdminStaff.getAnalysisManagerInfo", paramMap);
	}

	/**
	 * 분석 담당자 정보 조회
	 * 
	 * @param memberNumber
	 * @return
	 */
	public ResultDataMap getAnalysisManagerInfo(Integer memberNumber) {
		ParamMap paramMap = new ParamMap();
		paramMap.setParameter("memberNumber", memberNumber);
		
		return mrbidSql.one("AdminStaff.getAnalysisManagerInfo", paramMap);
	}

	/**
	 * 분석 담당자 index 조회
	 * 
	 * @param memberNumber
	 * @return
	 */
	public String getAnalysisManagerIndex(Integer memberNumber) {
		ResultDataMap analysisManagerMap = getAnalysisManagerInfo(memberNumber);
		return analysisManagerMap != null ? analysisManagerMap.getString("idx") : null;
	}

	/**
	 * 분석 담당자 이름 조회
	 * 
	 * @param memberNumber
	 * @return
	 */
	public String getAnalysisManagerName(Integer memberNumber) {
		ResultDataMap analysisManagerMap = getAnalysisManagerInfo(memberNumber);
		return analysisManagerMap != null ? analysisManagerMap.getString("name") : null;
	}
	
	/**
	 * 업무 담당자 간단 목록 조회
	 * 
	 * @return
	 */
	public ResultDataList getBusinessManagerSimpleList() {
		return mrbidSql.list("AdminStaff.getBusinessManagerSimpleList");
	}

	/**
	 * 사원목록 조회
	 * 콤보용(페이징 없음)
	 * @return
	 */
	public ResultDataList getStaffSimpleList(ParamMap paramMap) {
		return mrbidSql.list("AdminStaff.getStaffSimpleList", paramMap);
	}
	
	/**
	 * 사원정보 상세조회
	 * @param paramMap
	 * @return
	 */
	public ResultDataMap getStaffSimpleInfo(ParamMap paramMap) {
	
		return mrbidSql.one("AdminStaff.getStaffSimpleInfo", paramMap);
	}
	
	/**
	 * 결재 상세정보
	 * @param paramMap
	 * @return
	 */
	public ResultDataMap getStaffAppInfo(ParamMap paramMap) {
		
		return mrbidSql.one("AdminStaff.getStaffAppInfo", paramMap);
	}

	/**
	 * 사원 퇴사처리
	 * @param paramMap
	 */
	@Transactional(propagation = Propagation.REQUIRED)
	public boolean adminStaffRetire(ParamMap paramMap) {
		
		return mrbidSql.update("AdminStaff.adminStaffRetire", paramMap) > 0 ? true :false ;
	
	}
	
	/**
	 * 영업담당자->관리자(idx:1) 일괄 변경
	 * @param paramMap
	 */
	@Transactional(propagation = Propagation.REQUIRED)
	public boolean updateClient(ParamMap paramMap) {
		
		return mrbidSql.update("AdminStaff.updateClient", paramMap) > 0 ? true :false ;
	
	}

	/**
	 * 사원 삭제
	 * @param paramMap
	 * @return
	 */
	@Transactional(propagation = Propagation.REQUIRED)
	public boolean adminStaffDelete(ParamMap paramMap) {
		return mrbidSql.delete("AdminStaff.deleteAdminStaff", paramMap) > 0 ? true :false ;
	}

	/**
	 * 사원목록
	 * @param paramMap
	 * @return
	 */
	public ResultDataList getAdminStaffList(ParamMap paramMap) {
		// TODO Auto-generated method stub
		return mrbidSql.list("AdminStaff.getAdminStaffList", paramMap);
	}
	
	/**
	 * 영업부 통화관리 목록
	 * @param paramMap
	 * @return
	 */
	public ResultDataList getCallMemoList(ParamMap paramMap) {
		// TODO Auto-generated method stub
		return mrbidSql.list("AdminStaff.getCallMemoList", paramMap);
	}
	
	/**
	 * 메인화면 메모 있는경우 팝업
	 * @param paramMap
	 * @return
	 */
	public int getCountCallPopup(ParamMap paramMap) {
		return mrbidSql.count("AdminStaff.getCountCallPopup", paramMap);
	}
	
	/**
	 * 영업부 통화관리 업체메모등록
	 * @param paramMap
	 * @return
	 */
	@Transactional(propagation = Propagation.REQUIRED)
	public boolean insertCallMemo(ParamMap paramMap) {
		
		return mrbidSql.insert("AdminStaff.insertCallMemo", paramMap) > 0 ? true :false;
	}
	
	@Transactional(propagation = Propagation.REQUIRED)
	public boolean updateCallMemo(ParamMap paramMap) {
		
		return mrbidSql.insert("AdminStaff.updateCallMemo", paramMap) > 0 ? true :false;
	}
	
	@Transactional(propagation = Propagation.REQUIRED)
	public boolean deleteCallMemo(ParamMap paramMap) {
		
		return mrbidSql.insert("AdminStaff.deleteCallMemo", paramMap) > 0 ? true :false;
	}
	
	/**
	 * 전자결재 목록
	 * @param paramMap
	 * @return
	 */
	public ResultDataList getAdminAppList(ParamMap paramMap) {
		// TODO Auto-generated method stub
		return mrbidSql.list("AdminStaff.getAdminAppList", paramMap);
	}
	
	/**
	 * 전자결재 인수
	 * @param paramMap
	 * @return
	 */
	@Transactional(propagation = Propagation.REQUIRED)
	public boolean updateAdminAppTake(ParamMap paramMap) {
		
		return mrbidSql.update("AdminStaff.updateAdminAppTake", paramMap) > 0 ? true :false ;
	
	}
	
	/**
	 * 통화관리 메뉴 달력표시
	 * @param paramMap
	 * @return
	 */
	public ResultDataMap getMemoMonthCountInfo(ParamMap paramMap) {
		
		ResultDataMap result = new ResultDataMap();
		
		Long currentMillis = System.currentTimeMillis();
		String currentYmd = DateFormatUtils.format(currentMillis, "yyyyMMdd");

		Integer year = paramMap.getInteger("year");
		Integer month = paramMap.getInteger("month");
		

		ResultDataMap dateInfo = MyBoxService.getDateInfo(year, month, null);
		
		paramMap.put("startTime", dateInfo.getLong("startTime"));
		paramMap.put("endTime", dateInfo.getLong("endTime"));
		
		// 현재 요일 설정
		result.put("year", dateInfo.getInteger("year"));
		result.put("month", dateInfo.getInteger("month"));
		
		// 달의 마지막날 조회
		Integer lastDay = dateInfo.getInteger("lastDay");
		
		String[] week = { "일", "월", "화", "수", "목", "금", "토" };

		// 일간 설정
		ResultDataList dailyList = new ResultDataList();
		
		// 캘린더 초기화
		int day1 = 1;
		Calendar cal = Calendar.getInstance();
		
		int today = cal.get(Calendar.DAY_OF_MONTH);
		
		cal.set(dateInfo.getInteger("year"), dateInfo.getInteger("month") - 1, 1, Calendar.AM, 0, 0);
		
		// 날짜 목록 설정
		for (int i = day1; i <= lastDay; i++) {
			ResultDataMap dailyInfo = new ResultDataMap();
			
			// loop 날짜 세팅
			dailyInfo.put("date", i);
			
			// loop 캘린더 세팅
			cal.set(Calendar.DATE, i);
			
			// 요일 세팅
			Integer dayOfWeek = cal.get(Calendar.DAY_OF_WEEK);
			
			dailyInfo.put("dayOfWeek", week[dayOfWeek - 1]);
			
			// 현재 날짜 확인
			String checkYmd = DateFormatUtils.format(cal, "yyyyMMdd");
			
			if (StringUtils.equals(currentYmd, checkYmd)) {
				dailyInfo.put("current", "Y");
			}
			
			dailyInfo.put("year", DateFormatUtils.format(cal, "yyyy"));
			dailyInfo.put("month", DateFormatUtils.format(cal, "M"));
			
			dailyList.add(dailyInfo);
		}
		
		// 통화메모 달력표시
//		paramMap.setParameter("dateStr",paramMap.getInteger("year")+DateFormatUtils.format(cal, "MM"));
		String dateStr = DateFormatUtils.format(cal, "yyyyMM");
		paramMap.setParameter("dateStr", dateStr);
		
		ResultDataList countList = mrbidSql.list("AdminStaff.getCallMemoList", paramMap);
		
		if (countList != null && countList.size() > 0) {
			int i = 0;
			
			for(ResultDataMap tempMap : dailyList){
				String tempMemo="";
				for (ResultDataMap count : countList) {
					
					Integer daily = Integer.valueOf(StringUtils.substring(count.getString("ymd"), 6));
					
					if(daily==tempMap.get("date")){
						ResultDataMap dailyInfo = dailyList.get(i);
						tempMemo +=  count.get("idx")+",";	
						dailyInfo.put("tempMemo", tempMemo);
					}
				}
				
			i++;
			}
		}
		
		// 일간 목록 설정
		result.put("dailyList", dailyList);
		
		// 이전 년/월 설정
		result.put("prevYear", dateInfo.getInteger("prevYear"));
		result.put("prevMonth", dateInfo.getInteger("prevMonth"));
		
		//현재날짜가 1일이 아니면 해당월 1일부터 보여줌
		if(day1!=1){
			result.put("prevYear", dateInfo.getInteger("year"));
			result.put("prevMonth", dateInfo.getInteger("month"));
		}
		
		// 다음 년/월 설정
		result.put("nextYear", dateInfo.getInteger("nextYear"));
		result.put("nextMonth", dateInfo.getInteger("nextMonth"));
		
		return result;
	}
	
	/**
	 * 결재 달력 표시..
	 * 2023.01.17
	 * @param paramMap
	 * @return
	 */
	public ResultDataMap getAdminAppMonthCountInfo(ParamMap paramMap) {
		
		ResultDataMap result = new ResultDataMap();
		
		Long currentMillis = System.currentTimeMillis();
		String currentYmd = DateFormatUtils.format(currentMillis, "yyyyMMdd");

		Integer year = paramMap.getInteger("year");
		Integer month = paramMap.getInteger("month");
		

		ResultDataMap dateInfo = MyBoxService.getDateInfo(year, month, null);
		
		paramMap.put("startTime", dateInfo.getLong("startTime"));
		paramMap.put("endTime", dateInfo.getLong("endTime"));
		
		// 현재 요일 설정
		result.put("year", dateInfo.getInteger("year"));
		result.put("month", dateInfo.getInteger("month"));
		
		// 달의 마지막날 조회
		Integer lastDay = dateInfo.getInteger("lastDay");
		
		String[] week = { "일", "월", "화", "수", "목", "금", "토" };

		// 일간 설정
		ResultDataList dailyList = new ResultDataList();
		
		// 캘린더 초기화
		int day1 = 1;
		Calendar cal = Calendar.getInstance();
		
		int today = cal.get(Calendar.DAY_OF_MONTH);
		
		cal.set(dateInfo.getInteger("year"), dateInfo.getInteger("month") - 1, 1, Calendar.AM, 0, 0);
		
		// 날짜 목록 설정
		for (int i = day1; i <= lastDay; i++) {
			ResultDataMap dailyInfo = new ResultDataMap();
			
			// loop 날짜 세팅
			dailyInfo.put("date", i);
			
			// loop 캘린더 세팅
			cal.set(Calendar.DATE, i);
			
			// 요일 세팅
			Integer dayOfWeek = cal.get(Calendar.DAY_OF_WEEK);
			
			dailyInfo.put("dayOfWeek", week[dayOfWeek - 1]);
			
			// 현재 날짜 확인
			String checkYmd = DateFormatUtils.format(cal, "yyyyMMdd");
			
			if (StringUtils.equals(currentYmd, checkYmd)) {
				dailyInfo.put("current", "Y");
			}
			
			dailyInfo.put("year", DateFormatUtils.format(cal, "yyyy"));
			dailyInfo.put("month", DateFormatUtils.format(cal, "M"));
			
			dailyList.add(dailyInfo);
		}
		

		// 근태정보 달력표시
//		paramMap.setParameter("dateStr",paramMap.getInteger("year")+DateFormatUtils.format(cal, "MM"));
		String dateStr = DateFormatUtils.format(cal, "yyyyMM");
		paramMap.setParameter("dateStr", dateStr);
		
		ResultDataList countList = mrbidSql.list("AdminStaff.getAdminAppCountByDaily", paramMap);
		
		if (countList != null && countList.size() > 0) {
			int i = 0;
			
			for(ResultDataMap tempMap : dailyList){
				String name1_0="";
				String name1_1="";
				String name1_6="";
				String name1_2="";
				String name1_3="";
				for (ResultDataMap count : countList) {
					
					Integer daily = Integer.valueOf(StringUtils.substring(count.getString("ymd"), 6));
					
					if(daily==tempMap.get("date")){
						ResultDataMap dailyInfo = dailyList.get(i);
						
						
						if(count.get("appCode").equals("1")){
							if(count.get("appCodeSub").equals("0")){
								name1_0 +=  count.get("adminName")+",";	
							}else if(count.get("appCodeSub").equals("1")){ 
								name1_1 +=  count.get("adminName")+",";	
							}else if(count.get("appCodeSub").equals("6")){ 
								name1_6 +=  count.get("adminName")+",";	
							}else if(count.get("appCodeSub").equals("2")){ 
								name1_2 +=  count.get("adminName")+",";	
							}else if(count.get("appCodeSub").equals("3")){ 
								name1_3 +=  count.get("adminName")+",";	
							}
											
						}else if(count.get("appCode").equals("1")&&count.get("appCodeSub").equals("1")){
							name1_0 +=  count.get("adminName")+",";					
						}
						
						dailyInfo.put("appCode1_0", name1_0); //연차
						dailyInfo.put("appCode1_1", name1_1); //오전반차
						dailyInfo.put("appCode1_6", name1_6); //오후반차
						dailyInfo.put("appCode1_2", name1_2); //경조휴가
						dailyInfo.put("appCode1_3", name1_3); //병가
						//dailyInfo.put("appCode2", count.get("analysisCount")); 
						//dailyInfo.put("appCode3", count.get("noBidCount"));
					}
				}
				
			i++;
			}
		}
		
		// 일간 목록 설정
		result.put("dailyList", dailyList);
		
		// 이전 년/월 설정
		result.put("prevYear", dateInfo.getInteger("prevYear"));
		result.put("prevMonth", dateInfo.getInteger("prevMonth"));
		
		//현재날짜가 1일이 아니면 해당월 1일부터 보여줌
		if(day1!=1){
			result.put("prevYear", dateInfo.getInteger("year"));
			result.put("prevMonth", dateInfo.getInteger("month"));
		}
		
		// 다음 년/월 설정
		result.put("nextYear", dateInfo.getInteger("nextYear"));
		result.put("nextMonth", dateInfo.getInteger("nextMonth"));
		
		return result;
	}
	
	/**
	 * 신청자 목록
	 * @param paramMap
	 * @return
	 */
	public ResultDataList getAdminSumList(ParamMap paramMap) {
		ResultDataList resultList = new ResultDataList();
		resultList = mrbidSql.list("AdminStaff.getAdminSumList", paramMap);
			
		return resultList;
	}
	
	public ResultDataList getAdminSumList2(ParamMap paramMap) {
		ResultDataList resultList = new ResultDataList();
		resultList = mrbidSql.list("AdminStaff.getAdminSumList2", paramMap);
			
		return resultList;
	}
	
	/**
	 * 월별 현황
	 * @param paramMap
	 * @return
	 */
	public ResultDataList getAdminAppMonthList(ParamMap paramMap) {
		ResultDataList resultList = new ResultDataList();
		resultList = mrbidSql.list("AdminStaff.getAdminAppMonthList", paramMap);
			
		return resultList;
	}

	/**
	 * total Count조회
	 * @param paramMap
	 * @return
	 */
	public int getAdminStaffListTotalCount(ParamMap paramMap) {
		return mrbidSql.count("AdminStaff.getAdminStaffListTotalCount", paramMap);
	}
	
	/**
	 * 소속조회
	 * @param paramMap
	 * @return
	 */
	public ResultDataList getAdminGroup(ParamMap paramMap) {
		return mrbidSql.list("AdminStaff.getAdminGroup", paramMap);
	}
	/**
	 * 부서조회
	 * @param paramMap
	 * @return
	 */
	public ResultDataList getAdminPart(ParamMap paramMap) {
		return mrbidSql.list("AdminStaff.getAdminPart", paramMap);
	}

	@Transactional(propagation = Propagation.REQUIRED)
	public boolean adminAppUpdate(ParamMap paramMap) {
		int resultInt = 0; 
		if(StringUtils.isBlank(paramMap.getString("idx"))){
			if(!StringUtils.isBlank(paramMap.getString("confirm0"))){
				paramMap.setParameter("confirmYn","0"); //승인위치 초기값
			}else if(!StringUtils.isBlank(paramMap.getString("confirm1"))){
				paramMap.setParameter("confirmYn","1"); //승인위치 초기값
			}else{
				paramMap.setParameter("confirmYn","2"); //승인위치 초기값
			}
			return mrbidSql.insert("AdminStaff.insertAdminApproval", paramMap) > 0 ? true :false ;
		}else{
			if("R".equals(paramMap.getString("confirmYn"))){
				//반려처리 
				resultInt = mrbidSql.update("AdminStaff.returnAdminApproval", paramMap);
			}else if(StringUtils.isBlank(paramMap.getString("confirmKey"))){
				resultInt = mrbidSql.update("AdminStaff.modifyAdminApproval", paramMap);
			}else{
				resultInt = mrbidSql.update("AdminStaff.modifyAdminApproval2", paramMap);
			}
			
			//처리완료 건당 조화영  차장에게 문자
			try {
				if("Y".equals(paramMap.getString("confirmYn"))){
					ParamMap insertMap = new ParamMap();
		    		insertMap.setParameter("trMsg","처리완료 확인하세요.");
		    		insertMap.setParameter("trCallback","0314848878");
					insertMap.setParameter("trPhone"," 01031248390");
					mrbidSql.insert("AnalysisMng.insertMyboxSms", insertMap);
				}
			} catch (Exception e) {
				// TODO: handle exception
			}
			
			return resultInt > 0 ? true :false ;
		}
	}
	
	@Transactional(propagation = Propagation.REQUIRED)
	public boolean adminAppDelete(ParamMap paramMap) {
		return mrbidSql.update("AdminStaff.modifyAdminApproval3", paramMap) > 0 ? true :false ;
	}
	
	@Transactional(propagation = Propagation.REQUIRED)
	public boolean adminAppCancel(ParamMap paramMap) {
		return mrbidSql.update("AdminStaff.cancelAdminApproval", paramMap) > 0 ? true :false ;
	}
	
	/**
	 * 회원정보 저장
	 * idx is null 신규저장
	 * @param paramMap
	 * @return
	 */
	@Transactional(propagation = Propagation.REQUIRED)
	public void modifyAdminStaff(ParamMap paramMap) {
		
		if(StringUtils.isBlank(paramMap.getString("idx"))){
			//사원번호 중복체크 
			if(mrbidSql.count("AdminStaff.countDuplicateIdNum", paramMap) > 0){
				throw new ProcessDataDuplicateException("중복된 사번입니다.");
			}
			
			mrbidSql.insert("AdminStaff.insertAdminStaff", paramMap);
		}else{
			//사원번호변경시 중복체크 
			if(!StringUtils.equals(paramMap.getString("idNum"), paramMap.getString("idNumOriginal"))){
				if(mrbidSql.count("AdminStaff.countDuplicateIdNum", paramMap) > 0){
					throw new ProcessDataDuplicateException("중복된 사번입니다.");
				}
			}
			
			mrbidSql.update("AdminStaff.modifyAdminStaff", paramMap);
		}
		
	}

	/**
	 * 부서이름 수정
	 * @param paramMap
	 */
	@Transactional(propagation = Propagation.REQUIRED)
	public void modifyAdminPart(ParamMap paramMap) {
		
		//부서명 중복체크
		if(mrbidSql.count("AdminStaff.countDuplicatePartName", paramMap) > 0){
			throw new ProcessDataDuplicateException("중복된 부서명 입니다.");
		}
		
		mrbidSql.update("AdminStaff.modifyAdminPart", paramMap);
		
	}

	/**
	 * 부서삭제
	 * @param paramMap
	 */
	@Transactional(propagation = Propagation.REQUIRED)
	public void deleteAdminPart(ParamMap paramMap) {
		mrbidSql.delete("AdminStaff.deleteAdminPart", paramMap);
	}

	/**
	 * 부서등록
	 * @param paramMap
	 */
	@Transactional(propagation = Propagation.REQUIRED)
	public void insertAdminPart(ParamMap paramMap) {
		//부서명 중복체크
		if(mrbidSql.count("AdminStaff.countDuplicatePartName", paramMap) > 0){
			throw new ProcessDataDuplicateException("중복된 부서명 입니다.");
		}
		
		mrbidSql.insert("AdminStaff.insertAdminPart", paramMap);
	}

	/**
	 * 현재 접속가능한 인증번호 개수
	 * @return
	 */
	public int getCountAccessAuthNumber() {
		// TODO Auto-generated method stub
		return mrbidSql.count("AdminStaff.getCountAccessAuthNumber");
	}
	
	/**
	 * 인증번호 조회
	 * @return
	 */
	public ResultDataMap getAccessAuthNumber() {
		return mrbidSql.one("AdminStaff.getAccessAuthNumber");
	}
	
	/**
	 * 인증번호등록
	 * @param paramMap
	 */
	@Transactional(propagation = Propagation.REQUIRED)
	public void modifyAuthNumberUpdate(ParamMap paramMap) {
	
		//난수 생성
		Random random = new Random();
		String authentication = Integer.toString(random.nextInt(10000 - 1111) + 1111);
		
		paramMap.put("authentication" , authentication);
		 
		mrbidSql.delete("AdminStaff.deleteAccessAuthNumber" , null);
		mrbidSql.insert("AdminStaff.insertAccessAuthNumber", paramMap);
	}

	/**
	 * 인증번호 삭제
	 */
	@Transactional(propagation = Propagation.REQUIRED)
	public void deleteAuthNumberDelete() {
		mrbidSql.delete("AdminStaff.deleteAccessAuthNumber" , null);
		
	}
	
}
