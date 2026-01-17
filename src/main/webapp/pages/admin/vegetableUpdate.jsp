<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>修改蔬菜</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-color: #f5f7fa;
            color: #333;
            line-height: 1.6;
        }
        
        .header {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 20px 0;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
            margin-bottom: 30px;
        }
        
        .header-content {
            display: flex;
            justify-content: space-between;
            align-items: center;
            max-width: 1200px;
            margin: 0 auto;
            padding: 0 20px;
        }
        
        .header h1 {
            font-size: 24px;
            font-weight: 600;
        }
        
        .admin-links {
            display: flex;
            gap: 20px;
        }
        
        .admin-links a {
            color: white;
            text-decoration: none;
            padding: 8px 16px;
            border-radius: 4px;
            transition: all 0.3s ease;
            background: rgba(255,255,255,0.2);
        }
        
        .admin-links a:hover {
            background: rgba(255,255,255,0.3);
            transform: translateY(-2px);
        }
        
        .container {
            max-width: 800px;
            margin: 0 auto;
            padding: 20px;
        }
        
        .form-card {
            background: white;
            border-radius: 8px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.1);
            padding: 30px;
            margin-bottom: 30px;
        }
        
        .form-card h2 {
            font-size: 20px;
            font-weight: 600;
            margin-bottom: 20px;
            color: #333;
            border-bottom: 2px solid #667eea;
            padding-bottom: 10px;
        }
        
        .form-group {
            margin-bottom: 20px;
        }
        
        .form-group label {
            display: block;
            margin-bottom: 8px;
            font-weight: 500;
            color: #555;
        }
        
        .form-group input,
        .form-group textarea {
            width: 100%;
            padding: 12px;
            border: 1px solid #ddd;
            border-radius: 4px;
            font-size: 14px;
            transition: all 0.3s ease;
        }
        
        .form-group input:focus,
        .form-group textarea:focus {
            outline: none;
            border-color: #667eea;
            box-shadow: 0 0 0 2px rgba(102, 126, 234, 0.2);
        }
        
        .form-group textarea {
            resize: vertical;
            min-height: 100px;
        }
        
        .form-actions {
            display: flex;
            gap: 15px;
            margin-top: 30px;
        }
        
        .btn {
            padding: 12px 24px;
            border: none;
            border-radius: 4px;
            font-size: 14px;
            font-weight: 500;
            cursor: pointer;
            transition: all 0.3s ease;
            display: inline-flex;
            align-items: center;
            gap: 8px;
        }
        
        .btn-primary {
            background: #4CAF50;
            color: white;
        }
        
        .btn-secondary {
            background: #2196F3;
            color: white;
        }
        
        .btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 4px 8px rgba(0,0,0,0.1);
        }
        
        .back-link {
            display: inline-block;
            margin-top: 20px;
            color: #667eea;
            text-decoration: none;
            font-weight: 500;
            transition: all 0.3s ease;
        }
        
        .back-link:hover {
            text-decoration: underline;
            transform: translateX(-2px);
        }
        
        /* 响应式设计 */
        @media (max-width: 768px) {
            .container {
                padding: 10px;
            }
            
            .form-card {
                padding: 20px;
            }
            
            .form-actions {
                flex-direction: column;
            }
            
            .btn {
                width: 100%;
                justify-content: center;
            }
        }
    </style>
</head>
<body>
    <div class="header">
        <div class="header-content">
            <h1>蔬菜商城管理系统</h1>
            <div class="admin-links">
                <a href="/admin/password">修改密码</a>
                <a href="/logout">退出登录</a>
            </div>
        </div>
    </div>
    
    <div class="container">
        <div class="form-card">
            <h2>修改蔬菜</h2>
            <form action="/admin/vegetable/update" method="post">
                <input type="hidden" name="id" value="${vegetable.id}">
                <div class="form-group">
                    <label>蔬菜名称：</label>
                    <input type="text" name="name" value="${vegetable.name}" required placeholder="请输入蔬菜名称">
                </div>
                <div class="form-group">
                    <label>价格：</label>
                    <input type="number" step="0.01" name="price" value="${vegetable.price}" required placeholder="请输入蔬菜价格">
                </div>
                <div class="form-group">
                    <label>库存：</label>
                    <input type="number" name="stock" value="${vegetable.stock}" required placeholder="请输入蔬菜库存">
                </div>
                <div class="form-group">
                    <label>描述：</label>
                    <textarea name="description" rows="4" placeholder="请输入蔬菜描述">${vegetable.description}</textarea>
                </div>
                <div class="form-actions">
                    <button type="submit" class="btn btn-primary">
                        <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                            <path d="M12 22s8-4 8-10V5l-8-3-8 3v7c0 6 8 10 8 10z"></path>
                        </svg>
                        提交修改
                    </button>
                    <a href="/admin/vegetable/list" class="btn btn-secondary">
                        <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                            <polyline points="15 18 9 12 15 6"></polyline>
                        </svg>
                        返回列表
                    </a>
                </div>
            </form>
        </div>
    </div>
    
    <script>
        // 页面加载动画
        window.addEventListener('load', function() {
            document.body.style.opacity = '0';
            document.body.style.transition = 'opacity 0.5s ease';
            setTimeout(function() {
                document.body.style.opacity = '1';
            }, 100);
        });
        
        // 表单验证
        document.querySelector('form').addEventListener('submit', function(e) {
            const name = document.querySelector('input[name="name"]').value.trim();
            const price = document.querySelector('input[name="price"]').value;
            const stock = document.querySelector('input[name="stock"]').value;
            
            if (!name) {
                alert('请输入蔬菜名称');
                e.preventDefault();
                return;
            }
            
            if (parseFloat(price) <= 0) {
                alert('价格必须大于0');
                e.preventDefault();
                return;
            }
            
            if (parseInt(stock) < 0) {
                alert('库存不能为负数');
                e.preventDefault();
                return;
            }
        });
    </script>
</body>
</html>