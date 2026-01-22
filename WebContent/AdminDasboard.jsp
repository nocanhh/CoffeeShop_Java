<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="com.google.gson.Gson" %>
<%@ page import="Modal.ThongKeDonHang" %>
<%@ page import="Modal.SanPhamBanChay" %>
<%@ page import="java.util.List" %>
<%@ page import="java.time.LocalDate" %>
<%@ page import="java.time.format.DateTimeFormatter" %>
<%
    @SuppressWarnings("unchecked")
    List<ThongKeDonHang> danhSachThongKe = (List<ThongKeDonHang>) request.getAttribute("danhSachThongKe");
    String loaiThongKe = (String) request.getAttribute("loaiThongKe");
    
    @SuppressWarnings("unchecked")
    List<SanPhamBanChay> topSanPham = (List<SanPhamBanChay>) request.getAttribute("topSanPham");
    
    // Get date parameters from URL
    String dateParam = request.getParameter("date");
    String monthParam = request.getParameter("month");
    String yearParam = request.getParameter("year");
    
    // Set defaults
    LocalDate today = LocalDate.now();
    if (dateParam == null || dateParam.isEmpty()) {
        dateParam = today.format(DateTimeFormatter.ISO_LOCAL_DATE);
    }
    if (monthParam == null || monthParam.isEmpty()) {
        monthParam = today.format(DateTimeFormatter.ofPattern("yyyy-MM"));
    }
    if (yearParam == null || yearParam.isEmpty()) {
        yearParam = String.valueOf(today.getYear());
    }
    
    if (loaiThongKe == null) {
        loaiThongKe = "NGAY";
    }
    if (danhSachThongKe == null) {
        danhSachThongKe = new java.util.ArrayList<>();
    }
    if (topSanPham == null) {
        topSanPham = new java.util.ArrayList<>();
    }
