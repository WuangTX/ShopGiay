<%@ page import="java.util.List" %>
<%@ page import="model.bean.admin.OrderDetailBean" %>
<html lang="en">
  <head>
    <!-- Required meta tags -->
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no">
    <title>Dashboard Admin</title>
    <!-- plugins:css -->
    <link rel="stylesheet" href="${pageContext.request.contextPath}/admin/assets/vendors/mdi/css/materialdesignicons.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/admin/assets/vendors/ti-icons/css/themify-icons.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/admin/assets/vendors/css/vendor.bundle.base.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/admin/assets/vendors/font-awesome/css/font-awesome.min.css">
    <!-- endinject -->
    <!-- Plugin css for this page -->
    <link rel="stylesheet" href="${pageContext.request.contextPath}/admin/assets/vendors/font-awesome/css/font-awesome.min.css" />
    <link rel="stylesheet" href="${pageContext.request.contextPath}/admin/assets/vendors/bootstrap-datepicker/bootstrap-datepicker.min.css">
    <!-- End plugin css for this page -->
    <!-- inject:css -->
    <!-- endinject -->
    <!-- Layout styles -->
    <link rel="stylesheet" href="${pageContext.request.contextPath}/admin/assets/css/style.css">
    <!-- End layout styles -->
    <link rel="shortcut icon" href="${pageContext.request.contextPath}/admin/assets/images/favicon.png" />
  </head>
  <body>
      <!-- partial:partials/_navbar.html -->
       <jsp:include page="../layout/header.jsp" />
      <!-- partial -->
      
      <div class="container-fluid page-body-wrapper">
        <!-- partial:partials/_sidebar.html -->
         <jsp:include page="../layout/sidebar.jsp" />
        <!-- partial -->
        
       
        <div class="main-panel">
          <!-- content-wrapper ends -->
          <main>
    <div class="container-fluid px-4">
        <!-- Page Header -->
        
        <ol class="breadcrumb mb-4">
            <li class="breadcrumb-item"><a href="/ShopGiay/dashboard">Dashboard</a></li>
            <li class="breadcrumb-item"><a href="/ShopGiay/dashboard/order">Order</a></li>
            <li class="breadcrumb-item active">Order Detail</li>
        </ol>
        <!-- Order Details -->
        <div class="mt-5">
            <div class="row">
                <div class="col-md-8 col-12 mx-auto">
                    <!-- Order Info -->
                    <h2 class="fw-bold text-secondary mb-3">Order Detail</h2>
                    <hr>
                    <table class="table table-bordered table-hover">
                        <tr>
                            <th class="bg-light">Name Customer</th>
                            <td>${order.name}</td>
                        </tr>
                        <tr>
                            <th class="bg-light">Address</th>
                            <td>${order.address}</td>
                        </tr>
                        <tr>
                            <th class="bg-light">Phone Number</th>
                            <td>${order.mobile}</td>
                        </tr>
                        <tr>
                            <th class="bg-light">Email</th>
                            <td>${order.email}</td>
                        </tr>
                        <tr>
                            <th class="bg-light">Status</th>
                            <td>${order.status}</td>
                        </tr>
                        <tr>
                            <th class="bg-light">Total</th>
                            <td>${order.total}</td>
                        </tr>
                    </table>

                    <!-- Product List -->
                    <h3 class="fw-bold text-secondary mt-4 mb-3">Products in Order</h3>
                    <table class="table table-striped table-hover table-bordered">
                        <thead class="table-dark text-white">
                            <tr>
                                <th>Name</th>
                                <th>Quantity</th>
                                <th>Price</th>
                                <th>Total</th>
                            </tr>
                        </thead>
                        <tbody>
                            <%
                                List<OrderDetailBean> OrderDetails = (List<OrderDetailBean>) request.getAttribute("orderDetails");
                                if (OrderDetails != null) {
                                    for (OrderDetailBean Order : OrderDetails) {
                            %>
                            <tr>
                                <td><%= Order.getNameproduct() %></td>
                                <td><%= Order.getQuantity() %></td>
                                <td><%= Order.getPrice() %></td>
                                <td><%= Order.getTotal() %></td>
                            </tr>
                            <%
                                    }
                                }
                            %>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>
    </div>
</main>

          <!-- partial:partials/_footer.html -->
          <jsp:include page="../layout/footer.jsp" />
          <!-- partial -->
        </div>
        <!-- main-panel ends -->
      </div>
      <!-- page-body-wrapper ends -->
    </div>
    <!-- container-scroller -->
    <!-- plugins:js -->
    <script src="${pageContext.request.contextPath}/admin/assets/vendors/js/vendor.bundle.base.js"></script>
    <!-- endinject -->
    <!-- Plugin js for this page -->
    <script src="${pageContext.request.contextPath}/admin/assets/vendors/chart.js/chart.umd.js"></script>
    <script src="${pageContext.request.contextPath}/admin/assets/vendors/bootstrap-datepicker/bootstrap-datepicker.min.js"></script>
    <!-- End plugin js for this page -->
    <!-- inject:js -->
    <script src="${pageContext.request.contextPath}/admin/assets/js/off-canvas.js"></script>
    <script src="${pageContext.request.contextPath}/admin/assets/js/misc.js"></script>
    <script src="${pageContext.request.contextPath}/admin/assets/js/settings.js"></script>
    <script src="${pageContext.request.contextPath}/admin/assets/js/todolist.js"></script>
    <script src="${pageContext.request.contextPath}/admin/assets/js/jquery.cookie.js"></script>
    <!-- endinject -->
    <!-- Custom js for this page -->
    <script src="${pageContext.request.contextPath}/admin/assets/js/dashboard.js"></script>
    <!-- End custom js for this page -->
  </body>
</html>

