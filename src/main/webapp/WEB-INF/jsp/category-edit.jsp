<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Edit Category — Product Catalog</title>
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
            <h1>✏️ Edit Category</h1>
            <a href="${pageContext.request.contextPath}/category/getall" class="btn btn-secondary">← Back to Categories</a>
        </div>

        <div class="card fade-in" style="max-width: 520px;">
            <div class="card-header">
                <span class="icon">📁</span> Update Category
            </div>
            <div class="card-body">
                <form:form method="POST" action="/category/update/${categoryId}" modelAttribute="categoryDto">

                    <div class="form-group">
                        <label for="name">Category Name <span class="req">*</span></label>
                        <form:input type="text" id="name" path="name"
                            cssClass="form-control"
                            placeholder="Enter category name" />
                        <form:errors path="name" cssClass="invalid-feedback" />
                    </div>

                    <div class="form-actions">
                        <button type="submit" class="btn btn-warning">💾 Update Category</button>
                        <a href="${pageContext.request.contextPath}/category/getall" class="btn btn-secondary">Cancel</a>
                    </div>

                </form:form>
            </div>
        </div>

    </div>
</body>
</html>
