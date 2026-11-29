# 2026-11-29 19:56:33 by RouterOS 7.24.2
# software id = L0ES-1NXV
#
# model = RB4011iGS+5HacQ2HnD
# serial number = 968909260B77
/ppp profile
set *0 dns-server=8.8.8.8 local-address=10.10.50.254 on-down=":log warning \"P\
    PPOE \$user Terputus.\";\r\
    \n\r\
    \n:global PPPoEEventUser;\r\
    \n:global PPPoEEventType;\r\
    \n\r\
    \n:set PPPoEEventUser \$user;\r\
    \n:set PPPoEEventType \"DOWN\";\r\
    \n\r\
    \n/system script run PPPOE-Notive;" on-up=":log warning \"PPPOE \$user Log\
    in Kembali.\";\r\
    \n\r\
    \n:global PPPoEEventUser;\r\
    \n:global PPPoEEventType;\r\
    \n\r\
    \n:set PPPoEEventUser \$user;\r\
    \n:set PPPoEEventType \"UP\";\r\
    \n\r\
    \n/system script run PPPOE-Notive;" only-one=yes parent-queue=PPPOE \
    rate-limit="3M/5M 4M/6M 2M/3500k 16/16 8 1M/2M" remote-address=PPPOE wins-server=\
    1.1.1.1
add dns-server=1.1.1.1,8.8.8.8 local-address=10.10.50.254 name=3MB on-down=":l\
    og warning \"PPPOE \$user Terputus.\";\r\
    \n\r\
    \n:global PPPoEEventUser;\r\
    \n:global PPPoEEventType;\r\
    \n\r\
    \n:set PPPoEEventUser \$user;\r\
    \n:set PPPoEEventType \"DOWN\";\r\
    \n\r\
    \n/system script run PPPOE-Notive;" on-up=":log warning \"PPPOE \$user Log\
    in Kembali.\";\r\
    \n\r\
    \n:global PPPoEEventUser;\r\
    \n:global PPPoEEventType;\r\
    \n\r\
    \n:set PPPoEEventUser \$user;\r\
    \n:set PPPoEEventType \"UP\";\r\
    \n\r\
    \n/system script run PPPOE-Notive;" only-one=yes parent-queue=PPPOE \
    rate-limit="3M/5M 5M/8M 2M/3500k 16/16 8 1M/2M" remote-address=PPPOE
add dns-server=1.1.1.1,8.8.8.8 local-address=10.10.50.254 name=5MB on-down=":l\
    og warning \"PPPOE \$user Terputus.\";\r\
    \n\r\
    \n:global PPPoEEventUser;\r\
    \n:global PPPoEEventType;\r\
    \n\r\
    \n:set PPPoEEventUser \$user;\r\
    \n:set PPPoEEventType \"DOWN\";\r\
    \n\r\
    \n/system script run PPPOE-Notive;" on-up=":log warning \"PPPOE \$user Log\
    in Kembali.\";\r\
    \n\r\
    \n:global PPPoEEventUser;\r\
    \n:global PPPoEEventType;\r\
    \n\r\
    \n:set PPPoEEventUser \$user;\r\
    \n:set PPPoEEventType \"UP\";\r\
    \n\r\
    \n/system script run PPPOE-Notive;" only-one=yes parent-queue=PPPOE \
    rate-limit="5M/5M 8M/10M 3500k/3500k 16/16 8 2M/2M" remote-address=PPPOE
add dns-server=1.1.1.1,8.8.8.8 local-address=10.10.50.254 name=8MB on-down=":l\
    og warning \"PPPOE \$user Terputus.\";\r\
    \n\r\
    \n:global PPPoEEventUser;\r\
    \n:global PPPoEEventType;\r\
    \n\r\
    \n:set PPPoEEventUser \$user;\r\
    \n:set PPPoEEventType \"DOWN\";\r\
    \n\r\
    \n/system script run PPPOE-Notive;" on-up=":log warning \"PPPOE \$user Log\
    in Kembali.\";\r\
    \n\r\
    \n:global PPPoEEventUser;\r\
    \n:global PPPoEEventType;\r\
    \n\r\
    \n:set PPPoEEventUser \$user;\r\
    \n:set PPPoEEventType \"UP\";\r\
    \n\r\
    \n/system script run PPPOE-Notive;" only-one=yes parent-queue=PPPOE \
    rate-limit="5M/8M 8M/15M 3500k/6M 16/16 7 2M/3M" remote-address=PPPOE
