package kr.co.mrbid1.svc.util;

import java.io.BufferedInputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.io.OutputStream;
import java.net.URLEncoder;
import java.nio.channels.FileChannel;
import java.util.Random;

import javax.servlet.ServletOutputStream;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.apache.commons.lang.StringUtils;

public class FileUtil {

	/**
	 *  Desc     : 파일명 or 폴더명 난수로 생성 시 사용
	 *  @Method Name : randomKey
	 *  @param size
	 *  @return
	 */
	public static String randomKey(int size) {
		StringBuilder randomStr = new StringBuilder();
		Random random = new Random(System.currentTimeMillis());
		int rmNum = 0;
		char ch = 'A';

		for (int i = 0; i < size; i++) {
			random.setSeed(System.currentTimeMillis() * Math.round(Math.random() * 1000000000));
			rmNum = random.nextInt(25);
			ch += rmNum;
			randomStr.append(ch);
			ch = 'A';
		}

		return randomStr.toString();
	}

	/**
	 *  Desc     : transferTo() 사용한 파일 복사
	 *  @Method Name : copyTransfer
	 *  @param oldfile 원본 파일 경로
	 *  @param targetfile 복사 파일 경로
	 *  @throws IOException
	 */
	public static void copyTransfer(String oldfile, String targetfile) throws IOException {
		FileInputStream f_in = null;
		FileOutputStream f_out = null;
		FileChannel in = null;
		FileChannel out = null;

		try {
			f_in = new FileInputStream(oldfile);
			f_out = new FileOutputStream(targetfile);

			try {
				in = f_in.getChannel();
				out = f_out.getChannel();

				in.transferTo(0, in.size(), out);

			} finally {
				in.close();
			}
		} catch (IOException e) {
			throw e;
		} finally {
			if (in != null) {
				in.close();
			}
			if (out != null) {
				out.close();
			}
			if (f_in != null) {
				f_in.close();
			}
			if (f_out != null) {
				f_out.close();
			}
		}
	}

	/**
	 *  Desc     : 폴더 생성
	 *  @Method Name : makeFolder
	 *  @param path
	 *  @return
	 *  @throws IOException
	 */
	public static boolean makeFolder(String path) throws IOException {
		boolean result = false;
		File folderPath = new File(path);
		if (!folderPath.exists()) {
			result = folderPath.mkdirs();
		} else {
			result = true;
		}
		return result;
	}

	/**
	 *  Desc     : 폴더 삭제 
	 *  @Method Name : deleteFolder
	 *  @param deleteFolder
	 *  @return
	 */
	public static boolean deleteFolder(String deleteFolder) {
		File targetFolder = new File(deleteFolder);

		try {
			File[] childFile = targetFolder.listFiles();
			int size = childFile.length;

			if (size > 0) {
				for (int i = 0; i < size; i++) {
					if (childFile[i].isFile()) {
						childFile[i].delete();
					} else {
						deleteFolder(childFile[i].getAbsolutePath());
					}
				}
			}

			targetFolder.delete();

		} catch (Exception ie) {
//			LOGGER.error("file path ::> " + targetFolder.getAbsolutePath());
//			LOGGER.error(ie.getMessage());
		}

		return (!targetFolder.exists());
	}

	/**
	 *  Desc     : 다운로드 액션 후 파일 삭제
	 *  @Method Name : downloadDelete
	 *  @param response
	 *  @param fullPath 파일 경로
	 *  @param downName 다운받는 명
	 *  @throws IOException
	 */
	public static void downloadDelete(HttpServletRequest request, HttpServletResponse response, String fullPath,
			String downName, boolean delete) throws Exception {
		downloadDelete(request, response, fullPath, downName, delete, "UTF-8");
	}

