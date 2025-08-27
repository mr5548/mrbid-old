package kr.co.mrbid1.svc.announcement.service;

import anselm.core.collection.ParamMap;
import anselm.core.collection.ResultDataList;
import kr.co.mrbid1.cmm.mvc.service.MrbidAbstractService;

import org.springframework.stereotype.Service;

@Service("successBidService")
public class SuccessBidService extends MrbidAbstractService {

	public ResultDataList getgetSuccessBidList(ParamMap paramMap) {
		return mrbidSql.list("SuccessBid.getSuccessBidList", paramMap);
	}
}
