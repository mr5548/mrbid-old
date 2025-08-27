package kr.co.mrbid1.svc.announcement.service;

import java.util.ArrayList;
import java.util.Calendar;
import java.util.List;

import javax.annotation.Resource;

import kr.co.mrbid1.cmm.config.CodeConstants;
import kr.co.mrbid1.cmm.mvc.service.MrbidAbstractService;
import kr.co.mrbid1.cmm.security.helper.LoginUserHelper;
import kr.co.mrbid1.svc.announcement.helper.AnnouncementHelper;

import org.apache.commons.collections.CollectionUtils;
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
import anselm.core.process.exception.ProcessParameterEmptyException;

@Service("myBoxService")
public class MyBoxService extends MrbidAbstractService {

	@Resource(name = "announcementHelper")
	private AnnouncementHelper announcementHelper;

	@Resource(name = "loginUserHelper")
	private LoginUserHelper loginUserHelper;

	/**
	 * 마이박스 입찰 목록 조회
	 * 
	 * @param paramMap
	 * @return
	 */
	public ResultDataList getMyBoxBiddingList(ParamMap paramMap) {
		Calendar cal = Calendar.getInstance();
		Calendar cal2 = Calendar.getInstance();
		
		// 정렬 타입이 없으면 등록마간일 순으로 정렬
		if (StringUtils.isEmpty(paramMap.getString("orderType"))) {
			paramMap.put("orderType", "bidJoinFinishTime");
		}
		
		// 기간 검색 설정
		if (StringUtils.isNotEmpty(paramMap.getString("biddingType"))
				&& StringUtils.isNotEmpty(paramMap.getString("year"))
				&& StringUtils.isNotEmpty(paramMap.getString("month"))) {

			Integer year = paramMap.getInteger("year");
			Integer month = paramMap.getInteger("month");
			Integer date = paramMap.getInteger("date");
			
			if(date!=null){
				//달력 날짜 클릭시
				cal.set(year, month - 1, date, Calendar.AM, 0, 0);
				//logger.debug("startDate : " + cal.getTimeInMillis() / 1000);
				paramMap.put("startTime", cal.getTimeInMillis() / 1000);
				cal.add(Calendar.HOUR_OF_DAY, 24);
				//logger.debug("endDate : " + cal.getTimeInMillis() / 1000);
				paramMap.put("endTime", cal.getTimeInMillis() / 1000);
				//logger.debug("==================1111==========================");
			}else{
				if(month.equals(cal.get(Calendar.MONTH)+1)){
					//당월 오늘 00:00:00
					cal.set(year, month - 1, cal.get(Calendar.DAY_OF_MONTH), Calendar.AM, 0, 0);
					logger.debug("startDate : " + cal.getTimeInMillis() / 1000);
					paramMap.put("startTime", cal.getTimeInMillis() / 1000);
					
					//다음월 말일
					cal2.set(year, month , 1, Calendar.AM, 0, 0);
					cal2.set(year, month , cal.getActualMaximum(Calendar.DATE), Calendar.AM, 0, 0);
					cal2.add(Calendar.HOUR_OF_DAY, 24);
					logger.debug("endDate : " + cal2.getTimeInMillis() / 1000);
					paramMap.put("endTime", cal2.getTimeInMillis() / 1000);
				}else{
					//당월이 아닌경우
					if(year>cal.get(Calendar.YEAR)||(year==cal.get(Calendar.YEAR)&&month>cal.get(Calendar.MONTH)+1)){
						//당월기준 이후
						cal.set(year, month - 1, cal.getActualMinimum(Calendar.DATE), Calendar.AM, 0, 0);
						logger.debug("startDate : " + cal.getTimeInMillis() / 1000);
						paramMap.put("startTime", cal.getTimeInMillis() / 1000);
						cal2.set(year, month, cal2.getActualMinimum(Calendar.DATE), Calendar.AM, 0, 0);
						logger.debug("endDate : " + cal2.getTimeInMillis() / 1000);
						paramMap.put("endTime", cal2.getTimeInMillis() / 1000);
					}else if(year<cal.get(Calendar.YEAR)||(year==cal.get(Calendar.YEAR)&&month<cal.get(Calendar.MONTH)+1)){
						//당월기준 이전
						cal.set(year, month - 1, 01, Calendar.AM, 0, 0);
						cal.set(year, month - 1, cal.getActualMaximum(Calendar.DATE), Calendar.AM, 0, 0);
						logger.debug("startDate : " + cal.getTimeInMillis() / 1000);
						paramMap.put("startTime", cal.getTimeInMillis() / 1000);
						cal.add(Calendar.HOUR_OF_DAY, 24);
						logger.debug("endDate : " + cal.getTimeInMillis() / 1000);
						paramMap.put("endTime", cal.getTimeInMillis() / 1000);
					}
				}
			}

			
			//ResultDataMap dateInfo = getDateInfo(year, month, date);
			
			//paramMap.put("startTime", dateInfo.getLong("startTime"));
			
			
			
//			if(StringUtils.isEmpty(paramMap.getString("endDate"))){
//				paramMap.put("endTime", dateInfo.getLong("endTime"));
//			}else{
//				Integer endDate = paramMap.getInteger("endDate");
//				
//				
//				ResultDataMap dateInfo2 = getDateInfo(year, month, endDate);
//				
//				paramMap.put("endTime", dateInfo2.getLong("endTime"));
//			}
			
		}
		
		ResultDataList noticeList = mrbidSql.list("MyBox.getMyBoxNoticeList", paramMap);
		return noticeList;
	}
	
