package kr.co.mrbid1.svc.analysis.service;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import javax.annotation.Resource;

import kr.co.mrbid1.cmm.mvc.service.MrbidAbstractService;
import kr.co.mrbid1.svc.announcement.helper.AnnouncementHelper;

import org.apache.commons.collections.CollectionUtils;
import org.apache.commons.lang.StringUtils;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Propagation;
import org.springframework.transaction.annotation.Transactional;

import anselm.core.collection.ParamMap;
import anselm.core.collection.ResultDataList;
import anselm.core.collection.ResultDataMap;

@Service("vipAnalysisService")
public class VipAnalysisService extends MrbidAbstractService {
	@Resource(name = "announcementHelper")
	private AnnouncementHelper announcementHelper;
	
	/**
	 * 사용유무 확인
	 * @param paramMap
	 * @return
	 */
	public int getCount(ParamMap paramMap) {
		return mrbidSql.count("VipAnalysis.getCount", paramMap);
	}
	
	/**
	 * 기본 top 목록 조회
	 * 
	 * @param paramMap : limit(표현할 순위)
	 * @return
	 */
	public ResultDataList getTopList(ParamMap paramMap) {
		return mrbidSql.list("VipAnalysis.getTopList", paramMap);
	}
	
	/**
	 * 조건별 top 목록 조회
	 * 
	 * @param paramMap : limit(표현할 순위)
	 * @return
	 */
	public ResultDataList getSearchTopList(ParamMap paramMap) {
		ResultDataList list = new ResultDataList();
		
		//발주처별, 국방부
		if("O".equals(paramMap.getString("searchCode")) && 
				("4".equals(paramMap.getParameter("noticeOrgan")) || "23".equals(paramMap.getParameter("noticeOrgan")))){
			list = mrbidSql.list("VipAnalysis.getSearchRealTopList", paramMap); 
		}else{
			list = mrbidSql.list("VipAnalysis.getSearchTopList", paramMap);
		}
		
		return list; 
		
	}
	
	/**
	 * 요일별 목록 조회
	 * 
	 * @param paramMap 
	 * @return
	 */
	public ResultDataList getListByWeekDay(ParamMap paramMap) {
		
		//월요일
		paramMap.setParameter("weekDay",0);
		ResultDataList list0 =  mrbidSql.list("VipAnalysis.getListByWeekDay", paramMap);
		//화요일
		paramMap.setParameter("weekDay",1);
		ResultDataList list1 =  mrbidSql.list("VipAnalysis.getListByWeekDay", paramMap);
		//수요일
		paramMap.setParameter("weekDay",2);
		ResultDataList list2 =  mrbidSql.list("VipAnalysis.getListByWeekDay", paramMap);
		//목요일
		paramMap.setParameter("weekDay",3);
		ResultDataList list3 =  mrbidSql.list("VipAnalysis.getListByWeekDay", paramMap);
		//금요일
		paramMap.setParameter("weekDay",4);
		ResultDataList list4 =  mrbidSql.list("VipAnalysis.getListByWeekDay", paramMap);
		
		
		int maxIdx = list0.size();
		if(list1.size() > maxIdx) maxIdx = list1.size();
		if(list2.size() > maxIdx) maxIdx = list2.size();
		if(list3.size() > maxIdx) maxIdx = list3.size();
		if(list4.size() > maxIdx) maxIdx = list4.size();
		
		ResultDataList list = new ResultDataList();
		
		for(int idx =0 ; idx < maxIdx ; idx++){
			ResultDataMap map = new ResultDataMap();

			if(idx <list0.size()){
				ResultDataMap row = list0.get(idx);
				map.put("weekDay0", row.getString("average2") );
				map.put("weekDay0Cnt", row.getInteger("cnt"));
			}
			if(idx <list1.size()){
				ResultDataMap row = list1.get(idx);
				map.put("weekDay1", row.getString("average2") );
				map.put("weekDay1Cnt", row.getInteger("cnt"));
			}
			if(idx <list2.size()){
				ResultDataMap row = list2.get(idx);
				map.put("weekDay2", row.getString("average2") );
				map.put("weekDay2Cnt", row.getInteger("cnt"));
			}
			if(idx <list3.size()){
				ResultDataMap row = list3.get(idx);
				map.put("weekDay3", row.getString("average2") );
				map.put("weekDay3Cnt", row.getInteger("cnt"));
			}
			if(idx <list4.size()){
				ResultDataMap row = list4.get(idx);
				map.put("weekDay4", row.getString("average2") );
				map.put("weekDay4Cnt", row.getInteger("cnt"));
			}
			 
			if(!map.isEmpty()) list.add(map);

		}
		return list;
	}
	
