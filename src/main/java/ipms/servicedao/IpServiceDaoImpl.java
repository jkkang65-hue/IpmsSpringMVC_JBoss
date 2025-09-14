package ipms.servicedao;

import ipms.vo.IpDataVO;

import java.util.HashMap;
import java.util.List;

public interface IpServiceDaoImpl {
	List<IpDataVO> selectList(HashMap<String, Object> paramMap) throws Exception;
	List<IpDataVO> selectUnusedList(HashMap<String, Object> paramMap, String key) throws Exception;
	
	List<String> loadIpGroup() throws Exception;
	List<String> loadBuildingName() throws Exception;
	
	int insert(HashMap<String, Object> paramMap) throws Exception;
	int update(HashMap<String, Object> paramMap) throws Exception;
	int delete(String key) throws Exception;
}