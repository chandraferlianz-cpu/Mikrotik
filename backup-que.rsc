# 2026-11-29 20:27:54 by RouterOS 7.24.2
# software id = L0ES-1NXV
#
# model = RB4011iGS+5HacQ2HnD
# serial number = 968909260B77
/queue type
set [find name="pcq-upload-default" or name="pcq-download-default"] pcq-total-limit=7000KiB
add kind=pcq name=PCQ-SPEEDTEST-UP-30M pcq-classifier=src-address pcq-rate=30M pcq-total-limit=7000KiB
add kind=pcq name=PCQ-SPEEDTEST-DOWN-30M pcq-classifier=dst-address pcq-rate=30M pcq-total-limit=7000KiB
/queue simple
add comment="JALUR VIP ANTI-LAG: PING ICMP + DNS + GAME ONLINE" limit-at=\
    15M/15M max-limit=25M/25M name=ICMP packet-marks=Paket-ICMP priority=1/1 \
    queue=pcq-upload-default/pcq-download-default target="192.129.50.0/24,172.\
    16.20.0/24,172.16.30.0/24,10.5.50.0/24,10.20.50.0/24,10.30.50.0/24,10.10.5\
    0.0/24,10.10.80.0/24,10.1.1.0/24,192.168.99.0/24"
add comment="JALUR KHUSUS SPEEDTEST: SEMUA CLIENT DAPAT 30 Mbps" limit-at=\
    30M/30M max-limit=100M/100M name=SPEEDTEST-30M packet-marks=\
    PAKET-SPEEDTEST priority=2/2 queue=\
    PCQ-SPEEDTEST-UP-30M/PCQ-SPEEDTEST-DOWN-30M target="192.129.50.0/24,172.16\
    .20.0/24,172.16.30.0/24,10.5.50.0/24,10.20.50.0/24,10.30.50.0/24,10.10.50.\
    0/24,10.10.80.0/24,10.1.1.0/24,192.168.99.0/24"
add max-limit=300M/300M name="Banwid Total" priority=2/2 queue=\
    pcq-upload-default/pcq-download-default target="192.129.50.0/\
    24,172.16.20.0/24,172.16.30.0/24,10.10.50.0/24,10.30.50.0/24,10.20.50.0/24\
    ,10.10.80.0/24,10.1.1.0/24,192.168.99.0/24"
add limit-at=5M/5M max-limit=10M/10M name=TR609 parent="Banwid Total" \
    priority=2/2 queue=pcq-upload-default/pcq-download-default target=\
    10.1.1.0/24
add limit-at=155M/155M max-limit=280M/280M name=PPPOE parent="Banwid Total" \
    priority=3/3 queue=pcq-upload-default/pcq-download-default target=\
    10.10.50.0/24,10.20.50.0/24,10.30.50.0/24,192.168.99.0/24
add limit-at=80M/80M max-limit=250M/250M name=OLT parent="Banwid Total" \
    priority=3/3 queue=pcq-upload-default/pcq-download-default target=\
    10.10.80.0/24
add limit-at=45M/45M max-limit=150M/150M name=IP-STATIK parent="Banwid Total" \
    priority=4/4 queue=pcq-upload-default/pcq-download-default target=\
    192.129.50.0/24
add limit-at=15M/15M max-limit=30M/30M name=HOTSPOT parent="Banwid Total" \
    priority=5/5 queue=pcq-upload-default/pcq-download-default target=\
    172.16.20.0/24,172.16.30.0/24
add burst-limit=3M/5M burst-threshold=1500k/2M burst-time=16s/16s limit-at=\
    512k/1M max-limit=2M/3M name="Kanyar GERAL" parent=IP-STATIK priority=8/8 \
    target=192.129.50.1/32
add burst-limit=4M/5M burst-threshold=2M/2M burst-time=16s/16s limit-at=1M/1M \
    max-limit=3M/3M name="KTM Dodi Mbrumbun" parent=IP-STATIK priority=8/8 \
    target=192.129.50.2/32
add burst-limit=3M/5M burst-threshold=1500k/2M burst-time=16s/16s limit-at=\
    512k/1M max-limit=2M/3M name="Ngimbang Wawan Samping Kantor POS" parent=\
    IP-STATIK priority=8/8 target=192.129.50.181/32
add burst-limit=2M/3M burst-threshold=768k/1500k burst-time=16s/16s limit-at=\
    512k/512k max-limit=1M/2M name="Blawi Wahono" parent=IP-STATIK priority=\
    8/8 target=192.129.50.183/32
add burst-limit=4M/5M burst-threshold=2M/2M burst-time=16s/16s limit-at=1M/1M \
    max-limit=3M/3M name="LEA Kanyar" parent=IP-STATIK priority=8/8 target=\
    192.129.50.184/32
