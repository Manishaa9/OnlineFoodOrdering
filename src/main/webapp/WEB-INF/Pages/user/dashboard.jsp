<%@ page import="com.foodorder.model.User, java.util.Map, com.foodorder.controllers.CartServlet" %>
<%
    User user = (User) session.getAttribute("loggedUser");
    if(user == null) {
        response.sendRedirect(request.getContextPath() + "/login");
        return;
    }
    Map<Integer, CartServlet.CartItem> cart = (Map<Integer, CartServlet.CartItem>) session.getAttribute("cart");
    int cartItemCount = (cart == null) ? 0 : cart.size();
%>
<!DOCTYPE html>
<html>
<head>
    <title>User Dashboard</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <nav>
        <a href="${pageContext.request.contextPath}/user/dashboard">Home</a>
        <a href="${pageContext.request.contextPath}/user/food">Browse Food</a>
        <a href="${pageContext.request.contextPath}/cart">Cart (<%= cartItemCount %>)</a>
        <a href="${pageContext.request.contextPath}/user/orderHistory">My Orders</a>
        <a href="${pageContext.request.contextPath}/logout">Logout</a>
    </nav>
    <div class="container">
        <h1>Welcome back, <%= user.getFullName() %>! </h1>
        <p style="font-size: 1.2rem; margin-bottom: 2rem;">Craving something delicious? Explore our menu and order your favourites.</p>

        <!-- Dashboard cards -->
        <div class="dashboard-stats">
            <div class="stat-card">
                <h3>Cart</h3>
                <p>You have <strong><%= cartItemCount %></strong> item(s) in your cart.</p>
                <a href="${pageContext.request.contextPath}/cart" class="btn-small">View Cart</a>
            </div>
            <div class="stat-card">
                <h3>Recent Orders</h3>
                <p>Check your order history and track status.</p>
                <a href="${pageContext.request.contextPath}/user/orderHistory" class="btn-small">View Orders</a>
            </div>
            <div class="stat-card">
                <h3>Todays Special</h3>
                <p>Discover new items added to our menu.</p>
                <a href="${pageContext.request.contextPath}/user/food" class="btn-small">Browse Menu</a>
            </div>
        </div>

        <!-- Quick tip or banner -->
        <div class="info-banner">
             <strong>Tip:</strong> Add items to your cart and place an order. New dishes added every week!
        </div>
    </div>

    <style>
        .dashboard-stats {
            display: flex;
            flex-wrap: wrap;
            gap: 2rem;
            justify-content: space-between;
            margin: 2rem 0;
        }
        .stat-card {
            flex: 1;
            min-width: 200px;
            background: #fffaf2;
            border-radius: 32px;
            padding: 1.5rem;
            text-align: center;
            box-shadow: 0 8px 20px rgba(0,0,0,0.05);
            transition: transform 0.2s;
            border: 1px solid #fcead3;
        }
        .stat-card:hover {
            transform: translateY(-5px);
            border-color: #f39c12;
        }
        .stat-card h3 {
            margin-bottom: 0.5rem;
            color: #d35400;
        }
        .btn-small {
            display: inline-block;
            background: #f39c12;
            color: white;
            padding: 0.5rem 1rem;
            border-radius: 40px;
            text-decoration: none;
            margin-top: 1rem;
            font-weight: 500;
        }
        .btn-small:hover {
            background: #e67e22;
        }
        .info-banner {
            background: #fef3e2;
            border-left: 6px solid #f39c12;
            padding: 1rem;
            border-radius: 24px;
            margin-top: 2rem;
            text-align: center;
        }
    </style>
</body>
</html>