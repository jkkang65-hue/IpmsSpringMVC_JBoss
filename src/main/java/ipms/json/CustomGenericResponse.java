package ipms.json;

import java.util.ArrayList;
import java.util.List;

/**
 * A custom POJO(Plain Old Java Object) that will be automatically converted to JSON format.
 * <p>We can use this to send generic messages to our JqGrid, whether a request is successful or not.
 * Of course, you'll use plain Javascript to parse the JSON response.
 */
public class CustomGenericResponse {
	Boolean success;
	
	List<String> msgList;
	
	public CustomGenericResponse() {
		msgList = new ArrayList<String>();
	}
	
	public Boolean getSuccess() {
		return success;
	}
	
	public void setSuccess(Boolean success) {
		this.success = success;
	}
	
	public List<String> getMessage() {
		return msgList;
	}
	
	public void setMessage(String message) {
		this.msgList.add(message);
	}	
}