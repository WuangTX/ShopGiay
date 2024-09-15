<%@ page import="java.util.List" %>
<%@ page import="model.bean.admin.ProductBean" %>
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
                                            <h3>Table Product</h3>
                                            <a href="/ShopGiay/dashboard/product/create" class="btn btn-primary">Create a product</a>
                                        </div>

                                        <hr />
                                        <table class=" table table-bordered table-hover">
                                        <thead>
									    <tr>
									        <th>ID</th>
									        <th>Name</th>
									        <th>Category</th>
									        <th>Describe</th>
									        <th>Image</th>
									        <th>Price</th>
									        <th>Action</th>
									    </tr>
						                </thead>
						                <tbody>
									    <%
									                List<ProductBean> Products = (List<ProductBean>) request.getAttribute("products");
									                if (Products != null) {
									                    for (ProductBean Product : Products) {
									            %>
									        <tr>
									            <td><%= Product.getId() %></td>
									            <td><%= Product.getName() %></td>
									            <td><%= Product.getId_category() %></td>
									            <td><%= Product.getDescribe() %></td>
									            <td><img src="<%= Product.getImage() %>" width="50px" /></td>	
									            <td><%= Product.getPrice() %></td>
									            <td>
									                <a href="product/update/<%= Product.getId() %>" class="btn btn-success">Update</a>
									                <a href="product/delete/<%= Product.getId() %>"class="btn btn-danger">Delete</a>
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

