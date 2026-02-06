<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.stock.dao.ProductDAO" %>
<%@ page import="com.stock.model.Product" %>
<%@ page import="java.util.List" %>
<%
    ProductDAO productDAO = new ProductDAO();
    List<Product> products = productDAO.getAllProducts();
    Double totalValue = productDAO.getTotalInventoryValue();
    int totalProducts = products.size();
%>
<!DOCTYPE html>
<html>
<head>
    <title>Dashboard - Stock Management</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <style>
        * {
            font-family: 'Poppins', sans-serif;
        }
        body {
            background-color: white;
            padding-top: 20px;
        }
        .dashboard-header {
            background: white;
            border: 2px solid black;
            color: black;
            padding: 30px;
            border-radius: 10px;
            margin-bottom: 30px;
            box-shadow: 5px 5px 0 black;
        }
        .stat-card {
            border: 2px solid black;
            border-radius: 10px;
            padding: 20px;
            margin-bottom: 20px;
            background: white;
            box-shadow: 3px 3px 0 black;
            transition: transform 0.2s;
        }
        .stat-card:hover {
            transform: translateY(-3px);
            box-shadow: 5px 5px 0 black;
        }
        .table-container {
            background: white;
            border: 2px solid black;
            border-radius: 10px;
            padding: 20px;
            box-shadow: 5px 5px 0 black;
        }
        .fas {
            color: black;
        }
        h1, h2, h3, h4, h5, h6 {
            color: black;
            font-weight: 600;
        }
        .btn {
            border: 2px solid black;
            font-weight: 500;
            border-radius: 5px;
        }
        .btn-light {
            background: white;
            color: black;
        }
        .btn-light:hover {
            background: black;
            color: white;
            border-color: black;
        }
        .btn-primary {
            background: black;
            color: white;
            border-color: black;
        }
        .btn-primary:hover {
            background: white;
            color: black;
            border-color: black;
        }
        .btn-warning {
            background: white;
            color: black;
            border-color: black;
        }
        .btn-warning:hover {
            background: black;
            color: white;
            border-color: black;
        }
        .btn-danger {
            background: white;
            color: black;
            border-color: black;
        }
        .btn-danger:hover {
            background: black;
            color: white;
            border-color: black;
        }
        .btn-info {
            background: white;
            color: black;
            border-color: black;
        }
        .btn-info:hover {
            background: black;
            color: white;
            border-color: black;
        }
        .alert {
            border: 2px solid black;
            border-radius: 5px;
        }
        .alert-success {
            background: white;
            color: black;
            border-color: black;
        }
        .alert-info {
            background: white;
            color: black;
            border-color: black;
        }
        .table {
            color: black;
        }
        .table-dark {
            background: black !important;
            color: white !important;
        }
        .table-dark th {
            border-color: black;
        }
        .table-hover tbody tr:hover {
            background-color: rgba(0, 0, 0, 0.05);
        }
        .badge {
            border: 1px solid black;
            font-weight: 500;
        }
        .bg-warning {
            background-color: white !important;
            color: black !important;
            border-color: black;
        }
        .bg-success {
            background-color: white !important;
            color: black !important;
            border-color: black;
        }
        .bg-primary {
            background-color: black !important;
            color: white !important;
            border-color: black;
        }
        .bg-info {
            background-color: white !important;
            color: black !important;
            border-color: black;
        }
        .text-warning {
            color: black !important;
            font-weight: 600;
        }
        .modal-content {
            border: 2px solid black;
            border-radius: 10px;
        }
        .modal-header {
            border-bottom: 2px solid black;
        }
        .modal-footer {
            border-top: 2px solid black;
        }
        .form-control {
            border: 1px solid black;
            color: black;
            background: white;
        }
        .form-control:focus {
            border-color: black;
            box-shadow: 0 0 0 0.2rem rgba(0, 0, 0, 0.25);
        }
        .btn-close {
            filter: invert(1);
        }
    </style>
