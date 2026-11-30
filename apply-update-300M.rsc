# Script Optimasi Bandwidth 300 Mbps, PPPoE Profile, Simple Queue, Anti-Lag Game Online & Speedtest 30M (RB4011 - RouterOS v7)
# Copy-Paste seluruh isi file ini ke New Terminal WinBox untuk mengupdate konfigurasi secara langsung

# 1. Pastikan FastTrack mati agar Simple Queue & Limit PPPoE tidak bocor/ter-bypass
/ip firewall filter disable [find action="fasttrack-connection"]

# 2. Naikkan kapasitas antrean PCQ & Buat Queue Type PCQ khusus Speedtest 30M per Client
/queue type
set [find name="pcq-upload-default" or name="pcq-download-default"] pcq-total-limit=7000KiB
add name="PCQ-SPEEDTEST-UP-30M" kind=pcq pcq-rate=30M pcq-classifier=src-address pcq-total-limit=7000KiB
add name="PCQ-SPEEDTEST-DOWN-30M" kind=pcq pcq-rate=30M pcq-classifier=dst-address pcq-total-limit=7000KiB

# 3. Buat daftar Port Game Online + DNS di Firewall Mangle menuju jalur VIP (Paket-ICMP)
/ip firewall mangle
add chain=forward protocol=udp dst-port=53 action=mark-connection new-connection-mark=ICMP passthrough=yes comment="VIP - DNS" place-before=0
add chain=forward protocol=udp src-port=53 action=mark-connection new-connection-mark=ICMP passthrough=yes comment="VIP - DNS Reply" place-before=0
add chain=forward protocol=tcp dst-port=5000-5221,5224-5227,5229-5241,5243-5508,5551-5559,5601-5700,9000-9010,30000-30300 action=mark-connection new-connection-mark=ICMP passthrough=yes comment="VIP - Mobile Legends TCP" place-before=0
add chain=forward protocol=udp dst-port=4001-4009,5000-5221,5224-5241,5243-5508,5551-5559,5601-5700,8001-8010,9000-9010,30000-30300 action=mark-connection new-connection-mark=ICMP passthrough=yes comment="VIP - Mobile Legends UDP" place-before=0
add chain=forward protocol=tcp dst-port=10000-10019,39003,39698,39779,39800 action=mark-connection new-connection-mark=ICMP passthrough=yes comment="VIP - Free Fire TCP" place-before=0
add chain=forward protocol=udp dst-port=10000-10019,17000-17010 action=mark-connection new-connection-mark=ICMP passthrough=yes comment="VIP - Free Fire UDP" place-before=0
add chain=forward protocol=udp dst-port=7000-8000,10012-10099,12235,13000-14000,20000-20019,22101-22102,49152-55000 action=mark-connection new-connection-mark=ICMP passthrough=yes comment="VIP - PUBG Roblox Genshin UDP" place-before=0
add chain=forward protocol=tcp dst-port=7000-7500,9339,10012-10099,18082,27015-27050 action=mark-connection new-connection-mark=ICMP passthrough=yes comment="VIP - Steam CoC Game TCP" place-before=0
set [find new-packet-mark="Paket-ICMP"] packet-size=0-600

# 4. Tandai koneksi & paket Speedtest (Ookla App, Speedtest.net, Nperf, Fast.com) di Firewall Mangle
add chain=forward protocol=tcp dst-port=8080,5060 action=mark-connection new-connection-mark=CONN-SPEEDTEST passthrough=yes comment="VIP - Speedtest Ookla Port TCP" place-before=0
add chain=forward protocol=udp dst-port=8080,5060 action=mark-connection new-connection-mark=CONN-SPEEDTEST passthrough=yes comment="VIP - Speedtest Ookla Port UDP" place-before=0
add chain=forward protocol=tcp tls-host=*speedtest* action=mark-connection new-connection-mark=CONN-SPEEDTEST passthrough=yes comment="VIP - Speedtest TLS Host" place-before=0
add chain=forward protocol=tcp tls-host=*ookla* action=mark-connection new-connection-mark=CONN-SPEEDTEST passthrough=yes comment="VIP - Ookla TLS Host" place-before=0
add chain=forward protocol=tcp tls-host=*nperf* action=mark-connection new-connection-mark=CONN-SPEEDTEST passthrough=yes comment="VIP - Nperf TLS Host" place-before=0
add chain=forward protocol=tcp tls-host=*nflxvideo.net* action=mark-connection new-connection-mark=CONN-SPEEDTEST passthrough=yes comment="VIP - Fast.com Speedtest" place-before=0
add chain=forward connection-mark=CONN-SPEEDTEST action=mark-packet new-packet-mark=PAKET-SPEEDTEST passthrough=no comment="VIP - Mark Paket Speedtest 30M" place-before=6

