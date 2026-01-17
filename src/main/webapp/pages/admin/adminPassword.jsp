<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>管理员修改密码</title>
    <style>
        .form-box { width: 400px; margin: 100px auto; padding: 20px; border: 1px solid #ccc; }
        .form-item { margin: 15px 0; }
        input { width: 100%; padding: 10px; box-sizing: border-box; }
        button { width: 100%; padding: 10px; background: #0088ff; color: white; border: none; cursor: pointer; }
        .error { color: red; text-align: center; margin: 10px 0; }
        .success { color: green; text-align: center; margin: 10px 0; }
        .header { text-align: center; margin-bottom: 20px; }
        .nav { margin-bottom: 20px; text-align: center; }
        .nav a { margin: 0 10px; text-decoration: none; color: #0088ff; }
    </style>
</head>
<body>
<div class="form-box">
    <div class="header">
        <h2>管理员修改密码</h2>
        <p>欢迎，${loginUser.username}</p>
    </div>
    
    <div class="nav">
        <a href="/admin/vegetable/list">返回管理中心</a>
        <a href="/logout">退出登录</a>
    </div>
    
    <form action="/admin/updatePassword" method="post">
        <div class="form-item">
            <input type="password" name="oldPassword" placeholder="旧密码" required>
        </div>
        <div class="form-item">
            <input type="password" name="newPassword" placeholder="新密码" required>
        </div>
        <div class="form-item">
            <button type="submit">修改密码</button>
        </div>
        <div class="error">
            ${error}
        </div>
        <div class="success">
            ${success}
        </div>
    </form>
</div>
</body>
</html>