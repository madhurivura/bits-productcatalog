<%-- Fixed category-add.jsp --%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Add Category — Product Catalog</title>
    <!-- ✅ correct path: style.css is at webapp root, not /css/ -->
    <link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/static/style.css">
</head>
<body>

    <!-- NAVBAR -->
    <nav class="navbar">
        <a href="/" class="navbar-brand">
            <span class="icon">🛍️</span>
            <span class="brand-text">Product Catalog</span>
        </a>
        <div class="navbar-links">
            <a href="/">Home</a>
            <a href="/category/getall">Categories</a>
            <a href="/product/getall">Products</a>
        </div>
    </nav>

    <!-- MAIN CONTENT -->
    <div class="container">

        <!-- Page Header -->
        <div class="page-header">
            <h1>Add New Category</h1>
            <a href="/category/getall" class="btn btn-secondary">← Back to Categories</a>
        </div>

        <!-- Alert messages (Spring MVC flash attributes) -->
        <c:if test="${not empty successMessage}">
            <div class="alert alert-success">✅ ${successMessage}</div>
        </c:if>
        <c:if test="${not empty errorMessage}">
            <div class="alert alert-danger">❌ ${errorMessage}</div>
        </c:if>

        <!-- Form Card -->
        <div class="card fade-in" style="max-width: 520px;">
            <div class="card-header">
                <span class="icon">📁</span> New Category
            </div>
            <div class="card-body">
                <form:form method="POST" action="/category/save" modelAttribute="categoryDto">
                    <div class="form-group">
                        <label for="name">
                            Category Name <span class="req">*</span>
                        </label>
                        <form:input
                            type="text"
                            id="name"
                            path="name"
                            cssClass="form-control"
                            placeholder="e.g. Electronics, Clothing…" />
                        <form:errors path="name" cssClass="invalid-feedback" />
                    </div>

                    <div class="form-actions">
                        <button type="submit" class="btn btn-primary">💾 Save Category</button>
                        <a href="/category/getall" class="btn btn-secondary">Cancel</a>
                    </div>
                </form:form>
            </div>
        </div>

    </div><!-- /container -->

</body>
</html>
