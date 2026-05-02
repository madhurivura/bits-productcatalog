<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Add Product — Product Catalog</title>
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
            <h1>Add New Product</h1>
            <a href="${pageContext.request.contextPath}/product/getall" class="btn btn-secondary">← Back to Products</a>
        </div>

        <c:if test="${not empty successMessage}">
            <div class="alert alert-success">✅ ${successMessage}</div>
        </c:if>
        <c:if test="${not empty errorMessage}">
            <div class="alert alert-danger">❌ ${errorMessage}</div>
        </c:if>

        <div class="card fade-in" style="max-width: 560px;">
            <div class="card-header">
                <span class="icon">🛒</span> New Product
            </div>
            <div class="card-body">
                <form:form method="POST" action="/product/save" modelAttribute="productDto">

                    <div class="form-row">
                        <div class="form-group">
                            <label for="name">Product Name <span class="req">*</span></label>
                            <form:input type="text" id="name" path="name"
                                cssClass="form-control"
                                placeholder="e.g. iPhone 15, Nike Shoes…" />
                            <form:errors path="name" cssClass="invalid-feedback" />
                        </div>
                        <div class="form-group">
                            <label for="price">Price (₹) <span class="req">*</span></label>
                            <form:input type="number" id="price" path="price"
                                cssClass="form-control"
                                placeholder="e.g. 1999" step="0.01" min="0" />
                            <form:errors path="price" cssClass="invalid-feedback" />
                        </div>
                    </div>

                    <div class="form-group">
                        <label for="category">Category <span class="req">*</span></label>
                        <form:select path="category.id" cssClass="form-control">
                            <form:option value="">-- Select Category --</form:option>
                            <c:forEach var="cat" items="${categories}">
                                <form:option value="${cat.id}">${cat.name}</form:option>
                            </c:forEach>
                        </form:select>
                        <form:errors path="category.id" cssClass="invalid-feedback" />
                    </div>

                    <div class="form-actions">
                        <button type="submit" class="btn btn-primary">💾 Save Product</button>
                        <a href="${pageContext.request.contextPath}/product/getall" class="btn btn-secondary">Cancel</a>
                    </div>

                </form:form>
            </div>
        </div>

    </div>
</body>
</html>