%>
<!DOCTYPE html>
<html lang="vi">
  <head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Thống Kê - Coffee Shop</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" />
    <script src="https://cdn.jsdelivr.net/npm/chart.js@4.4.0/dist/chart.umd.min.js"></script>
    <style>
      * { margin: 0; padding: 0; box-sizing: border-box; }
      body {
        background: linear-gradient(135deg, #f5f7fa 0%, #e9ecef 100%);
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        min-height: 100vh;
        overflow-x: hidden;
      }
      body::after {
        content: '';
        display: table;
        clear: both;
      }
      .main-container {
        padding: 30px 15px;
        animation: fadeIn 0.5s ease-in;
        clear: both;
        position: relative;
        z-index: 1;
      }
      @keyframes fadeIn {
        from { opacity: 0; transform: translateY(20px); }
        to { opacity: 1; transform: translateY(0); }
      }
      .page-title {
        font-size: 2.5rem;
        font-weight: 700;
        color: #2c3e50;
        margin-bottom: 30px;
        text-shadow: 1px 1px 2px rgba(0,0,0,0.05);
      }
      .card {
        border: none;
        border-radius: 15px;
        box-shadow: 0 4px 20px rgba(0,0,0,0.08);
        margin-bottom: 25px;
        transition: all 0.3s ease;
        background: white;
        position: relative;
        overflow: hidden;
      }
      .card:hover {
        box-shadow: 0 6px 30px rgba(0,0,0,0.12);
        transform: translateY(-2px);
      }
      .card-header {
        background: linear-gradient(135deg, #c7a17a 0%, #a67c52 100%);
        color: white;
        border-radius: 15px 15px 0 0 !important;
        padding: 15px 20px;
        border: none;
      }
      .card-header h5 {
        margin: 0;
        font-weight: 600;
        font-size: 1.1rem;
      }
      .btn-filter {
        border-radius: 8px;
        font-weight: 600;
        padding: 8px 20px;
        transition: all 0.3s ease;
        border: 2px solid #c7a17a;
      }
      .btn-filter:hover {
        transform: translateY(-2px);
        box-shadow: 0 4px 12px rgba(199,161,122,0.3);
      }
      .btn-primary {
        background: linear-gradient(135deg, #c7a17a 0%, #a67c52 100%);
        border-color: #c7a17a;
      }
      .btn-outline-primary {
        color: #c7a17a;
        border-color: #c7a17a;
      }
      .btn-outline-primary:hover {
        background: #c7a17a;
        border-color: #c7a17a;
        color: white;
      }
      .chart-container {
        position: relative;
        height: 380px;
        margin-bottom: 15px;
      }
      .product-card {
        border: 1px solid #e9ecef;
        border-radius: 12px;
        padding: 15px;
        text-align: center;
        transition: all 0.3s ease;
        background: white;
      }
      .product-card:hover {
        box-shadow: 0 6px 20px rgba(199,161,122,0.2);
        transform: translateY(-5px);
        border-color: #c7a17a;
      }
      .product-image {
        width: 100%;
        height: 150px;
        object-fit: cover;
        border-radius: 10px;
        margin-bottom: 12px;
        transition: transform 0.3s ease;
      }
      .product-card:hover .product-image {
        transform: scale(1.05);
      }
      .product-name {
        font-size: 1rem;
        font-weight: 600;
        color: #2c3e50;
        margin-bottom: 10px;
        min-height: 40px;
        line-height: 1.4;
      }
      .product-stats {
        font-size: 0.9rem;
        color: #6c757d;
      }
      .badge-orders {
        background: linear-gradient(135deg, #e74c3c 0%, #c0392b 100%);
        font-size: 0.85rem;
        padding: 6px 12px;
        border-radius: 8px;
        font-weight: 600;
      }
      .badge-price {
        background: linear-gradient(135deg, #27ae60 0%, #229954 100%);
        font-size: 0.85rem;
        padding: 6px 12px;
        border-radius: 8px;
        font-weight: 600;
      }
      .product-item {
        border-bottom: 1px solid #e9ecef;
        padding: 15px 0;
        transition: all 0.3s ease;
      }
      .product-item:hover {
        background: #faf8f5;
        padding: 15px 10px;
        margin: 0 -10px;
        border-radius: 8px;
      }
      .product-item:last-child {
        border-bottom: none;
      }
      .product-thumb {
        width: 60px;
        height: 60px;
        object-fit: cover;
        border-radius: 10px;
        border: 2px solid #e9ecef;
        transition: transform 0.3s ease;
      }
      .product-item:hover .product-thumb {
        transform: scale(1.1);
        border-color: #c7a17a;
      }
      .product-name-small {
        font-size: 0.95rem;
        font-weight: 600;
        color: #2c3e50;
        line-height: 1.4;
      }
      .rank-badge {
        transition: transform 0.3s ease;
      }
      .product-item:hover .rank-badge {
        transform: scale(1.15);
      }
      .badge-orders-small {
        background: linear-gradient(135deg, #e74c3c 0%, #c0392b 100%);
        font-size: 0.75rem;
        padding: 4px 10px;
        border-radius: 6px;
        font-weight: 600;
      }
      .badge-price-small {
        background: linear-gradient(135deg, #27ae60 0%, #229954 100%);
        font-size: 0.75rem;
        padding: 4px 10px;
        border-radius: 6px;
        font-weight: 600;
      }
      .form-control, .form-select {
        border: 2px solid #e9ecef;
        border-radius: 8px;
        transition: all 0.3s ease;
      }
      .form-control:focus, .form-select:focus {
        border-color: #c7a17a;
        box-shadow: 0 0 0 0.2rem rgba(199,161,122,0.15);
      }
      .table {
        margin-bottom: 0;
      }
      .table thead {
        background: #faf8f5;
      }
      .table th {
        font-weight: 600;
        color: #6c757d;
        border-bottom: 2px solid #e9ecef;
        text-transform: uppercase;
        font-size: 0.85rem;
        letter-spacing: 0.5px;
      }
      .table td {
        vertical-align: middle;
        color: #495057;
      }
      .table-hover tbody tr:hover {
        background-color: #faf8f5;
      }
      .row {
        margin-left: 0;
        margin-right: 0;
      }
      .col-lg-8, .col-lg-4 {
        padding-left: 12px;
        padding-right: 12px;
      }
      @media (max-width: 991px) {
        .col-lg-8, .col-lg-4 {
          padding-left: 0;
          padding-right: 0;
        }
      }
    </style>
  </head>
  <body>
    <%@ include file="AdminNavbar.jsp" %>
    <div class="container main-container">
      <h1 class="page-title"><i class="fas fa-chart-line me-3"></i>Dashboard Thống Kê</h1>

      <div class="card">
        <div class="card-header">
          <h5><i class="fas fa-filter me-2"></i>Bộ Lọc Thống Kê</h5>
        </div>
        <div class="card-body">
          <div class="d-flex flex-wrap gap-3 align-items-end">
            <div>
              <label class="form-label mb-2 fw-semibold">Loại thống kê</label>
              <div class="btn-group" role="group">
                <button type="button" class="btn btn-sm btn-filter <%=loaiThongKe.equals("GIO") ? "btn-primary" : "btn-outline-primary"%>" onclick="filterData('GIO')">
                  Theo Giờ
                </button>
                <button type="button" class="btn btn-sm btn-filter <%=loaiThongKe.equals("NGAY") ? "btn-primary" : "btn-outline-primary"%>" onclick="filterData('NGAY')">
                  Theo Ngày
                </button>
                <button type="button" class="btn btn-sm btn-filter <%=loaiThongKe.equals("THANG") ? "btn-primary" : "btn-outline-primary"%>" onclick="filterData('THANG')">
                  Theo Tháng
                </button>
              </div>
            </div>
            
            <div id="datePickerContainer">
              <!-- Date picker theo giờ: chọn ngày -->
              <div id="pickerGio" style="display: none;">
                <label class="form-label mb-2 fw-semibold">Chọn ngày</label>
                <input type="date" class="form-control form-control-sm" id="dateInputGio" value="<%=dateParam%>" onchange="applyFilter()" style="width: 160px;">
              </div>
              <!-- Date picker theo ngày: chọn tháng -->
              <div id="pickerNgay" style="display: none;">
                <label class="form-label mb-2 fw-semibold">Chọn tháng</label>
                <input type="month" class="form-control form-control-sm" id="dateInputNgay" value="<%=monthParam%>" onchange="applyFilter()" style="width: 160px;">
              </div>
              <!-- Date picker theo tháng: chọn năm -->
              <div id="pickerThang" style="display: none;">
                <label class="form-label mb-2 fw-semibold">Chọn năm</label>
                <select class="form-select form-select-sm" id="dateInputThang" onchange="applyFilter()" style="width: 120px;">
                  <%
                    int currentYear = java.util.Calendar.getInstance().get(java.util.Calendar.YEAR);
                    int selectedYear = Integer.parseInt(yearParam);
                    for (int y = currentYear; y >= currentYear - 5; y--) {
                  %>
                  <option value="<%=y%>" <%=y == selectedYear ? "selected" : ""%>><%=y%></option>
                  <%
                    }
                  %>
                </select>
              </div>
            </div>
          </div>
        </div>
      </div>

      <div class="row">
        <div class="col-lg-8">
          <div class="card">
            <div class="card-header">
              <h5 class="mb-0"><i class="fas fa-chart-bar me-2"></i>Biểu Đồ Đơn Hàng</h5>
            </div>
            <div class="card-body">
              <div class="chart-container">
                <canvas id="ordersChart"></canvas>
              </div>
            </div>
          </div>
        </div>
        
        <div class="col-lg-4">
          <div class="card">
            <div class="card-header">
              <h5 class="mb-0"><i class="fas fa-table me-2"></i>Chi Tiết Dữ Liệu</h5>
            </div>
            <div class="card-body" style="max-height: 450px; overflow-y: auto;">
              <div class="table-responsive">
                <table class="table table-sm table-hover mb-0">
                  <thead class="table-light sticky-top">
                    <tr>
                      <th>Thời Gian</th>
                      <th class="text-center">Đơn Hàng</th>
                    </tr>
                  </thead>
                  <tbody id="dataTable">
                    <%
                      if (danhSachThongKe != null && danhSachThongKe.size() > 0) {
                          for (ThongKeDonHang item : danhSachThongKe) {
                    %>
                    <tr>
                      <td><small><%=item.getThoiGian()%></small></td>
                      <td class="text-center"><span class="badge bg-primary"><%=item.getSoDonHang()%></span></td>
                    </tr>
                    <%
                          }
                      } else {
                    %>
                    <tr>
                      <td colspan="2" class="text-center text-muted">Không có dữ liệu</td>
                    </tr>
                    <%
                      }
                    %>
                  </tbody>
                </table>
              </div>
            </div>
          </div>
        </div>
      </div>

      <div class="row">
        <div class="col-lg-8">
          <div class="card mt-3">
            <div class="card-header">
              <h5 class="mb-0"><i class="fas fa-money-bill-wave me-2"></i>Biểu Đồ Doanh Thu</h5>
            </div>
            <div class="card-body">
              <div class="chart-container">
                <canvas id="revenueChart"></canvas>
              </div>
            </div>
          </div>
        </div>
        
        <div class="col-lg-4">
          <div class="card mt-3">
            <div class="card-header">
              <h5 class="mb-0"><i class="fas fa-trophy me-2"></i>Top 5 Sản Phẩm Bán Chạy</h5>
            </div>
            <div class="card-body" style="max-height: 450px; overflow-y: auto;">
              <%
                if (topSanPham != null && topSanPham.size() > 0) {
                  int rank = 1;
                  for (SanPhamBanChay sp : topSanPham) {
              %>
              <div class="product-item mb-3">
                <div class="d-flex align-items-center">
                  <div class="rank-badge me-3">
                    <%
                      String rankColor = "bg-warning text-dark";
                      if (rank == 1) rankColor = "bg-danger text-white";
                      else if (rank == 2) rankColor = "bg-primary text-white";
                      else if (rank == 3) rankColor = "bg-success text-white";
                      else if (rank == 4) rankColor = "bg-info text-white";
                      else if (rank == 5) rankColor = "bg-secondary text-white";
                    %>
                    <span class="badge <%=rankColor%>" style="font-size: 1.1rem; width: 40px; height: 40px; display: flex; align-items: center; justify-content: center; border-radius: 50%;">
                      #<%=rank%>
                    </span>
                  </div>
                  <img src="imageThucDon/<%=sp.getHinhAnh()%>" alt="<%=sp.getTenSanPham()%>" class="product-thumb me-3" onerror="this.onerror=null; this.style.display='none';">
                  <div class="flex-grow-1">
                    <div class="product-name-small"><%=sp.getTenSanPham()%></div>
                    <div class="d-flex gap-2 mt-1">
                      <span class="badge badge-orders-small"><%=sp.getSoLuongBan()%> đơn</span>
                      <span class="badge badge-price-small"><%=String.format("%,d", sp.getGia())%> đ</span>
                    </div>
                  </div>
                </div>
              </div>
              <%
                  rank++;
                  }
                } else {
              %>
              <div class="alert alert-info text-center">
                <i class="fas fa-info-circle"></i> Chưa có dữ liệu
              </div>
              <%
                }
              %>
            </div>
          </div>
        </div>
      </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        const danhSachThongKe = <%= new Gson().toJson(danhSachThongKe) %>;
        const loaiThongKeHienTai = '<%= loaiThongKe %>';
        let currentChart = null;
        let currentRevenueChart = null;

        function updateDatePicker() {
          document.getElementById('pickerGio').style.display = 'none';
          document.getElementById('pickerNgay').style.display = 'none';
          document.getElementById('pickerThang').style.display = 'none';
          
          if (loaiThongKeHienTai === 'GIO') {
            document.getElementById('pickerGio').style.display = 'block';
          } else if (loaiThongKeHienTai === 'NGAY') {
            document.getElementById('pickerNgay').style.display = 'block';
          } else if (loaiThongKeHienTai === 'THANG') {
            document.getElementById('pickerThang').style.display = 'block';
          }
        }

        function applyFilter() {
          let url = 'ThongKeController?loai=' + loaiThongKeHienTai;
          
          if (loaiThongKeHienTai === 'GIO') {
            const date = document.getElementById('dateInputGio').value;
            if (date) url += '&date=' + date;
          } else if (loaiThongKeHienTai === 'NGAY') {
            const month = document.getElementById('dateInputNgay').value;
            if (month) url += '&month=' + month;
          } else if (loaiThongKeHienTai === 'THANG') {
            const year = document.getElementById('dateInputThang').value;
            if (year) url += '&year=' + year;
          }
          
          window.location.href = url;
        }

        function filterData(loai) {
            window.location.href = 'ThongKeController?loai=' + loai;
        }

        function buildLabel(item) {
          console.log('Item:', item);
          if (loaiThongKeHienTai === 'GIO') {
            if (item.bangGio !== undefined && item.bangGio !== null) {
              return item.bangGio + ':00';
            }
          }
          if (loaiThongKeHienTai === 'NGAY') {
            if (item.bangNgay !== undefined && item.bangNgay !== null) {
              return 'Ngày ' + item.bangNgay;
            }
          }
          if (loaiThongKeHienTai === 'THANG') {
            if (item.bangThang !== undefined && item.bangThang !== null) {
              return 'Tháng ' + item.bangThang;
            }
          }
          return 'N/A';
        }

        function sortData(arr) {
          return [...arr].sort((a, b) => {
            if (loaiThongKeHienTai === 'GIO') {
              return (a.bangGio ?? 0) - (b.bangGio ?? 0);
            }
            if (loaiThongKeHienTai === 'NGAY') {
              return (a.bangNgay ?? 0) - (b.bangNgay ?? 0);
            }
            if (loaiThongKeHienTai === 'THANG') {
              return (a.bangThang ?? 0) - (b.bangThang ?? 0);
            }
            return 0;
          });
        }

        function initChart() {
          console.log('danhSachThongKe:', danhSachThongKe);
          console.log('loaiThongKeHienTai:', loaiThongKeHienTai);
          
          if (!danhSachThongKe || danhSachThongKe.length === 0) {
            console.log('Không có dữ liệu để hiển thị');
            return;
          }

          const sorted = sortData(danhSachThongKe);
          console.log('sorted:', sorted);
          
          const labels = sorted.map(buildLabel);
          console.log('labels:', labels);
          
          const orderData = sorted.map(item => item.soLuong ?? item.soDonHang ?? 0);
          const revenueData = sorted.map(item => {
            if (item.tongDoanhThu != null && item.tongDoanhThu !== undefined) {
              return item.tongDoanhThu;
            }
            if (item.doanhThu != null && item.doanhThu !== undefined) {
              return item.doanhThu;
            }
            return 0;
          });
          
          console.log('orderData:', orderData);
          console.log('revenueData:', revenueData);

            const barColors = [
              'rgba(255, 99, 132, 0.8)',
              'rgba(54, 162, 235, 0.8)',
              'rgba(255, 206, 86, 0.8)',
              'rgba(75, 192, 192, 0.8)',
              'rgba(153, 102, 255, 0.8)',
              'rgba(255, 159, 64, 0.8)',
              'rgba(46, 204, 113, 0.8)',
              'rgba(52, 152, 219, 0.8)',
              'rgba(155, 89, 182, 0.8)',
              'rgba(241, 196, 15, 0.8)',
              'rgba(230, 126, 34, 0.8)',
              'rgba(231, 76, 60, 0.8)'
            ];
            
            const barBorderColors = [
              'rgba(255, 99, 132, 1)',
              'rgba(54, 162, 235, 1)',
              'rgba(255, 206, 86, 1)',
              'rgba(75, 192, 192, 1)',
              'rgba(153, 102, 255, 1)',
              'rgba(255, 159, 64, 1)',
              'rgba(46, 204, 113, 1)',
              'rgba(52, 152, 219, 1)',
              'rgba(155, 89, 182, 1)',
              'rgba(241, 196, 15, 1)',
              'rgba(230, 126, 34, 1)',
              'rgba(231, 76, 60, 1)'
            ];
            
            const backgroundColors = orderData.map((val, idx) => barColors[idx % barColors.length]);
            const borderColors = orderData.map((val, idx) => barBorderColors[idx % barBorderColors.length]);

            const ctx = document.getElementById('ordersChart');
            if (ctx && currentChart) {
                currentChart.destroy();
            }

            currentChart = new Chart(ctx, {
                type: 'bar',
                data: {
                    labels: labels,
                    datasets: [{
                        label: 'Số Đơn Hàng',
                        data: orderData,
                        backgroundColor: backgroundColors,
                        borderColor: borderColors,
                        borderWidth: 2,
                        borderRadius: 5
                    }]
                },
                options: {
                    responsive: true,
                    maintainAspectRatio: false,
                    scales: {
                        x: {
                            ticks: {
                                autoSkip: false,
                                maxRotation: 45,
                                minRotation: 0
                            }
                        },
                        y: {
                            beginAtZero: true,
                            ticks: {
                                precision: 0
                            }
                        }
                    },
                    plugins: {
                        legend: {
                            display: true,
                            position: 'top'
                        },
                        tooltip: {
                            callbacks: {
                                title: function(context) {
                                    return context[0].label;
                                }
                            }
                        }
                    }
                }
            });

            const ctxRevenue = document.getElementById('revenueChart');
            if (ctxRevenue && currentRevenueChart) {
                currentRevenueChart.destroy();
            }

            currentRevenueChart = new Chart(ctxRevenue, {
                type: 'line',
                data: {
                    labels: labels,
                    datasets: [{
                        label: 'Doanh Thu (VNĐ)',
                        data: revenueData,
                        borderColor: 'rgba(75, 192, 192, 1)',
                        backgroundColor: 'rgba(75, 192, 192, 0.2)',
                        borderWidth: 3,
                        tension: 0.4,
                        fill: true,
                        pointBackgroundColor: 'rgba(75, 192, 192, 1)',
                        pointBorderColor: '#fff',
                        pointBorderWidth: 2,
                        pointRadius: 4,
                        pointHoverRadius: 6
                    }]
                },
                options: {
                    responsive: true,
                    maintainAspectRatio: false,
                    scales: {
                        x: {
                            ticks: {
                                autoSkip: false,
                                maxRotation: 45,
                                minRotation: 0
                            }
                        },
                        y: {
                            beginAtZero: true,
                            ticks: {
                                callback: function(value) {
                                    return value.toLocaleString('vi-VN') + ' đ';
                                }
                            }
                        }
                    },
                    plugins: {
                        legend: {
                            display: true,
                            position: 'top'
                        },
                        tooltip: {
                            callbacks: {
                                label: function(context) {
                                    return context.dataset.label + ': ' + context.parsed.y.toLocaleString('vi-VN') + ' đ';
                                }
                            }
                        }
                    }
                }
            });
        }

        document.addEventListener('DOMContentLoaded', function() {
            updateDatePicker();
            initChart();
        });
    </script>
  </body>
</html>
