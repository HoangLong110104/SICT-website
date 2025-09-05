<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Quản lý thể loại tin</title>
    <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/3.3.7/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://fonts.googleapis.com/icon?family=Material+Icons">
    <script src="https://ajax.googleapis.com/ajax/libs/jquery/1.12.4/jquery.min.js"></script>
    <script src="https://maxcdn.bootstrapcdn.com/bootstrap/3.3.7/js/bootstrap.min.js"></script>
    <style>
        .table-wrapper {
            margin: 30px auto;
            background: #fff;
            padding: 20px;
            border-radius: 10px;
            box-shadow: 0 0 10px rgba(0,0,0,0.1);
        }
        .table-title {
            padding: 15px;
            background: #007bff;
            color: white;
            border-radius: 10px 10px 0 0;
            margin: -20px -20px 20px;
        }
        .table-title h2 {
            margin: 0;
        }
        table.table td a {
            margin: 0 5px;
            color: #007bff;
        }
        table.table td form {
            display: inline;
        }
        .modal .form-control {
            margin-bottom: 15px;
        }
        .alert {
            margin-bottom: 20px;
        }
        .btn-link.delete {
            padding: 0;
            background: none;
            border: none;
            color: #d9534f;
        }
        .btn-link.delete:hover {
            text-decoration: none;
            color: #c9302c;
        }
    </style>
</head>
<body>
<div class="container">
    <div class="table-wrapper">
        <div class="table-title clearfix">
            <div class="pull-left">
                <h2>Quản lý <b>Thể loại tin</b></h2>
            </div>
            <div class="pull-right">
                <a href="#addModal" class="btn btn-success" data-toggle="modal"><i class="material-icons"></i> <span>Thêm mới</span></a>
            </div>
        </div>

        <!-- Thông báo chỉ hiển thị cho hành động tương ứng -->
        <c:if test="${param.success == 'deleted'}">
            <div class="alert alert-success">
                Xóa thành công!
            </div>
        </c:if>
        <c:if test="${param.success == 'added'}">
            <div class="alert alert-success">
                Thêm thành công!
            </div>
        </c:if>
        <c:if test="${param.success == 'updated'}">
            <div class="alert alert-success">
                Cập nhật thành công!
            </div>
        </c:if>
        <c:if test="${param.error == 'delete_failed'}">
            <div class="alert alert-danger">
                Xóa thất bại!
            </div>
        </c:if>
        <c:if test="${param.error == 'add_failed'}">
            <div class="alert alert-danger">
                Thêm thất bại!
            </div>
        </c:if>
        <c:if test="${param.error == 'update_failed'}">
            <div class="alert alert-danger">
                Cập nhật thất bại!
            </div>
        </c:if>
        <c:if test="${param.error == 'notfound'}">
            <div class="alert alert-danger">
                Không tìm thấy thể loại tin!
            </div>
        </c:if>

        <!-- Bảng hiển thị danh sách thể loại tin -->
        <table class="table table-striped table-hover">
            <thead>
                <tr>
                    <th>ID</th>
                    <th>Tên</th>
                    <th>Hiển thị trên menu</th>
                    <th>Hiển thị nhóm DL</th>
                    <th>Sắp xếp</th>
                    <th>URL</th>
                    <th>Target</th>
                    <th>Link ngoài</th>
                    <th>Mã thể loại (FK)</th>
                    <th>Thao tác</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach var="tlt" items="${listTheLoaiTin}">
                    <tr>
                        <td>${tlt.maTheLoaiTin}</td>
                        <td>${tlt.tenTheLoaiTin}</td>
                        <td>${tlt.visibleTheLoaiTin ? '✔' : ''}</td>
                        <td>${tlt.visibleTheLoaiTin1 ? '✔' : ''}</td>
                        <td>${tlt.sapXep}</td>
                        <td>${tlt.url}</td>
                        <td>${tlt.target}</td>
                        <td>${tlt.linkNgoai ? '✔' : ''}</td>
                        <td>${tlt.maTheLoai}</td>
                        <td>
                            <a href="edit-category-tin?id=${tlt.maTheLoaiTin}" class="edit" title="Sửa"><i class="material-icons"></i></a>
                            <!-- Form xóa bổ sung -->
                            <form action="delete-category-tin" method="post" style="display:inline;">
                                <input type="hidden" name="id" value="${tlt.maTheLoaiTin}"/>
                                <button type="submit" class="btn-link delete" title="Xóa" onclick="return confirm('Bạn có chắc muốn xóa thể loại tin này?');">
                                    <i class="material-icons"></i>
                                </button>
                            </form>
                        </td>
                    </tr>
                </c:forEach>
            </tbody>
        </table>
    </div>
