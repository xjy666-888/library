<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
    <title>管理员-蔬菜列表</title>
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
        
        .container {
            max-width: 1200px;
            margin: 0 auto;
            padding: 20px;
        }
        
        /* 头部导航 */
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
        
        /* 操作按钮区域 */
        .action-bar {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 20px;
            padding: 20px;
            background: white;
            border-radius: 8px;
            box-shadow: 0 2px 4px rgba(0,0,0,0.05);
        }
        
        .action-buttons {
            display: flex;
            gap: 10px;
        }
        
        .btn {
            padding: 10px 20px;
            text-decoration: none;
            color: white;
            border-radius: 4px;
            font-weight: 500;
            transition: all 0.3s ease;
            border: none;
            cursor: pointer;
            display: inline-flex;
            align-items: center;
            gap: 5px;
        }
        
        .btn-primary {
            background: #4CAF50;
        }
        
        .btn-secondary {
            background: #2196F3;
        }
        
        .btn-warning {
            background: #FF9800;
        }
        
        .btn-danger {
            background: #f44336;
        }
        
        .btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 4px 8px rgba(0,0,0,0.1);
        }
        
        /* 搜索区域 */
        .search-box {
            display: flex;
            gap: 10px;
        }
        
        .search-box input {
            padding: 10px;
            border: 1px solid #ddd;
            border-radius: 4px;
            width: 300px;
            font-size: 14px;
        }
        
        .search-box input:focus {
            outline: none;
            border-color: #667eea;
            box-shadow: 0 0 0 2px rgba(102, 126, 234, 0.2);
        }
        
        /* 数据统计卡片 */
        .stats-cards {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 20px;
            margin-bottom: 30px;
        }
        
        .stat-card {
            background: white;
            padding: 20px;
            border-radius: 8px;
            box-shadow: 0 2px 4px rgba(0,0,0,0.05);
            text-align: center;
            transition: all 0.3s ease;
        }
        
        .stat-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 5px 15px rgba(0,0,0,0.1);
        }
        
        .stat-number {
            font-size: 28px;
            font-weight: 700;
            color: #667eea;
            margin-bottom: 5px;
        }
        
        .stat-label {
            font-size: 14px;
            color: #666;
        }
        
        /* 表格样式 */
        .table-container {
            background: white;
            border-radius: 8px;
            box-shadow: 0 2px 4px rgba(0,0,0,0.05);
            overflow: hidden;
            margin-bottom: 30px;
        }
        
        table {
            width: 100%;
            border-collapse: collapse;
        }
        
        th, td {
            padding: 15px;
            text-align: left;
            border-bottom: 1px solid #f0f0f0;
        }
        
        th {
            background: #f8f9fa;
            font-weight: 600;
            color: #333;
            position: sticky;
            top: 0;
            z-index: 10;
        }
        
        tr:hover {
            background: #f8f9fa;
        }
        
        tr:nth-child(even) {
            background: #f9f9f9;
        }
        
        /* 分页样式 */
        .pagination {
            display: flex;
            justify-content: center;
            align-items: center;
            gap: 10px;
            margin-top: 30px;
            padding: 20px;
            background: white;
            border-radius: 8px;
            box-shadow: 0 2px 4px rgba(0,0,0,0.05);
        }
        
        .pagination a {
            padding: 8px 16px;
            text-decoration: none;
            color: #666;
            border: 1px solid #ddd;
            border-radius: 4px;
            transition: all 0.3s ease;
        }
        
        .pagination a:hover:not(.active) {
            background: #f0f0f0;
            border-color: #667eea;
        }
        
        .pagination a.active {
            background: #667eea;
            color: white;
            border-color: #667eea;
        }
        
        .pagination-info {
            font-size: 14px;
            color: #666;
            margin-left: 20px;
        }
        
        /* 响应式设计 */
        @media (max-width: 768px) {
            .action-bar {
                flex-direction: column;
                align-items: stretch;
                gap: 15px;
            }
            
            .action-buttons {
                justify-content: center;
            }
            
            .search-box {
                justify-content: center;
            }
            
            .stats-cards {
                grid-template-columns: 1fr;
            }
            
            .table-container {
                overflow-x: auto;
            }
            
            table {
                min-width: 600px;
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
        <!-- 数据统计卡片 -->
        <div class="stats-cards">
            <div class="stat-card">
                <div class="stat-number">${pageInfo.total}</div>
                <div class="stat-label">蔬菜总数</div>
            </div>
            <div class="stat-card">
                <div class="stat-number">${pageInfo.pages}</div>
                <div class="stat-label">总页数</div>
            </div>
            <div class="stat-card">
                <div class="stat-number">${pageInfo.pageSize}</div>
                <div class="stat-label">每页数量</div>
            </div>
            <div class="stat-card">
                <div class="stat-number">${pageInfo.pageNum}</div>
                <div class="stat-label">当前页码</div>
            </div>
        </div>
        
        <!-- 操作按钮和搜索区域 -->
        <div class="action-bar">
            <div class="action-buttons">
                <a href="/admin/vegetable/toAdd" class="btn btn-primary">
                    <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                        <line x1="12" y1="5" x2="12" y2="19"></line>
                        <line x1="5" y1="12" x2="19" y2="12"></line>
                    </svg>
                    添加蔬菜
                </a>
                <a href="/admin/vegetable/export" class="btn btn-warning">
                    <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                        <path d="M21 15v4a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2v-4"></path>
                        <polyline points="7 10 12 15 17 10"></polyline>
                        <line x1="12" y1="15" x2="12" y2="3"></line>
                    </svg>
                    导出Excel
                </a>
            </div>
            <div class="search-box">
                <input type="text" placeholder="搜索蔬菜名称..." id="searchInput">
                <button class="btn btn-secondary" onclick="searchVegetable()">
                    <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                        <circle cx="11" cy="11" r="8"></circle>
                        <line x1="21" y1="21" x2="16.65" y2="16.65"></line>
                    </svg>
                    搜索
                </button>
            </div>
        </div>
        
        <!-- 数据表格 -->
        <div class="table-container">
            <table>
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>名称</th>
                        <th>价格</th>
                        <th>库存</th>
                        <th>描述</th>
                        <th>操作</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach items="${pageInfo.list}" var="vegetable">
                        <tr>
                            <td>${vegetable.id}</td>
                            <td>${vegetable.name}</td>
                            <td>¥${vegetable.price}</td>
                            <td>${vegetable.stock}</td>
                            <td>${vegetable.description}</td>
                            <td>
                                <a href="/admin/vegetable/toUpdate?id=${vegetable.id}" class="btn btn-secondary">修改</a>
                                <a href="/admin/vegetable/delete?id=${vegetable.id}" class="btn btn-danger" onclick="return confirm('确定删除该蔬菜吗？')">删除</a>
                            </td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </div>
        
        <!-- 分页区域 -->
        <div class="pagination">
            <a href="/admin/vegetable/list?pageNum=1&pageSize=${pageInfo.pageSize}">首页</a>
            <c:if test="${pageInfo.hasPreviousPage}">
                <a href="/admin/vegetable/list?pageNum=${pageInfo.prePage}&pageSize=${pageInfo.pageSize}">上一页</a>
            </c:if>
            <c:forEach begin="1" end="${pageInfo.pages}" var="i">
                <a href="/admin/vegetable/list?pageNum=${i}&pageSize=${pageInfo.pageSize}" 
                   class="${i == pageInfo.pageNum ? 'active' : ''}">${i}</a>
            </c:forEach>
            <c:if test="${pageInfo.hasNextPage}">
                <a href="/admin/vegetable/list?pageNum=${pageInfo.nextPage}&pageSize=${pageInfo.pageSize}">下一页</a>
            </c:if>
            <a href="/admin/vegetable/list?pageNum=${pageInfo.pages}&pageSize=${pageInfo.pageSize}">末页</a>
            <div class="pagination-info">
                共${pageInfo.total}条记录，当前第${pageInfo.pageNum}/${pageInfo.pages}页
            </div>
        </div>
    </div>
    
    <script>
        // 搜索功能
        function searchVegetable() {
            const keyword = document.getElementById('searchInput').value.trim();
            if (keyword) {
                // 这里可以添加搜索逻辑，暂时只是打印
                console.log('搜索关键词:', keyword);
                alert('搜索功能开发中...');
            }
        }
        
        // 回车键搜索
        document.getElementById('searchInput').addEventListener('keypress', function(e) {
            if (e.key === 'Enter') {
                searchVegetable();
            }
        });
        
        // 页面加载动画
        window.addEventListener('load', function() {
            document.body.style.opacity = '0';
            document.body.style.transition = 'opacity 0.5s ease';
            setTimeout(function() {
                document.body.style.opacity = '1';
            }, 100);
        });
    </script>
</body>
</html>