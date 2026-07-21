<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Customer List</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">

    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css"
          rel="stylesheet">
</head>

<body class="bg-light">

<!-- Navbar -->
<nav class="navbar navbar-dark bg-primary shadow">
    <div class="container">
        <span class="navbar-brand fw-bold">
            <i class="bi bi-people-fill"></i> CRM Management System
        </span>
    </div>
</nav>

<div class="container mt-5">

    <div class="d-flex justify-content-between align-items-center mb-4">
        <h2 class="fw-bold">Customer List</h2>

        <a href="showForm" class="btn btn-success">
            <i class="bi bi-person-plus-fill"></i> Add Customer
        </a>
    </div>

    <div class="card shadow">
        <div class="card-body">

            <table class="table table-bordered table-hover table-striped align-middle">

                <thead class="table-dark">
                <tr>
                    <th>ID</th>
                    <th>Full Name</th>
                    <th>Phone Number</th>
                    <th>Email</th>
                    <th width="180">Action</th>
                </tr>
                </thead>

                <tbody>

                <c:forEach var="customer" items="${customers}">
                    <tr>

                        <td>${customer.id}</td>
                        <td>${customer.fullName}</td>
                        <td>${customer.phoneNumber}</td>
                        <td>${customer.email}</td>

                        <td>

                            <a href="showFormForUpdate?id=${customer.id}"
                               class="btn btn-warning btn-sm">

                                <i class="bi bi-pencil-square"></i> Edit

                            </a>

				         <a href="delete?id=${customer.id}"
				   class="btn btn-danger btn-sm"
				   onclick="return confirm('Are you sure you want to delete this customer?')">
				
				    <i class="bi bi-trash"></i> Delete
				
				</a>

                        </td>

                    </tr>
                </c:forEach>

                </tbody>

            </table>

        </div>
    </div>

</div>

</body>
</html>