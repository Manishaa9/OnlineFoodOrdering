<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Login - Food Ordering</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<div class="container">
    <h2>Login</h2>
    <% if(request.getAttribute("error") != null) { %>
        <div class="error"><%= request.getAttribute("error") %></div>
    <% } %>
    
    <% if(request.getParameter("logout") != null) { %>
    <div class="success">You have been logged out.</div>
<% } %>
<div style="background: #fef2e8; border-radius: 28px; padding: 1.5rem; margin-top: 1rem;">
    <p style="font-size: 1.1rem;">🍔 Craving something delicious? Browse our menu and order your favorite meals!</p>
</div>

    <form action="${pageContext.request.contextPath}/login" method="post">
        <input type="email" name="email" placeholder="Email" required>
        <input type="password" name="password" placeholder="Password" required>
        <button type="submit">Login</button>
    </form>
    <p>New user? <a href="${pageContext.request.contextPath}/register">Register here</a></p>
</div>
</body>
</html>