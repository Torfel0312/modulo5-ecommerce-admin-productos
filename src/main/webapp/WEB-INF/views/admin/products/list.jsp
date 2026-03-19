<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Administración de productos</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">
<div class="container py-5">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <div>
            <h1 class="h3 mb-1">Panel de administración de productos</h1>
            <p class="text-muted mb-0">Catálogo administrado con JSP, Servlets, JDBC y patrón MVC.</p>
        </div>
        <a class="btn btn-primary" href="${pageContext.request.contextPath}/admin/products/new">Nuevo producto</a>
    </div>

    <c:if test="${not empty param.success}">
        <div class="alert alert-success alert-dismissible fade show" role="alert">
            ${param.success}
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
    </c:if>
    <c:if test="${not empty param.error}">
        <div class="alert alert-danger alert-dismissible fade show" role="alert">
            ${param.error}
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
    </c:if>

    <div class="card shadow-sm border-0 mb-4">
        <div class="card-body">
            <form method="get" action="${pageContext.request.contextPath}/admin/products" class="row g-3 align-items-end">
                <div class="col-md-5">
                    <label class="form-label">Buscar por nombre</label>
                    <input type="text" class="form-control" name="search" value="${search}" placeholder="Ej: smartphone, auriculares...">
                </div>
                <div class="col-md-4">
                    <label class="form-label">Filtrar por categoría</label>
                    <select class="form-select" name="categoryId">
                        <option value="">Todas las categorías</option>
                        <c:forEach var="category" items="${categories}">
                            <option value="${category.id}" ${selectedCategoryId == category.id ? 'selected' : ''}>${category.name}</option>
                        </c:forEach>
                    </select>
                </div>
                <div class="col-md-3 d-flex gap-2">
                    <button class="btn btn-dark w-100" type="submit">Buscar</button>
                    <a class="btn btn-outline-secondary w-100" href="${pageContext.request.contextPath}/admin/products">Limpiar</a>
                </div>
            </form>
        </div>
    </div>

    <div class="card shadow-sm border-0">
        <div class="card-body p-0">
            <div class="table-responsive">
                <table class="table table-hover align-middle mb-0">
                    <thead class="table-dark">
                    <tr>
                        <th>ID</th>
                        <th>Producto</th>
                        <th>Categoría</th>
                        <th>Precio</th>
                        <th>Stock</th>
                        <th class="text-end">Acciones</th>
                    </tr>
                    </thead>
                    <tbody>
                    <c:choose>
                        <c:when test="${empty products}">
                            <tr>
                                <td colspan="6" class="text-center py-4 text-muted">No se encontraron productos.</td>
                            </tr>
                        </c:when>
                        <c:otherwise>
                            <c:forEach var="product" items="${products}">
                                <tr>
                                    <td>${product.id}</td>
                                    <td>
                                        <div class="fw-semibold">${product.name}</div>
                                        <div class="small text-muted">${product.description}</div>
                                    </td>
                                    <td>${product.categoryName}</td>
                                    <td>$<fmt:formatNumber value="${product.price}" type="number" minFractionDigits="2" maxFractionDigits="2"/></td>
                                    <td>${product.stock}</td>
                                    <td class="text-end">
                                        <a class="btn btn-sm btn-outline-primary" href="${pageContext.request.contextPath}/admin/products/edit?id=${product.id}">Editar</a>
                                        <form method="post" action="${pageContext.request.contextPath}/admin/products/delete" class="d-inline" onsubmit="return confirm('¿Seguro que deseas eliminar este producto?');">
                                            <input type="hidden" name="id" value="${product.id}">
                                            <button class="btn btn-sm btn-outline-danger" type="submit">Eliminar</button>
                                        </form>
                                    </td>
                                </tr>
                            </c:forEach>
                        </c:otherwise>
                    </c:choose>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
</div>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
