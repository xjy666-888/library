<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<html>
<head>
    <title>购买记录</title>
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
        
        .content {
            background: white;
            border-radius: 15px;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.1);
            padding: 40px;
            overflow-x: auto;
        }
        
        .content-header {
            text-align: center;
            margin-bottom: 30px;
        }
        
        .content-header h2 {
            color: #2c3e50;
            font-size: 24px;
            margin-bottom: 10px;
            position: relative;
            display: inline-block;
        }
        
        .content-header h2::after {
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
        
        .history-table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
        }
        
        .history-table th {
            background: linear-gradient(90deg, #27ae60, #2ecc71);
            color: white;
            padding: 15px;
            text-align: center;
            font-weight: bold;
            font-size: 14px;
            text-transform: uppercase;
            letter-spacing: 1px;
        }
        
        .history-table td {
            padding: 15px;
            text-align: center;
            border-bottom: 1px solid #e0e0e0;
            transition: all 0.3s ease;
        }
        
        .history-table tr {
            transition: all 0.3s ease;
        }
        
        .history-table tr:hover {
            background: #f9f9f9;
            transform: translateY(-1px);
            box-shadow: 0 2px 8px rgba(0, 0, 0, 0.05);
        }
        
        .history-table tr:hover td {
            border-bottom: 1px solid #27ae60;
        }
        
        .amount-value {
            color: #e74c3c;
            font-weight: bold;
        }
        
        .empty-message {
            text-align: center;
            padding: 80px 20px;
            color: #95a5a6;
            font-size: 18px;
            background: linear-gradient(135deg, #f8f9fa 0%, #e9ecef 100%);
            border-radius: 10px;
            margin-top: 20px;
        }
        
        .back-link {
            display: inline-block;
            margin-top: 30px;
            padding: 10px 20px;
            background: linear-gradient(90deg, #3498db, #2980b9);
            color: white;
            text-decoration: none;
            border-radius: 8px;
            font-weight: bold;
            transition: all 0.3s ease;
        }
        
        .back-link:hover {
            background: linear-gradient(90deg, #2980b9, #1f618d);
            transform: translateY(-2px);
            box-shadow: 0 4px 12px rgba(52, 152, 219, 0.3);
        }
        
        /* 响应式设计 */
        @media (max-width: 768px) {
            .header {
                flex-direction: column;
                gap: 15px;
                text-align: center;
            }
            
            .content {
                padding: 30px 20px;
            }
            
            .history-table th,
            .history-table td {
                padding: 10px;
                font-size: 14px;
            }
            
            .back-link {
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
        <a href="/user/center" class="nav-link">用户中心</a>
        <a href="/user/vegetable/list" class="nav-link">返回商城</a>
        <a href="/logout" class="logout-link">退出登录</a>
    </div>
</div>

<div class="content">
    <div class="content-header">
        <h2>购买记录</h2>
    </div>
    
    <c:if test="${empty records}">
        <div class="empty-message">暂无购买记录</div>
    </c:if>
    
    <c:if test="${not empty records}">
        <table class="history-table">
            <tr>
                <th>序号</th>
                <th>蔬菜名称</th>
                <th>单价</th>
                <th>数量</th>
                <th>总金额</th>
                <th>购买时间</th>
            </tr>
            <c:forEach items="${records}" var="record" varStatus="status">
                <tr>
                    <td>${status.index + 1}</td>
                    <td>${record.vegetableName}</td>
                    <td>¥${record.price}</td>
                    <td>${record.quantity}</td>
                    <td class="amount-value">¥${record.totalAmount}</td>
                    <td><fmt:formatDate value="${record.createTime}" pattern="yyyy-MM-dd HH:mm:ss" /></td>
                </tr>
            </c:forEach>
        </table>
    </c:if>
    
    <a href="/user/center" class="back-link">返回用户中心</a>
</div>
</body>
</html>