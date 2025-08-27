package kr.co.mrbid1.svc.announcement.poi;

import org.apache.commons.lang.StringUtils;
import org.apache.poi.hssf.util.CellReference;
import org.apache.poi.ss.usermodel.Cell;
import org.apache.poi.ss.usermodel.Row;
import org.apache.poi.ss.usermodel.Sheet;
import org.apache.poi.ss.usermodel.Workbook;

import anselm.core.collection.ResultDataList;
import anselm.core.collection.ResultDataMap;
import anselm.core.poi.parser.POIWorkBookResultDataMapParser;
import anselm.core.poi.util.POICellUtil;
import anselm.core.util.TypeUtil;

public class SuccessBidExcelParser implements POIWorkBookResultDataMapParser {

	@Override
	public ResultDataMap parsing(Workbook workbook) {

		// 개찰 정보
		ResultDataMap successBidInfo = new ResultDataMap();
		
		// 기본 정보
		ResultDataMap noticeBase = new ResultDataMap();
		
		// 예가 정보 목록
		ResultDataList prePriceList = new ResultDataList();
		ResultDataMap prePrice = null;
		
		// 투찰 업체 목록
		ResultDataList joinCompanyList = new ResultDataList();
		ResultDataMap joinCompany = null;
		
		
	    Sheet sheet1 = workbook.getSheetAt(0);
	    
	    for (Row row : sheet1) {

		    boolean isNewRow = true;
        	int rowNum = row.getRowNum();
	    	
	        for (Cell cell : row) {
	        	
//	        	CellReference cellRef = new CellReference(row.getRowNum(), cell.getColumnIndex());
	        	
	        	/*********************************************************
	        	 * 기본 정보 설정
	        	 *********************************************************/
	        	
	        	// 기초 금액 설정
	        	if (POICellUtil.equalsColumnAndRowCount(cell, row, "B", 8)) {
	        		noticeBase.put("basePrice", POICellUtil.getCellValue(cell));

	        	// 예정 가격 설정
	        	} else if (POICellUtil.equalsColumnAndRowCount(cell, row, "B", 10)) {
	        		noticeBase.put("prePrice", POICellUtil.getCellValue(cell));
	        		
	        	// 사정율 설정
	        	} else if (POICellUtil.equalsColumnAndRowCount(cell, row, "B", 11)) {
	        		
	        		String lowLimitStr = POICellUtil.getCellStringValue(cell);
	        		
	        		lowLimitStr = StringUtils.replace(lowLimitStr, "%", "");
	        		lowLimitStr = StringUtils.replace(lowLimitStr, " ", "");
	        		
	        		Float lowLimit = TypeUtil.objectToFloat(lowLimitStr);
	        		
	        		noticeBase.put("lowLimit", String.format("%.3f", lowLimit * 100));
	        		
        		// 발주처 설정
	        	} else if (POICellUtil.equalsColumnAndRowCount(cell, row, "B", 4)) {
	        		noticeBase.put("organReal", POICellUtil.getCellStringValue(cell));
	        	}

	        	/*********************************************************
	        	 * 예가 설정
	        	 *********************************************************/
	        	if (POICellUtil.betweenRowCount(row, 18, 32)) {
	        		
	        		// 신규 행이면 기존 맵정보는 삭제하고
	        		// 새로 맵 생성
	        		if (isNewRow) {
	        			if (prePrice != null) {
	        				prePriceList.add(prePrice);
	        			}
	        			prePrice = new ResultDataMap();
	        		}
	        		
		        	// 복수예가 설정
		        	if (POICellUtil.equalsColumn(cell, "A")) {
		        		prePrice.put("prePrice", POICellUtil.getCellLongValue(cell));
		        	}
		        	
		        	// 복수예가 마지막행 A열 담으면 종료
		        	if (POICellUtil.equalsColumnAndRowCount(cell, row, "A", 32)) {
		        		prePriceList.add(prePrice);
		        	}
	        	}

	        	/*********************************************************
	        	 * 참여 업체 설정
	        	 *********************************************************/
	        	if (rowNum > 33) {

	        		// A열에서 값이 없으면 다음은 없는걸로 판단하고 종료
	        		if (POICellUtil.equalsColumn(cell, "A")
	        				&& StringUtils.isEmpty(POICellUtil.getCellStringValue(cell))) {
        				//joinCompanyList.add(joinCompany);
	        			//break;
	        		}
	        		
	        		if (isNewRow) {
	        			if (joinCompany != null) {
	        				joinCompanyList.add(joinCompany);
	        			}
	        			joinCompany = new ResultDataMap();
	        		}
	        		
		        	// 등급 설정
		        	if (POICellUtil.equalsColumn(cell, "A")) {
		        		joinCompany.put("bidGrade", POICellUtil.getCellIntegerValue(cell));
		        		
		        	// 업체명 설정
		        	} else if (POICellUtil.equalsColumn(cell, "B")) {
		        		joinCompany.put("companyName", POICellUtil.getCellStringValue(cell));
		        		
	        		// 사업자번호 설정
		        	} else if (POICellUtil.equalsColumn(cell, "C")) {
		        		joinCompany.put("bizNumber", POICellUtil.getCellLongValue(cell));
		        	 
		        		
	        		// 대표 설정
		        	} else if (POICellUtil.equalsColumn(cell, "D")) {
		        		joinCompany.put("companyCeo", POICellUtil.getCellStringValue(cell));
		        		
	        		// 투찰금액 설정
		        	} else if (POICellUtil.equalsColumn(cell, "E")) {
		        		joinCompany.put("bidPrice", POICellUtil.getCellLongValue(cell));
		        		
	        		// 예가 대비 투찰율 설정
		        	} else if (POICellUtil.equalsColumn(cell, "F")) {
		        		joinCompany.put("trateByYega", POICellUtil.getCellFloatValue(cell));
		        		
	        		// 기초 대비 투찰율 설정
		        	} else if (POICellUtil.equalsColumn(cell, "G")) {
		        		joinCompany.put("rotRateByBase", POICellUtil.getCellFloatValue(cell));
		        		
	        		// 추첨 번호 설정
		        	} else if (POICellUtil.equalsColumn(cell, "I")) {
		        		joinCompany.put("rotNumber", POICellUtil.getCellValue(cell));
		        		
	        		// 투찰 일시 설정
		        	} else if (POICellUtil.equalsColumn(cell, "J")) {
		        		joinCompany.put("bidDateTime", POICellUtil.getCellValue(cell));
		        		
	        		// 비고 설정
		        	} else if (POICellUtil.equalsColumn(cell, "K")) {
		        		joinCompany.put("etc", POICellUtil.getCellValue(cell));
		        	}
		        	
		        	if(StringUtils.isBlank(joinCompany.getString("bidGrade"))
		        			&& StringUtils.isBlank(joinCompany.getString("companyName"))
		        			&& StringUtils.isBlank(joinCompany.getString("bizNumber"))
		        			&& StringUtils.isBlank(joinCompany.getString("companyCeo"))){
		        		joinCompany = null;
		        		break;
		        	}
		        			
		        		
		        	if (rowNum == sheet1.getLastRowNum() && POICellUtil.equalsColumn(cell, "K")) {
		        		if(joinCompany != null){
		        			joinCompanyList.add(joinCompany);
		        		}
		        	}
	        	}
	        	
	        	isNewRow = false;
	        }
	    }
	    
	    successBidInfo.put("noticeBase", noticeBase);
	    successBidInfo.put("prePriceList", prePriceList);
	    successBidInfo.put("joinCompanyList", joinCompanyList);
		
		return successBidInfo;
	}

}
