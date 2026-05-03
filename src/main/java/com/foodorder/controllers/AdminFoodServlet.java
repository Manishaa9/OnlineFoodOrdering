package com.foodorder.controllers;

import java.io.IOException;
import java.math.BigDecimal;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import com.foodorder.model.FoodItem;
import com.foodorder.model.User;
import com.foodorder.service.FoodService;

@WebServlet("/admin/food")
public class AdminFoodServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private FoodService foodService = new FoodService();

    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("loggedUser") == null) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }
        User user = (User) session.getAttribute("loggedUser");
        if (!user.isAdmin()) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }

        String action = req.getParameter("action");
        if ("edit".equals(action)) {
            int id = Integer.parseInt(req.getParameter("id"));
            FoodItem item = foodService.getFoodById(id);
            req.setAttribute("foodItem", item);
            req.getRequestDispatcher("/WEB-INF/pages/admin/foodForm.jsp").forward(req, resp);
        } else if ("delete".equals(action)) {
            int id = Integer.parseInt(req.getParameter("id"));
            foodService.deleteFoodItem(id);
            resp.sendRedirect("food");
        } else if ("new".equals(action)) {
            // No item attribute, forward to empty form
            req.getRequestDispatcher("/WEB-INF/pages/admin/foodForm.jsp").forward(req, resp);
        } else {
            req.setAttribute("foodList", foodService.getAllFoodItems());
            req.getRequestDispatcher("/WEB-INF/pages/admin/foodList.jsp").forward(req, resp);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String idStr = req.getParameter("id");
        String name = req.getParameter("name");
        String description = req.getParameter("description");
        BigDecimal price = new BigDecimal(req.getParameter("price"));
        boolean available = "on".equals(req.getParameter("available"));

        FoodItem item = new FoodItem();
        item.setName(name);
        item.setDescription(description);
        item.setPrice(price);
        item.setAvailable(available);

        if (idStr == null || idStr.isEmpty()) {
            foodService.addFoodItem(item);
        } else {
            item.setId(Integer.parseInt(idStr));
            foodService.updateFoodItem(item);
        }
        resp.sendRedirect("food");
    }
}