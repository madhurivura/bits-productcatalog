<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Category Details — Product Catalog</title>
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
            <a href="${pageContext.request.contextPath}/category/getall" class="active">Categories</a>
            <a href="${pageContext.request.contextPath}/product/getall">Products</a>
        </div>
    </nav>

    <div class="container">

        <div class="page-header">
            <h1>📂 Category Details</h1>
            <a href="${pageContext.request.contextPath}/category/getall" class="btn btn-secondary">← Back to Categories</a>
        </div>

        <div class="card fade-in" style="max-width: 600px;">
            <div class="card-header">
                <span class="icon">📁</span> ${category.name}
            </div>
            <div class="card-body">
                <table class="detail-table">
                    <tr>
                        <td>ID</td>
                        <td>${category.id}</td>
                    </tr>
                    <tr>
                        <td>Name</td>
                        <td><strong>${category.name}</strong></td>
                    </tr>
                    <tr>
                        <td>Active</td>
                        <td>
                            <c:choose>
                                <c:when test="${category.is_active}">
                                    <span class="badge badge-jade">✓ Active</span>
                                </c:when>
                                <c:otherwise>
                                    <span class="badge badge-rose">✗ Inactive</span>
                                </c:otherwise>
                            </c:choose>
                        </td>
                    </tr>
                    <tr>
                        <td>Created At</td>
                        <td><small class="text-muted">${category.created_at}</small></td>
                    </tr>
                    <tr>
                        <td>Updated At</td>
                        <td><small class="text-muted">${category.updated_at}</small></td>
                    </tr>
                </table>

                <div class="form-actions">
                    <a href="${pageContext.request.contextPath}/category/edit/${category.id}" class="btn btn-warning">✏️ Edit</a>
                    <a href="${pageContext.request.contextPath}/category/getall" class="btn btn-secondary">← Back</a>
                </div>
            </div>
        </div>

    </div>
</body>
</html>
