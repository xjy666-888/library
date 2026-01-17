<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
    <title>用户-蔬菜列表</title>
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
            position: relative;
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
        
        .user-center {
            color: #3498db;
            background: rgba(52, 152, 219, 0.1);
        }
        
        .user-center:hover {
            background: rgba(52, 152, 219, 0.2);
            transform: translateY(-2px);
        }
        
        .logout {
            color: #e74c3c;
            background: rgba(231, 76, 60, 0.1);
        }
        
        .logout:hover {
            background: rgba(231, 76, 60, 0.2);
            transform: translateY(-2px);
        }
        
        .content {
            background: white;
            border-radius: 10px;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
            padding: 30px;
            overflow-x: auto;
        }
        
        .content h2 {
            color: #2c3e50;
            font-size: 24px;
            margin-bottom: 20px;
            text-align: center;
            position: relative;
            display: inline-block;
        }
        
        .content h2::after {
            content: '';
            position: absolute;
            bottom: -10px;
            left: 50%;
            transform: translateX(-50%);
            width: 80px;
            height: 3px;
            background: linear-gradient(90deg, #27ae60, #2ecc71);
            border-radius: 2px;
        }
        
        .product-table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
        }
        
        .product-table th {
            background: linear-gradient(90deg, #27ae60, #2ecc71);
            color: white;
            padding: 15px;
            text-align: center;
            font-weight: bold;
            font-size: 14px;
            text-transform: uppercase;
            letter-spacing: 1px;
        }
        
        .product-table td {
            padding: 15px;
            text-align: center;
            border-bottom: 1px solid #e0e0e0;
            transition: all 0.3s ease;
        }
        
        .product-table tr {
            transition: all 0.3s ease;
        }
        
        .product-table tr:hover {
            background: #f9f9f9;
            transform: translateY(-1px);
            box-shadow: 0 2px 8px rgba(0, 0, 0, 0.05);
        }
        
        .product-table tr:hover td {
            border-bottom: 1px solid #27ae60;
        }
        
        .view-btn {
            padding: 8px 16px;
            text-decoration: none;
            background: linear-gradient(90deg, #3498db, #2980b9);
            color: white;
            border-radius: 6px;
            font-weight: bold;
            transition: all 0.3s ease;
            display: inline-block;
        }
        
        .view-btn:hover {
            background: linear-gradient(90deg, #2980b9, #1f618d);
            transform: translateY(-2px);
            box-shadow: 0 4px 12px rgba(52, 152, 219, 0.3);
        }
        
        .empty-message {
            text-align: center;
            padding: 60px 20px;
            color: #95a5a6;
            font-size: 18px;
        }
        
        /* 响应式设计 */
        @media (max-width: 768px) {
            .header {
                flex-direction: column;
                gap: 15px;
                text-align: center;
            }
            
            .header-links {
                justify-content: center;
            }
            
            .content {
                padding: 20px;
            }
            
            .product-table th,
            .product-table td {
                padding: 10px;
                font-size: 14px;
            }
            
            .view-btn {
                padding: 6px 12px;
                font-size: 12px;
            }
        }
    </style>
</head>
<body>
<div class="header">
    <h1>蔬菜商城</h1>
    <div class="header-links">
        <a href="/user/center" class="user-center">用户中心</a>
        <a href="/user/purchaseHistory" class="user-center">查看购买记录</a>
        <a href="/logout" class="logout">退出登录</a>
    </div>
</div>

<div class="content">
    <h2>蔬菜列表</h2>
    
    <c:if test="${empty vegetables}">
        <div class="empty-message">暂无蔬菜商品</div>
    </c:if>
    
    <c:if test="${not empty vegetables}">
        <table class="product-table">
            <tr>
                <th>ID</th>
                <th>名称</th>
                <th>价格</th>
                <th>库存</th>
                <th>描述</th>
                <th>操作</th>
            </tr>
            <c:forEach items="${vegetables}" var="vegetable">
                <tr>
                    <td>${vegetable.id}</td>
                    <td>${vegetable.name}</td>
                    <td>¥${vegetable.price}</td>
                    <td>${vegetable.stock}</td>
                    <td>${vegetable.description}</td>
                    <td>
                        <a href="/user/vegetable/detail?id=${vegetable.id}" class="view-btn">查看详情</a>
                    </td>
                </tr>
            </c:forEach>
        </table>
    </c:if>
</div>
</body>
</html>