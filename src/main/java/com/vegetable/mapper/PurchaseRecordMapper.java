package com.vegetable.mapper;

import com.vegetable.pojo.PurchaseRecord;
import org.apache.ibatis.annotations.Param;

import java.util.List;

public interface PurchaseRecordMapper {
    // 保存购买记录
    int save(PurchaseRecord purchaseRecord);

    // 根据用户ID查询购买记录
    List<PurchaseRecord> findByUserId(@Param("userId") Integer userId);
}