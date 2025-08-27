package kr.co.mrbid1.svc.common.helper;

import java.io.File;
import java.io.FileNotFoundException;

import kr.co.mrbid1.svc.announcement.poi.SuccessBidExcelParser;
import anselm.core.collection.ResultDataMap;
import anselm.core.poi.POIWorkBookResultDataMap;
import anselm.core.poi.parser.POIWorkBookResultDataMapParser;
import anselm.core.poi.type.POIWorkBookType;

public class ExcelParsingHelper {

	private POIWorkBookResultDataMapParser successBidResultExcelParser;
	
	public void setSuccessBidResultExcelParser(
			POIWorkBookResultDataMapParser successBidResultExcelParser) {
		this.successBidResultExcelParser = successBidResultExcelParser;
	}

	public ResultDataMap getSuccessBidInfo(File file) {
		
		try {
			
			POIWorkBookResultDataMap poi = new POIWorkBookResultDataMap(file, POIWorkBookType.XLS);
			ResultDataMap result = poi.getWorkbookData(successBidResultExcelParser);
			
			return result;
		} catch (FileNotFoundException fne) {
			return null;
		}
	}
	
}
