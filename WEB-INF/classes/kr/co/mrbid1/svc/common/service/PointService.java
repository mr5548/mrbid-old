package kr.co.mrbid1.svc.common.service;

import java.util.Calendar;

import anselm.core.collection.ParamMap;
import anselm.core.collection.ResultDataList;
import anselm.core.collection.ResultDataMap;
import kr.co.mrbid1.cmm.mvc.service.MrbidAbstractService;
import kr.co.mrbid1.svc.announcement.service.MyBoxService;

import org.apache.commons.lang.StringUtils;
import org.apache.commons.lang.time.DateFormatUtils;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Propagation;
import org.springframework.transaction.annotation.Transactional;

@Service("pointService")
public class PointService extends MrbidAbstractService {
	
	/**
	 * 포인트합계
	 * 
	 * @return
	 */
	public ResultDataMap getMemberInfoCount(ParamMap paramMap) {
		return mrbidSql.one("Point.getMemberInfoCount", paramMap);
	}
	
	/**
	 * 포인트 정보
	 * 
	 * @return
	 */
	public ResultDataMap select_tb_bidmember_info(ParamMap paramMap) {
		return mrbidSql.one("Point.select_tb_bidmember_info", paramMap);
	}

	public int getPointListTotalCount(ParamMap paramMap) {
		return mrbidSql.count("Point.getPointListTotalCount", paramMap);
	}
	
	public int getKaKaCount(ParamMap paramMap) {
		return mrbidSql.count("Point.getKaKaCnt", paramMap);
	}
	
	/**
	 * 포인트 사용 투찰율 확인
	 * @param paramMap
	 * @return
	 */
	public ResultDataList getFulFillList2(ParamMap paramMap) {
		return mrbidSql.list("Point.getFulFillList2", paramMap);
	}
	
	/**
	 * 고객관리 투찰율 - 최근한달전부터 전일까지
	 * @param paramMap
	 * @return
	 */
	public ResultDataList getFulFillList3(ParamMap paramMap) {
		return mrbidSql.list("Point.getFulFillList3", paramMap);
	}
	
