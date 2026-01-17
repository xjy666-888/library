package com.vegetable.controller;

import com.vegetable.mapper.PurchaseRecordMapper;
import com.vegetable.pojo.User;
import com.vegetable.service.UserService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import javax.servlet.http.HttpSession;

@Controller
public class LoginController {

    @Autowired
    private UserService userService;

    @Autowired
    private PurchaseRecordMapper purchaseRecordMapper;

    // 跳转到登录页
    @GetMapping("/toLogin")
    public String toLogin() {
        return "login";
    }

    // 登录验证
    @PostMapping("/login")
    public String login(@RequestParam("username") String username,
                        @RequestParam("password") String password,
                        HttpSession session) {
        User user = userService.login(username, password);
        if (user != null) {
            session.setAttribute("loginUser", user);
            // 根据角色跳转
            if ("admin".equals(user.getRole())) {
                return "redirect:/admin/vegetable/list";
            } else {
                return "redirect:/user/vegetable/list";
            }
        } else {
            return "login"; // 登录失败返回登录页
        }
    }

    // 退出登录
    @GetMapping("/logout")
    public String logout(HttpSession session) {
        session.invalidate();
        return "login";
    }

    // 跳转到注册页
    @GetMapping("/toRegister")
    public String toRegister() {
        return "register";
    }

    // 注册处理
    @PostMapping("/register")
    public String register(@RequestParam("username") String username,
                          @RequestParam("password") String password,
                          Model model) {
        // 检查用户名是否已存在
        if (userService.findByUsername(username) != null) {
            model.addAttribute("error", "用户名已存在");
            return "register";
        }
        // 注册
        boolean success = userService.register(username, password);
        if (success) {
            return "redirect:/toLogin"; // 注册成功跳转到登录页
        } else {
            model.addAttribute("error", "注册失败");
            return "register";
        }
    }

    // 跳转到用户中心
    @GetMapping("/user/center")
    public String toUserCenter() {
        return "user/center";
    }

    // 查看购买记录
    @GetMapping("/user/purchaseHistory")
    public String purchaseHistory(HttpSession session, Model model) {
        User user = (User) session.getAttribute("loginUser");
        if (user != null) {
            model.addAttribute("records", purchaseRecordMapper.findByUserId(user.getId()));
        }
        return "user/purchaseHistory";
    }

    // 更新密码
    @PostMapping("/user/updatePassword")
    public String updatePassword(@RequestParam("oldPassword") String oldPassword,
                                @RequestParam("newPassword") String newPassword,
                                HttpSession session,
                                Model model) {
        User loginUser = (User) session.getAttribute("loginUser");
        // 验证旧密码
        if (!loginUser.getPassword().equals(oldPassword)) {
            model.addAttribute("error", "旧密码错误");
            return "user/center";
        }
        // 更新密码
        boolean success = userService.updatePassword(loginUser.getId(), newPassword);
        if (success) {
            // 更新session中的用户信息
            loginUser.setPassword(newPassword);
            session.setAttribute("loginUser", loginUser);
            model.addAttribute("success", "密码更新成功");
        } else {
            model.addAttribute("error", "密码更新失败");
        }
        return "user/center";
    }

    // 跳转到管理员修改密码页面
    @GetMapping("/admin/password")
    public String toAdminPassword() {
        return "admin/adminPassword";
    }

    // 管理员更新密码
    @PostMapping("/admin/updatePassword")
    public String adminUpdatePassword(@RequestParam("oldPassword") String oldPassword,
                                     @RequestParam("newPassword") String newPassword,
                                     HttpSession session,
                                     Model model) {
        User loginUser = (User) session.getAttribute("loginUser");
        // 验证旧密码
        if (!loginUser.getPassword().equals(oldPassword)) {
            model.addAttribute("error", "旧密码错误");
            return "admin/adminPassword";
        }
        // 更新密码
        boolean success = userService.updatePassword(loginUser.getId(), newPassword);
        if (success) {
            // 更新session中的用户信息
            loginUser.setPassword(newPassword);
            session.setAttribute("loginUser", loginUser);
            model.addAttribute("success", "密码更新成功");
        } else {
            model.addAttribute("error", "密码更新失败");
        }
        return "admin/adminPassword";
    }
}