# 5. Update seluruh PPPoE Profile (Burst Threshold di bawah Max-Limit + Jaminan Limit-At & Priority)
/ppp profile
set *0 rate-limit="3M/5M 6M/10M 2M/3500k 16/16 8 1M/2M"
set [find name="1MB"] rate-limit="1M/3M 2M/5M 768k/2M 16/16 8 512k/1M"
set [find name="2MB-FREE"] rate-limit="1M/2M 0/0 0/0 0/0 8 512k/1M"
set [find name="2MB"] rate-limit="2M/4M 4M/8M 1500k/3M 16/16 8 1M/1500k"
set [find name="3MB"] rate-limit="3M/5M 6M/10M 2M/3500k 16/16 8 1M/2M"
set [find name="3MB-PPPOE2"] rate-limit="3M/5M 6M/10M 2M/3500k 16/16 8 1M/2M"
set [find name="5MB"] rate-limit="5M/5M 10M/12M 3500k/3500k 16/16 8 2M/2M"
set [find name="150K-OLT"] rate-limit="7M/7M 20M/20M 5M/5M 16/16 7 3M/3M"
set [find name="8MB"] rate-limit="5M/8M 10M/16M 3500k/6M 16/16 7 2M/3M"
set [find name="10MB"] rate-limit="5M/10M 10M/22M 3500k/7M 16/16 7 2M/4M"
set [find name="20MB"] rate-limit="15M/20M 25M/35M 10M/15M 16/16 6 5M/7M"
set [find name="30MB"] rate-limit="20M/30M 30M/50M 15M/22M 16/16 6 7M/10M"
set [find name="PPPOE-VLAN172"] parent-queue="PPPOE"
set [find name="isolir"] parent-queue="OLT" rate-limit="512k/512k"

# 6. Update Struktur Parent Queue Total 300 Mbps, ICMP (#0) & SPEEDTEST-30M (#1)
/queue simple
set [find name="ICMP"] max-limit=25M/25M limit-at=15M/15M priority=1/1 \
    queue=pcq-upload-default/pcq-download-default \
    comment="JALUR VIP ANTI-LAG: PING ICMP + DNS + GAME ONLINE" \
    target=192.129.50.0/24,172.16.20.0/24,172.16.30.0/24,10.5.50.0/24,10.20.50.0/24,10.30.50.0/24,10.10.50.0/24,10.10.80.0/24,10.1.1.0/24,192.168.99.0/24
move [find name="ICMP"] destination=0

add name="SPEEDTEST-30M" \
    target=192.129.50.0/24,172.16.20.0/24,172.16.30.0/24,10.5.50.0/24,10.20.50.0/24,10.30.50.0/24,10.10.50.0/24,10.10.80.0/24,10.1.1.0/24,192.168.99.0/24 \
    packet-marks=PAKET-SPEEDTEST \
    max-limit=100M/100M \
    limit-at=30M/30M \
    priority=2/2 \
    queue=PCQ-SPEEDTEST-UP-30M/PCQ-SPEEDTEST-DOWN-30M \
    comment="JALUR KHUSUS SPEEDTEST: SEMUA CLIENT DAPAT 30 Mbps" \
    place-before=[find name="Banwid Total"]

set [find name="Banwid Total"] max-limit=300M/300M \
    queue=pcq-upload-default/pcq-download-default

