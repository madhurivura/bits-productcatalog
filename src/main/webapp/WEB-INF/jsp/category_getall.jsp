<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Categories Directory — Product Catalog</title>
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
        <h1>📂 Categories Directory</h1>
        <div style="display:flex;gap:0.6rem;">
            <a href="${pageContext.request.contextPath}/category/add"
               class="btn btn-primary">➕ Add New Category</a>
        </div>
    </div>

    <%-- Categories table --%>
    <div class="card">
        <div class="card-header">All Categories</div>
        <div class="table-wrapper">
            <table>
                <thead>
                    <tr>
                        <th>#</th>
                        <th>Category Name</th>
                        <th>Active Status</th>
                        <th>Created At</th>
                        <th>Updated At</th>
                        <th>Actions</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="category" items="${categories}" varStatus="s">
                        <tr>
                            <td>${s.index + 1}</td>
                            <td><strong>${category.name}</strong></td>
                            <td>
                                <c:if test="${category.is_active}">
                                    <span class="badge badge-success">✓ Active</span>
                                </c:if>
                                <c:if test="${!category.is_active}">
                                    <span class="badge badge-danger">✗ Inactive</span>
                                </c:if>
                            </td>
                            <td><small>${category.created_at}</small></td>
                            <td><small>${category.updated_at}</small></td>
                            <td>
                                <a href="${pageContext.request.contextPath}/category/getbyid/${category.id}"
                                   class="btn btn-info">👁️ View</a>
                                <a href="${pageContext.request.contextPath}/category/edit/${category.id}"
                                   class="btn btn-warning">✏️ Edit</a>
                                <a href="${pageContext.request.contextPath}/category/delete/${category.id}"
                                   class="btn btn-danger" onclick="return confirm('Are you sure you want to delete this category?');">🗑️ Delete</a>
                            </td>
                        </tr>
                    </c:forEach>
                    <c:if test="${empty categories}">
                        <tr>
                            <td colspan="6" style="text-align:center;color:#999;padding:1.5rem;">
                                No categories found. <a href="${pageContext.request.contextPath}/category/add">Create one now</a>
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