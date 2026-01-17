package com.vegetable.mapper;

import com.vegetable.pojo.Vegetable;
import org.apache.ibatis.annotations.Param;

import java.util.List;

public interface VegetableMapper {
    // 查询所有蔬菜
    List<Vegetable> findAll();
    // 根据ID查询蔬菜
    Vegetable findById(@Param("id") Integer id);
    // 添加蔬菜
    int add(Vegetable vegetable);
    // 修改蔬菜
    int update(Vegetable vegetable);
    // 删除蔬菜
    int delete(@Param("id") Integer id);
    // 减少库存
    int reduceStock(@Param("id") Integer id, @Param("quantity") Integer quantity);
}