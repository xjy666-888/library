package com.vegetable.controller;

import com.vegetable.mapper.PurchaseRecordMapper;
import com.vegetable.pojo.PurchaseRecord;
import com.vegetable.pojo.User;
import com.vegetable.pojo.Vegetable;
import com.vegetable.service.VegetableService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

import javax.servlet.http.HttpSession;
import java.math.BigDecimal;
import java.util.List;

@Controller
@RequestMapping("/user/vegetable")
public class UserVegetableController {

    @Autowired
    private VegetableService vegetableService;

    @Autowired
    private PurchaseRecordMapper purchaseRecordMapper;

    // 查看蔬菜列表（仅查询，无增删改）
    @GetMapping("/list")
    public String list(Model model) {
        List<Vegetable> vegetables = vegetableService.findAll();
        model.addAttribute("vegetables", vegetables);
        return "user/vegetableList";
    }

    // 查看蔬菜详情
    @GetMapping("/detail")
    public String detail(@RequestParam("id") Integer id, Model model) {
        Vegetable vegetable = vegetableService.findById(id);
        model.addAttribute("vegetable", vegetable);
        return "user/vegetableDetail";
    }

    // 购买蔬菜
    @PostMapping("/buy")
    public String buy(@RequestParam("id") Integer id, @RequestParam("quantity") Integer quantity, Model model, HttpSession session) {
        boolean success = vegetableService.buyVegetable(id, quantity);
        Vegetable vegetable = vegetableService.findById(id);
        model.addAttribute("vegetable", vegetable);
        if (success) {
            // 保存购买记录
            User user = (User) session.getAttribute("loginUser");
            if (user != null) {
                BigDecimal totalAmount = vegetable.getPrice().multiply(new BigDecimal(quantity));
                PurchaseRecord record = new PurchaseRecord(
                        user.getId(),
                        vegetable.getId(),
                        vegetable.getName(),
                        vegetable.getPrice(),
                        quantity,
                        totalAmount
                );
                purchaseRecordMapper.save(record);
            }
            model.addAttribute("success", "购买成功！");
        } else {
            model.addAttribute("error", "购买失败，库存不足！");
        }
        return "user/vegetableDetail";
    }
}