add dns-server=1.1.1.1,8.8.8.8 local-address=10.10.50.254 name=10MB on-down=":\
    log warning \"PPPOE \$user Terputus.\";\r\
    \n\r\
    \n:global PPPoEEventUser;\r\
    \n:global PPPoEEventType;\r\
    \n\r\
    \n:set PPPoEEventUser \$user;\r\
    \n:set PPPoEEventType \"DOWN\";\r\
    \n\r\
    \n/system script run PPPOE-Notive;" on-up=":log warning \"PPPOE \$user Log\
    in Kembali.\";\r\
    \n\r\
    \n:global PPPoEEventUser;\r\
    \n:global PPPoEEventType;\r\
    \n\r\
    \n:set PPPoEEventUser \$user;\r\
    \n:set PPPoEEventType \"UP\";\r\
    \n\r\
    \n/system script run PPPOE-Notive;" only-one=yes parent-queue=PPPOE \
    rate-limit="5M/10M 10M/20M 3500k/7M 16/16 7 2M/4M" remote-address=PPPOE
add dns-server=1.1.1.1,8.8.8.8 local-address=10.10.50.254 name=1MB on-down=":l\
    og warning \"PPPOE \$user Terputus.\";\r\
    \n\r\
    \n:global PPPoEEventUser;\r\
    \n:global PPPoEEventType;\r\
    \n\r\
    \n:set PPPoEEventUser \$user;\r\
    \n:set PPPoEEventType \"DOWN\";\r\
    \n\r\
    \n/system script run PPPOE-Notive;" on-up=":log warning \"PPPOE \$user Log\
    in Kembali.\";\r\
    \n\r\
    \n:global PPPoEEventUser;\r\
    \n:global PPPoEEventType;\r\
    \n\r\
    \n:set PPPoEEventUser \$user;\r\
    \n:set PPPoEEventType \"UP\";\r\
    \n\r\
    \n/system script run PPPOE-Notive;" only-one=yes parent-queue=PPPOE \
    rate-limit="1M/3M 0/0 0/0 0/0 8 512k/1M" remote-address=PPPOE
add dns-server=1.1.1.1,8.8.8.8 local-address=10.10.50.254 name=2MB on-down=":l\
    og warning \"PPPOE \$user Terputus.\";\r\
    \n\r\
    \n:global PPPoEEventUser;\r\
    \n:global PPPoEEventType;\r\
    \n\r\
    \n:set PPPoEEventUser \$user;\r\
    \n:set PPPoEEventType \"DOWN\";\r\
    \n\r\
    \n/system script run PPPOE-Notive;" on-up=":log warning \"PPPOE \$user Log\
    in Kembali.\";\r\
    \n\r\
    \n:global PPPoEEventUser;\r\
    \n:global PPPoEEventType;\r\
    \n\r\
    \n:set PPPoEEventUser \$user;\r\
    \n:set PPPoEEventType \"UP\";\r\
    \n\r\
    \n/system script run PPPOE-Notive;" only-one=yes parent-queue=PPPOE \
    rate-limit="2M/4M 3M/6M 1500k/3M 16/16 8 1M/1500k" remote-address=PPPOE
