package com.foodorder.controllers;

import java.io.IOException;
import java.util.List;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import com.foodorder.model.FoodItem;
import com.foodorder.model.User;
import com.foodorder.service.FoodService;

@WebServlet("/user/food")
public class UserFoodServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private FoodService foodService = new FoodService();

    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("loggedUser") == null) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }
        List<FoodItem> foodList = foodService.getAllFoodItems();
        req.setAttribute("foodList", foodList);
        req.getRequestDispatcher("/WEB-INF/pages/user/foodList.jsp").forward(req, resp);
    }
}