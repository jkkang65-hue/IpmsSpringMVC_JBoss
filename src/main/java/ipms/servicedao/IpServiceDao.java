// Service에서 실제로 action을 한다.

package ipms.servicedao;

import ipms.vo.IpDataVO;

import java.util.HashMap;
import java.util.List;

import org.apache.ibatis.session.SqlSession;
import org.apache.ibatis.session.SqlSessionFactory;
import org.apache.log4j.Logger;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

/**
 * Handles CRUD services for users
 *
 */
@Service(value = "ipServiceDao")
@Transactional
public class IpServiceDao implements IpServiceDaoImpl {
	final static Logger logger = Logger.getLogger(IpServiceDao.class.getName());

	@Autowired
	SqlSessionFactory sqlSessionFactory;
	
//	@Autowired
//	public void setSqlSessionFactory(SqlSessionFactory sqlSessionFactory) {
//		this.sqlSessionFactory = sqlSessionFactory;
//	}
	
	// rows : 1 page당 게시글수, page : 현재 페이지
	@Override
	public List<IpDataVO> selectList(HashMap<String, Object> paramMap){
		SqlSession sqlSession = sqlSessionFactory.openSession();
		
		logger.info("Debug> IpService.selectList() called...");
		
		try {
			return sqlSession.selectList("ipms.servicedao.IpServiceDao.selectList", paramMap);
		} finally {
			sqlSession.close();
		}
	}
	
	@Override
	public List<IpDataVO> selectUnusedList(HashMap<String, Object> paramMap, String key){
		SqlSession sqlSession = sqlSessionFactory.openSession();
		
		logger.info("Debug> IpService.selectUnusedList() called...");
		
		try {
			sqlSession.selectOne("ipms.servicedao.IpServiceDao.setUnusedIpList", key);
			
			return sqlSession.selectList("ipms.servicedao.IpServiceDao.selectUnusedIpList", paramMap);
		} finally {
			sqlSession.close();
		}
	}	

	@Override
	public List<String> loadIpGroup() throws Exception {
		SqlSession sqlSession = sqlSessionFactory.openSession();
		
		logger.info("Debug> IpService.loadIpGroup() called...");
		
		try {
			return sqlSession.selectList("ipms.servicedao.IpServiceDao.selectIpGroup");
		} finally {
			sqlSession.close();
		}
	}

	@Override
	public List<String> loadBuildingName() throws Exception {
		SqlSession sqlSession = sqlSessionFactory.openSession();
		
		logger.info("Debug> IpService.loadBuildingName() called...");
		
		try {
			return sqlSession.selectList("ipms.servicedao.IpServiceDao.selectBuildingName");
		} finally {
			sqlSession.close();
		}
	}
	
	@Override
	public int insert(HashMap<String, Object> paramMap) throws Exception {
		int count;
		
		logger.info("IpService.insert() called...");
		
		SqlSession sqlSession = sqlSessionFactory.openSession();
		
		try {
			count = sqlSession.update("ipms.servicedao.IpServiceDao.insert", paramMap);
			
			if (count > 0)
				sqlSession.commit();
		} finally {
			sqlSession.close();			
		}
		
		return count;
	}

	@Override
	public int update(HashMap<String, Object> paramMap) throws Exception {
		int count;
		
		logger.info("IpService.update() called...");
		
		SqlSession sqlSession = sqlSessionFactory.openSession();
		
		try {
			count = sqlSession.update("ipms.servicedao.IpServiceDao.update", paramMap);
			
			if (count > 0)
				sqlSession.commit();
		} finally {
			sqlSession.close();			
		}
		
		return count;
	}

	@Override
	public int delete(String key) throws Exception {
		int count;
		
		logger.info("IpService.delete() called...");
		
		SqlSession sqlSession = sqlSessionFactory.openSession();
		
		try {
			count = sqlSession.delete("ipms.servicedao.IpServiceDao.delete", key);
			
			if (count > 0)
				sqlSession.commit();
		} finally {
			sqlSession.close();			
		}
		
		return count;
	}
}