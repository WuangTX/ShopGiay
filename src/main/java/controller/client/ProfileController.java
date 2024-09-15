package controller.client;

import java.io.IOException;
import java.util.List;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import model.bean.client.UserDetail;
import model.bo.client.UserDetailBO;

@WebServlet("/profile")
public class ProfileController extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
      
        UserDetailBO userDetailBO = new UserDetailBO();

        HttpSession session = request.getSession();
        Integer idUser = (Integer) session.getAttribute("id_user");

        if (idUser != null) {
            // Lấy thông tin chi tiết người dùng từ BO
            List<UserDetail> userDetails = userDetailBO.getUserDetailsById(idUser);
            request.setAttribute("userDetails", userDetails);
        } else {
            // Chuyển hướng về trang đăng nhập nếu chưa đăng nhập
            response.sendRedirect(request.getContextPath() +"/login.jsp");
            return;
        }

        // 3. Chuyển tiếp request tới file JSP để hiển thị checkout
        RequestDispatcher dispatcher = request.getRequestDispatcher("client/profile.jsp");
        dispatcher.forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            HttpSession session = request.getSession();
            Integer idUser = (Integer) session.getAttribute("id_user");

            if (idUser != null) {
                // Lấy thông tin từ form
                String firstName = request.getParameter("firstName");
                String lastName = request.getParameter("lastName");
                String address = request.getParameter("address");
                String stmobile = request.getParameter("mobile");
                String email = request.getParameter("emailAddress");

                int mobile = Integer.parseInt(stmobile);

                UserDetail userDetail = new UserDetail();
                userDetail.setIdUser(idUser);
                userDetail.setFirstName(firstName);
                userDetail.setLastName(lastName);
                userDetail.setAdress(address);
                userDetail.setMobile(mobile);
                userDetail.setEmailAddress(email);
                
                System.out.println(userDetail);

                UserDetailBO userDetailBO = new UserDetailBO();

                // Kiểm tra kết quả cập nhật
                boolean isUpdated = userDetailBO.updateUserProfile(userDetail);

                if (isUpdated) {
                    // Cập nhật thành công
                    request.setAttribute("message", "Cập nhật thông tin thành công!");
                } else {
                    // Cập nhật thất bại
                    request.setAttribute("message", "Cập nhật thông tin thất bại. Vui lòng thử lại!");
                }

                // Lấy lại thông tin chi tiết sau khi cập nhật
                List<UserDetail> userDetails = userDetailBO.getUserDetailsById(idUser);
                request.setAttribute("userDetails", userDetails);

                // Chuyển tiếp đến profile.jsp
                RequestDispatcher dispatcher = request.getRequestDispatcher("client/profile.jsp");
                dispatcher.forward(request, response);
            } else {
                // Người dùng chưa đăng nhập
                response.sendRedirect(request.getContextPath() + "/login.jsp");
            }
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("message", "Đã xảy ra lỗi trong quá trình cập nhật!");
            RequestDispatcher dispatcher = request.getRequestDispatcher("client/profile.jsp");
            dispatcher.forward(request, response);
        }
    }

}
