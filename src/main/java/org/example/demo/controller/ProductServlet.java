package org.example.demo.controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import org.example.demo.model.Product;
import org.example.demo.model.ProductType;
import org.example.demo.util.DBConnection;

import java.io.IOException;
import java.math.BigDecimal;
import java.util.List;

@WebServlet(name = "ProductServlet", value = "/products")
public class ProductServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");
        if ("delete".equals(action)) {
            String[] ids = request.getParameterValues("ids");
            if (ids != null && ids.length > 0) {
                StringBuilder sql = new StringBuilder("DELETE FROM products WHERE id IN (");
                for (int i = 0; i < ids.length; i++) {
                    sql.append(i == 0 ? "?" : ", ?");
                }
                sql.append(")");
                DBConnection.getInstance().update(sql.toString(), (Object[]) ids);
            }
            response.sendRedirect("products");
            return;
        }

        String name = request.getParameter("name");
        String priceStr = request.getParameter("price");
        String typeIdStr = request.getParameter("type");
        
        boolean hasError = false;
        
        if (name == null || name.trim().isEmpty()) {
            request.setAttribute("errorName", "Tên sản phẩm không được để trống");
            hasError = true;
        } else if (name.length() < 5 || name.length() > 50) {
            request.setAttribute("errorName", "Tên sản phẩm phải từ 5 đến 50 ký tự");
            hasError = true;
        }
        
        BigDecimal price = null;
        if (priceStr == null || priceStr.trim().isEmpty()) {
            request.setAttribute("errorPrice", "Giá bắt đầu không được để trống");
            hasError = true;
        } else {
            try {
                price = new BigDecimal(priceStr);
                if (price.compareTo(new BigDecimal("100000")) < 0) {
                    request.setAttribute("errorPrice", "Giá bắt đầu thấp nhất phải là 100.000 VND");
                    hasError = true;
                }
            } catch (NumberFormatException e) {
                request.setAttribute("errorPrice", "Giá bắt đầu phải là số hợp lệ");
                hasError = true;
            }
        }
        
        int typeId = 0;
        if (typeIdStr == null || typeIdStr.trim().isEmpty()) {
            request.setAttribute("errorType", "Vui lòng chọn loại sản phẩm");
            hasError = true;
        } else {
            try {
                typeId = Integer.parseInt(typeIdStr);
            } catch (NumberFormatException e) {
                 request.setAttribute("errorType", "Loại sản phẩm không hợp lệ");
                 hasError = true;
            }
        }
        
        if (hasError) {
            request.setAttribute("name", name);
            request.setAttribute("price", priceStr);
            request.setAttribute("typeId", typeIdStr);
            
            List<ProductType> types = DBConnection.getInstance().query("SELECT * FROM product_types", ProductType.class);
            request.setAttribute("productTypes", types);
            
            request.getRequestDispatcher("add-product.jsp").forward(request, response);
            return;
        }
        
        String sql = "INSERT INTO products (name, price, status, product_type_id) VALUES (?, ?, 'Active', ?)";
        DBConnection.getInstance().update(sql, name, price, typeId);
        
        response.sendRedirect("products");
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");
        
        List<ProductType> types = DBConnection.getInstance().query("SELECT * FROM product_types", ProductType.class);
        request.setAttribute("productTypes", types);
        
        if ("add".equals(action)) {
            request.getRequestDispatcher("add-product.jsp").forward(request, response);
            return;
        }

        String searchName = request.getParameter("searchName");
        String searchPrice = request.getParameter("searchPrice");
        String searchTypeId = request.getParameter("searchTypeId");
        
        StringBuilder sql = new StringBuilder("SELECT p.*, pt.name AS product_type_name " +
                                            "FROM products p " +
                                            "JOIN product_types pt ON p.product_type_id = pt.id " +
                                            "WHERE 1=1");
        java.util.List<Object> params = new java.util.ArrayList<>();
        
        if (searchName != null && !searchName.trim().isEmpty()) {
            sql.append(" AND p.name LIKE ?");
            params.add("%" + searchName.trim() + "%");
        }
        
        if (searchPrice != null && !searchPrice.trim().isEmpty()) {
                BigDecimal price = new BigDecimal(searchPrice);
                sql.append(" AND p.price >= ?");
                params.add(price);

        }
        
        if (searchTypeId != null && !searchTypeId.trim().isEmpty()) {

                int typeId = Integer.parseInt(searchTypeId);
                sql.append(" AND p.product_type_id = ?");
                params.add(typeId);

        }
        
        List<Product> products = DBConnection.getInstance().query(sql.toString(), Product.class, params.toArray());
        
        request.setAttribute("products", products);
        request.getRequestDispatcher("product-list.jsp").forward(request, response);
    }
}
