# Nhóm 12 · v1_0 · 200 MHz
[Hướng dẫn và báo cáo](docs/index.html) · [GitHub](https://github.com/TRollyDU/VLSI-viterbi/tree/e9671df39d45e698911c4e33f755e2a92f0f4323/rtl)

Lượt lưu final01. Từ thư mục dự án trên Linux, nạp Cadence và Tcl 8.6, chạy với tên mới.

~~~bash
bash sim/run.sh run01
~~~

Để chia thành hai giai đoạn, lần lượt chạy bash synthesis/scripts/run.sh run01 và bash physical_design/scripts/run.sh run01.
Tệp RTL giữ nguyên từ GitHub. Genus dùng viterbi_top và ungroup. Giữ SCL9T, QRC, period 5 ns và SDC cùng giao diện của v1_5. Tệp gốc ở docs/upstream phản ánh nhiều phiên bản khác nhau. Chỉ dùng testbench .v E1/E11/II12 của repo cùng tb_external và oracle của dự án. VCD được tạo khi mô phỏng netlist sau layout. Không có mô phỏng SDF, Questa hoặc GDS/LVS mới trong lượt này.
