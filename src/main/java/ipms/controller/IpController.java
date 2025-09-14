package ipms.controller;

// Controller는 ServiceDao에게 명령을 내린다.

import ipms.json.CustomGenericResponse;
import ipms.json.CustomIpResponse;
import ipms.log.LogFlag;
import ipms.servicedao.IpServiceDao;
import ipms.vo.IpDataVO;

//import java.io.IOException;
import java.io.PrintWriter;
import java.util.HashMap;
import java.util.List;
import java.util.StringTokenizer;

import javax.annotation.Resource;
//import javax.servlet.ServletException;
import javax.servlet.ServletOutputStream;
//import javax.servlet.http.HttpServlet;
//import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.apache.log4j.Logger;
//import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.RequestParam;
//import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;
import org.xhtmlrenderer.pdf.ITextRenderer;

/**
 * Handles CRUD requests for users
 * 
 */
@Controller
@RequestMapping("/crud")
public class IpController {
	
	protected static Logger logger = Logger.getLogger("controller");

	// @Resource
	// @Autowired
	@Resource(name = "ipServiceDao")
	IpServiceDao ipServiceDao;
	//IpServiceImpl ipService;

	// public void setUserService(UserService userService) {
	// this.userService = userService;
	// }
	
	@RequestMapping(method={RequestMethod.GET, RequestMethod.POST})
	public @ResponseBody CustomIpResponse getAll(
			@RequestParam("rows") int pageLimit,
			@RequestParam("page") int page,
			@RequestParam("sidx") String sidx,
			@RequestParam("sord") String sord,
			@RequestParam("searchItem") String searchItem,
			@RequestParam("searchOption") String searchOption,
			@RequestParam("searchWord") String searchWord) throws Exception {
		
		int totalRecords = 0;
		List<IpDataVO> ipList = null;
		
		logger.info("IpController.getAll() called...");
		logger.info("### Debug> ipServiceDao : " + ipServiceDao);		
		logger.info("### Debug> limit : " + pageLimit + ", page : " + page);
		
		// @ In case of MySQL
//		int from = pageLimit * page - pageLimit;
//		int to   = pageLimit;
		
		// @ In case of Oracle
		int from = pageLimit * page - pageLimit + 1;
		int to   = from + pageLimit - 1;		
		
		// Retrieve all users from the service
		HashMap<String, Object> paramMap = new HashMap<String, Object>();
		paramMap.put("from", from);
		paramMap.put("to", to);

		if (searchItem.equals("ipAddressUnused")) {
	       	paramMap.put("searchItem", "ip_address");
			
	       	ipList = ipServiceDao.selectUnusedList(paramMap, getIpAddressHeader(searchWord));
			
	    	for (IpDataVO ipData : ipList) {
	    		totalRecords = ipData.getTotalRows();
	    		
	    		if (LogFlag.getFlag())
	    			System.out.println("Debug> totalRecords : " + ipData.getTotalRows());
	    		
	    		break;
			}	       	
		}
		else {
			paramMap.put("sidx", sidx);
			paramMap.put("sord", sord);
			paramMap.put("searchItem", searchItem);
			paramMap.put("searchOption", searchOption);
			paramMap.put("searchWord", searchWord);
			
			ipList = ipServiceDao.selectList(paramMap);
			logger.info("### Debug> ipList.size() : " + ipList.size());
			
	    	for (IpDataVO ipData : ipList) {
	    		totalRecords = ipData.getTotalRows();
	    		
	    		if (LogFlag.getFlag())
	    			System.out.println("Debug> totalRecords : " + ipData.getTotalRows());
	    		
	    		break;
			}
		}
		
		// Initialize our custom user response wrapper
		CustomIpResponse response = new CustomIpResponse();

		// Assign the result from the service to this response
		response.setRows(ipList);

		// Assign the total number of records found. This is used for paging
		response.setRecords(String.valueOf(totalRecords));

		// Since our service is just a simple service for teaching purposes
		// We didn't really do any paging. But normally your DAOs or your
		// persistence layer should support this
		// Assign a dummy page
		response.setPage(String.valueOf(page));

		// Same. Assign a dummy total pages
		int totalPages = (int) Math.ceil((double)totalRecords / pageLimit);
		response.setTotal(String.valueOf(totalPages));

		// Return the response
		// Spring will automatically convert our CustomUserResponse as JSON
		// object.
		// This is triggered by the @ResponseBody annotation.
		// It knows this because the JqGrid has set the headers to accept JSON
		// format when it made a request
		// Spring by default uses Jackson to convert the object to JSON
		return response;
	}
	
	@RequestMapping(value = "/load", method={RequestMethod.GET, RequestMethod.POST})
	public @ResponseBody HashMap<String, Object> load() throws Exception
	{
		logger.info("Debug> IpController.load() called...");

		// Dao 호출 
		List<String> ipGroupList = ipServiceDao.loadIpGroup();
		List<String> buildingNameList = ipServiceDao.loadBuildingName();
		
		HashMap<String, Object> paramMap = new HashMap<String, Object>();

		paramMap.put("IpGroup", ipGroupList);
		paramMap.put("BuildingName", buildingNameList);

		return paramMap;
	}	

