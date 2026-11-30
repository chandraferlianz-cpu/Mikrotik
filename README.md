# Panduan & Kumpulan Script MikroTik RB4011 (Total Bandwidth 300 Mbps)

Repository ini berisi backup konfigurasi dan script optimasi bandwidth MikroTik **RB4011iGS+5HacQ2HnD (RouterOS v7)** untuk pembagian bandwidth **300 Mbps** yang adil, responsif (Burst), Anti-Lag Game Online, dan Bypass Speedtest 30 Mbps.

---

## 📁 Daftar File di Repository Ini

1. **[`apply-update-300M.rsc`](./apply-update-300M.rsc)**  
   Script utama (siap *Copy-Paste* ke **New Terminal** WinBox) untuk menerapkan seluruh optimasi:
   - Mematikan FastTrack agar Simple Queue tidak bocor.
   - Menaikkan `pcq-total-limit=7000KiB` untuk >135 pelanggan aktif.
   - Memisahkan trafik **Ping (ICMP) + DNS (Port 53) + Game Online** (ukuran paket kecil `0-600 bytes`) ke Queue urutan `#0` (`Priority 1`).
   - Memisahkan trafik **Speedtest 30 Mbps** ke Queue urutan `#1` (`Priority 2`).
   - Mengatur Parent Queue `Banwid Total` (`300M/300M`) beserta jaminan `Limit-At` pada sub-parent `PPPOE` (`155M`), `OLT` (`80M`), `IP-STATIK` (`45M`), `HOTSPOT` (`15M`), dan `TR609` (`5M`).
   - Mengatur seluruh `/ppp profile` (termasuk **`150K-OLT` 7 Mbps Burst 20 Mbps**) dan seluruh pelanggan `IP-STATIK` dengan *Burst-Threshold* yang benar (di bawah *Max-Limit*).

2. **[`hapus-speedtest-30M.rsc`](./hapus-speedtest-30M.rsc)**  
   Script untuk **menghapus bersih**, **mematikan sementara (disable)**, atau **menyalakan kembali (enable)** fitur Speedtest 30 Mbps (Simple Queue + Firewall Mangle + Queue Type).

3. **[`backup-ppp.rsc`](./backup-ppp.rsc)**  
   File backup lengkap `/ppp profile` dan `/ppp secret` yang sudah dioptimasi.

4. **[`backup-que.rsc`](./backup-que.rsc)**  
   File backup lengkap `/queue type` dan `/queue simple` yang sudah dioptimasi.

---

## ⚡ Kumpulan Perintah Cepat (Copy-Paste ke New Terminal WinBox)

### 1. Cara Pasang Fitur Speedtest 30 Mbps untuk Semua Client
```routeros
/queue type
add name="PCQ-SPEEDTEST-UP-30M" kind=pcq pcq-rate=30M pcq-classifier=src-address pcq-total-limit=7000KiB
add name="PCQ-SPEEDTEST-DOWN-30M" kind=pcq pcq-rate=30M pcq-classifier=dst-address pcq-total-limit=7000KiB

/ip firewall mangle
add chain=forward protocol=tcp dst-port=8080,5060 action=mark-connection new-connection-mark=CONN-SPEEDTEST passthrough=yes comment="VIP - Speedtest Ookla Port TCP" place-before=0
add chain=forward protocol=udp dst-port=8080,5060 action=mark-connection new-connection-mark=CONN-SPEEDTEST passthrough=yes comment="VIP - Speedtest Ookla Port UDP" place-before=0
add chain=forward protocol=tcp tls-host=*speedtest* action=mark-connection new-connection-mark=CONN-SPEEDTEST passthrough=yes comment="VIP - Speedtest TLS Host" place-before=0
add chain=forward protocol=tcp tls-host=*ookla* action=mark-connection new-connection-mark=CONN-SPEEDTEST passthrough=yes comment="VIP - Ookla TLS Host" place-before=0
add chain=forward protocol=tcp tls-host=*nperf* action=mark-connection new-connection-mark=CONN-SPEEDTEST passthrough=yes comment="VIP - Nperf TLS Host" place-before=0
add chain=forward protocol=tcp tls-host=*nflxvideo.net* action=mark-connection new-connection-mark=CONN-SPEEDTEST passthrough=yes comment="VIP - Fast.com Speedtest" place-before=0
add chain=forward connection-mark=CONN-SPEEDTEST action=mark-packet new-packet-mark=PAKET-SPEEDTEST passthrough=no comment="VIP - Mark Paket Speedtest 30M" place-before=6

/queue simple
add name="SPEEDTEST-30M" \
    target=192.129.50.0/24,172.16.20.0/24,172.16.30.0/24,10.5.50.0/24,10.20.50.0/24,10.30.50.0/24,10.10.50.0/24,10.10.80.0/24,10.1.1.0/24,192.168.99.0/24 \
    packet-marks=PAKET-SPEEDTEST \
    max-limit=100M/100M \
    limit-at=30M/30M \
    priority=2/2 \
    queue=PCQ-SPEEDTEST-UP-30M/PCQ-SPEEDTEST-DOWN-30M \
    comment="JALUR KHUSUS SPEEDTEST: SEMUA CLIENT DAPAT 30 Mbps" \
    place-before=[find name="Banwid Total"]
```

---

### 2. Cara HAPUS PERMANEN Fitur Speedtest 30 Mbps (Queue + Mangle + PCQ)
Jika ingin menghapus bersih settingan Speedtest 30M dari Simple Queue, Firewall Mangle, dan Queue Type:
```routeros
/queue simple remove [find name="SPEEDTEST-30M"]
/ip firewall mangle remove [find new-connection-mark="CONN-SPEEDTEST" or new-packet-mark="PAKET-SPEEDTEST"]
/queue type remove [find name="PCQ-SPEEDTEST-UP-30M" or name="PCQ-SPEEDTEST-DOWN-30M"]
```

---

### 3. Cara MATIKAN SEMENTARA (Disable) & NYALAKAN LAGI (Enable) Speedtest 30 Mbps
* **Matikan Sementara (Disable Queue + Mangle):**
  ```routeros
  /queue simple disable [find name="SPEEDTEST-30M"]
  /ip firewall mangle disable [find new-connection-mark="CONN-SPEEDTEST" or new-packet-mark="PAKET-SPEEDTEST"]
  ```

* **Nyalakan Kembali (Enable Queue + Mangle):**
  ```routeros
  /ip firewall mangle enable [find new-connection-mark="CONN-SPEEDTEST" or new-packet-mark="PAKET-SPEEDTEST"]
  /queue simple enable [find name="SPEEDTEST-30M"]
  ```

---

### 4. Cara Cek Statistik Jalur VIP (ICMP + Game Online) & Speedtest
```routeros
/queue simple print stats where name="ICMP"
/queue simple print stats where name="SPEEDTEST-30M"
```
