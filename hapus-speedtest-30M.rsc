# Script Khusus: Hapus / Matikan / Nyalakan Fitur Speedtest 30 Mbps
# Tinggal pilih dan Copy-Paste bagian yang dibutuhkan ke New Terminal WinBox

# ==============================================================================
# OPSI 1: HAPUS PERMANEN (Menghapus bersih dari Simple Queue, Mangle & Queue Type)
# ==============================================================================
/queue simple remove [find name="SPEEDTEST-30M"]
/ip firewall mangle remove [find new-connection-mark="CONN-SPEEDTEST" or new-packet-mark="PAKET-SPEEDTEST"]
/queue type remove [find name="PCQ-SPEEDTEST-UP-30M" or name="PCQ-SPEEDTEST-DOWN-30M"]


# ==============================================================================
# OPSI 2: MATIKAN SEMENTARA (DISABLE Queue + Mangle Speedtest 30M)
# ==============================================================================
# /queue simple disable [find name="SPEEDTEST-30M"]
# /ip firewall mangle disable [find new-connection-mark="CONN-SPEEDTEST" or new-packet-mark="PAKET-SPEEDTEST"]


# ==============================================================================
# OPSI 3: NYALAKAN KEMBALI (ENABLE Queue + Mangle Speedtest 30M)
# ==============================================================================
# /ip firewall mangle enable [find new-connection-mark="CONN-SPEEDTEST" or new-packet-mark="PAKET-SPEEDTEST"]
# /queue simple enable [find name="SPEEDTEST-30M"]
