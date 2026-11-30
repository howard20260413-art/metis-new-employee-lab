# METIS Linux 基礎關卡：新進員工 10 任務與定期考核
# 平台會讓容器保持運作（keep_alive），所以這裡不需要 CMD。
FROM debian:stable-slim

RUN apt-get update && apt-get install -y --no-install-recommends \
    procps tar gzip grep sed vim nano coreutils findutils \
    && rm -rf /var/lib/apt/lists/* \
    && useradd -m -s /bin/bash student

# 建立工作目錄、干擾目錄與模擬日誌目錄
RUN mkdir -p /home/student/old_backup /home/student/docs /home/student/archive_ref /home/student/.system_audit /var/log/office \
    && chown -R student:student /home/student /var/log/office

# 複製一般工作檔案、干擾檔與參考文件
COPY --chown=student:student --chmod=0644 home/welcome.txt home/temp.log home/config.conf home/salary.csv home/notes_draft.txt /home/student/
COPY --chown=student:student --chmod=0644 home/docs/ /home/student/docs/
COPY --chown=student:student --chmod=0644 home/archive_ref/ /home/student/archive_ref/
COPY --chown=student:student --chmod=0644 home/syslog /var/log/office/syslog

# 複製考核線索檔案與模擬背景檢查腳本
COPY --chown=student:student --chmod=0644 home/.system_audit/audit_clue.txt /home/student/.system_audit/audit_clue.txt
COPY --chown=student:student --chmod=0755 home/.system_audit/worker_monitor.sh /home/student/.system_audit/worker_monitor.sh

# 啟動模擬背景行程供進程排查練習
RUN echo 'pgrep -f "worker_monitor.sh" >/dev/null || (nohup /home/student/.system_audit/worker_monitor.sh >/dev/null 2>&1 &)' >> /etc/bash.bashrc
