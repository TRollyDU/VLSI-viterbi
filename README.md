# Nhóm 12 · A1 · v2_1 · 280 MHz

## Bản chốt fsm01

[RTL](rtl) · [Questa HTML](coverage_html/fsm01/index.html) · [Coverage](cov_store/fsm01/summary.csv) · [Innovus](physical_design/reports/fsm01/comparison.csv) · [Layout](physical_design/outputs/fsm01/hard/A1)

Questa 2021.2 đã kiểm tra 65.536 đầu vào, độ trễ 43 chu kỳ. Cả sáu mục code coverage đạt 100%. Tải repo về máy để mở HTML. Xem ngay [quick.vcd](sim/waves/fsm01/quick.vcd) hoặc giải nén [wave.vcd.gz](sim/waves/fsm01/wave.vcd.gz) để xem toàn bộ.

Ở 280 MHz, slack setup/hold xấu nhất là 236/112 ps. GDS chỉ chứa phần routing. Lượt này chưa đo lại công suất hoặc chạy mô phỏng sau layout. Các số liệu ngoài thư mục fsm01 thuộc phiên bản trước. Các hướng dẫn và script run.sh cũ dùng cấu trúc macro trước khi gộp.

## fsm01 — Controller dùng case

Mở [HTML Questa](coverage_html/fsm01/index.html) và chọn `u_ctrl` để xem Conditions và FSM. [Bảng tổng hợp](cov_store/fsm01/summary.csv) tách FSM thành States và Transitions. Các khối khác chỉ hiển thị mục áp dụng cho khối đó.

Chạy lại bằng `bash sim/verify_ce.sh fsm02` với tên lượt chưa dùng. Lượt fsm01 có thêm 43 lần ngắt frame bằng reset. Xem `sim/waves/fsm01` và `sim/logs/fsm01`. Script `sim/compare_ce01.sh` so tín hiệu Controller mỗi cạnh xuống với bản lưu trong `work/ce01/source`.

## ce01 — kết quả trước khi đổi Controller

Các số liệu Genus và Innovus ce01 áp dụng cho Controller cũ. Dùng tên lượt mới khi chạy lại các bước này.

RTL dùng clock enable và ghép cố định decision_re. Chạy từ thư mục gốc với tên lượt mới.

- Mở `coverage_html/ce01/index.html` để xem kết quả cũ. UCDB, detail.txt và code.txt nằm trong `cov_store/ce01`.
- Xcelium và Genus dùng `bash synthesis/scripts/run_ce.sh ce03` với PDK ở gốc dự án hoặc biến PDK. Bỏ qua mô phỏng sau synthesis.
- Xem `sim/logs/ce01`, `sim/waves/ce01/{quick,wave,blocks}.vcd` và `synthesis/{outputs,reports,logs}/ce01`. CHECK_FRAME kiểm tra IU của A1. Kết quả coverage chỉ áp dụng cho các instance và bin được Questa ghi nhận.
- Flow cũ bên dưới có ECO và vị trí macro cố định theo RTL trước khi gộp. Không dùng flow đó để tái tạo ce01 hay dùng PPA cũ cho RTL mới.

## Flow tham chiếu trước ce01
Nạp môi trường Python 3, Xcelium, Genus và Innovus Stylus. Batch dùng Innovus Stylus không mở GUI.
Dùng hai lệnh sau, giữ nguyên tên lượt giữa hai bước.

~~~bash
bash synthesis/scripts/run.sh run01
bash physical_design/scripts/run.sh run01
~~~

Có thể dùng bash sim/run.sh run01 để chạy nối tiếp cả hai. Mỗi lượt mới dùng một tên mới. Mỗi thư mục scripts có tệp run.sh làm điểm vào. Các tệp còn lại dùng theo đường dẫn tương đối sau khi dựng cây làm việc từ files.json. Chỉnh nguồn trước khi chạy synthesis. Không sửa nguồn giữa hai bước.

- work/run01/ chứa bản làm việc riêng, các tệp tạm, log gốc và database.
- synthesis/ và physical_design/ có scripts/, logs/, outputs/, reports/. Xem logs/run01.console.log trong khi chạy. Log chi tiết, báo cáo và đầu ra được sao chép theo tên lượt khi bước kết thúc. Log có sẵn nằm ở logs/reference/ nếu có.
- sim/logs/ chứa log mô phỏng. tb/tb_top/ chứa testbench. tb/tests/ chứa dữ liệu hoặc chương trình sinh dữ liệu và model cell. tb/sva/ để bổ sung.
- cov_store/ lưu UCDB và báo cáo Questa. coverage_html/ chứa bản đọc HTML từ code.txt của Questa.
- constraints/constraints.sdc là SDC top đầu vào. physical_design/viterbi_sdc.sdc là bản sao SDC này. physical_design/viterbi_netlist.v là netlist sau ECO logic.
- rtl/, lib/, lef/, qrc/ chứa đầu vào. Genus đặt ràng buộc từng module trong synthesis/scripts/synthesis.tcl. Netlist tham chiếu được dựng lại từ genwide.tgz qua kiểm tra chữ ký genus_sha.json và eco.py. Chưa có GDS, netlist sau route hay SDF sau ghép trong gói báo cáo gốc. Đọc physical_design/reports/summary.csv.
- docs/timing_diagram/ và PDF chờ nhóm bổ sung. Chưa thực hiện GDS/LVS signoff.

## Đối chiếu sau PD
Cần tclsh 8.6. Sau bước PD, scripts/run.sh gọi compare.tcl và ghi physical_design/reports/<tên lượt>/comparison.csv. Trên server có thể kiểm tra lại riêng bằng lệnh sau trong thư mục phiên bản.

~~~bash
tclsh physical_design/scripts/compare.tcl check01
~~~

So sánh văn bản netlist sau khi bỏ chú thích dòng và chuẩn hóa khoảng trắng. Đây là kiểm tra tái tạo, không thay thế LEC. Cột trống nghĩa là bản tham chiếu thiếu phép đo đó. Các giới hạn STA, điện và vật lý được kiểm tra riêng với chênh lệch số đo. Ngưỡng power 1 mW được đánh giá riêng.
