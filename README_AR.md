# حزمة مختبر لينكس الحقيقي — منصة درع (Dir' CyberLab)

تحتوي هذه الحزمة على:
- `labs/dir_lab_traffic.pcap`: ملف التقاط حزم حقيقي (صيغة libpcap القياسية) قابل للفتح في **Wireshark** و**tshark** و**tcpdump** ويحتوي على:
  1. استعلام ورد **DNS** لاسم `portal.dir.local` -> `192.168.10.20`
  2. مصافحة **TCP** ثلاثية (`SYN` / `SYN-ACK` / `ACK`)
  3. طلب **HTTP** غير مشفر يحتوي بيانات دخول تجريبية (`DemoPassword123!`)
  4. جلسة **HTTPS (443)** مشفرة (توضح إن المحتوى غير مقروء)
  5. محاولات **SSH (22)** مشبوهة من عنوان التوثيق الآمن `203.0.113.45`
- `Dockerfile`: وصفة بناء صورة **Alpine Linux** خفيفة بدون واجهة رسومية تضم `nmap` و`tcpdump` و`tshark` و`python3` و`bash`.
- `_headers`: إعدادات الكاش الجاهزة للنشر على **Cloudflare Pages** (مجاني وبدون حد استهلاك بيانات للـ CDN).

## أوامر تجربة ملف الحزم داخل لينكس (tshark / tcpdump)
```bash
tcpdump -n -r ~/labs/dir_lab_traffic.pcap
tshark -r ~/labs/dir_lab_traffic.pcap
tshark -r ~/labs/dir_lab_traffic.pcap -Y "http" -V
tshark -r ~/labs/dir_lab_traffic.pcap -Y "dns"
tshark -r ~/labs/dir_lab_traffic.pcap -Y "tcp.port == 22"
```