	/**
	 * 조건별 > 요일별 목록 조회
	 * 
	 * @param paramMap 
	 * @return
	 */
	public ResultDataList getSearchListByWeekDay(ParamMap paramMap) {
		String queryId = "VipAnalysis.getSearchListByWeekDay";
		
		//발주처별, 국방부
		if("O".equals(paramMap.getString("searchCode")) && 
				"4".equals(paramMap.getParameter("noticeOrgan"))||"23".equals(paramMap.getParameter("noticeOrgan"))){
			queryId = "VipAnalysis.getSearchRealListByWeekDay";
		}
				
		//월요일
		paramMap.setParameter("weekDay",0);
		ResultDataList list0 =  mrbidSql.list(queryId, paramMap);
		//화요일
		paramMap.setParameter("weekDay",1);
		ResultDataList list1 =  mrbidSql.list(queryId, paramMap);
		//수요일
		paramMap.setParameter("weekDay",2);
		ResultDataList list2 =  mrbidSql.list(queryId, paramMap);
		//목요일
		paramMap.setParameter("weekDay",3);
		ResultDataList list3 =  mrbidSql.list(queryId, paramMap);
		//금요일
		paramMap.setParameter("weekDay",4);
		ResultDataList list4 =  mrbidSql.list(queryId, paramMap);
		
		
		int maxIdx = list0.size();
		if(list1.size() > maxIdx) maxIdx = list1.size();
		if(list2.size() > maxIdx) maxIdx = list2.size();
		if(list3.size() > maxIdx) maxIdx = list3.size();
		if(list4.size() > maxIdx) maxIdx = list4.size();
		
		ResultDataList list = new ResultDataList();
		
		for(int idx =0 ; idx < maxIdx ; idx++){
			ResultDataMap map = new ResultDataMap();

			if(idx <list0.size()){
				ResultDataMap row = list0.get(idx);
				map.put("weekDay0", row.getString("average2") );
				map.put("weekDay0Cnt", row.getInteger("cnt"));
			}
			if(idx <list1.size()){
				ResultDataMap row = list1.get(idx);
				map.put("weekDay1", row.getString("average2") );
				map.put("weekDay1Cnt", row.getInteger("cnt"));
			}
			if(idx <list2.size()){
				ResultDataMap row = list2.get(idx);
				map.put("weekDay2", row.getString("average2") );
				map.put("weekDay2Cnt", row.getInteger("cnt"));
			}
			if(idx <list3.size()){
				ResultDataMap row = list3.get(idx);
				map.put("weekDay3", row.getString("average2") );
				map.put("weekDay3Cnt", row.getInteger("cnt"));
			}
			if(idx <list4.size()){
				ResultDataMap row = list4.get(idx);
				map.put("weekDay4", row.getString("average2") );
				map.put("weekDay4Cnt", row.getInteger("cnt"));
			}
			 
			if(!map.isEmpty()) list.add(map);

		}
		return list;
	}
	
	/**
	 * 요일별(차트) 목록 조회
	 * 
	 * @param paramMap 
	 * @return
	 */
	public ResultDataList getChartByWeekDay(ParamMap paramMap) {
		
		//월요일
		paramMap.setParameter("weekDay",0);
		ResultDataList list0 =  mrbidSql.list("VipAnalysis.getChartByWeekDay", paramMap);
		//화요일
		paramMap.setParameter("weekDay",1);
		ResultDataList list1 =  mrbidSql.list("VipAnalysis.getChartByWeekDay", paramMap);
		//수요일
		paramMap.setParameter("weekDay",2);
		ResultDataList list2 =  mrbidSql.list("VipAnalysis.getChartByWeekDay", paramMap);
		//목요일
		paramMap.setParameter("weekDay",3);
		ResultDataList list3 =  mrbidSql.list("VipAnalysis.getChartByWeekDay", paramMap);
		//금요일
		paramMap.setParameter("weekDay",4);
		ResultDataList list4 =  mrbidSql.list("VipAnalysis.getChartByWeekDay", paramMap);
		
		
		int maxIdx = list0.size();
		if(list1.size() > maxIdx) maxIdx = list1.size();
		if(list2.size() > maxIdx) maxIdx = list2.size();
		if(list3.size() > maxIdx) maxIdx = list3.size();
		if(list4.size() > maxIdx) maxIdx = list4.size();
		
		ResultDataList list = new ResultDataList();
		
		for(int idx =0 ; idx < maxIdx ; idx++){
			ResultDataMap map = new ResultDataMap();

			if(idx <list0.size()){
				ResultDataMap row = list0.get(idx);
				map.put("weekDay0", row.getFloat("average2") );
				map.put("weekDay0Cnt", row.getInteger("cnt"));
			}
			if(idx <list1.size()){
				ResultDataMap row = list1.get(idx);
				map.put("weekDay1", row.getFloat("average2") );
				map.put("weekDay1Cnt", row.getInteger("cnt"));
			}
			if(idx <list2.size()){
				ResultDataMap row = list2.get(idx);
				map.put("weekDay2", row.getFloat("average2") );
				map.put("weekDay2Cnt", row.getInteger("cnt"));
			}
			if(idx <list3.size()){
				ResultDataMap row = list3.get(idx);
				map.put("weekDay3", row.getFloat("average2") );
				map.put("weekDay3Cnt", row.getInteger("cnt"));
			}
			if(idx <list4.size()){
				ResultDataMap row = list4.get(idx);
				map.put("weekDay4", row.getFloat("average2") );
				map.put("weekDay4Cnt", row.getInteger("cnt"));
			}
			 
			if(!map.isEmpty()) list.add(map);

		}
		return list;
	}
	
