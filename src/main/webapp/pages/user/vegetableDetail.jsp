<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>${vegetable.name}-详情</title>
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
            font-size: 24px;
            font-weight: bold;
            background: linear-gradient(90deg, #27ae60, #2ecc71);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
        }
        
        .header-links a {
            text-decoration: none;
            padding: 8px 16px;
            border-radius: 6px;
            font-weight: bold;
            transition: all 0.3s ease;
            color: #3498db;
            background: rgba(52, 152, 219, 0.1);
        }
        
        .header-links a:hover {
            background: rgba(52, 152, 219, 0.2);
            transform: translateY(-2px);
        }
        
        .detail-container {
            background: white;
            border-radius: 15px;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.1);
            padding: 40px;
            max-width: 800px;
            margin: 0 auto;
            position: relative;
            overflow: hidden;
        }
        
        .detail-container::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 5px;
            background: linear-gradient(90deg, #27ae60, #2ecc71);
        }
        
        .product-header {
            text-align: center;
            margin-bottom: 30px;
        }
        
        .product-header h2 {
            color: #2c3e50;
            font-size: 28px;
            margin-bottom: 10px;
            position: relative;
            display: inline-block;
        }
        
        .product-header h2::after {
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
        
        .product-info {
            display: grid;
            grid-template-columns: 1fr;
            gap: 25px;
            margin-bottom: 40px;
        }
        
        .info-item {
            display: flex;
            align-items: center;
            padding: 15px;
            background: #f9f9f9;
            border-radius: 10px;
            transition: all 0.3s ease;
        }
        
        .info-item:hover {
            background: #f0f8ff;
            transform: translateX(5px);
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.05);
        }
        
        .info-label {
            font-weight: bold;
            color: #2c3e50;
            width: 120px;
            font-size: 16px;
        }
        
        .info-value {
            color: #34495e;
            font-size: 16px;
            flex: 1;
        }
        
        .price-value {
            color: #e74c3c;
            font-size: 18px;
            font-weight: bold;
        }
        
        .buy-section {
            background: linear-gradient(135deg, #f8f9fa 0%, #e9ecef 100%);
            border-radius: 15px;
            padding: 30px;
            margin-top: 30px;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.05);
        }
        
        .buy-section h3 {
            color: #2c3e50;
            font-size: 20px;
            margin-bottom: 20px;
            text-align: center;
        }
        
        .buy-form {
            display: flex;
            flex-direction: column;
            gap: 20px;
        }
        
        .form-group {
            display: flex;
            align-items: center;
            gap: 15px;
        }
        
        .form-group label {
            font-weight: bold;
            color: #2c3e50;
            min-width: 80px;
        }
        
        .form-group input[type="number"] {
            padding: 10px 15px;
            border: 2px solid #e0e0e0;
            border-radius: 8px;
            font-size: 16px;
            transition: all 0.3s ease;
            width: 120px;
        }
        
        .form-group input[type="number"]:focus {
            outline: none;
            border-color: #27ae60;
            box-shadow: 0 0 0 3px rgba(39, 174, 96, 0.1);
        }
        
        .buy-btn {
            padding: 12px 24px;
            background: linear-gradient(90deg, #27ae60, #2ecc71);
            color: white;
            border: none;
            border-radius: 8px;
            font-size: 16px;
            font-weight: bold;
            cursor: pointer;
            transition: all 0.3s ease;
            align-self: flex-start;
        }
        
        .buy-btn:hover {
            background: linear-gradient(90deg, #229954, #27ae60);
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(39, 174, 96, 0.3);
        }
        
        .message {
            margin-top: 20px;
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
        
        .back-link {
            display: inline-block;
            margin-top: 30px;
            padding: 10px 20px;
            background: rgba(52, 152, 219, 0.1);
            color: #3498db;
            text-decoration: none;
            border-radius: 8px;
            font-weight: bold;
            transition: all 0.3s ease;
        }
        
        .back-link:hover {
            background: rgba(52, 152, 219, 0.2);
            transform: translateY(-2px);
            box-shadow: 0 4px 12px rgba(52, 152, 219, 0.2);
        }
        
        /* 响应式设计 */
        @media (max-width: 768px) {
            .header {
                flex-direction: column;
                gap: 15px;
                text-align: center;
            }
            
            .detail-container {
                padding: 30px 20px;
            }
            
            .product-header h2 {
                font-size: 24px;
            }
            
            .info-item {
                flex-direction: column;
                align-items: flex-start;
                gap: 5px;
            }
            
            .info-label {
                width: 100%;
                margin-bottom: 5px;
            }
            
            .form-group {
                flex-direction: column;
                align-items: flex-start;
                gap: 10px;
            }
            
            .buy-btn {
                align-self: stretch;
            }
        }
    </style>
</head>
<body>
<div class="header">
    <h1>蔬菜商城</h1>
    <div class="header-links">
        <a href="/user/vegetable/list">返回列表</a>
    </div>
</div>

<div class="detail-container">
    <div class="product-header">
        <h2>${vegetable.name}</h2>
    </div>
    
    <div class="product-info">
        <div class="info-item">
            <span class="info-label">价格：</span>
            <span class="info-value price-value">¥${vegetable.price}</span>
        </div>
        <div class="info-item">
            <span class="info-label">库存：</span>
            <span class="info-value">${vegetable.stock} 件</span>
        </div>
        <div class="info-item">
            <span class="info-label">描述：</span>
            <span class="info-value">${vegetable.description}</span>
        </div>
    </div>
    
    <!-- 购买表单 -->
    <div class="buy-section">
        <h3>购买</h3>
        <form action="/user/vegetable/buy" method="post" class="buy-form">
            <input type="hidden" name="id" value="${vegetable.id}">
            <div class="form-group">
                <label for="quantity">数量：</label>
                <input type="number" id="quantity" name="quantity" min="1" max="${vegetable.stock}" value="1" required>
            </div>
            <button type="submit" class="buy-btn">立即购买</button>
        </form>
        
        <c:if test="${not empty success}">
            <div class="message success-message">${success}</div>
        </c:if>
        
        <c:if test="${not empty error}">
            <div class="message error-message">${error}</div>
        </c:if>
    </div>
    
    <a href="/user/vegetable/list" class="back-link">返回蔬菜列表</a>
</div>
</body>
</html>