set [find name="TR609"] limit-at=5M/5M max-limit=10M/10M priority=2/2 \
    queue=pcq-upload-default/pcq-download-default

set [find name="PPPOE"] limit-at=155M/155M max-limit=280M/280M priority=3/3 \
    queue=pcq-upload-default/pcq-download-default

set [find name="OLT"] limit-at=80M/80M max-limit=250M/250M priority=3/3 \
    queue=pcq-upload-default/pcq-download-default

set [find name="IP-STATIK"] limit-at=45M/45M max-limit=150M/150M priority=4/4 \
    queue=pcq-upload-default/pcq-download-default

set [find name="HOTSPOT"] limit-at=15M/15M max-limit=30M/30M priority=5/5 \
    queue=pcq-upload-default/pcq-download-default

# 7. Perbaiki Burst-Threshold & Limit-At seluruh pelanggan IP-STATIK
set [find parent="IP-STATIK" max-limit="2M/3M"] \
    burst-limit=3M/5M burst-threshold=1500k/2M burst-time=16s/16s \
    limit-at=512k/1M priority=8/8

set [find parent="IP-STATIK" max-limit="3M/3M"] \
    burst-limit=4M/5M burst-threshold=2M/2M burst-time=16s/16s \
    limit-at=1M/1M priority=8/8

set [find parent="IP-STATIK" max-limit="3M/4M"] \
    burst-limit=4M/6M burst-threshold=2M/3M burst-time=16s/16s \
    limit-at=1M/1500k priority=8/8

set [find name="Blawi Wahono"] burst-limit=2M/3M burst-threshold=768k/1500k burst-time=16s/16s limit-at=512k/512k
set [find name="KTM Triari"] burst-limit=3M/3M burst-threshold=1500k/1500k burst-time=16s/16s limit-at=512k/512k
set [find name="SPBU-5362225"] burst-limit=5M/10M burst-threshold=1500k/5M burst-time=16s/16s limit-at=1M/2M
set [find name="GLEN"] burst-limit=7M/10M burst-threshold=3500k/4500k burst-time=16s/16s limit-at=1M/2M
set [find name="Arif Degan Ngimbang"] burst-limit=8M/20M burst-threshold=3500k/12M burst-time=16s/16s limit-at=2M/4M priority=7/7
set [find name="Bayu KTM"] max-limit=4M/5M burst-limit=6M/8M burst-threshold=3M/3500k burst-time=16s/16s limit-at=1M/2M
set [find name="Omah Kopi Tambar"] burst-limit=6M/8M burst-threshold=3M/4500k burst-time=16s/16s limit-at=1M/2M
set [find name="Omah Kopi Tambar +"] burst-limit=7M/15M burst-threshold=3500k/8M burst-time=16s/16s limit-at=1M/2M
set [find name="Warung Hutan Pandak"] burst-limit=5M/15M burst-threshold=2M/5M burst-time=16s/16s limit-at=1M/2M
set [find name="Kalongan Dimas"] burst-limit=3M/7M burst-threshold=1500k/3M burst-time=16s/16s limit-at=512k/1500k
set [find name="Mampir Endi"] burst-limit=5M/8M burst-threshold=2M/3500k burst-time=16s/16s limit-at=1M/2M
set [find name="CF-MESS"] burst-limit=5M/10M burst-threshold=2M/3500k burst-time=16s/16s limit-at=1M/2M
set [find name="MI Darusalam"] limit-at=1M/2M priority=8/8
set [find name="Ahas Ngimbang"] limit-at=2M/5M priority=7/7
set [find name="MI MAMPIR"] limit-at=1M/1500k priority=8/8
set [find name="MESS"] limit-at=1M/3M priority=8/8
set [find name="Mas Kacung"] limit-at=1M/3M priority=8/8
set [find name="Voucher Jedung"] limit-at=5M/10M priority=7/7
set [find name="Voucher Duri"] limit-at=3M/5M priority=7/7
set [find name="CF-Laptop"] priority=6/6