	/**
	 *  Desc     : 다운로드 액션 후 파일 삭제
	 *  @Method Name : downloadDelete
	 *  @param response
	 *  @param fullPath 파일 경로
	 *  @param downName 다운받는 명
	 *  @throws IOException
	 */
	public static void downloadDelete(HttpServletRequest request, HttpServletResponse response, String fullPath,
			String downName, boolean delete, String charset) throws Exception {
		File file = new File(fullPath);
		FileInputStream fin = null;
		BufferedInputStream bis = null;
		ServletOutputStream sos = null;

		String browser = request.getHeader("user-agent");

		try {

			String fileName = null;
			
			if (StringUtils.isNotEmpty(charset)) {
				fileName = URLEncoder.encode(downName, charset);
			} else {
				fileName = downName;
			}
			
			
			response.setContentType("application/octet-stream");
			response.setHeader("Content-Disposition", "attachment;filename=" + fileName + ";");
			
			response.setHeader("Content-Length", String.valueOf(file.length()));
			response.setHeader("Content-Type", "application/octet-stream;");
			response.setHeader("Content-Transfer-Encoding", "binary");
			response.setHeader("Expires", "0");

			/*
			 * IE7, 8 전용브라우져에서는 SSL 미지원 오류 발생으로 인해 9이상만 적용
			 */
			if (browser.indexOf("MSIE 7.0") == -1 && browser.indexOf("MSIE 8.0") == -1) {
				response.setHeader("Pragma", "no-cache");
			}

			if (file.exists()) {
				fin = new FileInputStream(file);
				bis = new BufferedInputStream(fin);

				sos = response.getOutputStream();

				int read = bis.read();
				while (read != -1) {
					sos.write(read);

					read = bis.read();
				}
			}
//		} catch (ClientAbortException cae) {
//			LOGGER.debug("clinet abort exception");
		} catch (Exception e) {
			throw e;
		} finally {
			
			if (sos != null) {
//				try {
					sos.close();
//				} catch (ClientAbortException cae) {
//					LOGGER.debug("clinet abort exception");
//				}
			}
			if (bis != null) {
				bis.close();
			}
			if (fin != null) {
				fin.close();
			}

			if (delete) {
				if (file.exists()) {
					file.delete();
				}
			}
		}
	}

	/**
	 *  Desc     : 폴더 복사
	 *  @Method Name : copyDirectory
	 *  @param oldDir
	 *  @param targetDir
	 *  @throws IOException
	 */
	public static void copyDirectory(File oldDir, File targetDir) throws IOException {

		//디렉토리인 경우
		if (oldDir.isDirectory()) {
			if (!targetDir.exists()) {
				targetDir.mkdir();
			}

			String[] children = oldDir.list();
			for (int i = 0; i < children.length; i++) {
				copyDirectory(new File(oldDir, children[i]), new File(targetDir, children[i]));
			}
		}
		//파일인 경우
		else {
			InputStream in = null;
			OutputStream out = null;

			try {
				in = new FileInputStream(oldDir);
				out = new FileOutputStream(targetDir);

				try {
					byte[] buf = new byte[1024];
					int len = 0;
					len = in.read(buf);
					
					while (len > 0) {
						out.write(buf, 0, len);
						
						len = in.read(buf);
					}

				} finally {
					out.close();
				}

			} catch (IOException ie) {
				throw ie;
			} finally {
				if (in != null) {
					in.close();
				}

				if (out != null) {
					out.close();
				}
			}
		}
	}

	/**
	 *  Desc     : 파일 삭제 
	 *  @Method Name : deleteFile
	 *  @param deleteFolder
	 *  @return
	 */
	public static boolean deleteFile(String deleteFile) {
		File targetFolder = new File(deleteFile);
		boolean flag = false;

		if (targetFolder.exists()) {
			flag = targetFolder.delete();
		}

		return flag;
	}

	/**
	 *  Desc     : inputStream을 String으로 변환
	 *  @Method Name : inputStreamToString
	 *  @param is
	 *  @return
	 */
	public static String inputStreamToString(InputStream is) throws IOException {
		return inputStreamToString(is, null);
	}

	/**
	 *  Desc     : inputStream을 String으로 변환
	 *  @Method Name : inputStreamToString
	 *  @param is
	 *  @return
	 */
	public static String inputStreamToString(InputStream is, String suffix) throws IOException {

        StringBuffer out = new StringBuffer();
        
        byte[] b = new byte[4096];
        
        for (int i; (i = is.read(b)) != -1;) {
            out.append(new String(b, 0, i));
            
            if (StringUtils.isNotEmpty(suffix)) {
            	out.append(suffix);
            }
        }
        
        return out.toString();
	}

	/**
	 *  Desc     : inputStreamReader를 String으로 변환
	 *  @Method Name : inputStreamReaderToString
	 *  @param is
	 *  @return
	 */
	public static String inputStreamReaderToString(InputStreamReader isr) throws IOException {
		return inputStreamReaderToString(isr, null);
	}

	/**
	 *  Desc     : inputStreamReader를 String으로 변환
	 *  @Method Name : inputStreamReaderToString
	 *  @param is
	 *  @return
	 */
	public static String inputStreamReaderToString(InputStreamReader isr, String suffix) throws IOException {

        StringBuffer out = new StringBuffer();
        
        byte[] b = new byte[4096];
        
        for (int i; (i = isr.read()) != -1;) {
            out.append(new String(b, 0, i));
            
            if (StringUtils.isNotEmpty(suffix)) {
            	out.append(suffix);
            }
        }
        
        return out.toString();
	}
}
