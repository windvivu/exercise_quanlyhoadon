import 'dart:io';

List<Map<String, dynamic>> gioHang = [];

void main() {
  bool tiepTuc = true;
  
  while (tiepTuc) {
    print('\n=== QUẢN LÝ HÓA ĐƠN BÁN HÀNG ===');
    print('1. Thêm sản phẩm vào giỏ hàng');
    print('2. Sửa sản phẩm trong giỏ hàng');
    print('3. Xóa sản phẩm khỏi giỏ hàng');
    print('4. Xem giỏ hàng');
    print('5. Tính tổng tiền hóa đơn');
    print('0. Thoát');
    
    stdout.write('Chọn chức năng (0-5): ');
    var luaChon = stdin.readLineSync();
    
    switch (luaChon) {
      case '1':
        themSanPham();
        break;
      case '2':
        suaSanPham();
        break;
      case '3':
        xoaSanPham();
        break;
      case '4':
        hienThiGioHang();
        break;
      case '5':
        tinhTongTien();
        break;
      case '0':
        tiepTuc = false;
        print('Cảm ơn bạn đã sử dụng chương trình!');
        break;
      default:
        print('Lựa chọn không hợp lệ. Vui lòng chọn lại!');
    }
  }
}

void themSanPham() {
  print('\n--- THÊM SẢN PHẨM ---');
  
  stdout.write('Nhập tên sản phẩm: ');
  var ten = stdin.readLineSync() ?? '';
  
  if (ten.isEmpty) {
    print('Tên sản phẩm không được để trống!');
    return;
  }
  
  int? soLuong;
  do {
    stdout.write('Nhập số lượng: ');
    soLuong = int.tryParse(stdin.readLineSync() ?? '');
    if (soLuong == null || soLuong <= 0) {
      print('Số lượng phải là số nguyên dương!');
    }
  } while (soLuong == null || soLuong <= 0);
  
  double? gia;
  do {
    stdout.write('Nhập giá tiền: ');
    gia = double.tryParse(stdin.readLineSync() ?? '');
    if (gia == null || gia <= 0) {
      print('Giá tiền phải là số dương!');
    }
  } while (gia == null || gia <= 0);
  
  // Kiểm tra sản phẩm đã tồn tại chưa
  var sanPhamIndex = gioHang.indexWhere((sp) => sp['ten'].toLowerCase() == ten.toLowerCase());
  
  if (sanPhamIndex != -1) {
    // Nếu sản phẩm đã tồn tại, cập nhật số lượng
    gioHang[sanPhamIndex]['soLuong'] += soLuong;
    print('Đã cập nhật số lượng sản phẩm "$ten" trong giỏ hàng!');
  } else {
    // Thêm sản phẩm mới
    gioHang.add({
      'ten': ten,
      'soLuong': soLuong,
      'gia': gia,
    });
    print('Đã thêm sản phẩm "$ten" vào giỏ hàng!');
  }
}

void suaSanPham() {
  if (gioHang.isEmpty) {
    print('Giỏ hàng đang trống!');
    return;
  }
  
  hienThiGioHang();
  
  stdout.write('\nNhập số thứ tự sản phẩm cần sửa: ');
  var stt = int.tryParse(stdin.readLineSync() ?? '');
  
  if (stt == null || stt < 1 || stt > gioHang.length) {
    print('Số thứ tự không hợp lệ!');
    return;
  }
  
  var index = stt - 1;
  var sanPham = gioHang[index];
  
  print('\nThông tin hiện tại:');
  print('Tên: ${sanPham['ten']}');
  print('Số lượng: ${sanPham['soLuong']}');
  print('Giá: ${sanPham['gia']}');
  
  print('\nNhập thông tin mới (bấm Enter để giữ nguyên):');
  
  stdout.write('Tên sản phẩm (${sanPham['ten']}): ');
  var tenMoi = stdin.readLineSync();
  if (tenMoi != null && tenMoi.isNotEmpty) {
    sanPham['ten'] = tenMoi;
  }
  
  stdout.write('Số lượng (${sanPham['soLuong']}): ');
  var soLuongStr = stdin.readLineSync();
  if (soLuongStr != null && soLuongStr.isNotEmpty) {
    var soLuongMoi = int.tryParse(soLuongStr);
    if (soLuongMoi != null && soLuongMoi > 0) {
      sanPham['soLuong'] = soLuongMoi;
    } else {
      print('Số lượng không hợp lệ, giữ nguyên số lượng cũ.');
    }
  }
  
  stdout.write('Giá (${sanPham['gia']}): ');
  var giaStr = stdin.readLineSync();
  if (giaStr != null && giaStr.isNotEmpty) {
    var giaMoi = double.tryParse(giaStr);
    if (giaMoi != null && giaMoi > 0) {
      sanPham['gia'] = giaMoi;
    } else {
      print('Giá không hợp lệ, giữ nguyên giá cũ.');
    }
  }
  
  print('Đã cập nhật thông tin sản phẩm!');
}

void xoaSanPham() {
  if (gioHang.isEmpty) {
    print('Giỏ hàng đang trống!');
    return;
  }
  
  hienThiGioHang();
  
  stdout.write('\nNhập số thứ tự sản phẩm cần xóa (0 để hủy): ');
  var stt = int.tryParse(stdin.readLineSync() ?? '');
  
  if (stt == 0) return;
  
  if (stt == null || stt < 1 || stt > gioHang.length) {
    print('Số thứ tự không hợp lệ!');
    return;
  }
  
  var tenSanPham = gioHang[stt - 1]['ten'];
  gioHang.removeAt(stt - 1);
  print('Đã xóa sản phẩm "$tenSanPham" khỏi giỏ hàng!');
}

void hienThiGioHang() {
  if (gioHang.isEmpty) {
    print('Giỏ hàng đang trống!');
    return;
  }
  
  print('\n--- GIỎ HÀNG ---');
  print('STT | Tên sản phẩm          | Số lượng | Đơn giá       | Thành tiền');
  print('-' * 70);
  
  for (var i = 0; i < gioHang.length; i++) {
    var sp = gioHang[i];
    var thanhTien = sp['soLuong'] * sp['gia'];
    
    // Định dạng cột tên sản phẩm (cắt bớt nếu quá dài)
    var tenSanPham = sp['ten'].toString();
    if (tenSanPham.length > 20) {
      tenSanPham = '${tenSanPham.substring(0, 17)}...';
    } else {
      tenSanPham = tenSanPham.padRight(20);
    }
    
    print('${(i + 1).toString().padLeft(3)} | ${tenSanPham} | ${sp['soLuong'].toString().padLeft(8)} | ${sp['gia'].toStringAsFixed(2).padLeft(10)} VNĐ | ${thanhTien.toStringAsFixed(2).padLeft(10)} VNĐ');
  }
  
  tinhTongTien();
}

double tinhTongTien() {
  if (gioHang.isEmpty) {
    print('Giỏ hàng đang trống!');
    return 0;
  }
  
  double tongTien = 0;
  for (var sp in gioHang) {
    tongTien += sp['soLuong'] * sp['gia'];
  }
  
  print('\nTổng tiền hóa đơn: ${tongTien.toStringAsFixed(2)} VNĐ');
  return tongTien;
}