</head>
<body>
    <div class="container">
        <!-- Header -->
        <div class="dashboard-header">
            <div class="row align-items-center">
                <div class="col-md-8">
                    <h1><i class="fas fa-warehouse"></i> Stock Management Dashboard</h1>
                    <p class="mb-0">Manage your inventory efficiently</p>
                </div>
                <div class="col-md-4 text-end">
                    <a href="index.jsp" class="btn btn-light">
                        <i class="fas fa-plus"></i> Add New Product
                    </a>
                </div>
            </div>
        </div>

        <!-- Success Message -->
        <% if (request.getParameter("success") != null) { %>
            <div class="alert alert-success alert-dismissible fade show" role="alert">
                <i class="fas fa-check-circle"></i> <%= request.getParameter("success") %>
                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
            </div>
        <% } %>

        <!-- Stats Cards -->
        <div class="row mb-4">
            <div class="col-md-3">
                <div class="stat-card">
                    <div class="d-flex justify-content-between align-items-center">
                        <div>
                            <h3><%= totalProducts %></h3>
                            <p class="mb-0">Total Products</p>
                        </div>
                        <i class="fas fa-boxes fa-3x"></i>
                    </div>
                </div>
            </div>

            <div class="col-md-3">
                <div class="stat-card bg-success">
                    <div class="d-flex justify-content-between align-items-center">
                        <div>
                            <h3><%= String.format("%.2f", totalValue != null ? totalValue : 0.0) %> FRW</h3>
                            <p class="mb-0">Total Value</p>
                        </div>
                        FRW
                    </div>
                </div>
            </div>

            <div class="col-md-3">
                <%
                    int lowStockCount = 0;
                    for (Product p : products) {
                        if (p.getQuantity() < 10) lowStockCount++;
                    }
                %>
                <div class="stat-card bg-warning">
                    <div class="d-flex justify-content-between align-items-center">
                        <div>
                            <h3><%= lowStockCount %></h3>
                            <p class="mb-0">Low Stock</p>
                        </div>
                        <i class="fas fa-exclamation-triangle fa-3x"></i>
                    </div>
                </div>
            </div>

            <div class="col-md-3">
                <div class="stat-card bg-info">
                    <div class="d-flex justify-content-between align-items-center">
                        <div>
                            <h3><%= totalProducts - lowStockCount %></h3>
                            <p class="mb-0">In Stock</p>
                        </div>
                        <i class="fas fa-check-circle fa-3x"></i>
                    </div>
                </div>
            </div>
        </div>

        <!-- Products Table -->
        <div class="table-container">
            <div class="d-flex justify-content-between align-items-center mb-3">
                <h3><i class="fas fa-list"></i> All Products</h3>
                <div>
                    <a href="index.jsp" class="btn btn-primary">
                        <i class="fas fa-plus"></i> Add New
                    </a>
                </div>
            </div>

            <% if (products.isEmpty()) { %>
                <div class="alert alert-info text-center">
                    <i class="fas fa-info-circle fa-2x mb-3"></i>
                    <h4>No Products Yet</h4>
                    <p>Start by adding your first product to the inventory.</p>
                    <a href="index.jsp" class="btn btn-primary">
                        <i class="fas fa-plus"></i> Add First Product
                    </a>
                </div>
            <% } else { %>
                <div class="table-responsive">
                    <table class="table table-hover">
                        <thead class="table-dark">
                            <tr>
                                <th>ID</th>
                                <th>Product Name</th>
                                <th>Description</th>
                                <th>Quantity</th>
                                <th>Price</th>
                                <th>Total Value</th>
                                <th>Actions</th>
                            </tr>
                        </thead>
                        <tbody>
                            <% for (Product product : products) {
                                boolean isLowStock = product.getQuantity() < 10;
                            %>
                                <tr>
                                    <td><strong>#<%= product.getId() %></strong></td>
                                    <td>
                                        <%= product.getName() %>
                                        <% if (isLowStock) { %>
                                            <span class="badge bg-warning ms-2">Low Stock</span>
                                        <% } %>
                                    </td>
                                    <td><%= product.getDescription() != null ? product.getDescription() : "-" %></td>
                                    <td>
                                        <span class="<%= isLowStock ? "text-warning fw-bold" : "" %>">
                                            <%= product.getQuantity() %>
                                        </span>
                                    </td>
                                    <td><%= String.format("%.2f", product.getPrice()) %> FRW</td>
                                    <td><%= String.format("%.2f", product.getTotalValue()) %> FRW</td>
                                    <td>
                                        <button class="btn btn-sm btn-warning"
                                                onclick="editProduct(<%= product.getId() %>,
                                                                     '<%= product.getName() %>',
                                                                     '<%= product.getDescription() != null ? product.getDescription().replace("'", "\\'") : "" %>',
                                                                     <%= product.getQuantity() %>,
                                                                     <%= product.getPrice() %>)">
                                            <i class="fas fa-edit"></i> Edit
                                        </button>
                                        <button class="btn btn-sm btn-danger"
                                                onclick="deleteProduct(<%= product.getId() %>, '<%= product.getName() %>')">
                                            <i class="fas fa-trash"></i> Delete
                                        </button>
                                    </td>
                                </tr>
                            <% } %>
                        </tbody>
                    </table>
                </div>
            <% } %>
        </div>
    </div>

    <!-- Edit Modal -->
    <div class="modal fade" id="editModal" tabindex="-1" aria-hidden="true">
        <div class="modal-dialog">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title">Edit Product</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                </div>
                <form action="update-product" method="post" id="editForm">
                    <input type="hidden" name="id" id="editProductId">
                    <div class="modal-body">
                        <div class="mb-3">
                            <label class="form-label">Product Name</label>
                            <input type="text" class="form-control" name="name" id="editName" required>
                        </div>
                        <div class="mb-3">
                            <label class="form-label">Description</label>
                            <textarea class="form-control" name="description" id="editDescription" rows="3"></textarea>
                        </div>
                        <div class="mb-3">
                            <label class="form-label">Quantity</label>
                            <input type="number" class="form-control" name="quantity" id="editQuantity" min="0" required>
                        </div>
                        <div class="mb-3">
                            <label class="form-label">Price</label>
                            <input type="number" class="form-control" name="price" id="editPrice" step="0.01" min="0" required>
                        </div>
                    </div>
                    <div class="modal-footer">
                        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancel</button>
                        <button type="submit" class="btn btn-primary">Save Changes</button>
                    </div>
                </form>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <script src="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/js/all.min.js"></script>

    <script>
        function editProduct(id, name, description, quantity, price) {
            document.getElementById('editProductId').value = id;
            document.getElementById('editName').value = name;
            document.getElementById('editDescription').value = description || '';
            document.getElementById('editQuantity').value = quantity;
            document.getElementById('editPrice').value = price;

            const editModal = new bootstrap.Modal(document.getElementById('editModal'));
            editModal.show();
        }

        function deleteProduct(id, name) {
            if (confirm('Are you sure you want to delete "' + name + '"?')) {
                window.location.href = 'delete-product?id=' + id;
            }
        }

        // Auto-dismiss alerts after 5 seconds
        setTimeout(() => {
            const alerts = document.querySelectorAll('.alert');
            alerts.forEach(alert => {
                const bsAlert = new bootstrap.Alert(alert);
                bsAlert.close();
            });
        }, 5000);
    </script>
</body>
</html>