</div>

<!-- Modal thêm/sửa -->
<div id="addModal" class="modal fade">
    <div class="modal-dialog">
        <div class="modal-content">
            <form action="${edit != null ? 'update-category-tin' : 'add-category-tin'}" method="post">
                <div class="modal-header">
                    <h4 class="modal-title">${edit != null ? 'Sửa thể loại tin' : 'Thêm thể loại tin'}</h4>
                </div>
                <div class="modal-body">
                    <c:if test="${edit != null}">
                        <input type="hidden" name="maTheLoaiTin" value="${edit.maTheLoaiTin}"/>
                    </c:if>

                    <div class="form-group">
                        <label>Tên thể loại tin</label>
                        <input type="text" name="tenTheLoaiTin" class="form-control" placeholder="Tên thể loại tin" value="${edit != null ? edit.tenTheLoaiTin : ''}" required>
                    </div>

                    <div class="form-group">
                        <label>Hiển thị trên menu</label>
                        <select name="visibleTheLoaiTin" class="form-control">
                            <option value="1" ${edit != null && edit.visibleTheLoaiTin ? 'selected' : ''}>Có</option>
                            <option value="0" ${edit != null && !edit.visibleTheLoaiTin ? 'selected' : ''}>Không</option>
                        </select>
                    </div>

                    <div class="form-group">
                        <label>Hiển thị nhóm DL</label>
                        <select name="visibleTheLoaiTin1" class="form-control">
                            <option value="1" ${edit != null && edit.visibleTheLoaiTin1 ? 'selected' : ''}>Có</option>
                            <option value="0" ${edit != null && !edit.visibleTheLoaiTin1 ? 'selected' : ''}>Không</option>
                        </select>
                    </div>

                    <div class="form-group">
                        <label>Sắp xếp</label>
                        <input type="number" name="sapXep" class="form-control" placeholder="Sắp xếp" value="${edit != null ? edit.sapXep : '0'}">
                    </div>

                    <div class="form-group">
                        <label>URL</label>
                        <input type="text" name="url" class="form-control" placeholder="URL" value="${edit != null ? edit.url : ''}">
                    </div>

                    <div class="form-group">
                        <label>Target</label>
                        <input type="text" name="target" class="form-control" placeholder="Target (_blank, _self...)" value="${edit != null ? edit.target : '_self'}">
                    </div>

                    <div class="form-group">
                        <label>Link ngoài</label>
                        <select name="linkNgoai" class="form-control">
                            <option value="1" ${edit != null && edit.linkNgoai ? 'selected' : ''}>Có</option>
                            <option value="0" ${edit != null && !edit.linkNgoai ? 'selected' : ''}>Không</option>
                        </select>
                    </div>

                    <div class="form-group">
                        <label>Mã thể loại (FK)</label>
                        <input type="number" name="maTheLoai" class="form-control" placeholder="Mã thể loại (FK)" value="${edit != null ? edit.maTheLoai : ''}" required>
                    </div>
                </div>
                <div class="modal-footer">
                    <input type="submit" class="btn btn-success" value="${edit != null ? 'Cập nhật' : 'Thêm mới'}">
                    <button type="button" class="btn btn-default" data-dismiss="modal">Hủy</button>
                </div>
            </form>
        </div>
    </div>
</div>

<!-- Tự động mở modal nếu đang sửa -->
<script>
    <c:if test="${edit != null}">
        $(document).ready(function() {
            $('#addModal').modal('show');
        });
    </c:if>
</script>

</body>
</html>