# PHÂN TÍCH LOG NGINX TÌM TOP 5 IP QUÉT LỖI 404

## Pipeline câu lệnh Linux:
```bash
grep ' 404 ' /var/log/nginx/access.log | awk '{print $1}' | sort | uniq -c | sort -nr | head -n 5
```

## Tác dụng từng bước trong Pipeline:
1. `grep ' 404 ' /var/log/nginx/access.log`: Lọc ra các dòng log có mã trạng thái HTTP `404`. (Hoặc dùng `awk '$9 == 404 {print $1}'` để khớp chính xác cột status code).
2. `awk '{print $1}'`: Trích xuất cột đầu tiên (`$1`) chính là địa chỉ IP của client gửi request.
3. `sort`: Sắp xếp các địa chỉ IP giống nhau nằm liền kề nhau (điều kiện bắt buộc trước khi dùng `uniq`).
4. `uniq -c`: Gom nhóm các IP trùng lặp và đếm số lần xuất hiện (`-c`).
5. `sort -nr`: Sắp xếp giảm dần theo giá trị số (`-n`: numeric, `-r`: reverse).
6. `head -n 5`: Lấy 5 dòng đầu tiên tương ứng với Top 5 IP nghi vấn tấn công/dò quét nhiều nhất.