add local-address=10.10.50.254 name=admin only-one=yes remote-address=PPPOE
add dns-server=1.1.1.1,8.8.8.8 local-address=10.10.50.254 name=2MB-FREE \
    on-down=":log warning \"PPPOE \$user Terputus.\";\r\
    \n\r\
    \n:global PPPoEEventUser;\r\
    \n:global PPPoEEventType;\r\
    \n\r\
    \n:set PPPoEEventUser \$user;\r\
    \n:set PPPoEEventType \"DOWN\";\r\
    \n\r\
    \n/system script run PPPOE-Notive;" on-up=":log warning \"PPPOE \$user Log\
    in Kembali.\";\r\
    \n\r\
    \n:global PPPoEEventUser;\r\
    \n:global PPPoEEventType;\r\
    \n\r\
    \n:set PPPoEEventUser \$user;\r\
    \n:set PPPoEEventType \"UP\";\r\
    \n\r\
    \n/system script run PPPOE-Notive;" only-one=yes parent-queue=PPPOE \
    rate-limit="1M/2M 0/0 0/0 0/0 8 512k/1M" remote-address=PPPOE
add dns-server=1.1.1.1,8.8.8.8 local-address=PPPOE-2 name=3MB-PPPOE2 on-down="\
    :log warning \"PPPOE \$user Terputus.\";\r\
    \n\r\
    \n:global PPPoEEventUser;\r\
    \n:global PPPoEEventType;\r\
    \n\r\
    \n:set PPPoEEventUser \$user;\r\
    \n:set PPPoEEventType \"DOWN\";\r\
    \n\r\
    \n/system script run PPPOE-Notive;" on-up=":log warning \"PPPOE \$user Log\
    in Kembali.\";\r\
    \n\r\
    \n:global PPPoEEventUser;\r\
    \n:global PPPoEEventType;\r\
    \n\r\
    \n:set PPPoEEventUser \$user;\r\
    \n:set PPPoEEventType \"UP\";\r\
    \n\r\
    \n/system script run PPPOE-Notive;" only-one=yes parent-queue=PPPOE \
    rate-limit="3M/5M 5M/8M 2M/3500k 16/16 8 1M/2M" remote-address=PPPOE-2
add dns-server=1.1.1.1,8.8.8.8 local-address=10.10.50.254 name=30MB on-down=":\
    log warning \"PPPOE \$user Terputus.\";\r\
    \n\r\
    \n:global PPPoEEventUser;\r\
    \n:global PPPoEEventType;\r\
    \n\r\
    \n:set PPPoEEventUser \$user;\r\
    \n:set PPPoEEventType \"DOWN\";\r\
    \n\r\
    \n/system script run PPPOE-Notive;" on-up=":log warning \"PPPOE \$user Log\
    in Kembali.\";\r\
    \n\r\
    \n:global PPPoEEventUser;\r\
    \n:global PPPoEEventType;\r\
    \n\r\
    \n:set PPPoEEventUser \$user;\r\
    \n:set PPPoEEventType \"UP\";\r\
    \n\r\
    \n/system script run PPPOE-Notive;" only-one=yes parent-queue=PPPOE \
    rate-limit="20M/30M 30M/50M 15M/22M 16/16 6 7M/10M" remote-address=PPPOE
add local-address=10.10.50.254 name=ADMIN only-one=yes rate-limit=70M/100M \
    remote-address=PPPOE
add dns-server=1.1.1.1,8.8.8.8 local-address=10.10.50.254 name=20MB on-down=":\
    log warning \"PPPOE \$user Terputus.\";\r\
    \n\r\
    \n:global PPPoEEventUser;\r\
    \n:global PPPoEEventType;\r\
    \n\r\
    \n:set PPPoEEventUser \$user;\r\
    \n:set PPPoEEventType \"DOWN\";\r\
    \n\r\
    \n/system script run PPPOE-Notive;" on-up=":log warning \"PPPOE \$user Log\
    in Kembali.\";\r\
    \n\r\
    \n:global PPPoEEventUser;\r\
    \n:global PPPoEEventType;\r\
    \n\r\
    \n:set PPPoEEventUser \$user;\r\
    \n:set PPPoEEventType \"UP\";\r\
    \n\r\
    \n/system script run PPPOE-Notive;" only-one=yes parent-queue=PPPOE \
    rate-limit="15M/20M 20M/30M 10M/15M 16/16 6 5M/7M" remote-address=PPPOE
add comment=L2TP-ACS-Resbery local-address=10.1.1.254 name=l2TP only-one=yes \
    parent-queue=TR609 remote-address=192.168.11.10
