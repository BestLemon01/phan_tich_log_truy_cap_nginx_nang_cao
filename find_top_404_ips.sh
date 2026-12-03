#!/bin/bash
# Tìm Top 5 địa chỉ IP gây lỗi HTTP 404 nhiều nhất trong Nginx access.log
grep ' 404 ' /var/log/nginx/access.log | awk '{print $1}' | sort | uniq -c | sort -nr | head -n 5