	/**
	 * 조건별 > 요일별(차트) 목록 조회
	 * 
	 * @param paramMap 
	 * @return
	 */
	public ResultDataList getSearchChartByWeekDay(ParamMap paramMap) {
		String queryId = "VipAnalysis.getSearchChartByWeekDay";
		
		//발주처별, 국방부
		if("O".equals(paramMap.getString("searchCode")) && 
				"4".equals(paramMap.getParameter("noticeOrgan"))||"23".equals(paramMap.getParameter("noticeOrgan"))){
			queryId = "VipAnalysis.getSearchRealChartByWeekDay";
		}
		
		//월요일
		paramMap.setParameter("weekDay",0);
		ResultDataList list0 =  mrbidSql.list(queryId, paramMap);
		//화요일
		paramMap.setParameter("weekDay",1);
		ResultDataList list1 =  mrbidSql.list(queryId, paramMap);
		//수요일
		paramMap.setParameter("weekDay",2);
		ResultDataList list2 =  mrbidSql.list(queryId, paramMap);
		//목요일
		paramMap.setParameter("weekDay",3);
		ResultDataList list3 =  mrbidSql.list(queryId, paramMap);
		//금요일
		paramMap.setParameter("weekDay",4);
		ResultDataList list4 =  mrbidSql.list(queryId, paramMap);
		
		
		int maxIdx = list0.size();
		if(list1.size() > maxIdx) maxIdx = list1.size();
		if(list2.size() > maxIdx) maxIdx = list2.size();
		if(list3.size() > maxIdx) maxIdx = list3.size();
		if(list4.size() > maxIdx) maxIdx = list4.size();
		
		ResultDataList list = new ResultDataList();
		
		for(int idx =0 ; idx < maxIdx ; idx++){
			ResultDataMap map = new ResultDataMap();

			if(idx <list0.size()){
				ResultDataMap row = list0.get(idx);
				map.put("weekDay0", row.getFloat("average2") );
				map.put("weekDay0Cnt", row.getInteger("cnt"));
			}
			if(idx <list1.size()){
				ResultDataMap row = list1.get(idx);
				map.put("weekDay1", row.getFloat("average2") );
				map.put("weekDay1Cnt", row.getInteger("cnt"));
			}
			if(idx <list2.size()){
				ResultDataMap row = list2.get(idx);
				map.put("weekDay2", row.getFloat("average2") );
				map.put("weekDay2Cnt", row.getInteger("cnt"));
			}
			if(idx <list3.size()){
				ResultDataMap row = list3.get(idx);
				map.put("weekDay3", row.getFloat("average2") );
				map.put("weekDay3Cnt", row.getInteger("cnt"));
			}
			if(idx <list4.size()){
				ResultDataMap row = list4.get(idx);
				map.put("weekDay4", row.getFloat("average2") );
				map.put("weekDay4Cnt", row.getInteger("cnt"));
			}
			 
			if(!map.isEmpty()) list.add(map);

		}
		return list;
	}
	
	/**
	 * 차트 최소,최대값 구하기
	 * @param paramMap
	 * @return
	 */
    public ResultDataList getChartValue(ParamMap paramMap) {
		
		ResultDataList list =  mrbidSql.list("VipAnalysis.getChartValue", paramMap);
		return list;
	}
    
    /**
	 * 조건별 > 차트 최소,최대값 구하기
	 * @param paramMap
	 * @return
	 */
    public ResultDataList getSearchChartValue(ParamMap paramMap) {
    	String queryId = "VipAnalysis.getSearchChartValue";
    	
    	//발주처별, 국방부
		if("O".equals(paramMap.getString("searchCode")) && "4".equals(paramMap.getParameter("noticeOrgan"))){
			queryId = "VipAnalysis.getSearchRealChartValue";
		}
		
		ResultDataList list =  mrbidSql.list(queryId, paramMap);
		return list;
	}
	
	/**
	 * 낙찰정보
	 * 
	 * @param paramMap
	 * @return
	 */
	public ResultDataList getAnalysisAnnouncementList(ParamMap paramMap) {
		
		ResultDataList announcementList =  mrbidSql.list("VipAnalysis.getAnalysisAnnouncementList", paramMap);
		
		return announcementList;
	}
	
	/**
	 * 낙찰사정율 통계저장
	 * @param paramMap
	 * @return
	 */
	@Transactional(propagation = Propagation.REQUIRED)
	public boolean insertAnalysisDay(ResultDataMap paramMap) {
		
		return mrbidSql.insert("VipAnalysis.insertAnalysisDay", paramMap) > 0 ? true :false;
	}
}