add burst-limit=3M/5M burst-threshold=1500k/2M burst-time=16s/16s limit-at=\
    512k/1M max-limit=2M/3M name="Bebet RIA" parent=IP-STATIK priority=8/8 \
    target=192.129.50.179/32
add limit-at=1M/2M max-limit=5M/5M name="MI Darusalam" parent=IP-STATIK \
    priority=8/8 target=192.129.50.12/32
add limit-at=2M/5M max-limit=10M/20M name="Ahas Ngimbang" parent=IP-STATIK \
    priority=7/7 target=192.129.50.22/32
add burst-limit=3M/3M burst-threshold=1500k/1500k burst-time=16s/16s \
    limit-at=512k/512k max-limit=2M/2M name="KTM Triari" parent=IP-STATIK \
    priority=8/8 target=192.129.50.56/32
add burst-limit=3M/5M burst-threshold=1500k/2M burst-time=16s/16s limit-at=\
    512k/1M max-limit=2M/3M name=UD.BJM parent=IP-STATIK priority=8/8 target=\
    192.129.50.60/32
add burst-limit=3M/5M burst-threshold=1500k/2M burst-time=16s/16s limit-at=\
    512k/1M max-limit=2M/3M name="Mase Dayat" parent=IP-STATIK priority=8/8 \
    target=192.129.50.35/32
add burst-limit=4M/5M burst-threshold=2M/2M burst-time=16s/16s limit-at=1M/1M \
    max-limit=3M/3M name=Makjah-Warung-KTM parent=IP-STATIK priority=8/8 \
    target=192.129.50.43/32
add burst-limit=3M/5M burst-threshold=1500k/2M burst-time=16s/16s limit-at=\
    512k/1M max-limit=2M/3M name="Selegi Yesi" parent=IP-STATIK priority=8/8 \
    target=192.129.50.28/32
add burst-limit=4M/6M burst-threshold=2M/3M burst-time=16s/16s limit-at=\
    1M/1500k max-limit=3M/4M name=Farez parent=IP-STATIK priority=8/8 target=\
    192.129.50.7/32
add burst-limit=5M/10M burst-threshold=1500k/5M burst-time=16s/16s limit-at=\
    1M/2M max-limit=2M/7M name=SPBU-5362225 parent=IP-STATIK priority=8/8 \
    target=192.129.50.10/32
add burst-limit=7M/10M burst-threshold=3500k/4500k burst-time=16s/16s \
    limit-at=1M/2M max-limit=5M/6M name=GLEN parent=IP-STATIK priority=8/8 \
    target=192.129.50.11/32
add burst-limit=8M/20M burst-threshold=3500k/12M burst-time=16s/16s limit-at=\
    2M/4M max-limit=5M/15M name="Arif Degan Ngimbang" parent=IP-STATIK \
    priority=7/7 target=192.129.50.3/32
add burst-limit=6M/8M burst-threshold=3M/3500k burst-time=16s/16s limit-at=\
    1M/2M max-limit=4M/5M name="Bayu KTM" parent=IP-STATIK priority=8/8 \
    target=192.129.50.4/32
add burst-limit=4M/6M burst-threshold=2M/3M burst-time=16s/16s limit-at=\
    1M/1500k max-limit=3M/4M name="Slegi Alfariqi" parent=IP-STATIK priority=\
    8/8 target=192.129.50.6/32
add burst-limit=6M/8M burst-threshold=3M/4500k burst-time=16s/16s limit-at=\
    1M/2M max-limit=4M/6M name="Omah Kopi Tambar" parent=IP-STATIK priority=\
    8/8 target=192.129.50.8/32 time=7h-22h30m,sun,mon,tue,wed,thu,fri,sat
add burst-limit=7M/15M burst-threshold=3500k/8M burst-time=16s/16s limit-at=\
    1M/2M max-limit=5M/10M name="Omah Kopi Tambar +" parent=IP-STATIK \
    priority=8/8 target=192.129.50.8/32 time=\
    22h30m-7h,sun,mon,tue,wed,thu,fri,sat
add burst-limit=5M/15M burst-threshold=2M/5M burst-time=16s/16s limit-at=\
    1M/2M max-limit=3M/7M name="Warung Hutan Pandak" parent=IP-STATIK \
    priority=8/8 target=192.129.50.65/32
add burst-limit=3M/7M burst-threshold=1500k/3M burst-time=16s/16s limit-at=\
    512k/1500k max-limit=2M/4M name="Kalongan Dimas" parent=IP-STATIK \
    priority=8/8 target=192.129.50.66/32
