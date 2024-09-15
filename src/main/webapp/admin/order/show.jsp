<%@ page import="java.util.List" %>
<%@ page import="model.bean.admin.OrderBean" %>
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
          <div class="mt-5">
                                <div class="row">
                                    <div class="col-12 mx-auto">
                                        <div class="d-flex justify-content-between">
                                            <h3>Table Order</h3>
                                            <a href="/ShopGiay/dashboard/order/create" class="btn btn-primary">Create a order</a>
                                        </div>

                                        <hr />
                                        <table class=" table table-bordered table-hover">
									        <thead>
									            <tr>
									                <th>ID</th>
									                <th>Name Customer</th>
									                <th>Address</th>
									                <th>Total</th>
									                <th>Status</th>
									                <th>Date Create</th>
									                <th>Action</th>
									            </tr>
									        </thead>
									        <tbody>
									            <%
									                List<OrderBean> Orders = (List<OrderBean>) request.getAttribute("orders");
									                if (Orders != null) {
									                    for (OrderBean Order : Orders) {
									            %>
									                <tr>
									                    <td><%= Order.getIdBill() %></td>
									                    <td><%= Order.getName() %></td>
									                    <td><%= Order.getAddress() %></td>
									                    <td><%= Order.getTotal() %></td>
									                    <td><%= Order.getStatus() %></td>
									                    <td><%= Order.getCreatedAt() %></td>
									                    <td>
									                        <a href="order/detail/<%= Order.getIdBill() %>"class="btn btn-success">View</a>
									                        <a href="order/updatestatus/<%= Order.getIdBill() %>" class="btn btn-warning  mx-2">Update Status</a>
									                    </td>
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

