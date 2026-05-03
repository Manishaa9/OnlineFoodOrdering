<%@ page import="java.util.List, com.foodorder.model.FoodItem, com.foodorder.model.User" %>
<%
    User user = (User) session.getAttribute("loggedUser");
    if(user == null) {
        response.sendRedirect(request.getContextPath() + "/login");
        return;
    }
    List<FoodItem> foodList = (List<FoodItem>) request.getAttribute("foodList");
%>
<%
    String cartMsg = (String) session.getAttribute("cartMessage");
    if (cartMsg != null) {
%>
    <script>
        alert("<%= cartMsg %>");
    </script>
<%
        session.removeAttribute("cartMessage");
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>Our Menu</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <nav>
        <a href="${pageContext.request.contextPath}/user/dashboard">Home</a>
        <a href="${pageContext.request.contextPath}/user/food">Menu</a>
        <a href="${pageContext.request.contextPath}/cart">Cart</a>
        <a href="${pageContext.request.contextPath}/user/orderHistory">My Orders</a>
        <a href="${pageContext.request.contextPath}/logout">Logout</a>
    </nav>
    <div class="container">
        <h2>Our Menu</h2>
        <div class="food-grid">
            <% for(FoodItem item : foodList) { %>
                <div class="card">
                    <h3><%= item.getName() %></h3>
                    <p><%= item.getDescription() %></p>
                    <p class="price">$<%= item.getPrice() %></p>
                    <form action="${pageContext.request.contextPath}/cart" method="post">
                        <input type="hidden" name="action" value="add">
                        <input type="hidden" name="foodId" value="<%= item.getId() %>">
                        <input type="hidden" name="price" value="<%= item.getPrice() %>">
                        <button type="submit">Add to Cart</button>
                    </form>
                </div>
            <% } %>
        </div>
    </div>
</body>
</html>