add burst-limit=3M/5M burst-threshold=1500k/2M burst-time=16s/16s limit-at=\
    512k/1M max-limit=2M/3M name=PRAS parent=IP-STATIK priority=8/8 target=\
    192.129.50.67/32
add burst-limit=3M/5M burst-threshold=1500k/2M burst-time=16s/16s limit-at=\
    512k/1M max-limit=2M/3M name="ALDINO ALVIN BLAWI" parent=IP-STATIK \
    priority=8/8 target=192.129.50.70/32
add burst-limit=3M/5M burst-threshold=1500k/2M burst-time=16s/16s limit-at=\
    512k/1M max-limit=2M/3M name="Aurel Tambar" parent=IP-STATIK priority=8/8 \
    target=192.129.50.71/32
add limit-at=1M/1500k max-limit=4M/4M name="MI MAMPIR" parent=IP-STATIK \
    priority=8/8 target=192.129.50.84/32
add burst-limit=3M/5M burst-threshold=1500k/2M burst-time=16s/16s limit-at=\
    512k/1M max-limit=2M/3M name="Tambar Fatah" parent=IP-STATIK priority=8/8 \
    target=192.129.50.92/32
add burst-limit=3M/5M burst-threshold=1500k/2M burst-time=16s/16s limit-at=\
    512k/1M max-limit=2M/3M name="Tambar Anik" parent=IP-STATIK priority=8/8 \
    target=192.129.50.93/32
add burst-limit=3M/5M burst-threshold=1500k/2M burst-time=16s/16s limit-at=\
    512k/1M max-limit=2M/3M name="Tambar Reno" parent=IP-STATIK priority=8/8 \
    target=192.129.50.94/32
add burst-limit=3M/5M burst-threshold=1500k/2M burst-time=16s/16s limit-at=\
    512k/1M max-limit=2M/3M name="KTM TOTOK" parent=IP-STATIK priority=8/8 \
    target=192.129.50.122/32
add burst-limit=3M/5M burst-threshold=1500k/2M burst-time=16s/16s limit-at=\
    512k/1M max-limit=2M/3M name=Lukman parent=IP-STATIK priority=8/8 target=\
    192.129.50.130/32
add burst-limit=3M/5M burst-threshold=1500k/2M burst-time=16s/16s limit-at=\
    512k/1M max-limit=2M/3M name="Prayit Munung" parent=IP-STATIK priority=\
    8/8 target=192.129.50.137/32
add limit-at=1M/3M max-limit=5M/10M name=MESS parent=IP-STATIK priority=8/8 \
    target=192.129.50.134/32
add burst-limit=3M/5M burst-threshold=1500k/2M burst-time=16s/16s limit-at=\
    512k/1M max-limit=2M/3M name="Ronal Blawi" parent=IP-STATIK priority=8/8 \
    target=192.129.50.138/32
add burst-limit=3M/5M burst-threshold=1500k/2M burst-time=16s/16s limit-at=\
    512k/1M max-limit=2M/3M name="KTM Bagus" parent=IP-STATIK priority=8/8 \
    target=192.129.50.155/32
add limit-at=1M/3M max-limit=5M/10M name="Mas Kacung" parent=IP-STATIK \
    priority=8/8 target=192.129.50.157/32
add burst-limit=3M/5M burst-threshold=1500k/2M burst-time=16s/16s limit-at=\
    512k/1M max-limit=2M/3M name="KTM Hartono" parent=IP-STATIK priority=8/8 \
    target=192.129.50.159/32
add burst-limit=3M/5M burst-threshold=1500k/2M burst-time=16s/16s limit-at=\
    512k/1M max-limit=2M/3M name="KTM Makrus" parent=IP-STATIK priority=8/8 \
    target=192.129.50.163/32
add burst-limit=3M/5M burst-threshold=1500k/2M burst-time=16s/16s limit-at=\
    512k/1M max-limit=2M/3M name="Ngeblek DWI" parent=IP-STATIK priority=8/8 \
    target=192.129.50.165/32
add burst-limit=3M/5M burst-threshold=1500k/2M burst-time=16s/16s limit-at=\
    512k/1M max-limit=2M/3M name="Mampir Bella" parent=IP-STATIK priority=8/8 \
    target=192.129.50.96/32
add burst-limit=3M/5M burst-threshold=1500k/2M burst-time=16s/16s limit-at=\
    512k/1M max-limit=2M/3M name="Ngeblek Kusnul NA" parent=IP-STATIK \
    priority=8/8 target=192.129.50.166/32
add burst-limit=3M/5M burst-threshold=1500k/2M burst-time=16s/16s limit-at=\
    512k/1M max-limit=2M/3M name="Ngeblek LIA" parent=IP-STATIK priority=8/8 \
    target=192.129.50.167/32
