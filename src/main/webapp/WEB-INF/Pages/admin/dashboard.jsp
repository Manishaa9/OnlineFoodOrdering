<%@ page import="com.foodorder.model.User, java.sql.*, com.foodorder.config.DBConfig, java.math.BigDecimal" %>
<%
    User admin = (User) session.getAttribute("loggedUser");
    if(admin == null || !admin.isAdmin()) {
        response.sendRedirect(request.getContextPath() + "/login");
        return;
    }
    
    // Fetch statistics
    int totalFoodItems = 0;
    int totalUsers = 0;
    int totalOrders = 0;
    BigDecimal totalRevenue = BigDecimal.ZERO;
    
    String sqlFood = "SELECT COUNT(*) FROM food_items";
    String sqlUsers = "SELECT COUNT(*) FROM users";
    String sqlOrders = "SELECT COUNT(*) FROM orders";
    String sqlRevenue = "SELECT SUM(total_amount) FROM orders WHERE status = 'completed'";
    
    try (Connection con = DBConfig.getConnection()) {
        Statement st = con.createStatement();
        ResultSet rs = st.executeQuery(sqlFood);
        if (rs.next()) totalFoodItems = rs.getInt(1);
        rs = st.executeQuery(sqlUsers);
        if (rs.next()) totalUsers = rs.getInt(1);
        rs = st.executeQuery(sqlOrders);
        if (rs.next()) totalOrders = rs.getInt(1);
        rs = st.executeQuery(sqlRevenue);
        if (rs.next() && rs.getBigDecimal(1) != null) totalRevenue = rs.getBigDecimal(1);
    } catch (SQLException e) { e.printStackTrace(); }
%>

<!DOCTYPE html>
<html>
<head>
    <title>Admin Dashboard</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <style>
        .stats-grid {
            display: flex;
            flex-wrap: wrap;
            gap: 1.5rem;
            margin: 2rem 0;
        }
        .stat-card {
            flex: 1;
            min-width: 200px;
            background: white;
            border-radius: 28px;
            padding: 1.5rem;
            text-align: center;
            box-shadow: 0 8px 20px rgba(0,0,0,0.05);
            transition: transform 0.2s;
            border: 1px solid #fcead3;
        }
        .stat-card:hover { transform: translateY(-5px); border-color: #f39c12; }
        .stat-number {
            font-size: 2.5rem;
            font-weight: 800;
            color: #d35400;
            margin: 0.5rem 0;
        }
        .quick-actions {
            display: flex;
            flex-wrap: wrap;
            gap: 1rem;
            margin: 2rem 0;
        }
        .quick-btn {
            background: #2c3e2f;
            color: white;
            padding: 0.7rem 1.5rem;
            border-radius: 40px;
            text-decoration: none;
            font-weight: 500;
            transition: 0.2s;
        }
        .quick-btn:hover {
            background: #f39c12;
            transform: scale(1.02);
        }
        .recent-table {
            width: 100%;
            border-collapse: collapse;
            background: white;
            border-radius: 24px;
            overflow: hidden;
            margin-top: 1rem;
        }
        .recent-table th, .recent-table td {
            padding: 0.8rem;
            text-align: left;
            border-bottom: 1px solid #f0ede5;
        }
        .recent-table th {
            background: #fef3e2;
            color: #b45f06;
        }
    </style>
</head>
<body>
    <nav>
        <a href="${pageContext.request.contextPath}/admin/dashboard">Dashboard</a>
        <a href="${pageContext.request.contextPath}/admin/food">Manage Food</a>
        <a href="${pageContext.request.contextPath}/admin/orders">All Orders</a>
        <a href="${pageContext.request.contextPath}/logout">Logout</a>
    </nav>

    <div class="container">
        <h1>Welcome, <%= admin.getFullName() %> </h1>
        <p style="font-size: 1.1rem;">Manage your food catalog, monitor orders, and oversee the platform.</p>

        <!-- Stats cards -->
        <div class="stats-grid">
            <div class="stat-card">
                <h3>Food Items</h3>
                <div class="stat-number"><%= totalFoodItems %></div>
                <a href="${pageContext.request.contextPath}/admin/food" class="btn-small">Manage</a>
            </div>
            <div class="stat-card">
                <h3>Users</h3>
                <div class="stat-number"><%= totalUsers %></div>
                <span>Registered members</span>
            </div>
            <div class="stat-card">
                <h3>Orders</h3>
                <div class="stat-number"><%= totalOrders %></div>
                <a href="${pageContext.request.contextPath}/admin/orders" class="btn-small">View all</a>
            </div>
            <div class="stat-card">
                <h3>Revenue</h3>
                <div class="stat-number">$<%= totalRevenue %></div>
                <span>Completed orders</span>
            </div>
        </div>

        <!-- Quick actions -->
        <div class="quick-actions">
            <a href="${pageContext.request.contextPath}/admin/food?action=new" class="quick-btn">+ Add Food Item</a>
            <a href="${pageContext.request.contextPath}/admin/food" class="quick-btn">Edit Food Items</a>
            <a href="${pageContext.request.contextPath}/admin/orders" class="quick-btn">View All Orders</a>
        </div>

        <!-- Recent Orders (latest 5) -->
        <h2>Recent Customer Orders</h2>
        <%
            java.util.List<com.foodorder.model.Order> recent = new java.util.ArrayList<>();
            String sqlRecent = "SELECT o.id, u.full_name, o.order_date, o.total_amount, o.status " +
                               "FROM orders o JOIN users u ON o.user_id = u.id " +
                               "ORDER BY o.order_date DESC LIMIT 5";
            try (Connection con = DBConfig.getConnection();
                 Statement st = con.createStatement();
                 ResultSet rs = st.executeQuery(sqlRecent)) {
                while (rs.next()) {
                    com.foodorder.model.Order ord = new com.foodorder.model.Order();
                    ord.setId(rs.getInt("id"));
                    ord.setCustomerName(rs.getString("full_name"));
                    ord.setOrderDate(rs.getTimestamp("order_date"));
                    ord.setTotalAmount(rs.getBigDecimal("total_amount"));
                    ord.setStatus(rs.getString("status"));
                    recent.add(ord);
                }
            } catch (SQLException e) { e.printStackTrace(); }
        %>
        <table class="recent-table">
            <tr><th>Order ID</th><th>Customer</th><th>Date</th><th>Total</th><th>Status</th></tr>
            <% for (com.foodorder.model.Order o : recent) { %>
            <tr>
                <td><%= o.getId() %></td>
                <td><%= o.getCustomerName() %></td>
                <td><%= o.getOrderDate() %></td>
                <td>$<%= o.getTotalAmount() %></td>
                <td><%= o.getStatus() %></td>
            </tr>
            <% } %>
        </table>
        <a href="${pageContext.request.contextPath}/admin/orders" style="margin-top: 1rem; display: inline-block;">View all orders</a>
    </div>
</body>
</html>