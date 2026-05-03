<%@ page import="java.util.Map, com.foodorder.controllers.CartServlet, java.math.BigDecimal, com.foodorder.model.User" %>
<%
    User user = (User) session.getAttribute("loggedUser");
    if(user == null) {
        response.sendRedirect(request.getContextPath() + "/login");
        return;
    }
    Map<Integer, CartServlet.CartItem> cart = (Map<Integer, CartServlet.CartItem>) session.getAttribute("cart");
    BigDecimal total = BigDecimal.ZERO;
%>
<!DOCTYPE html>
<html>
<head>
    <title>Your Cart</title>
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
        <h2>Shopping Cart</h2>
        <% if(cart == null || cart.isEmpty()) { %>
            <p>Your cart is empty. <a href="${pageContext.request.contextPath}/user/food">Browse menu</a></p>
        <% } else { %>
            <table border="1">
                <tr><th>Item ID</th><th>Quantity</th><th>Price</th><th>Total</th><th>Action</th></tr>
                <% for(Map.Entry<Integer, CartServlet.CartItem> entry : cart.entrySet()) {
                    CartServlet.CartItem item = entry.getValue();
                    total = total.add(item.getTotal());
                %>
                <tr>
                    <td><%= entry.getKey() %></td>
                    <td>
                        <form action="${pageContext.request.contextPath}/cart" method="post" style="display:inline;">
                            <input type="hidden" name="action" value="update">
                            <input type="hidden" name="foodId" value="<%= entry.getKey() %>">
                            <input type="hidden" name="price" value="<%= item.getPrice() %>">
                            <input type="number" name="quantity" value="<%= item.getQuantity() %>" min="1" style="width:60px;" onchange="this.form.submit()">
                        </form>
                    </td>
                    <td>$<%= item.getPrice() %></td>
                    <td>$<%= item.getTotal() %></td>
                    <td><a href="${pageContext.request.contextPath}/cart?action=remove&foodId=<%= entry.getKey() %>" onclick="return confirm('Remove item?')">Remove</a></td>
                </tr>
                <% } %>
            </table>
            <h3>Total: $<%= total %></h3>
            <form action="${pageContext.request.contextPath}/placeOrder" method="post">
                <button type="submit">Place Order</button>
            </form>
        <% } %>
    </div>
</body>
</html>