add burst-limit=3M/5M burst-threshold=1500k/2M burst-time=16s/16s limit-at=\
    512k/1M max-limit=2M/3M name="Ngeblek Elpa" parent=IP-STATIK priority=8/8 \
    target=192.129.50.168/32
add burst-limit=3M/5M burst-threshold=1500k/2M burst-time=16s/16s limit-at=\
    512k/1M max-limit=2M/3M name="Dewi Mampir" parent=IP-STATIK priority=8/8 \
    target=192.129.50.171/32
add burst-limit=3M/5M burst-threshold=1500k/2M burst-time=16s/16s limit-at=\
    512k/1M max-limit=2M/3M name="Akram Mampir" parent=IP-STATIK priority=8/8 \
    target=192.129.50.172/32
add burst-limit=3M/5M burst-threshold=1500k/2M burst-time=16s/16s limit-at=\
    512k/1M max-limit=2M/3M name="Mampir Zakky" parent=IP-STATIK priority=8/8 \
    target=192.129.50.173/32
add limit-at=5M/10M max-limit=55M/80M name="Voucher Jedung" parent=IP-STATIK \
    priority=7/7 target=192.129.50.95/32
add burst-limit=3M/5M burst-threshold=1500k/2M burst-time=16s/16s limit-at=\
    512k/1M max-limit=2M/3M name="Wahyu Ratna Sawen" parent=IP-STATIK \
    priority=8/8 target=192.129.50.76/32
add burst-limit=3M/5M burst-threshold=1500k/2M burst-time=16s/16s limit-at=\
    512k/1M max-limit=2M/3M name="Paiman Kanyar" parent=IP-STATIK priority=\
    8/8 target=192.129.50.72/32
add burst-limit=3M/5M burst-threshold=1500k/2M burst-time=16s/16s limit-at=\
    512k/1M max-limit=2M/3M name="Mampir Doyok" parent=IP-STATIK priority=8/8 \
    target=192.129.50.198/32
add burst-limit=3M/5M burst-threshold=1500k/2M burst-time=16s/16s limit-at=\
    512k/1M max-limit=2M/3M name="Lukman Gendis Perumahan" parent=IP-STATIK \
    priority=8/8 target=192.129.50.203/32
add burst-limit=3M/5M burst-threshold=1500k/2M burst-time=16s/16s limit-at=\
    512k/1M max-limit=2M/3M name="Kanyar Dita" parent=IP-STATIK priority=8/8 \
    target=192.129.50.205/32
add burst-limit=3M/5M burst-threshold=1500k/2M burst-time=16s/16s limit-at=\
    512k/1M max-limit=2M/3M name="Mampir Indi" parent=IP-STATIK priority=8/8 \
    target=192.129.50.207/32
add burst-limit=3M/5M burst-threshold=1500k/2M burst-time=16s/16s limit-at=\
    512k/1M max-limit=2M/3M name="Kunting Kanyar" parent=IP-STATIK priority=\
    8/8 target=192.129.50.208/32
add burst-limit=5M/8M burst-threshold=2M/3500k burst-time=16s/16s limit-at=\
    1M/2M max-limit=3M/5M name="Mampir Endi" parent=IP-STATIK priority=8/8 \
    target=192.129.50.209/32
add burst-limit=3M/5M burst-threshold=1500k/2M burst-time=16s/16s limit-at=\
    512k/1M max-limit=2M/3M name="Mampir Siswo" parent=IP-STATIK priority=8/8 \
    target=192.129.50.214/32
add burst-limit=3M/5M burst-threshold=1500k/2M burst-time=16s/16s limit-at=\
    512k/1M max-limit=2M/3M name="Kanyar Kenjo" parent=IP-STATIK priority=8/8 \
    target=192.129.50.227/32
add limit-at=3M/5M max-limit=20M/40M name="Voucher Duri" parent=IP-STATIK \
    priority=7/7 target=192.129.50.230/32
add burst-limit=3M/5M burst-threshold=1500k/2M burst-time=16s/16s limit-at=\
    512k/1M max-limit=2M/3M name="Pataan JULI" parent=IP-STATIK priority=8/8 \
    target=192.129.50.201/32
add burst-limit=5M/10M burst-threshold=2M/3500k burst-time=16s/16s limit-at=\
    1M/2M max-limit=3M/5M name=CF-MESS parent=IP-STATIK priority=8/8 target=\
    192.129.50.252/32
add max-limit=100M/100M name=CF-Laptop parent=IP-STATIK priority=6/6 target=\
    192.129.50.251/32
