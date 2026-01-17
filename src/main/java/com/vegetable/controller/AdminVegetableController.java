package com.vegetable.controller;

import com.vegetable.pojo.Vegetable;
import com.vegetable.service.VegetableService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

import java.math.BigDecimal;
import java.util.List;

@Controller
@RequestMapping("/admin/vegetable")
public class AdminVegetableController {

    @Autowired
    private VegetableService vegetableService;

    // 列表页
    @GetMapping("/list")
    public String list(Model model) {
        List<Vegetable> vegetables = vegetableService.findAll();
        model.addAttribute("vegetables", vegetables);
        return "admin/vegetableList";
    }

    // 跳转到添加页
    @GetMapping("/toAdd")
    public String toAdd() {
        return "admin/vegetableAdd";
    }

    // 添加蔬菜
    @PostMapping("/add")
    public String add(@RequestParam("name") String name,
                      @RequestParam("price") BigDecimal price,
                      @RequestParam("stock") Integer stock,
                      @RequestParam("description") String description) {
        Vegetable vegetable = new Vegetable(name, price, stock, description);
        vegetableService.add(vegetable);
        return "redirect:/admin/vegetable/list";
    }

    // 跳转到修改页
    @GetMapping("/toUpdate")
    public String toUpdate(@RequestParam("id") Integer id, Model model) {
        Vegetable vegetable = vegetableService.findById(id);
        model.addAttribute("vegetable", vegetable);
        return "admin/vegetableUpdate";
    }

    // 修改蔬菜
    @PostMapping("/update")
    public String update(@RequestParam("id") Integer id,
                         @RequestParam("name") String name,
                         @RequestParam("price") BigDecimal price,
                         @RequestParam("stock") Integer stock,
                         @RequestParam("description") String description) {
        Vegetable vegetable = new Vegetable(name, price, stock, description);
        vegetable.setId(id);
        vegetableService.update(vegetable);
        return "redirect:/admin/vegetable/list";
    }

    // 删除蔬菜
    @GetMapping("/delete")
    public String delete(@RequestParam("id") Integer id) {
        vegetableService.delete(id);
        return "redirect:/admin/vegetable/list";
    }
}