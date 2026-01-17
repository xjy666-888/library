package com.vegetable.service;

import com.vegetable.pojo.Vegetable;
import com.github.pagehelper.PageInfo;

import java.util.List;

public interface VegetableService {
    List<Vegetable> findAll();
    PageInfo<Vegetable> findByPage(int pageNum, int pageSize);
    Vegetable findById(Integer id);
    int add(Vegetable vegetable);
    int update(Vegetable vegetable);
    int delete(Integer id);
    boolean buyVegetable(Integer id, Integer quantity);
}