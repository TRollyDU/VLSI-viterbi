# Nhóm 12 · A1 · v2_1 · 280 MHz
Mở [docs/start.html](docs/start.html) để chọn cách chạy. [Hướng dẫn từng lệnh](docs/index.html) dùng thư mục thực hành độc lập, log của phiên tự gõ nằm tại thư mục mở tool. Gói thực hành độc lập nằm trong docs. Đặt PDK bằng đường dẫn tuyệt đối đến gốc phiên bản trên server.

## Chạy trên Linux từ thư mục gốc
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
