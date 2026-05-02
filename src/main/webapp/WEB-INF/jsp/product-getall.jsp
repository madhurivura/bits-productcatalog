<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Products Directory — Product Catalog</title>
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
            <h1>🛒 Products Directory</h1>
            <a href="${pageContext.request.contextPath}/product/add" class="btn btn-primary">➕ Add New Product</a>
        </div>

        <c:if test="${not empty successMessage}">
            <div class="alert alert-success">✅ ${successMessage}</div>
        </c:if>
        <c:if test="${not empty errorMessage}">
            <div class="alert alert-danger">❌ ${errorMessage}</div>
        </c:if>

        <div class="card">
            <div class="card-header">All Products</div>
            <div class="table-wrapper">
                <table>
                    <thead>
                        <tr>
                            <th>#</th>
                            <th>Title</th>
                            <th>Price</th>
                            <th>Category</th>
                            <th>Active</th>
                            <th>Actions</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="product" items="${products}" varStatus="s">
                            <tr>
                                <td class="row-num">${s.index + 1}</td>
                                <td><strong>${product.name}</strong></td>
                                <td><span class="price-tag">${product.price}</span></td>
                                <td><span class="category-pill">${product.category.name}</span></td>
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
                                <td>
                                    <a href="${pageContext.request.contextPath}/product/getbyid/${product.id}" class="btn btn-sm btn-secondary">👁️ View</a>
                                    <a href="${pageContext.request.contextPath}/product/edit/${product.id}" class="btn btn-sm btn-warning">✏️ Edit</a>
                                    <a href="${pageContext.request.contextPath}/product/delete/${product.id}" class="btn btn-sm btn-danger"
                                       onclick="return confirm('Are you sure?');">🗑️ Delete</a>
                                </td>
                            </tr>
                        </c:forEach>
                        <c:if test="${empty products}">
                            <tr>
                                <td colspan="6">
                                    <div class="empty-state">
                                        <span class="empty-icon">📭</span>
                                        <h3>No products yet</h3>
                                        <p>Start by adding your first product.</p>
                                        <a href="${pageContext.request.contextPath}/product/add" class="btn btn-primary">➕ Add Product</a>
                                    </div>
                                </td>
                            </tr>
                        </c:if>
                    </tbody>
                </table>
            </div>
        </div>

    </div>
</body>
</html>
