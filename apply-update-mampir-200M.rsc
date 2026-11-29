# Script Optimasi Bandwidth 200 Mbps, PPPoE Profile, Simple Queue & Anti-Lag Game Online
# Router: SERVER MAMPIR (RB4011iGS+ - RouterOS v7.24.2)
# Copy-Paste seluruh isi file ini ke New Terminal WinBox untuk mengupdate konfigurasi secara langsung

# 1. Pastikan FastTrack mati agar Simple Queue & Limit PPPoE tidak bocor/ter-bypass
/ip firewall filter disable [find action="fasttrack-connection"]

# 2. Naikkan kapasitas antrean PCQ agar tidak ada packet drop saat ratusan pelanggan aktif bersamaan
/queue type
set [find name="pcq-upload-default" or name="pcq-download-default"] pcq-total-limit=7000KiB

# 3. Buat daftar Port Game Online + DNS + ICMP di Firewall Mangle menuju jalur VIP (Paket-ICMP)
# Catatan: Port ephemerals tinggi (49152-55000) dihapus agar trafik QUIC/YouTube/TikTok UDP tidak ikut masuk jalur VIP,
# dan packet-size diperketat ke 0-450 bytes khusus paket realtime in-game + ping + DNS.
/ip firewall mangle
remove [find comment~"^VIP - "]
add chain=forward protocol=udp dst-port=53 action=mark-connection new-connection-mark=ICMP passthrough=yes comment="VIP - DNS" place-before=0
add chain=forward protocol=udp src-port=53 action=mark-connection new-connection-mark=ICMP passthrough=yes comment="VIP - DNS Reply" place-before=0
add chain=forward protocol=tcp dst-port=5000-5221,5224-5227,5229-5241,5243-5508,5551-5559,5601-5700,9000-9010,30000-30300 action=mark-connection new-connection-mark=ICMP passthrough=yes comment="VIP - Mobile Legends TCP" place-before=0
add chain=forward protocol=udp dst-port=4001-4009,5000-5221,5224-5241,5243-5508,5551-5559,5601-5700,8001-8010,9000-9010,30000-30300 action=mark-connection new-connection-mark=ICMP passthrough=yes comment="VIP - Mobile Legends UDP" place-before=0
add chain=forward protocol=tcp dst-port=10000-10019,39003,39698,39779,39800 action=mark-connection new-connection-mark=ICMP passthrough=yes comment="VIP - Free Fire TCP" place-before=0
add chain=forward protocol=udp dst-port=10000-10019,17000-17010 action=mark-connection new-connection-mark=ICMP passthrough=yes comment="VIP - Free Fire UDP" place-before=0
add chain=forward protocol=udp dst-port=7000-8000,10012-10099,12235,13000-14000,20000-20019,22101-22102 action=mark-connection new-connection-mark=ICMP passthrough=yes comment="VIP - PUBG Genshin UDP" place-before=0
add chain=forward protocol=tcp dst-port=7000-7500,9339,10012-10099,18082,27015-27050 action=mark-connection new-connection-mark=ICMP passthrough=yes comment="VIP - Steam CoC Game TCP" place-before=0
set [find new-packet-mark="Paket-ICMP"] packet-size=0-450

# 4. Update seluruh PPPoE Profile (Perbaikan Bug Burst-Threshold > Max-Limit + Jaminan Limit-At & Priority)
# Format: rx/tx [burst-rx/tx] [threshold-rx/tx] [time-rx/tx] [priority] [limit-at-rx/tx]
/ppp profile
set *0 parent-queue=BanwidTotal rate-limit="3M/5M 6M/10M 2M/3500k 16/16 8 1M/2M"
set [find name="1MB"] rate-limit="1M/2M 2M/4M 768k/1500k 16/16 8 512k/1M"
set [find name="3M"] rate-limit="3M/5M 6M/10M 2M/3500k 16/16 8 1M/2M"
set [find name="100k"] rate-limit="3M/5M 6M/10M 2M/3500k 16/16 8 1M/2M"
set [find name="5MB"] rate-limit="5M/5M 10M/12M 3500k/3500k 16/16 8 2M/2M"
set [find name="150K"] rate-limit="7M/7M 15M/15M 5M/5M 16/16 7 3M/3M"
set [find name="200K"] rate-limit="10M/10M 20M/20M 7M/7M 16/16 7 4M/4M"
set [find name="20MB"] rate-limit="15M/20M 25M/35M 10M/15M 16/16 6 5M/7M"
set [find name="30MB"] rate-limit="20M/30M 30M/45M 15M/22M 16/16 6 7M/10M"
set [find name="admin"] rate-limit="50M/50M 0/0 0/0 0/0 5 10M/10M"

# 5. Update Struktur Simple Queue Total 200 Mbps & Pindahkan ICMP (VIP Game + Ping + DNS) ke Urutan #0
/queue simple
set [find name="ICMP"] max-limit=20M/20M limit-at=10M/10M priority=1/1 \
    queue=pcq-upload-default/pcq-download-default \
    comment="JALUR VIP ANTI-LAG: PING ICMP + DNS + GAME ONLINE" \
    target=192.129.60.0/24,192.168.8.0/24,10.10.10.0/24,10.5.50.0/24,100.0.0.0/22,10.30.30.0/24
move [find name="ICMP"] destination=0

set [find name="BanwidTotal"] max-limit=200M/200M priority=2/2 \
    queue=pcq-upload-default/pcq-download-default \
    comment="TOTAL BANDWIDTH SERVER MAMPIR 200M" \
    target=192.129.60.0/24,192.168.8.0/24,10.10.10.0/24,10.5.50.0/24,100.0.0.0/22,10.30.30.0/24

set [find name="STATIK IP"] limit-at=15M/15M max-limit=35M/35M priority=4/4 \
    queue=pcq-upload-default/pcq-download-default

set [find name="Hotspot"] limit-at=10M/10M max-limit=25M/25M priority=5/5 \
    queue=pcq-upload-default/pcq-download-default

set [find name="Chandra Mess"] limit-at=5M/5M max-limit=20M/20M \
    burst-limit=30M/30M burst-threshold=15M/15M burst-time=16s/16s priority=6/6

set [find name="BAJOL"] limit-at=2M/2M max-limit=10M/10M \
    burst-limit=15M/15M burst-threshold=7M/7M burst-time=16s/16s priority=7/7

# 6. Bersihkan connection mark ICMP lama agar koneksi UDP port tinggi kembali ke jalur normal
/ip firewall connection remove [find connection-mark="ICMP"]
