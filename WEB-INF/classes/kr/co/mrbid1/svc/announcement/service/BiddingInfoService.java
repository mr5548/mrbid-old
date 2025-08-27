package kr.co.mrbid1.svc.announcement.service;

import anselm.core.collection.ParamMap;
import anselm.core.collection.ResultDataList;
import kr.co.mrbid1.cmm.mvc.service.MrbidAbstractService;

import org.springframework.stereotype.Service;

@Service("biddingInfoService")
public class BiddingInfoService extends MrbidAbstractService {
	
	public ResultDataList getBiddingInfoList(ParamMap paramMap) {
		return mrbidSql.list("BiddingInfo.getBiddingInfoList", paramMap);
	}
	
}