	/**
	 * 마이박스 입찰 목록 총 개수 조회
	 * 
	 * @param paramMap
	 * @return
	 */
	public int getMyBoxBiddingListTotalCount(ParamMap paramMap) {
		return mrbidSql.count("MyBox.getMyBoxNoticeListTotalCount", paramMap);
	}
	
	/**
	 * 투찰대상 개수 조회(개찰일기준)
	 * 
	 * @param paramMap
	 * @return
	 */
	public ResultDataMap getMyBoxAnalysisNoticeCountByDaily1(ParamMap paramMap) {
		return mrbidSql.one("MyBox.getMyBoxAnalysisNoticeCountByDaily1", paramMap);
	}
		
	
	/**
	 * 투찰실행 개수 조회(개찰일기준)
	 * 
	 * @param paramMap
	 * @return
	 */
	public int getMyBoxAnalysisNoticeCountByDaily2(ParamMap paramMap) {
		return mrbidSql.count("MyBox.getMyBoxAnalysisNoticeCountByDaily2", paramMap);
	}
	
	/**
	 * 응모권 개수
	 * 
	 * @param paramMap
	 * @return
	 */
	public ResultDataMap getEventUserTrxCount(ParamMap paramMap,String sec) {
		ResultDataMap resultMap = new ResultDataMap();
		if(sec.equals("point")){
			resultMap = mrbidSql.one("MyBox.getEventUserTrxCountPoint", paramMap);
		}else{
			resultMap = mrbidSql.one("MyBox.getEventUserTrxCount", paramMap);
		}
		return resultMap;
	}
	
	public int getEventUserTrxCount2(ParamMap paramMap) {
		return mrbidSql.count("MyBox.getEventUserTrxCount2", paramMap);
	}
	
