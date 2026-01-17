package com.vegetable.mapper;

import com.vegetable.pojo.User;
import org.apache.ibatis.annotations.Param;

public interface UserMapper {
    // 根据用户名和密码查询用户
    User login(@Param("username") String username, @Param("password") String password);
    
    // 根据用户名查询用户
    User findByUsername(@Param("username") String username);
    
    // 注册用户
    int register(User user);
    
    // 更新用户密码
    int updatePassword(@Param("id") Integer id, @Param("password") String password);
}