	@RequestMapping(value = "/add", method = RequestMethod.POST)
	public @ResponseBody HashMap<String, Object> add(
			@RequestParam("ipAddress") String ipAddress,
			@RequestParam("ipGroup") String ipGroup,
			@RequestParam("buildingName") String buildingName,
			@RequestParam("story") String story,
			@RequestParam("roomNumber") String roomNumber,
			@RequestParam("userName") String userName,
			@RequestParam("telephone") String telephone,
			@RequestParam("crDate") String crDate,
			@RequestParam("chDate") String chDate) throws Exception
	{
		logger.info("IpController.add() called...");

		HashMap<String, Object> paramMap = new HashMap<String, Object>();

		paramMap.put("ipAddress", ipAddress);
		paramMap.put("ipGroup", ipGroup);
		paramMap.put("buildingName", buildingName);
		paramMap.put("story", story);
		paramMap.put("roomNumber", roomNumber);
		paramMap.put("crDate", crDate);
		paramMap.put("chDate", chDate);
		paramMap.put("userName", userName);
		paramMap.put("telephone", telephone);		
		
		// Dao 호출 
		int count = ipServiceDao.insert(paramMap);
		
		if (LogFlag.getFlag())
			System.out.printf("Debug> count = %d\n",  count);
		
		return paramMap;
	}	
	
	@RequestMapping(value = "/edit", method = RequestMethod.POST)
	public @ResponseBody HashMap<String, Object> edit(
			@RequestParam("ipAddress") String ipAddress,
			@RequestParam("ipGroup") String ipGroup,
			@RequestParam("buildingName") String buildingName,
			@RequestParam("story") String story,
			@RequestParam("roomNumber") String roomNumber,
			@RequestParam("userName") String userName,
			@RequestParam("telephone") String telephone,
			@RequestParam("crDate") String crDate,
			@RequestParam("chDate") String chDate) throws Exception
	{
		logger.info("IpController.edit() called...");

		HashMap<String, Object> paramMap = new HashMap<String, Object>();

		paramMap.put("ipAddress", ipAddress);
		paramMap.put("ipGroup", ipGroup);
		paramMap.put("buildingName", buildingName);
		paramMap.put("story", story);
		paramMap.put("roomNumber", roomNumber);
		paramMap.put("crDate", crDate);
		paramMap.put("chDate", chDate);
		paramMap.put("userName", userName);
		paramMap.put("telephone", telephone);		
		
		// Dao 호출 
		int count = ipServiceDao.update(paramMap);
		
		if (LogFlag.getFlag())
			System.out.printf("Debug> count = %d\n",  count);
		
		return paramMap;
	}
	
	@RequestMapping(value = "/delete", method = RequestMethod.POST)
	public @ResponseBody CustomGenericResponse delete(
			@RequestParam("ipAddress") String key) throws Exception
	{
		int count = 0;
		String[] keyArray = key.split(",");
		
		logger.info("IpController.delete() called...");
		
		// Dao 호출 
		for (String ipAddress : keyArray) {
			count += ipServiceDao.delete(ipAddress);
		}

		if (LogFlag.getFlag())
			System.out.printf("Debug> count = %d\n", count);

		Boolean success = count > 0 ? true : false;

		if (success == true) {
			CustomGenericResponse response = new CustomGenericResponse();

			response.setSuccess(true);
			response.setMessage("Action Successful!!!");

			return response;
		} else {
			CustomGenericResponse response = new CustomGenericResponse();

			response.setSuccess(false);
			response.setMessage("Action Failure!!!");

			return response;
		}
	}
	
	/**
	 * @param ipAddress ( 10.1.1.1 -> 10.1.1. )
	 * @return
	 */
	public String getIpAddressHeader(String ipAddress)
	{
		StringTokenizer str		= new StringTokenizer(ipAddress, ".");
		String[]		array	= new String[str.countTokens()];
		int				i		= 0;
		
		while (str.hasMoreElements()) {
			array[i++] = str.nextToken();
		}
		
		String ipAddressHeader = new String("");
		
		for (i = 0; i < array.length-1; i++)
			ipAddressHeader = ipAddressHeader.concat(array[i] + ".");
		
		if (LogFlag.getFlag())
			System.out.println("Debug> ipAddressHeader : " + ipAddressHeader);
		
		return ipAddressHeader; 
	}
	
	@RequestMapping(value = "/GenerateGridPDFs", method={RequestMethod.GET, RequestMethod.POST})
	public void GenerateGridPDFs (
			@RequestParam("pdfBuffer") String pdfBuffer,
			@RequestParam("fileName") String fileName,
			@RequestParam("fileType") String fileType,
			HttpServletResponse response) throws Exception	
	{
		boolean isPDF = fileType.equals("pdf");
			
		if (isPDF) {
			ServletOutputStream outputStream = response.getOutputStream();
			ITextRenderer renderer = new ITextRenderer();
			renderer.setDocumentFromString(pdfBuffer);
			renderer.layout();
					
			response.setContentType("application/octet-stream"); 
			response.setHeader("Content-Disposition", "attachment;filename=\"" + fileName +"."+fileType+ "\"");
			renderer.createPDF(outputStream);

			outputStream.flush();
			outputStream.close();
		}
		else {
			//response.setContentType("application/vnd.ms-excel; charset=euc-kr");
			response.setContentType("application/vnd.ms-excel");
			//response.setCharacterEncoding("ksc5601");
			response.setHeader("Content-Disposition", "attachment;filename=\"" + fileName + "." + fileType + "\"");
					
			PrintWriter out = response.getWriter();

			out.print(pdfBuffer);
			out.close();
		}
	}
}