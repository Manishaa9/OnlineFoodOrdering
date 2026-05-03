<%@ page import="java.util.List, com.foodorder.model.Order, com.foodorder.model.User" %>
<%
    User user = (User) session.getAttribute("loggedUser");
    if(user == null) {
        response.sendRedirect(request.getContextPath() + "/login");
        return;
    }
    List<Order> orders = (List<Order>) request.getAttribute("orderList");
%>
<!DOCTYPE html>
<html>
<head>
    <title>My Orders</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <nav>
        <a href="${pageContext.request.contextPath}/user/dashboard">Home</a>
        <a href="${pageContext.request.contextPath}/user/food">Menu</a>
        <a href="${pageContext.request.contextPath}/cart">Cart</a>
        <a href="${pageContext.request.contextPath}/user/orderHistory">Orders</a>
        <a href="${pageContext.request.contextPath}/logout">Logout</a>
    </nav>
    <div class="container">
        <h2>Order History</h2>
        <% if(orders == null || orders.isEmpty()) { %>
            <p>No orders yet. <a href="${pageContext.request.contextPath}/user/food">Start ordering</a></p>
        <% } else { %>
            <table border="1">
                <tr><th>Order ID</th><th>Date</th><th>Total Amount</th><th>Status</th></tr>
                <% for(Order o : orders) { %>
                <tr>
                    <td><%= o.getId() %></td>
                    <td><%= o.getOrderDate() %></td>
                    <td>$<%= o.getTotalAmount() %></td>
                    <td><%= o.getStatus() %></td>
                </tr>
                <% } %>
            </table>
        <% } %>
    </div>
</body>
</html>