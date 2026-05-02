<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Product Details — Product Catalog</title>
    <link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/static/style.css">
</head>
<body>

    <nav class="navbar">
        <a href="${pageContext.request.contextPath}/" class="navbar-brand">
            <span class="icon">📦</span>
            <span class="brand-text">ProductCatalog</span>
        </a>
        <div class="navbar-links">
            <a href="${pageContext.request.contextPath}/">Home</a>
            <a href="${pageContext.request.contextPath}/category/getall">Categories</a>
            <a href="${pageContext.request.contextPath}/product/getall" class="active">Products</a>
        </div>
    </nav>

    <div class="container">

        <div class="page-header">
            <h1>🛒 Product Details</h1>
            <a href="${pageContext.request.contextPath}/product/getall" class="btn btn-secondary">← Back to Products</a>
        </div>

        <div class="card fade-in" style="max-width: 600px;">
            <div class="card-header">
                <span class="icon">📋</span> ${product.name}
            </div>
            <div class="card-body">
                <table class="detail-table">
                    <tr>
                        <td>ID</td>
                        <td>${product.id}</td>
                    </tr>
                    <tr>
                        <td>Title</td>
                        <td><strong>${product.name}</strong></td>
                    </tr>
                    <tr>
                        <td>Price</td>
                        <td><span class="price-tag">${product.price}</span></td>
                    </tr>
                    <tr>
                        <td>Category</td>
                        <td><span class="category-pill">${product.category.name}</span></td>
                    </tr>
                    <tr>
                        <td>Active</td>
                        <td>
                            <c:choose>
                                <c:when test="${product.is_active}">
                                    <span class="badge badge-jade">✓ Yes</span>
                                </c:when>
                                <c:otherwise>
                                    <span class="badge badge-rose">✗ No</span>
                                </c:otherwise>
                            </c:choose>
                        </td>
                    </tr>
                    <tr>
                        <td>Created At</td>
                        <td><small class="text-muted">${product.created_at}</small></td>
                    </tr>
                    <tr>
                        <td>Updated At</td>
                        <td><small class="text-muted">${product.updated_at}</small></td>
                    </tr>
                </table>

                <div class="form-actions">
                    <a href="${pageContext.request.contextPath}/product/edit/${product.id}" class="btn btn-warning">✏️ Edit</a>
                    <a href="${pageContext.request.contextPath}/product/getall" class="btn btn-secondary">← Back</a>
                </div>
            </div>
        </div>

    </div>
</body>
</html>
