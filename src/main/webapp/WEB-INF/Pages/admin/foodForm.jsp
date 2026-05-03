<%@ page import="com.foodorder.model.FoodItem, com.foodorder.model.User" %>
<%
    User user = (User) session.getAttribute("loggedUser");
    if(user == null || !user.isAdmin()) {
        response.sendRedirect(request.getContextPath() + "/login");
        return;
    }
    FoodItem item = (FoodItem) request.getAttribute("foodItem");
    boolean isEdit = (item != null);
%>
<!DOCTYPE html>
<html>
<head>
    <title><%= isEdit ? "Edit Food" : "Add Food" %></title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <nav>
        <a href="${pageContext.request.contextPath}/admin/dashboard">Dashboard</a>
        <a href="${pageContext.request.contextPath}/admin/food">Manage Food</a>
        <a href="${pageContext.request.contextPath}/logout">Logout</a>
    </nav>
    <div class="container">
        <h2><%= isEdit ? "Edit Food Item" : "Add New Food" %></h2>
        <form action="${pageContext.request.contextPath}/admin/food" method="post">
            <% if(isEdit) { %>
                <input type="hidden" name="id" value="<%= item.getId() %>">
            <% } %>
            <input type="text" name="name" placeholder="Food Name" value="<%= isEdit ? item.getName() : "" %>" required>
            <textarea name="description" placeholder="Description"><%= isEdit ? item.getDescription() : "" %></textarea>
            <input type="number" step="0.01" name="price" placeholder="Price" value="<%= isEdit ? item.getPrice() : "" %>" required>
            <label><input type="checkbox" name="available" <%= isEdit && item.isAvailable() ? "checked" : "" %>> Available</label>
            <button type="submit"><%= isEdit ? "Update" : "Create" %></button>
        </form>
    </div>
</body>
</html>