add dns-server=1.1.1.1,8.8.8.8 local-address=10.10.50.254 name=BLOCK \
    only-one=yes parent-queue=PPPOE rate-limit=1k/1k remote-address=PPPOE
add dns-server=8.8.8.8,1.1.1.1 local-address=10.10.80.254 name=150K-OLT \
    on-down=":log warning \"PPPOE \$user Terputus.\";\r\
    \n\r\
    \n:global PPPoEEventUser;\r\
    \n:global PPPoEEventType;\r\
    \n\r\
    \n:set PPPoEEventUser \$user;\r\
    \n:set PPPoEEventType \"DOWN\";\r\
    \n\r\
    \n/system script run PPPOE-Notive;" on-up=":log warning \"PPPOE \$user Log\
    in Kembali.\";\r\
    \n\r\
    \n:global PPPoEEventUser;\r\
    \n:global PPPoEEventType;\r\
    \n\r\
    \n:set PPPoEEventUser \$user;\r\
    \n:set PPPoEEventType \"UP\";\r\
    \n\r\
    \n/system script run PPPOE-Notive;" only-one=yes parent-queue=OLT \
    rate-limit="7M/7M 20M/20M 5M/5M 16/16 8 3M/3M" remote-address=pool1-OLT
add local-address=192.168.99.254 name=PPPOE-VLAN172 only-one=yes parent-queue=PPPOE \
    rate-limit=10M/10M remote-address=PPPOE-VLAN172
add address-list=isolir dns-server=1.1.1.1,8.8.8.8 local-address=10.10.80.254 \
    name=isolir parent-queue=OLT rate-limit=512k/512k remote-address=pool1-OLT
set *FFFFFFFE rate-limit=3M/3M
/ppp aaa
set use-radius=yes
/ppp secret
add name=fesuk profile=8MB service=pppoe
add name=selegi-fanya profile=150K-OLT service=pppoe
add name=deniliar profile=5MB service=pppoe
add name=ngatiran profile=5MB service=pppoe
add comment=*** name=gmt profile=3MB service=pppoe
add name=yuni profile=5MB service=pppoe
add name=darwis profile=5MB service=pppoe
add name=riko profile=2MB service=pppoe
add comment=Selegi name=anton profile=5MB service=pppoe
add name=sutiana profile=5MB service=pppoe
add comment=Selegi name=bari profile=5MB service=pppoe
add comment=Kendung name=kafi profile=5MB service=pppoe
add name=hendrik profile=5MB service=pppoe
add name=putramandiri profile=20MB service=pppoe
add name=romanto profile=3MB service=pppoe
add comment=*** name=tata profile=3MB service=pppoe
add comment=Katar name=aska profile=isolir service=pppoe
add name=dino profile=5MB service=pppoe
add name=sri-katar profile=5MB service=pppoe
add comment=Gurid name=asna profile=5MB service=pppoe
add name=ipink profile=10MB service=pppoe
add comment=Selegi name=bintang profile=5MB service=pppoe
add name=sisi profile=5MB service=pppoe
add name=sukron profile=8MB service=pppoe
add name=farik profile=8MB service=pppoe
add name=dodik profile=3MB service=pppoe
add name=hendri profile=5MB service=pppoe
add name=hari profile=5MB service=pppoe
add comment=Ngimbang name=heru profile=8MB service=pppoe
add comment=Ngimbang name=asyifa profile=8MB service=pppoe
add name=jonatan profile=3MB service=pppoe
add comment=***pppppppp name=sdblawi profile=20MB service=pppoe
add name=rejeki profile=8MB service=pppoe
add name=farid profile=5MB service=pppoe
add name=army profile=5MB service=pppoe
add comment=Ngimbang name=asri profile=5MB service=pppoe
add name=davin profile=8MB service=pppoe
add name=rika profile=5MB service=pppoe
add name=farezselegi profile=5MB service=pppoe
add name=mashud profile=5MB service=pppoe
add comment=Katar name=ardi profile=5MB service=pppoe
add name=sawen-tatak profile=5MB service=pppoe
add comment=Sawen name=dedi profile=5MB service=pppoe
add comment=Sawen name=delasawen profile=3MB service=pppoe
add name=ridwan profile=5MB service=pppoe
add caller-id=40:EE:15:08:9D:8D comment=pr-munung name=takim profile=5MB \
    service=pppoe
