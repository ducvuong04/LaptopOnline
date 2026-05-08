<?php
// Đảm bảo session được khởi tạo đầu tiên
session_start();

// Kiểm tra nếu session tồn tại và người dùng đã đăng nhập
if (isset($_SESSION['id'])) {
    // Xóa tất cả các session liên quan đến người dùng
    unset($_SESSION['id']);
    unset($_SESSION['name']);
    unset($_SESSION['email']);
    unset($_SESSION['phone']);
    unset($_SESSION['address']);
    unset($_SESSION['role_id']);
    unset($_SESSION['success']);  // Nếu có thông báo thành công
    unset($_SESSION['error']);    // Nếu có thông báo lỗi
}

// Chuyển hướng người dùng về trang đăng nhập
function rdr_url($url) {
    header("Location: $url"); // Thực hiện chuyển hướng
    exit(); // Dừng việc thực thi mã sau khi chuyển hướng
}

// Chuyển hướng về trang login
rdr_url('index.php');
?>
