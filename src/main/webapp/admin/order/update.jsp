<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html lang="en">
  <head>
    <!-- Required meta tags -->
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no">
    <title>Dashboard Admin</title>
    <!-- Plugins:css -->
    <link rel="stylesheet" href="${pageContext.request.contextPath}/admin/assets/vendors/mdi/css/materialdesignicons.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/admin/assets/vendors/ti-icons/css/themify-icons.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/admin/assets/vendors/css/vendor.bundle.base.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/admin/assets/vendors/font-awesome/css/font-awesome.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/admin/assets/vendors/bootstrap-datepicker/bootstrap-datepicker.min.css">
    <!-- Layout styles -->
    <link rel="stylesheet" href="${pageContext.request.contextPath}/admin/assets/css/style.css">
    <link rel="shortcut icon" href="${pageContext.request.contextPath}/admin/assets/images/favicon.png" />
  </head>
  <body>
    <!-- partial:partials/_navbar.html -->
    <jsp:include page="../layout/header.jsp" />
    <div class="container-fluid page-body-wrapper">
      <!-- partial:partials/_sidebar.html -->
      <jsp:include page="../layout/sidebar.jsp" />
      <!-- Main Panel -->
      <div class="main-panel">
        <main>
          <div class="container-fluid px-4">
            <h1 class="mt-4">Manage Product</h1>
         <ol class="breadcrumb mb-4">
            <li class="breadcrumb-item"><a href="/ShopGiay/dashboard">Dashboard</a></li>
            <li class="breadcrumb-item"><a href="/ShopGiay/dashboard/order">Order</a></li>
            <li class="breadcrumb-item active">Update Order Status</li>
        </ol>
            <div class="mt-5">
              <div class="row">
                <div class="col-md-6 col-12 mx-auto">
                  <h2>Update Order Status</h2>
                  <form action="/ShopGiay/dashboard/order/updatestatus/${status.idBill}" method="post">
                    <!-- Hidden input for Order ID -->
                    <input class="form-control" type="hidden" name="orderId" value="${status.idBill}">

                    <!-- Current Status Display -->
                    <label class="form-label" for="currentStatus">Current Status: ${status.status}</label>
                    <br>

                    <!-- New Status Selection -->
                    <label class="form-label" for="status">New Status</label>
                    <select  id="status" name="status" class="form-select" required>
                      <option value="pending" ${status.status == 'pending' ? 'selected' : ''}>Pending</option>
					<option value="shipped" ${status.status == 'shipped' ? 'selected' : ''}>Shipped</option>
					<option value="delivered" ${status.status == 'delivered' ? 'selected' : ''}>Delivered</option>
					<option value="canceled" ${status.status == 'canceled' ? 'selected' : ''}>Canceled</option>

                    </select>
                    <br><br>
                    
                    <!-- Submit Button -->
                    <input type="submit" value="Update Status" class="btn btn-warning">
                  </form>
                </div>
              </div>
            </div>
          </div>
        </main>
        <!-- partial:partials/_footer.html -->
        <jsp:include page="../layout/footer.jsp" />
      </div>
    </div>
    <!-- Plugins:js -->
    <script src="${pageContext.request.contextPath}/admin/assets/vendors/js/vendor.bundle.base.js"></script>
    <script src="${pageContext.request.contextPath}/admin/assets/vendors/bootstrap-datepicker/bootstrap-datepicker.min.js"></script>
    <script src="${pageContext.request.contextPath}/admin/assets/js/off-canvas.js"></script>
    <script src="${pageContext.request.contextPath}/admin/assets/js/misc.js"></script>
    <script src="${pageContext.request.contextPath}/admin/assets/js/dashboard.js"></script>
  </body>
</html>
