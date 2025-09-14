package ipms.controller;

import org.apache.log4j.Logger;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;

/**
 * Handles CRUD requests for users
 * 
 * 'http://localhost:8080/IpmsSpringMVC_JBoss/main/users/'
 */
@Controller
//@RequestMapping("/main")
@RequestMapping("/")
public class MediatorController {
	//final static Logger logger = Logger.getLogger(MediatorController.class.getName());
	final static Logger logger = Logger.getLogger("controller");
	
//	@RequestMapping(value="/users", method={RequestMethod.GET, RequestMethod.POST})
	@RequestMapping(value="/", method={RequestMethod.GET, RequestMethod.POST})
	public String getUsersPage() {
		logger.info("MediatorController.getUsersPage() called...");
		
		// This will resolve to /WEB-INF/views/users.jsp page
		return "index";
	}
}