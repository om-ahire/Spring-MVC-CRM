<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%>

<!DOCTYPE html>
<html>

<head>
    <meta charset="UTF-8">
    <title>Customer Form</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">

    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css"
          rel="stylesheet">
</head>

<body class="bg-light">

<nav class="navbar navbar-dark bg-primary shadow">
    <div class="container">
        <span class="navbar-brand fw-bold">
            <i class="bi bi-people-fill"></i> CRM Management System
        </span>
    </div>
</nav>

<div class="container mt-5">

    <div class="row justify-content-center">

        <div class="col-md-6">

            <div class="card shadow">

                <div class="card-header bg-primary text-white">

                    <h3 class="mb-0">
                        <i class="bi bi-person-plus-fill"></i>
                        Customer Details
                    </h3>

                </div>

                <div class="card-body">

                    <form:form action="saveCustomer"
                               modelAttribute="customer"
                               method="POST">

                        <form:hidden path="id"/>

                        <div class="mb-3">
                            <label class="form-label">Full Name</label>
                            <form:input path="fullName" cssClass="form-control"/>
                        </div>

                        <div class="mb-3">
                            <label class="form-label">Phone Number</label>
                            <form:input path="phoneNumber" cssClass="form-control"/>
                        </div>

                        <div class="mb-3">
                            <label class="form-label">Email</label>
                            <form:input path="email" cssClass="form-control"/>
                        </div>

                        <div class="d-flex justify-content-between">

                            <a href="list" class="btn btn-secondary">
                                <i class="bi bi-arrow-left"></i> Back
                            </a>

                            <button class="btn btn-success">
                                <i class="bi bi-check-circle-fill"></i>
                                Save Customer
                            </button>

                        </div>

                    </form:form>

                </div>

            </div>

        </div>

    </div>

</div>

</body>
</html>