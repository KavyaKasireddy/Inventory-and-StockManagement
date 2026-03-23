package com.vcube.dao;

import org.apache.catalina.User;

import com.vcube.model.UserModel;

public interface UserInterfaceDAO {
	   UserModel login(String username, String password);
	    void registerViewer(UserModel user);

}
