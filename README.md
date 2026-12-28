Dự án thuộc kthp môn Thực tập cơ sở 2. Tên đề tài "FIR lọc nhiễu tín hiệu audio ADC->DAC". 

----------Các bước triển khai dự án bao gồm:-----------
* Bước 1: Thiết kế bộ lọc trên MATLAB
Xây dựng tín hiệu âm thanh đầu vào.
Tạo và bổ sung nhiễu vào tín hiệu.
Thiết kế bộ lọc FIR thông thấp 32 tap.
Tính toán hệ số bộ lọc.
Xuất dữ liệu đầu vào và hệ số dưới dạng HEX để sử dụng trong thiết kế phần cứng.

* Bước 2: Thiết kế phần cứng trên Vivado
Xây dựng bộ lọc FIR bằng VHDL.
Thiết kế khối lưu trữ mẫu trễ (Delay Line).
Xây dựng khối ROM lưu hệ số bộ lọc.
Thiết kế bộ điều khiển địa chỉ và bộ tích lũy MAC.
Kết nối các khối thành hệ thống xử lý FIR hoàn chỉnh.

* Bước 3: Mô phỏng và kiểm chứng
Sử dụng Testbench để đọc dữ liệu từ input_samples.txt.
Đưa dữ liệu lần lượt vào bộ lọc FIR.
Thực hiện quá trình nhân và tích lũy 32 hệ số.
Ghi kết quả xử lý ra output_samples.txt.
Đối chiếu dữ liệu đầu ra giữa MATLAB và Vivado.


* Bước 4: Đánh giá kết quả
Sử dụng MATLAB để:
So sánh tín hiệu trước và sau lọc.
Quan sát dạng sóng trong miền thời gian.
Phân tích phổ tín hiệu trong miền tần số.
Đánh giá mức độ suy giảm nhiễu.
Phát lại tín hiệu âm thanh để đánh giá sự thay đổi chất lượng.


------- Kết quả mong đợi---------

- Sau khi hoàn thành, hệ thống cần đáp ứng các yêu cầu:
- Bộ lọc FIR thực hiện đúng chức năng xử lý tín hiệu.
- Xử lý được dữ liệu đầu vào theo cấu trúc 32 tap.
- Kết quả mô phỏng VHDL phù hợp với mô hình tham chiếu MATLAB trong giới hạn sai số lượng tử hóa.
- Tín hiệu đầu ra có mức nhiễu giảm so với tín hiệu đầu vào.

---------SỐ LIỆU-------------

- Cả 2 file input_sample.txt và output_sample.txt đếu được lưu trong phần .sim


