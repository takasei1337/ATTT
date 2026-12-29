---------------------------------------------------------------------------
-- Snort 3 Configuration (snort.lua)
-- Dự án: Tìm hiểu hệ thống phát hiện xâm nhập dựa trên Snort
---------------------------------------------------------------------------

-- Định nghĩa biến mạng
HOME_NET = '192.168.56.0/24'
EXTERNAL_NET = '!$HOME_NET'

include '/usr/local/etc/snort/snort_defaults.lua'

-- Theo dõi phiên TCP và phân tích HTTP trên cổng máy chủ của lab.
stream = {}
stream_tcp = {}
http_inspect = {}
binder =
{
    {
        when = { proto = 'tcp', ports = '8000', role = 'server' },
        use = { type = 'http_inspect' }
    }
}

-- Cấu hình IPS và nạp bộ luật cục bộ
ips =
{
    mode = tap,
    variables = default_variables,
    rules = [[
        include rules/local.rules
    ]]
}

-- Ghi log cảnh báo ra console / file
alert_fast =
{
    file = true,
    packet = false,
    limit = 100
}
