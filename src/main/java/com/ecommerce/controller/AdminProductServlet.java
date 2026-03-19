package com.ecommerce.controller;

import com.ecommerce.dao.CategoryDAO;
import com.ecommerce.dao.ProductDAO;
import com.ecommerce.model.Product;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.math.BigDecimal;

@WebServlet(name = "AdminProductServlet", urlPatterns = {
        "/admin/products",
        "/admin/products/new",
        "/admin/products/edit",
        "/admin/products/update",
        "/admin/products/delete"
})
public class AdminProductServlet extends HttpServlet {

    private final ProductDAO productDAO = new ProductDAO();
    private final CategoryDAO categoryDAO = new CategoryDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String servletPath = request.getServletPath();

        switch (servletPath) {
            case "/admin/products/new":
                showForm(request, response, new Product(), false);
                break;
            case "/admin/products/edit":
                showEditForm(request, response);
                break;
            default:
                listProducts(request, response);
                break;
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        String servletPath = request.getServletPath();

        switch (servletPath) {
            case "/admin/products":
                createProduct(request, response);
                break;
            case "/admin/products/update":
                updateProduct(request, response);
                break;
            case "/admin/products/delete":
                deleteProduct(request, response);
                break;
            default:
                response.sendRedirect(request.getContextPath() + "/admin/products");
                break;
        }
    }

    private void listProducts(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String search = request.getParameter("search");
        String categoryParam = request.getParameter("categoryId");
        Integer categoryId = null;

        if (categoryParam != null && !categoryParam.isBlank()) {
            try {
                categoryId = Integer.parseInt(categoryParam);
            } catch (NumberFormatException ignored) {
            }
        }

        request.setAttribute("products", productDAO.findAll(search, categoryId));
        request.setAttribute("categories", categoryDAO.findAll());
        request.setAttribute("search", search == null ? "" : search);
        request.setAttribute("selectedCategoryId", categoryId == null ? 0 : categoryId);
        request.getRequestDispatcher("/WEB-INF/views/admin/products/list.jsp").forward(request, response);
    }

    private void showEditForm(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String idParam = request.getParameter("id");
        if (idParam == null || idParam.isBlank()) {
            response.sendRedirect(request.getContextPath() + "/admin/products?error=ID+inv%C3%A1lido");
            return;
        }

        Product product = productDAO.findById(Integer.parseInt(idParam));
        if (product == null) {
            response.sendRedirect(request.getContextPath() + "/admin/products?error=Producto+no+encontrado");
            return;
        }

        showForm(request, response, product, true);
    }

    private void showForm(HttpServletRequest request, HttpServletResponse response, Product product, boolean editMode)
            throws ServletException, IOException {
        request.setAttribute("product", product);
        request.setAttribute("categories", categoryDAO.findAll());
        request.setAttribute("editMode", editMode);
        request.getRequestDispatcher("/WEB-INF/views/admin/products/form.jsp").forward(request, response);
    }

    private void createProduct(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        Product product = buildProductFromRequest(request, false);
        String validationError = validate(product);

        if (validationError != null) {
            request.setAttribute("error", validationError);
            showForm(request, response, product, false);
            return;
        }

        productDAO.create(product);
        response.sendRedirect(request.getContextPath() + "/admin/products?success=Producto+creado+correctamente");
    }

    private void updateProduct(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        Product product = buildProductFromRequest(request, true);
        if (product.getId() <= 0 || productDAO.findById(product.getId()) == null) {
            response.sendRedirect(request.getContextPath() + "/admin/products?error=Producto+inv%C3%A1lido");
            return;
        }

        String validationError = validate(product);
        if (validationError != null) {
            request.setAttribute("error", validationError);
            showForm(request, response, product, true);
            return;
        }

        productDAO.update(product);
        response.sendRedirect(request.getContextPath() + "/admin/products?success=Producto+actualizado+correctamente");
    }

    private void deleteProduct(HttpServletRequest request, HttpServletResponse response) throws IOException {
        String idParam = request.getParameter("id");
        try {
            int id = Integer.parseInt(idParam);
            if (productDAO.findById(id) == null) {
                response.sendRedirect(request.getContextPath() + "/admin/products?error=Producto+no+encontrado");
                return;
            }
            productDAO.delete(id);
            response.sendRedirect(request.getContextPath() + "/admin/products?success=Producto+eliminado+correctamente");
        } catch (Exception e) {
            response.sendRedirect(request.getContextPath() + "/admin/products?error=No+fue+posible+eliminar+el+producto");
        }
    }

    private Product buildProductFromRequest(HttpServletRequest request, boolean includeId) {
        Product product = new Product();

        if (includeId) {
            try {
                product.setId(Integer.parseInt(request.getParameter("id")));
            } catch (Exception e) {
                product.setId(0);
            }
        }

        product.setName(request.getParameter("name"));
        product.setDescription(request.getParameter("description"));

        try {
            product.setPrice(new BigDecimal(request.getParameter("price")));
        } catch (Exception e) {
            product.setPrice(BigDecimal.ZERO);
        }

        try {
            product.setStock(Integer.parseInt(request.getParameter("stock")));
        } catch (Exception e) {
            product.setStock(0);
        }

        try {
            product.setCategoryId(Integer.parseInt(request.getParameter("categoryId")));
        } catch (Exception e) {
            product.setCategoryId(0);
        }

        return product;
    }

    private String validate(Product product) {
        if (product.getName() == null || product.getName().trim().isEmpty()) {
            return "El nombre del producto es obligatorio.";
        }
        if (product.getDescription() == null || product.getDescription().trim().isEmpty()) {
            return "La descripción es obligatoria.";
        }
        if (product.getPrice() == null || product.getPrice().compareTo(BigDecimal.ZERO) <= 0) {
            return "El precio debe ser mayor a 0.";
        }
        if (product.getCategoryId() <= 0) {
            return "Debes seleccionar una categoría.";
        }
        if (product.getStock() < 0) {
            return "El stock no puede ser negativo.";
        }
        return null;
    }
}