add caller-id=5C:92:5E:34:D4:41 comment=Munung name=devia profile=5MB \
    service=pppoe
add caller-id=D8:47:32:2F:34:D9 comment=pr-munung name=mungki profile=5MB \
    service=pppoe
add comment=pr-munung name=rusmiadi profile=5MB service=pppoe
add name=mipandak profile=5MB service=pppoe
add name=pandak-angga profile=8MB service=pppoe
add name=amin-munung profile=3MB service=pppoe
add name=reno profile=3MB service=pppoe
add name=nabil profile=5MB service=pppoe
add name=aldino-blawi profile=3MB service=pppoe
add comment=*** name=munung-masno profile=5MB service=pppoe
add name=omahkopi profile=5MB service=pppoe
add name=firlina profile=3MB service=pppoe
add name=tri profile=3MB service=pppoe
add comment=Bebet name=Aurel profile=5MB service=pppoe
add name=anik profile=2MB service=pppoe
add name=Blawi-Wahono profile=5MB service=pppoe
add comment=*** name=gita-ngimbang profile=3MB service=pppoe
add comment=*** name=yopi profile=3MB service=pppoe
add name=lukman profile=3MB service=pppoe
add comment=FREE name=bebet-aqil profile=3MB service=pppoe
add name=duri-alikurnia profile=10MB service=pppoe
add comment=jedung name=pras profile=5MB service=pppoe
add name=munung-faris profile=5MB service=pppoe
add name=Blawi-Ronal profile=3MB service=pppoe
add name=ayong profile=5MB service=pppoe
add name=wawan-ngimbang profile=5MB service=pppoe
add name=duri-agus profile=3MB service=pppoe
add name=duri-dio profile=5MB service=pppoe
add name=ica profile=20MB service=pppoe
add name=sendanggede-gendis profile=10MB service=pppoe
add name=rosita profile=5MB service=pppoe
add name=selegi-teman profile=150K-OLT service=pppoe
add name=duri-yayuk profile=5MB service=pppoe
add name=bebet-ria profile=5MB service=pppoe
add name=imelda profile=isolir service=pppoe
add comment="Ngimbang pppppp" name=ahhas profile=30MB service=pppoe
add name=kevin profile=5MB service=pppoe
add comment="mikrotik-Vian pppppppp" name=tez profile=2MB service=pppoe
add name=munung-santi profile=5MB service=pppoe
add caller-id=CC:2D:21:DB:B4:28 comment=munung name=masno profile=5MB \
    service=pppoe
add name=slegi-sumari profile=5MB service=pppoe
add name=sawen-dia profile=5MB service=pppoe
add name=yesi-selegi profile=5MB service=pppoe
add name=selegi-kiah profile=150K-OLT service=pppoe
add name=slegi-wulan profile=5MB service=pppoe
add name=bujel-ayu profile=5MB service=pppoe
add name=kendong-leni profile=5MB service=pppoe
add comment=gurid name=jojo profile=5MB service=pppoe
add name=duri-almira profile=5MB service=pppoe
add name=selegi-desi profile=5MB service=pppoe
add comment="Di pasang di Kojek" name=munung-edit profile=2MB-FREE service=\
    pppoe
