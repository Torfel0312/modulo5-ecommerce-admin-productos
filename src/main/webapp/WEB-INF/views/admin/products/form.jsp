<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>${editMode ? 'Editar producto' : 'Nuevo producto'}</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">
<div class="container py-5" style="max-width: 920px;">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <div>
            <h1 class="h3 mb-1">${editMode ? 'Editar producto' : 'Crear producto'}</h1>
            <p class="text-muted mb-0">Formulario administrativo con validaciones y persistencia de datos.</p>
        </div>
        <a class="btn btn-outline-secondary" href="${pageContext.request.contextPath}/admin/products">Volver al listado</a>
    </div>

    <c:if test="${not empty error}">
        <div class="alert alert-danger">${error}</div>
    </c:if>

    <div class="card border-0 shadow-sm">
        <div class="card-body p-4">
            <form method="post" action="${pageContext.request.contextPath}${editMode ? '/admin/products/update' : '/admin/products'}" class="row g-3">
                <c:if test="${editMode}">
                    <input type="hidden" name="id" value="${product.id}">
                </c:if>

                <div class="col-md-6">
                    <label class="form-label">Nombre</label>
                    <input type="text" name="name" class="form-control" value="${product.name}" required>
                </div>

                <div class="col-md-6">
                    <label class="form-label">Categoría</label>
                    <select class="form-select" name="categoryId" required>
                        <option value="">Seleccione una categoría</option>
                        <c:forEach var="category" items="${categories}">
                            <option value="${category.id}" ${product.categoryId == category.id ? 'selected' : ''}>${category.name}</option>
                        </c:forEach>
                    </select>
                </div>

                <div class="col-12">
                    <label class="form-label">Descripción</label>
                    <textarea class="form-control" name="description" rows="4" required>${product.description}</textarea>
                </div>

                <div class="col-md-6">
                    <label class="form-label">Precio</label>
                    <input type="number" step="0.01" min="0.01" name="price" class="form-control" value="${product.price}" required>
                </div>

                <div class="col-md-6">
                    <label class="form-label">Stock</label>
                    <input type="number" min="0" name="stock" class="form-control" value="${product.stock}" required>
                </div>

                <div class="col-12 d-flex justify-content-end gap-2 pt-2">
                    <a class="btn btn-outline-secondary" href="${pageContext.request.contextPath}/admin/products">Cancelar</a>
                    <button type="submit" class="btn btn-primary">${editMode ? 'Guardar cambios' : 'Crear producto'}</button>
                </div>
            </form>
        </div>
    </div>
</div>
</body>
</html>
