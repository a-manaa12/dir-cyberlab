# Dir' CyberLab — Minimal Alpine Linux Lab Image (No GUI, Terminal-first)
# Works great with v86 (open-source BSD) or WebVM on static hosting
FROM alpine:3.20

RUN apk add --no-cache \
    bash \
    coreutils \
    grep \
    findutils \
    iproute2 \
    net-tools \
    curl \
    python3 \
    sudo \
    nano \
    nmap \
    tcpdump \
    tshark

RUN adduser -D -s /bin/bash student && \
    echo "student:student" | chpasswd && \
    echo "student ALL=(ALL) NOPASSWD: /usr/bin/cat /root/admin_alert.txt" > /etc/sudoers.d/dirlab && \
    mkdir -p /home/student/labs /root

COPY labs/dir_lab_traffic.pcap /home/student/labs/dir_lab_traffic.pcap
RUN chown -R student:student /home/student/labs && \
    echo "FLAG{sudo_least_privilege}" > /root/admin_alert.txt && \
    chmod 600 /root/admin_alert.txt

USER student
WORKDIR /home/student
CMD ["/bin/bash"]
