<%@ page import="java.util.List, com.foodorder.model.FoodItem, com.foodorder.model.User" %>
<%
    User user = (User) session.getAttribute("loggedUser");
    if(user == null || !user.isAdmin()) {
        response.sendRedirect(request.getContextPath() + "/login");
        return;
    }
    List<FoodItem> list = (List<FoodItem>) request.getAttribute("foodList");
%>
<!DOCTYPE html>
<html>
<head>
    <title>Manage Food</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <nav>
        <a href="${pageContext.request.contextPath}/admin/dashboard">Dashboard</a>
        <a href="${pageContext.request.contextPath}/admin/food">Manage Food</a>
        <a href="${pageContext.request.contextPath}/logout">Logout</a>
    </nav>
    <div class="container">
        <h2>Food Items</h2>
        <a href="${pageContext.request.contextPath}/admin/food?action=new" class="btn-add">+ Add New Food</a>
        <table border="1">
            <tr><th>ID</th><th>Name</th><th>Description</th><th>Price</th><th>Available</th><th>Actions</th></tr>
            <% for(FoodItem f : list) { %>
            <tr>
                <td><%= f.getId() %></td>
                <td><%= f.getName() %></td>
                <td><%= f.getDescription() %></td>
                <td>$<%= f.getPrice() %></td>
                <td><%= f.isAvailable() ? "Yes" : "No" %></td>
                <td>
                    <a href="${pageContext.request.contextPath}/admin/food?action=edit&id=<%= f.getId() %>">Edit</a>
                    <a href="${pageContext.request.contextPath}/admin/food?action=delete&id=<%= f.getId() %>" onclick="return confirm('Delete this item?')">Delete</a>
                </td>
            </tr>
            <% } %>
        </table>
    </div>
</body>
</html>