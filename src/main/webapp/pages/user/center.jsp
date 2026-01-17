<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>用户中心</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        
        body {
            font-family: 'Arial', sans-serif;
            background: linear-gradient(135deg, #f5f7fa 0%, #e4f1fe 100%);
            min-height: 100vh;
            padding: 20px;
        }
        
        .header {
            background: white;
            padding: 20px;
            border-radius: 10px;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
            margin-bottom: 30px;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        
        .header h1 {
            color: #2c3e50;
            font-size: 28px;
            font-weight: bold;
            background: linear-gradient(90deg, #27ae60, #2ecc71);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
        }
        
        .header-links {
            display: flex;
            gap: 20px;
            align-items: center;
        }
        
        .header-links a {
            text-decoration: none;
            padding: 8px 16px;
            border-radius: 6px;
            font-weight: bold;
            transition: all 0.3s ease;
        }
        
        .nav-link {
            color: #3498db;
            background: rgba(52, 152, 219, 0.1);
        }
        
        .nav-link:hover {
            background: rgba(52, 152, 219, 0.2);
            transform: translateY(-2px);
        }
        
        .logout-link {
            color: #e74c3c;
            background: rgba(231, 76, 60, 0.1);
        }
        
        .logout-link:hover {
            background: rgba(231, 76, 60, 0.2);
            transform: translateY(-2px);
        }
        
        .center-container {
            background: white;
            border-radius: 15px;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.1);
            padding: 40px;
            max-width: 600px;
            margin: 0 auto;
            position: relative;
            overflow: hidden;
        }
        
        .center-container::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 5px;
            background: linear-gradient(90deg, #27ae60, #2ecc71);
        }
        
        .user-header {
            text-align: center;
            margin-bottom: 30px;
            padding: 20px;
            background: linear-gradient(135deg, #f8f9fa 0%, #e9ecef 100%);
            border-radius: 10px;
        }
        
        .user-header h2 {
            color: #2c3e50;
            font-size: 24px;
            margin-bottom: 10px;
        }
        
        .user-header p {
            color: #7f8c8d;
            font-size: 16px;
        }
        
        .user-header p span {
            color: #27ae60;
            font-weight: bold;
        }
        
        .nav-menu {
            display: flex;
            justify-content: center;
            gap: 20px;
            margin-bottom: 40px;
            flex-wrap: wrap;
        }
        
        .nav-menu a {
            text-decoration: none;
            padding: 10px 20px;
            border-radius: 25px;
            font-weight: bold;
            transition: all 0.3s ease;
            background: rgba(52, 152, 219, 0.1);
            color: #3498db;
        }
        
        .nav-menu a:hover {
            background: rgba(52, 152, 219, 0.2);
            transform: translateY(-2px);
            box-shadow: 0 4px 12px rgba(52, 152, 219, 0.2);
        }
        
        .password-section {
            background: linear-gradient(135deg, #f8f9fa 0%, #e9ecef 100%);
            border-radius: 15px;
            padding: 30px;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.05);
        }
        
        .password-section h3 {
            color: #2c3e50;
            font-size: 20px;
            margin-bottom: 20px;
            text-align: center;
            position: relative;
            display: inline-block;
        }
        
        .password-section h3::after {
            content: '';
            position: absolute;
            bottom: -10px;
            left: 50%;
            transform: translateX(-50%);
            width: 60px;
            height: 3px;
            background: linear-gradient(90deg, #27ae60, #2ecc71);
            border-radius: 2px;
        }
        
        .form-group {
            margin-bottom: 20px;
            position: relative;
        }
        
        .form-group input {
            width: 100%;
            padding: 12px 15px;
            border: 2px solid #e0e0e0;
            border-radius: 8px;
            font-size: 16px;
            transition: all 0.3s ease;
            background: white;
        }
        
        .form-group input:focus {
            outline: none;
            border-color: #27ae60;
            box-shadow: 0 0 0 3px rgba(39, 174, 96, 0.1);
        }
        
        .form-group input::placeholder {
            color: #95a5a6;
        }
        
        .submit-btn {
            width: 100%;
            padding: 12px;
            background: linear-gradient(90deg, #27ae60, #2ecc71);
            color: white;
            border: none;
            border-radius: 8px;
            font-size: 16px;
            font-weight: bold;
            cursor: pointer;
            transition: all 0.3s ease;
            margin-top: 10px;
        }
        
        .submit-btn:hover {
            background: linear-gradient(90deg, #229954, #27ae60);
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(39, 174, 96, 0.3);
        }
        
        .message {
            margin-top: 15px;
            padding: 12px;
            border-radius: 8px;
            text-align: center;
            font-weight: bold;
        }
        
        .success-message {
            background: rgba(39, 174, 96, 0.1);
            color: #27ae60;
        }
        
        .error-message {
            background: rgba(231, 76, 60, 0.1);
            color: #e74c3c;
        }
        
        /* 响应式设计 */
        @media (max-width: 768px) {
            .header {
                flex-direction: column;
                gap: 15px;
                text-align: center;
            }
            
            .center-container {
                padding: 30px 20px;
            }
            
            .nav-menu {
                flex-direction: column;
                align-items: center;
            }
            
            .nav-menu a {
                width: 100%;
                text-align: center;
            }
        }
    </style>
</head>
<body>
<div class="header">
    <h1>蔬菜商城</h1>
    <div class="header-links">
        <a href="/user/vegetable/list" class="nav-link">返回商城</a>
        <a href="/logout" class="logout-link">退出登录</a>
    </div>
</div>

<div class="center-container">
    <div class="user-header">
        <h2>用户中心</h2>
        <p>欢迎，<span>${loginUser.username}</span></p>
    </div>
    
    <div class="nav-menu">
        <a href="/user/vegetable/list">浏览蔬菜</a>
        <a href="/user/purchaseHistory">查看购买记录</a>
        <a href="/user/center">修改密码</a>
    </div>
    
    <div class="password-section">
        <h3>修改密码</h3>
        <form action="/user/updatePassword" method="post">
            <div class="form-group">
                <input type="password" name="oldPassword" placeholder="旧密码" required>
            </div>
            <div class="form-group">
                <input type="password" name="newPassword" placeholder="新密码" required>
            </div>
            <div class="form-group">
                <button type="submit" class="submit-btn">修改密码</button>
            </div>
            <div class="message error-message">
                ${error}
            </div>
            <div class="message success-message">
                ${success}
            </div>
        </form>
    </div>
</div>
</body>
</html>