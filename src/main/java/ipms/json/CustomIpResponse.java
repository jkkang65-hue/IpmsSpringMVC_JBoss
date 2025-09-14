package ipms.json;

//import ipms.domain.User;
import ipms.vo.IpDataVO;

import java.util.List;

/**
 * A simple POJO that maps to the JSON structure of a JqGrid. 
 * <p>The property names of this POJO must match the property names of your JqGrid's jsonReader.
 * 
 * @see <a href="http://www.trirand.com/jqgridwiki/doku.php?id=wiki:retrieving_data#json_data">JSON Data</a>
 *
 */
public class CustomIpResponse {
	String page;
	String total;
	String records;
	List<IpDataVO> rows;
	
	public CustomIpResponse() {
	}
	
	public String getPage() {
		return page;
	}
	
	public void setPage(String page) {
		this.page = page;
	}

	// pages
	public String getTotal() {
		return total;
	}

	// pages
	public void setTotal(String total) {
		this.total = total;
	}

	public String getRecords() {
		return records;
	}

	public void setRecords(String records) {
		this.records = records;
	}

	public List<IpDataVO> getRows() {
		return rows;
	}

	public void setRows(List<IpDataVO> rows) {
		this.rows = rows;
	}	
}