<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Add Product - Stock Management</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <style>
        * {
            font-family: 'Poppins', sans-serif;
        }
        body {
            background-color: white;
            min-height: 100vh;
            display: flex;
            align-items: center;
            padding: 20px;
        }
        .form-container {
            background: white;
            border: 2px solid black;
            border-radius: 10px;
            padding: 40px;
            width: 100%;
            max-width: 800px;
            margin: auto;
            box-shadow: 5px 5px 0 black;
        }
        .form-header {
            text-align: center;
            margin-bottom: 30px;
        }
        .form-header h2 {
            color: black;
            margin-bottom: 10px;
            font-weight: 600;
        }
        .form-header p {
            color: black;
            opacity: 0.7;
        }
        .form-label {
            color: black;
            font-weight: 500;
        }
        .form-control, .input-group-text {
            border: 1px solid black;
            color: black;
            background: white;
        }
        .form-control:focus {
            border-color: black;
            box-shadow: 0 0 0 0.2rem rgba(0, 0, 0, 0.25);
        }
        .btn {
            border: 2px solid black;
            font-weight: 500;
            border-radius: 5px;
        }
        .btn-secondary {
            background: white;
            color: black;
        }
        .btn-secondary:hover {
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
        .alert {
            border: 2px solid black;
            border-radius: 5px;
        }
        .alert-success {
            background: white;
            color: black;
            border-color: black;
        }
        .alert-danger {
            background: white;
            color: black;
            border-color: black;
        }
        .btn-close {
            filter: invert(1);
        }
        .fas {
            color: black;
        }
        .text-decoration-none {
            color: black;
            text-decoration: underline;
        }
        .text-decoration-none:hover {
            color: black;
            text-decoration: none;
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="form-container">
            <div class="form-header">
                <h2><i class="fas fa-warehouse"></i> Stock Management System</h2>
                <p class="text-muted">Add your first product to get started</p>
            </div>

            <!-- Success/Error Messages -->
            <% if (request.getParameter("success") != null) { %>
                <div class="alert alert-success alert-dismissible fade show" role="alert">
                    <i class="fas fa-check-circle"></i> <%= request.getParameter("success") %>
                    <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                </div>
            <% } %>

            <% if (request.getParameter("error") != null) { %>
                <div class="alert alert-danger alert-dismissible fade show" role="alert">
                    <i class="fas fa-exclamation-circle"></i> <%= request.getParameter("error") %>
                    <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                </div>
            <% } %>

            <!-- Product Form -->
            <form action="add-product" method="post">
                <div class="row">
                    <div class="col-md-6 mb-3">
                        <label for="name" class="form-label">
                            <i class="fas fa-box"></i> Product Name *
                        </label>
                        <input type="text" class="form-control" id="name" name="name"
                               placeholder="Enter product name" required>
                    </div>

                    <div class="col-md-6 mb-3">
                        <label for="quantity" class="form-label">
                            <i class="fas fa-cubes"></i> Quantity *
                        </label>
                        <input type="number" class="form-control" id="quantity" name="quantity"
                               placeholder="Enter quantity" min="0" required>
                    </div>
                </div>

                <div class="mb-3">
                    <label for="description" class="form-label">
                        <i class="fas fa-file-alt"></i> Description
                    </label>
                    <textarea class="form-control" id="description" name="description"
                              rows="3" placeholder="Enter product description"></textarea>
                </div>

                <div class="row">
                    <div class="col-md-6 mb-3">
                        <label for="price" class="form-label">
                            <i class="fas fa-tag"></i> Price *
                        </label>
                        <div class="input-group">
                            <span class="input-group-text">FRW</span>
                            <input type="number" class="form-control" id="price" name="price"
                                   placeholder="0.00" step="0.01" min="0" required>
                        </div>
                    </div>
                </div>

                <div class="d-grid gap-2 d-md-flex justify-content-md-end mt-4">
                    <button type="reset" class="btn btn-secondary me-md-2">
                        <i class="fas fa-redo"></i> Clear
                    </button>
                    <button type="submit" class="btn btn-primary">
                        <i class="fas fa-save"></i> Save Product
                    </button>
                </div>
            </form>

            <!-- View Existing Products Link -->
            <div class="text-center mt-4">
                <p class="mb-0">
                    <a href="dashboard.jsp" class="text-decoration-none">
                        <i class="fas fa-tachometer-alt"></i> Go directly to Dashboard
                    </a>
                </p>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <script src="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/js/all.min.js"></script>
</body>
</html>