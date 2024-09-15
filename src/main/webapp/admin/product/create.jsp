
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
                                <h1 class="mt-4">Manage Product</h1>
                                <ol class="breadcrumb mb-4">
						            <li class="breadcrumb-item"><a href="/ShopGiay/dashboard">Dashboard</a></li>
						            <li class="breadcrumb-item"><a href="/ShopGiay/dashboard/product">Product</a></li>
						            <li class="breadcrumb-item active">Create Product</li>
						        </ol>
                                <div class="mt-5">
                                    <div class="row">
                                        <div class="col-md-6 col-12 mx-auto">
                                            <h3>Create a product</h3>
                                            <hr />
                                            <form method="POST" action="/ShopGiay/dashboard/product/create"enctype="multipart/form-data">
										    <div class="mb-3">
										        <label for="username" class="form-label">Name</label>
										        <input type="text" class="form-control" id="username" name="name" required>
										    </div>
										    
										    <div class="mb-3">
										        <label for="role" class="form-label"></label>
										        <select class="form-control" id="role" name="id_category" required>
										            
										            <option value="">Select Category</option>
										            <option value="1">1</option>
										            <option value="2">2</option>
										        </select>
										    </div>
										    <div class="mb-3">
										        <label for="username" class="form-label">Describe</label>
										        <input type="text" class="form-control" id="username" name="describe" required>
										    </div>
										    <div class="mb-3">
									            <label for="image">Add Image</label>
									            <input type="file" id="image" name="image" accept="image/*" required>
									        </div>
										    <div class="mb-3">
										        <label for="username" class="form-label">Price</label>
										        <input type="text" class="form-control" id="username" name="price" required>
										    </div>
										    <button type="submit" class="btn btn-primary">Add Product</button>
											</form>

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

