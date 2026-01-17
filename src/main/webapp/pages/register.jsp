<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>蔬菜商城-注册</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        
        body {
            font-family: 'Arial', sans-serif;
            background: linear-gradient(135deg, #f093fb 0%, #f5576c 100%);
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 20px;
        }
        
        .register-container {
            width: 100%;
            max-width: 400px;
            perspective: 1000px;
        }
        
        .register-box {
            background: white;
            border-radius: 15px;
            padding: 40px;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.1);
            transform-style: preserve-3d;
            transition: all 0.3s ease;
        }
        
        .register-box:hover {
            transform: translateY(-5px);
            box-shadow: 0 15px 35px rgba(0, 0, 0, 0.15);
        }
        
        .register-header {
            text-align: center;
            margin-bottom: 30px;
        }
        
        .register-header h2 {
            color: #2c3e50;
            font-size: 24px;
            margin-bottom: 10px;
            position: relative;
            display: inline-block;
        }
        
        .register-header h2::after {
            content: '';
            position: absolute;
            bottom: -10px;
            left: 50%;
            transform: translateX(-50%);
            width: 60px;
            height: 3px;
            background: linear-gradient(90deg, #f39c12, #f1c40f);
            border-radius: 2px;
        }
        
        .form-item {
            margin-bottom: 20px;
            position: relative;
        }
        
        .form-item input {
            width: 100%;
            padding: 12px 15px;
            border: 2px solid #e0e0e0;
            border-radius: 8px;
            font-size: 16px;
            transition: all 0.3s ease;
            background: #f9f9f9;
        }
        
        .form-item input:focus {
            outline: none;
            border-color: #f39c12;
            background: white;
            box-shadow: 0 0 0 3px rgba(243, 156, 18, 0.1);
        }
        
        .form-item input::placeholder {
            color: #95a5a6;
        }
        
        .submit-btn {
            width: 100%;
            padding: 12px;
            background: linear-gradient(90deg, #f39c12, #f1c40f);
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
            background: linear-gradient(90deg, #e67e22, #f39c12);
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(243, 156, 18, 0.4);
        }
        
        .submit-btn:active {
            transform: translateY(0);
        }
        
        .error-message {
            color: #e74c3c;
            text-align: center;
            margin: 15px 0;
            padding: 10px;
            background: rgba(231, 76, 60, 0.1);
            border-radius: 6px;
            font-size: 14px;
        }
        
        .login-link {
            text-align: center;
            margin-top: 20px;
            color: #7f8c8d;
        }
        
        .login-link a {
            color: #f39c12;
            text-decoration: none;
            font-weight: bold;
            transition: color 0.3s ease;
        }
        
        .login-link a:hover {
            color: #e67e22;
            text-decoration: underline;
        }
        
        /* 响应式设计 */
        @media (max-width: 480px) {
            .register-box {
                padding: 30px 20px;
            }
            
            .register-header h2 {
                font-size: 20px;
            }
        }
    </style>
</head>
<body>
<div class="register-container">
    <div class="register-box">
        <div class="register-header">
            <h2>蔬菜商城注册</h2>
        </div>
        <form action="/register" method="post">
            <div class="form-item">
                <input type="text" name="username" placeholder="用户名" required>
            </div>
            <div class="form-item">
                <input type="password" name="password" placeholder="密码" required>
            </div>
            <div class="form-item">
                <button type="submit" class="submit-btn">注册</button>
            </div>
            <div class="error-message">
                ${error}
            </div>
        </form>
        <div class="login-link">
            <span>已有账号？<a href="/toLogin">去登录</a></span>
        </div>
    </div>
</div>
</body>
</html>