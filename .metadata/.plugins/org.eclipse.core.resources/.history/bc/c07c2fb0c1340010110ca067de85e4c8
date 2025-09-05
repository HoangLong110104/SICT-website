<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Quản lý Người dùng</title>
    <link rel="stylesheet" href="https://fonts.googleapis.com/css?family=Roboto|Varela+Round">
    <link rel="stylesheet" href="https://fonts.googleapis.com/icon?family=Material+Icons">
    <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/font-awesome/4.7.0/css/font-awesome.min.css">
    <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/3.3.7/css/bootstrap.min.css">
    <script src="https://ajax.googleapis.com/ajax/libs/jquery/1.12.4/jquery.min.js"></script>
    <script src="https://maxcdn.bootstrapcdn.com/bootstrap/3.3.7/js/bootstrap.min.js"></script>
    <style>
        body {
            font-family: 'Roboto', sans-serif;
        }
        .table-wrapper {
            background: #fff;
            padding: 20px;
            margin: 30px 0;
            border-radius: 8px;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
        }
        .table-title {
            background: #007bff;
            color: #fff;
            padding: 16px 30px;
            border-radius: 8px 8px 0 0;
        }
        .table-title h2 {
            margin: 0;
            font-size: 24px;
        }
        table.table {
            border-collapse: separate;
            border-spacing: 0 10px;
        }
        table.table tr th, table.table tr td {
            border: none;
            padding: 16px;
            background: #ffffff;
            border-radius: 6px;
            box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
        }
        .btn {
            border-radius: 6px;
            transition: transform 0.2s;
        }
        .btn:hover {
            transform: scale(1.05);
        }
        .modal .modal-content {
            background: #fefefe;
            box-shadow: 0 4px 10px rgba(0, 0, 0, 0.2);
        }
        .modal-header h4 {
            font-size: 1.5rem;
        }
        .modal-footer .btn {
            padding: 8px 16px;
        }
        .pagination .page-link {
            color: #007bff;
            border-radius: 50%;
            padding: 6px 12px;
        }
        .pagination .page-link:hover {
            background: #007bff;
            color: #fff;
        }
        .table-striped.table-hover tbody tr:hover {
            background: rgba(0, 123, 255, 0.1);
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="table-wrapper">
            <div class="table-title">
                <div class="row">
                    <div class="col-sm-6">
                        <h2>Quản lý <b>Người dùng</b></h2>
                    </div>
                </div>
                <div class="row">
                    <div class="col-sm-6" style="margin-top: 10px">
                        <input type="text" id="searchBar" class="form-control" placeholder="Tìm kiếm người dùng...">
                    </div>
                </div>
            </div>
            <c:if test="${not empty error}">
                <div class="alert alert-danger">${error}</div>
            </c:if>
            <table class="table table-striped table-hover">
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Tên đăng nhập</th>
                        <th>Mật khẩu</th>
                        <th>Họ tên</th>
                        <th>Email</th>
                        <th>Ngày đăng ký</th>
                        <th>Tính năng</th>
                    </tr>
                </thead>
                <tbody id="userTableBody">
                    <c:if test="${empty listU}">
                        <tr>
                            <td colspan="7">Không tìm thấy người dùng.</td>
                        </tr>
                    </c:if>
                    <c:forEach items="${listU}" var="u">
                        <tr>
                            <td>${u.userID}</td>
                            <td>${not empty u.username ? u.username : 'N/A'}</td>
                            <td>${not empty u.passwordHash ? u.passwordHash : 'N/A'}</td>
                            <td>${not empty u.fullName ? u.fullName : 'N/A'}</td>
                            <td>${not empty u.email ? u.email : 'N/A'}</td>
                            <td>${not empty u.ngayDangKy ? u.ngayDangKy : 'N/A'}</td>
                            <td>
                                <a href="#editUserModal" class="edit" data-toggle="modal"
                                   data-id="${u.userID}"
                                   data-username="${not empty u.username ? u.username : ''}"
                                   data-password="${not empty u.passwordHash ? u.passwordHash : ''}"
                                   data-fullname="${not empty u.fullName ? u.fullName : ''}"
                                   data-email="${not empty u.email ? u.email : ''}"
                                   data-ngaydangky="${not empty u.ngayDangKy ? u.ngayDangKy : ''}">
                                    <i class="material-icons" data-toggle="tooltip" title="Sửa"></i>
                                </a>
                            </td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </div>
    </div>

    <!-- Edit User Modal -->
    <div id="editUserModal" class="modal fade">
        <div class="modal-dialog">
            <div class="modal-content">
                <form action="manageuseredit" method="post">
                    <div class="modal-header">
                        <h4 class="modal-title">Chỉnh sửa Người dùng</h4>
                        <button type="button" class="close" data-dismiss="modal" aria-hidden="true">×</button>
                    </div>
                    <div class="modal-body">
                        <c:if test="${not empty error}">
                            <div class="alert alert-danger">${error}</div>
                        </c:if>
                        <input type="hidden" name="id">
                        <div class="form-group">
                            <label>Tên đăng nhập</label>
                            <input type="text" name="username" class="form-control" required>
                        </div>
                        <div class="form-group">
                            <label>Mật khẩu</label>
                            <input type="text" name="password" class="form-control" required>
                        </div>
                        <div class="form-group">
                            <label>Họ tên</label>
                            <input type="text" name="fullName" class="form-control" required>
                        </div>
                        <div class="form-group">
                            <label>Email</label>
                            <input type="email" name="email" class="form-control" required>
                        </div>
                        <div class="form-group">
                            <label>Ngày đăng ký</label>
                            <input type="datetime-local" name="ngayDangKy" class="form-control" required>
                        </div>
                    </div>
                    <div class="modal-footer">
                        <input type="button" class="btn btn-default" data-dismiss="modal" value="Hủy">
                        <input type="submit" class="btn btn-info" value="Lưu">
                    </div>
                </form>
            </div>
        </div>
    </div>

    <script>
        $(document).ready(function () {
            $('.edit').on('click', function () {
                const id = $(this).data('id');
                const username = $(this).data('username');
                const password = $(this).data('password');
                const fullName = $(this).data('fullname');
                const email = $(this).data('email');
                const ngayDangKy = $(this).data('ngaydangky');

                $('#editUserModal input[name="id"]').val(id);
                $('#editUserModal input[name="username"]').val(username || '');
                $('#editUserModal input[name="password"]').val(password || '');
                $('#editUserModal input[name="fullName"]').val(fullName || '');
                $('#editUserModal input[name="email"]').val(email || '');
                $('#editUserModal input[name="ngayDangKy"]').val(ngayDangKy ? new Date(ngayDangKy).toISOString().slice(0, 16) : '');
            });

            $('#searchBar').on('keyup', function () {
                const value = $(this).val().toLowerCase();
                $('#userTableBody tr').filter(function () {
                    $(this).toggle($(this).text().toLowerCase().indexOf(value) > -1);
                });
            });
        });
    </script>
</body>
</html>