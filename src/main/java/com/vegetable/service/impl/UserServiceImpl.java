package com.vegetable.service.impl;

import com.vegetable.mapper.UserMapper;
import com.vegetable.pojo.User;
import com.vegetable.service.UserService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

@Service
public class UserServiceImpl implements UserService {

    @Autowired
    private UserMapper userMapper;

    @Override
    public User login(String username, String password) {
        return userMapper.login(username, password);
    }

    @Override
    public User findByUsername(String username) {
        return userMapper.findByUsername(username);
    }

    @Override
    public boolean register(String username, String password) {
        // 检查用户名是否已存在
        if (userMapper.findByUsername(username) != null) {
            return false;
        }
        // 注册新用户，默认角色为user
        User user = new User(username, password, "user");
        return userMapper.register(user) > 0;
    }

    @Override
    public boolean updatePassword(Integer id, String password) {


        return userMapper.updatePassword(id, password) > 0;
    }
}