	/**
	 * 마이박스 낙찰 목록 조회
	 * 
	 * @param paramMap
	 * @return
	 */
	public ResultDataList getMyBoxSuccessBidList(ParamMap paramMap) {

		// 정렬 타입이 없으면 입찰(개찰)일 순으로 정렬
		if (!paramMap.containsKey("orderType")) {
			paramMap.put("orderType", CodeConstants.ANNOUNCEMENT_ORDER_TYPE_OPEN_BID_TIME.getCode());
		}
		
		// 개찰여부 설정
		paramMap.put("isResult", "Y");
		
		ResultDataList noticeList = mrbidSql.list("MyBox.getMyBoxNoticeResultList", paramMap);
		
		for (ResultDataMap notice : noticeList) {
			
			Float resultPrice = notice.getFloat("resultPrice");
			Float basePrice = notice.getFloat("basePrice");
			Float prePrice = notice.getFloat("prePrice");
			Float noticeLowLimit = notice.getFloat("noticeLowLimit");
			Float aPrice = notice.getFloat("aPrice");
			String costPriceYn = notice.getString("costPriceYn");
			Double costPrice = notice.getDouble("costPrice");
			
			notice.put("confirmRate", announcementHelper.getConfirmRate(basePrice, prePrice));
			notice.put("confirmRateStr", announcementHelper.getConfirmRateString(basePrice, prePrice));
			
			if(costPriceYn.equals("Y")){
				notice.put("soldRate", announcementHelper.getSoldCostRate(costPrice, resultPrice));
				notice.put("soldRateStr",String.format("%.4f",notice.get("soldRate")));
			}else if(aPrice>0){
				notice.put("soldRate", announcementHelper.getSoldRate(aPrice, resultPrice, basePrice, noticeLowLimit));
				notice.put("soldRateStr", announcementHelper.getSoldRateString(aPrice, resultPrice, basePrice, noticeLowLimit));
			}else{
				notice.put("soldRate", announcementHelper.getSoldRate(resultPrice, basePrice, noticeLowLimit));
				notice.put("soldRateStr", announcementHelper.getSoldRateString(resultPrice, basePrice, noticeLowLimit));
			}
			
			
			
			/************************************************************************************************
			 * 업체 정보 세팅
			 ************************************************************************************************/
			// 문제의 rankList 조회
			String rankList = notice.getString("rankList");
			
			// RankList decode - joinRank안에 필요로 하는 공고 기본 정보가 다 들어가 있음.
			ResultDataList joinCompanyList = announcementHelper.decodeRankList(notice, rankList);

			ResultDataMap frontUser = loginUserHelper.getFrontUserInfo();
			String mpBusNum2 = frontUser.getString("mpBusNum2", "#");
			String mpPresident = frontUser.getString("mpPresident");
			String mpCName = frontUser.getString("mpCName");
			
			int miCompanySize = 0; //낙찰하한가 업체

			if (CollectionUtils.isNotEmpty(joinCompanyList)) {
				
				for (ResultDataMap joinCompany : joinCompanyList) {
					
					if(joinCompany.getString("etc")!=null){
						if("예가초과".equals(joinCompany.getString("etc"))){
							miCompanySize++;
						}
					}
					
					if (StringUtils.equals(mpBusNum2, joinCompany.getString("bizNumber", "##")) 
							|| (StringUtils.equals(mpPresident, joinCompany.getString("companyCeo", "#")) 
									&& StringUtils.equals(mpCName, joinCompany.getString("companyName","#")))) {
						
						// 등급 설정
						notice.put("myBidGrade", joinCompany.getInteger("bidGrade"));
						// 투찰금액 설정
						notice.put("myBidPrice", joinCompany.getLong("bidPrice"));
						// 투찰율 설정
						notice.put("myRotRateByBase", joinCompany.getInteger("rotRateByBase"));

						logger.debug("bidGrade : " + notice.getString("myBidGrade"));
						logger.debug("bidPrice : " + notice.getString("myBidPrice"));
						logger.debug("rotRateByBase : " + notice.getString("myRotRateByBase"));

						Float myBidPrice = notice.getFloat("myBidPrice");
						
						if(costPriceYn.equals("Y")){
							notice.put("mySoldRate", announcementHelper.getSoldCostRate(costPrice, myBidPrice));
							notice.put("mySoldRateStr",String.format("%.4f",notice.get("mySoldRate")));
						}else if(aPrice>0){
							notice.put("mySoldRate", announcementHelper.getSoldRate(aPrice, myBidPrice, basePrice, noticeLowLimit));
							notice.put("mySoldRateStr", announcementHelper.getSoldRateString(aPrice, myBidPrice, basePrice, noticeLowLimit));
						}else{
							notice.put("mySoldRate", announcementHelper.getSoldRate(myBidPrice, basePrice, noticeLowLimit));
							notice.put("mySoldRateStr", announcementHelper.getSoldRateString(myBidPrice, basePrice, noticeLowLimit));
						}
						
					}

				}
				
				notice.put("miCompanySize", miCompanySize);
				
				// 총 참여 업체 수 세팅
				notice.put("joinCompanyCnt", joinCompanyList.size());
				logger.debug("joinCompanyCnt : " + notice.getString("joinCompanyCnt"));
			}
		}
		
		return noticeList;
	}
	
	/**
	 * 마이박스 낙찰 목록 총 개수 조회
	 * 
	 * @param paramMap
	 * @return
	 */
	public int getMyBoxSuccessBidListTotalCount(ParamMap paramMap) {
		
		// 개찰여부 설정
		paramMap.put("isResult", "Y");
		
		return mrbidSql.count("MyBox.getMyBoxNoticeResultListTotalCount", paramMap);
	}
	
