package com.vegetable.service;

import com.vegetable.pojo.User;

public interface UserService {
    User login(String username, String password);
    
    User findByUsername(String username);
    
    boolean register(String username, String password);
    
    boolean updatePassword(Integer id, String password);
}