add comment=Selegi name=adiatama profile=5MB service=pppoe
add name=santi profile=5MB service=pppoe
add comment=sawen name=kristina profile=5MB service=pppoe
add name=pandak-tutik profile=5MB service=pppoe
add name=jedung-anang profile=5MB service=pppoe
add name=munung-edi profile=5MB service=pppoe
add name=selegi-iin profile=150K-OLT service=pppoe
add name=medika profile=5MB service=pppoe
add comment="[orig:3MB]" name=pandak-selli2 profile=isolir service=pppoe
add name=duri-sigit profile=5MB service=pppoe
add name=guman-salsa profile=5MB service=pppoe
add name=pandak-evi profile=5MB service=pppoe
add name=warung-sanda2 profile=5MB service=pppoe
add name=yun profile=5MB service=pppoe
add name=jedung-gian profile=5MB service=pppoe
add name=munawar-family profile=8MB service=pppoe
add comment="[orig:5MB]" name=Katar-srianto profile=5MB service=pppoe
add name=selegi_arum profile=3MB service=pppoe
add name=duri-nurul profile=5MB service=pppoe
add name=selegi-tania profile=150K-OLT service=pppoe
add name=ragil profile=5MB service=pppoe
add name=ngimbang-ridan profile=5MB service=pppoe
add name=sawen-ati profile=5MB service=pppoe
add name=Anggun profile=5MB service=pppoe
add name=selegi-heru profile=150K-OLT service=pppoe
add name=pandak-sinta profile=5MB service=pppoe
add name=ononet profile=8MB service=pppoe
add name=kendung-titik profile=5MB service=pppoe
add name=guman-jonet profile=8MB service=pppoe
add name=yeyen profile=5MB service=pppoe
add name=jedung-kenes profile=5MB service=pppoe
add name=ikwan profile=20MB service=pppoe
add name=pandak-faris profile=5MB service=pppoe
add name=sawen-pitono profile=5MB service=pppoe
add name=duri-saiful profile=5MB service=pppoe
add name=kendung-titis profile=5MB service=pppoe
add name=ngimbang-minto profile=5MB service=pppoe
add name=munung-warto profile=5MB service=pppoe
add name=ngimbang-nasgor profile=5MB service=pppoe
add name=kendung-wasis profile=5MB service=pppoe
add name=pandak-warung-hutan profile=20MB service=pppoe
add name=izam profile=5MB service=pppoe
add name=selegi-derian profile=5MB service=pppoe
add name=munung-febri profile=5MB service=pppoe
add name=gurit-vivi profile=5MB service=pppoe
add name=delek-jopi profile=8MB service=pppoe
add name=sawahan-erwan profile=150K-OLT service=pppoe
add name=karmila-novitasari profile=5MB service=pppoe
add name=tapas-ratna profile=5MB service=pppoe
add name=gurid-eka-new profile=5MB service=pppoe
add comment=ResberyPI-ServerACS name=Ngimbang profile=l2TP service=l2tp
add name=selegi-alikan profile=150K-OLT service=pppoe
add name=duri-pondok profile=3MB service=pppoe
add name=pandak-ifah profile=5MB service=pppoe
add name=terminal-budisosis profile=150K-OLT service=pppoe
add name=kendung-alistanto profile=8MB service=pppoe
add name=sawen-gita profile=150K-OLT service=pppoe
add name=kendung-dian profile=10MB service=pppoe
add name=sawen-windi profile=3MB service=pppoe
add name=sawen-lena profile=3MB service=pppoe
add name=sawahan-syaiful profile=150K-OLT service=pppoe
add name=sawahan-pras profile=150K-OLT service=pppoe
add name=sawahan-mbahpik profile=150K-OLT service=pppoe
add name=sawahan-nadi profile=150K-OLT service=pppoe
add name=sawahan-sisi profile=150K-OLT service=pppoe
add name=munung-brono profile=150K-OLT service=pppoe
add name=selegi-tower profile=20MB service=pppoe
add name=pujasera01-wr-sanda profile=150K-OLT service=pppoe
add name=selegi-istikomah profile=150K-OLT service=pppoe
add name=jedung-cintari profile=150K-OLT service=pppoe
add name=munung-pr-najma profile=150K-OLT service=pppoe
add name=munung-pr-akmal profile=150K-OLT service=pppoe
add name=munung-pr-nuril profile=150K-OLT service=pppoe
add name=munung-pr-mustafid profile=150K-OLT service=pppoe
add name=selegi-karin profile=150K-OLT service=pppoe
add comment="[orig:150K-OLT]" name=munung-pr-andi profile=isolir service=\
    pppoe
add name=munung-pr-angel profile=2MB service=pppoe
