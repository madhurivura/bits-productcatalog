<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Home — Product Catalog</title>
    <link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/static/style.css">
</head>
<body>

    <nav class="navbar">
        <a href="${pageContext.request.contextPath}/" class="navbar-brand">
            <span class="icon">📦</span>
            <span class="brand-text">ProductCatalog</span>
        </a>
        <div class="navbar-links">
            <a href="${pageContext.request.contextPath}/" class="active">Home</a>
            <a href="${pageContext.request.contextPath}/category/getall">Categories</a>
            <a href="${pageContext.request.contextPath}/product/getall">Products</a>
        </div>
    </nav>

    <div class="container">

        <!-- Hero -->
        <div class="hero">
            <h1>Product Catalog</h1>
            <p>Manage your categories and products in one place.</p>
            <div class="hero-actions">
                <a href="${pageContext.request.contextPath}/category/getall" class="btn btn-primary btn-lg">📂 Manage Categories</a>
                <a href="${pageContext.request.contextPath}/product/getall" class="btn btn-success btn-lg">🛒 Manage Products</a>
            </div>
        </div>

        <!-- Stat Cards -->
        <div class="stat-grid">
            <div class="stat-card">
                <span class="stat-icon">📂</span>
                <div class="stat-number">${totalCategories != null ? totalCategories : 0}</div>
                <div class="stat-label">Total Categories</div>
            </div>
            <div class="stat-card">
                <span class="stat-icon">🛒</span>
                <div class="stat-number">${totalProducts != null ? totalProducts : 0}</div>
                <div class="stat-label">Total Products</div>
            </div>
            <div class="stat-card">
                <span class="stat-icon">✅</span>
                <div class="stat-number">${activeProducts != null ? activeProducts : 0}</div>
                <div class="stat-label">Active Products</div>
            </div>
            <div class="stat-card">
                <span class="stat-icon">🏷️</span>
                <div class="stat-number">${activeCategories != null ? activeCategories : 0}</div>
                <div class="stat-label">Active Categories</div>
            </div>
        </div>

        <!-- Quick Actions -->
        <div class="card">
            <div class="card-header"><span class="icon">⚡</span> Quick Actions</div>
            <div class="card-body">
                <div class="action-grid">
                    <a href="${pageContext.request.contextPath}/category/add"   class="btn btn-primary">➕ Add Category</a>
                    <a href="${pageContext.request.contextPath}/product/add"    class="btn btn-success">➕ Add Product</a>
                    <a href="${pageContext.request.contextPath}/category/getall" class="btn btn-secondary">📋 View Categories</a>
                    <a href="${pageContext.request.contextPath}/product/getall"  class="btn btn-secondary">📋 View Products</a>
                </div>
            </div>
        </div>

    </div>
</body>
</html>
