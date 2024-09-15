package model.bo;

import java.sql.SQLException;

import model.bean.client.User;
import model.dao.CheckDAO;

public class CheckBO {
	CheckDAO checkDAO = new CheckDAO();
	
	public User checkLogin(String username, String password) throws ClassNotFoundException, SQLException {
		User user = checkDAO.getUser(username, password);
		return user;
	}
	
}
