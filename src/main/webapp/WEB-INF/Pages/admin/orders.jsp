<%@ page import="java.util.List, com.foodorder.model.Order, com.foodorder.model.User" %>
<%
    User user = (User) session.getAttribute("loggedUser");
    if(user == null || !user.isAdmin()) {
        response.sendRedirect(request.getContextPath() + "/login");
        return;
    }
    List<Order> orders = (List<Order>) request.getAttribute("orderList");
%>
<!DOCTYPE html>
<html>
<head>
    <title>All Orders - Admin</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <nav>
        <a href="${pageContext.request.contextPath}/admin/dashboard">Dashboard</a>
        <a href="${pageContext.request.contextPath}/admin/food">Manage Food</a>
        <a href="${pageContext.request.contextPath}/admin/orders">All Orders</a>
        <a href="${pageContext.request.contextPath}/logout">Logout</a>
    </nav>
    <div class="container">
        <h2>All Customer Orders</h2>
        <table border="1">
            <tr>
                <th>Order ID</th>
                <th>User ID</th>
                <th>Order Date</th>
                <th>Total Amount</th>
                <th>Status</th>
            </tr>
            <% for(Order o : orders) { %>
            <tr>
                <td><%= o.getId() %></td>
                <td><%= o.getUserId() %></td>
                <td><%= o.getOrderDate() %></td>
                <td>$<%= o.getTotalAmount() %></td>
                <td><%= o.getStatus() %></td>
            </tr>
            <% } %>
        </table>
    </div>
</body>
</html>