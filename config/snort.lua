---------------------------------------------------------------------------
-- Snort 3 Configuration (snort.lua)
-- Dự án: Tìm hiểu hệ thống phát hiện xâm nhập dựa trên Snort
---------------------------------------------------------------------------

-- Định nghĩa biến mạng
HOME_NET = '192.168.1.0/24'
EXTERNAL_NET = '!$HOME_NET'

-- Nạp cấu hình mặc định của Snort 3 (nếu có)
-- include 'snort_defaults.lua'

-- Cấu hình IPS và nạp bộ luật cục bộ
ips =
{
    mode = tap,
    variables = default_variables,
    rules = [[
        include ../rules/local.rules
    ]]
}

-- Ghi log cảnh báo ra console / file
alert_fast =
{
    file = true,
    packet = false,
    limit = 100
}