	public ResultDataMap getMyBoxMonthCountInfo(ParamMap paramMap) {
		
		ResultDataMap result = new ResultDataMap();
		
		Long currentMillis = System.currentTimeMillis();
		String currentYmd = DateFormatUtils.format(currentMillis, "yyyyMMdd");

		Integer year = paramMap.getInteger("year");
		Integer month = paramMap.getInteger("month");

		ResultDataMap dateInfo = getDateInfo(year, month, null);
		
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
//		cal.set(dateInfo.getInteger("year"), dateInfo.getInteger("month") - 1, 1, Calendar.AM, 0, 0);
		
		int today = cal.get(Calendar.DAY_OF_MONTH);
		
		//처음 메뉴 클릭했을때 -7~+23사이값 표시
		if("init".equals(paramMap.getString("code"))){
			cal.add(Calendar.DATE, -7);
			day1 = cal.get(Calendar.DAY_OF_MONTH);
			
			paramMap.put("startTime", cal.getTimeInMillis() / 1000);
			
			for (int i = 0; i <= 30; i++) {
				ResultDataMap dailyInfo = new ResultDataMap();
				
				day1 = cal.get(Calendar.DAY_OF_MONTH);
				
				// loop 날짜 세팅
				dailyInfo.put("date", day1);
				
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
				
				// 마지막 날짜 범위 계산
				if(i==30){
					paramMap.put("endTime", cal.getTimeInMillis() / 1000);
				}
				
				// loop 캘린더 세팅
				cal.add(Calendar.DATE, 1);
			}
		}else{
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
		}
		
		// 공고 카운트 설정
		ResultDataList noticeCountList = mrbidSql.list("MyBox.getMyBoxNoticeCountByDaily", paramMap);
		
		/*if (noticeCountList != null) {
			for (ResultDataMap noticeCount : noticeCountList) {
				
				Integer daily = Integer.valueOf(StringUtils.substring(noticeCount.getString("ymd"), 6));
				
				ResultDataMap dailyInfo = dailyList.get(daily - 1);
				dailyInfo.put("bidJoinFinishCount", noticeCount.get("bidJoinFinishCount"));
				
			}
		}*/

		// 분석 카운트 설정
		ResultDataList analysisNoticeCountList = mrbidSql.list("MyBox.getMyBoxAnalysisNoticeCountByDaily", paramMap);
		
		/*if (analysisNoticeCountList != null) {
			for (ResultDataMap analysisNoticeCount : analysisNoticeCountList) {
				
				Integer daily = Integer.valueOf(StringUtils.substring(analysisNoticeCount.getString("ymd"), 6));
				
				ResultDataMap dailyInfo = dailyList.get(daily - 1);
				dailyInfo.put("closeBidCount", analysisNoticeCount.get("closeBidCount"));
				dailyInfo.put("analysisCount", analysisNoticeCount.get("analysisCount"));
				dailyInfo.put("noBidCount", analysisNoticeCount.get("noBidCount"));
				
			}
		}*/
		
		// 공고 카운트 설정
		if (noticeCountList != null && noticeCountList.size() > 0) {
			int i = 0;
			
			for(ResultDataMap tempMap : dailyList){
				for (ResultDataMap noticeCount : noticeCountList) {
					
					Integer daily = Integer.valueOf(StringUtils.substring(noticeCount.getString("ymd"), 6));
					
					if(daily==tempMap.get("date")){
						ResultDataMap dailyInfo = dailyList.get(i);
						dailyInfo.put("bidJoinFinishCount", noticeCount.get("bidJoinFinishCount"));
						break;
					}
				}
				
			i++;
			}
		}
		
		// 분석 카운트 설정
		if (analysisNoticeCountList != null && analysisNoticeCountList.size() > 0) {
			int i = 0;
			
			for(ResultDataMap tempMap : dailyList){
				for (ResultDataMap analysisNoticeCount : analysisNoticeCountList) {
					
					Integer daily = Integer.valueOf(StringUtils.substring(analysisNoticeCount.getString("ymd"), 6));
					
					if(daily==tempMap.get("date")){
						ResultDataMap dailyInfo = dailyList.get(i);
						dailyInfo.put("closeBidCount", analysisNoticeCount.get("closeBidCount"));
						dailyInfo.put("analysisCount", analysisNoticeCount.get("analysisCount"));
						dailyInfo.put("noBidCount", analysisNoticeCount.get("noBidCount"));
						break;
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
	 * 
	 * 
	 * @param pyear
	 * @param pmonth
	 * @return
	 */
	public static ResultDataMap getDateInfo(Integer pyear, Integer pmonth, Integer pdate) {
		
		ResultDataMap result = new ResultDataMap();
		
		Long currentMillis = System.currentTimeMillis();

		Integer year = pyear;
		Integer month = pmonth;
		Integer date = pdate;
		
		if (year == null) {
			year = Integer.valueOf(DateFormatUtils.format(currentMillis, "yyyy"));
		}
		
		if (month == null) {
			month = Integer.valueOf(DateFormatUtils.format(currentMillis, "MM"));
		}

		result.put("year", year);
		result.put("month", month);
		result.put("date", date);
		
		// 캘린더 설정
		Calendar cal = Calendar.getInstance();
		
		if (date != null) {
			cal.set(year, month - 1, date, Calendar.AM, 0, 0);
		} else {
			cal.set(year, month - 1, 1, Calendar.AM, 0, 0);
		}
		
		// 달의 마지막날 조회
		Integer lastDay = cal.getActualMaximum(Calendar.DATE);

		result.put("lastDay", lastDay);
		
		// 시작 날짜 범위 계산
		result.put("startTime", cal.getTimeInMillis() / 1000);

//		logger.debug("startDate : " + cal.getTime());
//		logger.debug("startTime : " + cal.getTimeInMillis() / 1000);
		
		// 마지막날 설정
		if (date != null) {
			cal.add(Calendar.HOUR_OF_DAY, 24);
		} else {
			cal.add(Calendar.DATE, lastDay);
		}
		
		// 마지막 날짜 범위 계산
		result.put("endTime", cal.getTimeInMillis() / 1000);

		/*logger.debug("endDate : " + cal.getTime());
		logger.debug("endTime : " + cal.getTimeInMillis() / 1000);*/
		
		// 캘린더 초기화
		cal.set(result.getInteger("year"), result.getInteger("month") - 1, 1, Calendar.AM, 0, 0);
		
		// 이전 년/월 설정
		cal.add(Calendar.MONTH, -1);
		result.put("prevYear", DateFormatUtils.format(cal, "yyyy"));
		result.put("prevMonth", Integer.valueOf(DateFormatUtils.format(cal, "MM")));
		
		// 다음 년/월 설정
		cal.add(Calendar.MONTH, 2);
		result.put("nextYear", DateFormatUtils.format(cal, "yyyy"));
		result.put("nextMonth", Integer.valueOf(DateFormatUtils.format(cal, "MM")));
		
		return result;
	}
	
	public static void main(String[] args) {
		
		Integer number = 1457861;
		Integer keyBaseTable = 1457861;
		
		List<Integer> list1 = new ArrayList<Integer>();
		List<Integer> list2 = new ArrayList<Integer>();
		
		list1.add(1);
		list1.add(2);
		list1.add(3);
		
		list2.add(2);
		list2.add(3);
		
		list1.removeAll(list2);
		
	}
	
	/**
	 * 마이박스 저장
	 * 
	 * @param paramMap
	 * @return
	 */
	@Transactional(propagation = Propagation.REQUIRED)
	public ResultDataMap insertMyBoxMultiple(ParamMap paramMap) {
		
		ResultDataMap result = new ResultDataMap();
		
		List<Integer> numberList = paramMap.getIntegerList("number");
		List<Integer> duplicationNumberList = new ArrayList<Integer>();
		
		if (numberList == null || numberList.size() == 0) {
			throw new ProcessParameterEmptyException("공고번호가 없습니다.");
		}

		// 조회할 공고 일련번호 설정
		paramMap.setParameter("numberList", numberList);
		
		// 기존에 myba
		ResultDataList myBoxList = mrbidSql.list("MyBox.getMyBoxListCountListByNumberList", paramMap);
		
		if (CollectionUtils.isNotEmpty(myBoxList)) {
			
			for (Integer number : numberList) {
				for (ResultDataMap myBox : myBoxList) {
					
					// 중복된 공고는 공고일련번호 목록에서 삭제 대상
					if (number.equals(myBox.getInteger("keyBaseTable"))) {
						duplicationNumberList.add(number);
						break;
					}
				}
			}
		}
		
		// 총개수
		Integer totalCount = numberList.size();
		
		// 중복 개수
		Integer duplicationCount = duplicationNumberList.size();
		
		// 중복 데이터 삭제
		numberList.removeAll(duplicationNumberList);
		
		// 등록 대상 개수
		Integer numberCount = numberList.size();
		
		logger.debug("totalCount : " + totalCount);
		logger.debug("duplicationCount : " + duplicationCount);
		logger.debug("numberCount : " + numberCount);
		
		if (numberCount == 0) {
			throw new ProcessDataDuplicateException("이미 등록된 공고 입니다.");
		}

		// 등록할 공고 일련번호 설정
		paramMap.setParameter("numberList", numberList);
		
		 //사용자 로그인인 경우만.
		if(!loginUserHelper.isAdminLogin()){
			paramMap.setParameter("mbMemoType","user");
		}else{
			paramMap.setParameter("mbMemoType","hand");
		}
		
		// 처리 개수
		Integer resultCount = mrbidSql.insert("MyBox.insertMyBoxMultiple", paramMap);

		logger.debug("numberCount : " + numberCount);
		
		if (!resultCount.equals(numberCount)) {
			throw new ProcessDataNotEqualCountException("데이터 처리 중 오류가 발생하였습니다.");
		}

		result.put("totalCount", totalCount); // 총개수
		result.put("duplicationCount", duplicationCount); // 중복 개수
		result.put("numberCount", numberCount); // 등록 대상 개수
		result.put("resultCount", resultCount); // 처리 개수
		
		// 메시지 설정
		if (duplicationCount > 0) {
			StringBuffer messageSb = new StringBuffer();
			messageSb.append("총 " + totalCount + " 중 ");
			messageSb.append(numberCount + "건 등록 되었습니다. ");
			messageSb.append("(중복 - " + duplicationCount + "건)");
			
			result.put("message", messageSb.toString());
		}
		
		return result;
	}

	public int checkPrice(ParamMap paramMap) {
		return mrbidSql.update("MyBox.updateCheckPrice", paramMap);
	}

	/**
	 * DB에 있는 값가 상호작용하여 mb_result를 갱신
	 * 
	 * mb_result
	 * 0 : 아무것도 없음
	 * 1 : 투찰
	 * 2 : 신청
	 * 3 : 투찰 + 신청
	 * 
	 * delYn
	 * Y인경우 삭제 처리하고 Y가 아닌 경우 등록
	 * 
	 * @param paramMap
	 * @return
	 */
	public int updateMbResult(ParamMap paramMap) {
		ResultDataMap myBoxInfo = mrbidSql.one("MyBox.getMyBoxInfo", paramMap);
		
		Integer mbResultParam = paramMap.getInteger("mbResult");
		Integer mbResultDb = myBoxInfo.getInteger("mbResult");

		if (StringUtils.equals(paramMap.getString("delYn"), "Y")) {

			Integer mbResult = mbResultDb - mbResultParam;

			if (mbResult < 0) {
				mbResult = 0;
			}
			
			paramMap.put("mbResult", mbResult);
			
		} else {
			
			Integer mbResult = mbResultDb + mbResultParam;
			
			if (mbResult > 3) {
				mbResult = 3;
			}

			paramMap.put("mbResult", mbResult);
		}
		
		return mrbidSql.update("MyBox.updateMbResult", paramMap);
	}
	
	/**
	 * 이벤트등록
	 * @param paramMap
	 * @return
	 */
	public int eventInsert(ParamMap paramMap) {
		int resultInt = 0;
		ResultDataMap eventUser = mrbidSql.one("MyBox.getEventUserTrx", paramMap);
		if(eventUser==null){
			resultInt=mrbidSql.insert("MyBox.insertEventUserTrx", paramMap);
		}
		
		return resultInt;
	}
	
	/**
	 * 포인트로 응모권 구입
	 * @param paramMap
	 * @return
	 */
	public boolean eventInsert2(ParamMap paramMap) {
		return mrbidSql.insert("MyBox.insertEventUserTrx2", paramMap) > 0 ? true :false;
	}
	
	/**
	 * 응모권사용 등록
	 * @param paramMap
	 * @return
	 */
	public int eventUpdate(ParamMap paramMap) {
		return mrbidSql.update("MyBox.updateEventUserTrx", paramMap);
	}
	
	/**
	 * 포인트 응모권 사용 등록
	 * @param paramMap
	 * @return
	 */
	public int eventPointUpdate(ParamMap paramMap) {
		return mrbidSql.update("MyBox.updateEventPointTrx", paramMap);
	}
	
	public int eventPointUpdateR(ParamMap paramMap) {
		return mrbidSql.update("MyBox.updateEventPointTrx2", paramMap);
	}
	
	public int eventMstUpdate(ParamMap paramMap) {
		return mrbidSql.update("MyBox.updateEventMst", paramMap);
	}

	/**
	 * 배송지등록
	 * @param paramMap
	 * @return
	 */
	public int updateEventPointTrx3(ParamMap paramMap) {
		int resultInt = 0;
		
		String sec = paramMap.getParameter("sec");
		
		if(sec.equals("point")){
			resultInt = mrbidSql.update("MyBox.updateEventPointTrx3", paramMap);
		}else{
			resultInt = mrbidSql.update("MyBox.updateEventTrx3", paramMap);
		}
		
		return resultInt;
	}
	
	/**
	 * 응모권 
	 * 
	 * @param paramMap
	 * @return
	 */
	public ResultDataMap getEventUserTrx1(ParamMap paramMap) {
		return mrbidSql.one("MyBox.getEventUserTrx1", paramMap);
	}
	
	public ResultDataMap getEventPointTrx1(ParamMap paramMap) {
		return mrbidSql.one("MyBox.getEventPointTrx1", paramMap);
	}
	
	public int getEventUserTrx2(ParamMap paramMap,String sec) {
		int resultInt = 0;
		
		if(sec.equals("point")){
			resultInt = mrbidSql.count("MyBox.getEventUserTrxPoint2", paramMap);
		}else{
			resultInt = mrbidSql.count("MyBox.getEventUserTrx2", paramMap);
		}
		 
		return resultInt;
	}
	
	public int getEventUserTrx3(ParamMap paramMap,String sec) {
		int resultInt = 0;
		
		resultInt = mrbidSql.count("MyBox.getEventUserTrx3", paramMap);
		 
		return resultInt;
	}
	
	/**
	 * 월당첨한도 조회
	 * @param paramMap
	 * @param sec
	 * @return
	 */
	public int getEventUserTrxPointAmt(ParamMap paramMap) {
		int resultInt = mrbidSql.count("MyBox.getEventUserTrxPointAmt", paramMap);
		 
		return resultInt;
	}
	
	/**
	 * 상품조회
	 * @param paramMap
	 * @return
	 */
	public ResultDataList getEventMst(ParamMap paramMap,String sec) {
		ResultDataList result = new ResultDataList();
		
		if(sec.equals("point")){
			result = mrbidSql.list("MyBox.getEventMstPoint", paramMap);
		}else{
			result = mrbidSql.list("MyBox.getEventMst", paramMap);
		}
		return result;
	}
	
	/**
	 * 당첨상품 수량확인
	 * @param paramMap
	 * @param sec
	 * @return
	 */
	public ResultDataList getEventMstM(ParamMap paramMap,String sec) {
		return mrbidSql.list("MyBox.getEventMstM", paramMap);
	}
	
	public ResultDataList getEventMstW(ParamMap paramMap,String sec) {
		return mrbidSql.list("MyBox.getEventMstW", paramMap);
	}
	
	public ResultDataList getEventMstD(ParamMap paramMap,String sec) {
		return mrbidSql.list("MyBox.getEventMstD", paramMap);
	}
	
	public ResultDataMap getEventMst2(ParamMap paramMap) {
		return mrbidSql.one("MyBox.getEventMst2", paramMap);
	}
	
	/**
	 * 당첨정보
	 * @param paramMap
	 * @return
	 */
	public ResultDataList getEventWinList(ParamMap paramMap,String sec) {
		ResultDataList resultList = new ResultDataList();
		if(sec.equals("point")){
			resultList = mrbidSql.list("MyBox.getEventPointWinList", paramMap);
		}else{
			resultList = mrbidSql.list("MyBox.getEventWinList", paramMap);
		}
		return resultList;
		
	}
	
	/**
	 * home > 투찰응모권 당첨팝업
	 * @param paramMap
	 * @return
	 */
	public ResultDataList getEventPopup(ParamMap paramMap) {
		return mrbidSql.list("MyBox.getEventPopup", paramMap);
		
	}
	
	/**
	 * home > 포인트응모권 당첨팝업
	 * @param paramMap
	 * @return
	 */
	public ResultDataList getEventPointPopup(ParamMap paramMap) {
		return mrbidSql.list("MyBox.getEventPointPopup", paramMap);
		
	}
}
