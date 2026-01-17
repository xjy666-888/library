package com.vegetable.pojo;

import java.math.BigDecimal;
import java.util.Date;

public class PurchaseRecord {
    private Integer id;
    private Integer userId;
    private Integer vegetableId;
    private String vegetableName;
    private BigDecimal price;
    private Integer quantity;
    private BigDecimal totalAmount;
    private Date createTime;

    // 无参构造
    public PurchaseRecord() {}

    // 有参构造
    public PurchaseRecord(Integer userId, Integer vegetableId, String vegetableName, BigDecimal price, Integer quantity, BigDecimal totalAmount) {
        this.userId = userId;
        this.vegetableId = vegetableId;
        this.vegetableName = vegetableName;
        this.price = price;
        this.quantity = quantity;
        this.totalAmount = totalAmount;
    }

    // getter和setter方法
    public Integer getId() {
        return id;
    }

    public void setId(Integer id) {
        this.id = id;
    }

    public Integer getUserId() {
        return userId;
    }

    public void setUserId(Integer userId) {
        this.userId = userId;
    }

    public Integer getVegetableId() {
        return vegetableId;
    }

    public void setVegetableId(Integer vegetableId) {
        this.vegetableId = vegetableId;
    }

    public String getVegetableName() {
        return vegetableName;
    }

    public void setVegetableName(String vegetableName) {
        this.vegetableName = vegetableName;
    }

    public BigDecimal getPrice() {
        return price;
    }

    public void setPrice(BigDecimal price) {
        this.price = price;
    }

    public Integer getQuantity() {
        return quantity;
    }

    public void setQuantity(Integer quantity) {
        this.quantity = quantity;
    }

    public BigDecimal getTotalAmount() {
        return totalAmount;
    }

    public void setTotalAmount(BigDecimal totalAmount) {
        this.totalAmount = totalAmount;
    }

    public Date getCreateTime() {
        return createTime;
    }

    public void setCreateTime(Date createTime) {
        this.createTime = createTime;
    }
}