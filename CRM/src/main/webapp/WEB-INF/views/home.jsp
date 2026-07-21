<%@ page contentType="text/html;charset=UTF-8" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>CRM Dashboard</title>

    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">

    <!-- Bootstrap Icons -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css"
          rel="stylesheet">
</head>

<body class="bg-light">

<!-- Navbar -->
<nav class="navbar navbar-expand-lg navbar-dark bg-primary shadow">
    <div class="container">
        <a class="navbar-brand fw-bold" href="#">
            <i class="bi bi-people-fill"></i> CRM Management System
        </a>
    </div>
</nav>

<!-- Dashboard -->
<div class="container mt-5">

    <div class="text-center mb-5">
        <h1 class="fw-bold text-primary">Welcome to CRM Dashboard</h1>
        <p class="text-muted">
            Customer Relationship Management using Spring MVC, Hibernate & MySQL
        </p>
    </div>

    <div class="row g-4">

        <!-- Total Customers -->
        <div class="col-md-4">
            <div class="card shadow border-0 text-center h-100">
                <div class="card-body">
                    <i class="bi bi-people-fill display-3 text-primary"></i>

                    <h2 class="mt-3 fw-bold">
                        ${totalCustomers}
                    </h2>

                    <h5 class="text-muted">
                        Total Customers
                    </h5>
                </div>
            </div>
        </div>

        <!-- Add Customer -->
        <div class="col-md-4">
            <div class="card shadow border-0 text-center h-100">
                <div class="card-body">
                    <i class="bi bi-person-plus-fill display-3 text-success"></i>

                    <h4 class="mt-3">Add Customer</h4>

                    <p class="text-muted">
                        Create a new customer record.
                    </p>

                    <a href="${pageContext.request.contextPath}/customer/showForm"
                       class="btn btn-success">
                        <i class="bi bi-plus-circle"></i> Add Customer
                    </a>
                </div>
            </div>
        </div>

        <!-- Customer List -->
        <div class="col-md-4">
            <div class="card shadow border-0 text-center h-100">
                <div class="card-body">
                    <i class="bi bi-card-list display-3 text-dark"></i>

                    <h4 class="mt-3">Customer List</h4>

                    <p class="text-muted">
                        View and manage all customers.
                    </p>

                    <a href="${pageContext.request.contextPath}/customer/list"
                       class="btn btn-primary">
                        <i class="bi bi-eye-fill"></i> View Customers
                    </a>
                </div>
            </div>
        </div>

    </div>

</div>

<!-- Footer -->
<footer class="text-center mt-5 mb-3 text-muted">
    <hr>
    <p>© 2026 CRM Management System | Developed by <strong>Om Ahire</strong></p>
</footer>

</body>
</html>