	/**
	 * 출석체크
	 * @param paramMap
	 * @return
	 */
	public ResultDataMap getMyPointDay(ParamMap paramMap) {
		
		ResultDataMap result = new ResultDataMap();
		
		Long currentMillis = System.currentTimeMillis();
		String currentYmd = DateFormatUtils.format(currentMillis, "yyyyMMdd");

		Integer year = paramMap.getInteger("year");
		Integer month = paramMap.getInteger("month");
		
		if(year==null){
			paramMap.put("searchMonth",DateFormatUtils.format(currentMillis, "yyyyM"));
		}else{
			paramMap.put("searchMonth",year+""+month);
		}

		ResultDataMap dateInfo = MyBoxService.getDateInfo(year, month, null);
		
		paramMap.put("startTime", dateInfo.getLong("startTime"));
		paramMap.put("endTime", dateInfo.getLong("endTime"));
		
		// 현재 요일 설정
		result.put("year", dateInfo.getInteger("year"));
		result.put("month", dateInfo.getInteger("month"));
		
		// 출석체크 총건수
		result.put("pointDaySum", mrbidSql.count("Point.getPointDaySum", paramMap));
		
		// 출석체크 중복 확인
		result.put("pointDayCnt", mrbidSql.count("Point.getPointDayCount", paramMap));
		
		// 출석체크 목록
		ResultDataList pointDayList = mrbidSql.list("Point.getPointDayList", paramMap);
		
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
			
			// 출석체크 설정
			if (pointDayList != null && pointDayList.size() > 0) {
				for (ResultDataMap pointDayCount : pointDayList) {
					if(pointDayCount.getInteger("pointCheck")==dailyInfo.get("date")){
						dailyInfo.put("pointCheck", "Y");
						break;
					}
				}
			}
			
			dailyList.add(dailyInfo);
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
	 * 응모권 신청 확인
	 * @param paramMap
	 * @return
	 */
	public int getEventCount(ParamMap paramMap) {
		return mrbidSql.count("Point.getEventCount", paramMap);
	}
	
	/**
	 * 조회조건에 맞는 포인트 조회 
	 * @param paramMap
	 * @return
	 */
	public ResultDataList getPointList(ParamMap paramMap) {
		// TODO Auto-generated method stub
		return mrbidSql.list("Point.select_tb_bidpoint_list2", paramMap);
	}
	
	/**
	 * 포인트관리
	 * @param paramMap
	 * @return
	 */
	public ResultDataList pointListFull(ParamMap paramMap) {
		// TODO Auto-generated method stub
		return mrbidSql.list("Point.select_tb_bidpoint_list3", paramMap);
	}
	
	public ResultDataList getMallList(ParamMap paramMap) {
		// TODO Auto-generated method stub
		paramMap.setParameter("del_yn","N");
		paramMap.setParameter("countYN","Y");
		return mrbidSql.list("Point.adminEventMallList", paramMap);
	}
	
	/**
	 * 관리자>이벤트조회
	 * @param paramMap
	 * @return
	 */
	public ResultDataList adminEventWinList(ParamMap paramMap) {
		// TODO Auto-generated method stub
		return mrbidSql.list("MyBox.adminEventWinList", paramMap);
	}
	
	/**
	 * 포인트누적현황
	 * @param paramMap
	 * @return
	 */
	public ResultDataList pointSumList(ParamMap paramMap) {
		// TODO Auto-generated method stub
		return mrbidSql.list("Point.select_tb_bidpoint_info", paramMap);
	}
	
	/**
	 * 포인트정보
	 * @param paramMap
	 * @return
	 */
	public ResultDataMap getPointInfo(ParamMap paramMap) {
		return mrbidSql.one("Point.getPointInfo", paramMap);
	}
	
	/**
	 * 포인트조회
	 * @param paramMap
	 * @return
	 */
	public ResultDataMap getBidpointList(ParamMap paramMap) {
		return mrbidSql.one("Point.getBidpointList", paramMap);
	}
	
	/**
	 * 상품 상세정보
	 * @param paramMap
	 * @return
	 */
	public ResultDataMap getMallView(ParamMap paramMap) {
		return mrbidSql.one("Point.getMallView", paramMap);
	}
	
	/**
	 * 미수금확인
	 * @param paramMap
	 * @return
	 */
	public ResultDataList getPointPayList(ParamMap paramMap) {
		return mrbidSql.list("Payment.getPointPayList", paramMap );
	}
	
	/**
	 * 쇼핑몰 상품 목록
	 * @param paramMap
	 * @return
	 */
	public ResultDataList adminEventMallList(ParamMap paramMap) {
		// TODO Auto-generated method stub
		return mrbidSql.list("Point.adminEventMallList", paramMap);
	}
	
	/**
	 * 포인트 상태변경
	 * @param paramMap
	 * @return
	 */
	@Transactional(propagation = Propagation.REQUIRED)
	public boolean updatePoint(ParamMap paramMap) {
		int result = mrbidSql.update("Point.updatePoint", paramMap);
		return result > 0 ? true :false;
	}
	
	/**
	 * 포인트정보 변경
	 * @param paramMap
	 * @return
	 */
	@Transactional(propagation = Propagation.REQUIRED)
	public boolean updatePointInfo(ParamMap paramMap) {
		int result = mrbidSql.update("Point.updatePointInfo", paramMap);
		return result > 0 ? true :false;
	}
	
	/**
	 * 포인트 상태변경
	 * @param paramMap
	 * @return
	 */
	@Transactional(propagation = Propagation.REQUIRED)
	public boolean updatePointList(ParamMap paramMap) {
		int result = mrbidSql.update("Point.updatePointList", paramMap);
		return result > 0 ? true :false;
	}
	
	/**
	 * 포인트정보 변경
	 * @param paramMap
	 * @return
	 */
	@Transactional(propagation = Propagation.REQUIRED)
	public boolean updatePointInfo2(ParamMap paramMap) {
		int result = mrbidSql.update("Point.updatePointInfo2", paramMap);
		return result > 0 ? true :false;
	}
	
	/**
	 * 포인트정보 변경
	 * @param paramMap
	 * @return
	 */
	@Transactional(propagation = Propagation.REQUIRED)
	public boolean updatePointInfo3(ParamMap paramMap) {
		int result = mrbidSql.update("Point.updatePointInfo3", paramMap);
		return result > 0 ? true :false;
	}
	
	/**
	 * 포인트신청하기
	 * @param paramMap
	 * @return
	 */
	@Transactional(propagation = Propagation.REQUIRED)
	public boolean updatePointInfo4(ParamMap paramMap) {
		int result = mrbidSql.update("Point.updatePointInfo4", paramMap);
		return result > 0 ? true :false;
	}
	
	@Transactional(propagation = Propagation.REQUIRED)
	public boolean adminEventMallUpdate(ParamMap paramMap) {
		int result = mrbidSql.update("Point.adminEventMallUpdate", paramMap);
		return result > 0 ? true :false;
	}
	
	/**
	 * 포인트 삭제 
	 * @param paramMap
	 */
	@Transactional(propagation = Propagation.REQUIRED)
	public void deletePoint(ParamMap paramMap) {
		mrbidSql.delete("Point.deletePoint", paramMap);
	}
	
	/**
	 * 응모권 삭제
	 * @param paramMap
	 */
	@Transactional(propagation = Propagation.REQUIRED)
	public void deleteEventPoint(ParamMap paramMap) {
		mrbidSql.delete("Point.deleteEventPoint", paramMap);
	}
	
	/**
	 * 이행률조회
	 * @param paramMap
	 * @return
	 */
	public ResultDataList getFulfillList(ParamMap paramMap) {
		// TODO Auto-generated method stub
		return mrbidSql.list("Point.getFulfillList", paramMap);
	}
	
	/**
	 * 이행률통계 정보
	 * @param paramMap
	 * @return
	 */
	public ResultDataList getPointRatePro2(ParamMap paramMap) {
		// TODO Auto-generated method stub
		return mrbidSql.list("Point.getPointRatePro2", paramMap);
	}
	
	/**
	 * 이행률통계 정보
	 * @param paramMap
	 * @return
	 */
	public ResultDataList getPointRatePro3(ParamMap paramMap) {
		// TODO Auto-generated method stub
		return mrbidSql.list("Point.getPointRatePro3", paramMap);
	}
	
	/**
	 * 이행률건수 이전달확인
	 * @param paramMap
	 * @return
	 */
	public ResultDataMap getPointRatePro4(ParamMap paramMap) {
		// TODO Auto-generated method stub
		return mrbidSql.one("Point.getPointRatePro4", paramMap);
	}
	
	/**
	 * 포인트지급확인
	 * @param paramMap
	 * @return
	 */
	public ResultDataMap getBidpointCount(ParamMap paramMap) {
		// TODO Auto-generated method stub
		return mrbidSql.one("Point.getBidpointCount", paramMap);
	}
	
	/**
	 * 이행률통계 정보
	 * @param paramMap
	 * @return
	 */
	public ResultDataList getFulFillList(ParamMap paramMap) {
		// TODO Auto-generated method stub
		return mrbidSql.list("Point.getFulFillList", paramMap);
	}
	
	/**
	 * 이행률저장
	 * @param paramMap
	 * @return
	 */
	@Transactional(propagation = Propagation.REQUIRED)
	public boolean insertFulFill(ParamMap paramMap) {
		
		return mrbidSql.insert("Point.insertFulFill", paramMap) > 0 ? true :false;
	}
	
	/**
	 * 쇼핑몰 상품등록
	 * @param paramMap
	 * @return
	 */
	@Transactional(propagation = Propagation.REQUIRED)
	public boolean adminEventMallInsert(ParamMap paramMap) {
		
		return mrbidSql.insert("Point.adminEventMallInsert", paramMap) > 0 ? true :false;
	}
	
	/**
	 * 포인트지급 등록
	 * @param paramMap
	 * @return
	 */
	@Transactional(propagation = Propagation.REQUIRED)
	public boolean insertPointList(ParamMap paramMap) {
		
		return mrbidSql.insert("Point.insertPointList", paramMap) > 0 ? true :false;
	}
	
}