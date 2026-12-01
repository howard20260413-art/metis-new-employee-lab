FROM debian:stable-slim

RUN apt-get update && apt-get install -y --no-install-recommends \
    sudo timedatectl file locales procps tar gzip grep sed vim nano coreutils findutils \
    && sed -i 's/# C.UTF-8 UTF-8/C.UTF-8 UTF-8/' /etc/locale.gen \
    && locale-gen \
    && rm -rf /var/lib/apt/lists/* \
    && useradd -m -s /bin/bash student

ENV LANG=C.UTF-8
ENV LC_ALL=C.UTF-8

# 設定 vim 與 nano 預設 UTF-8 編碼避免中文亂碼
RUN echo "set encoding=utf-8\nset fileencodings=utf-8,ucs-bom,big5,latin1" >> /etc/vim/vimrc.local \
    && echo "set utf8" >> /etc/nanorc

RUN mkdir -p /home/student/old_backup /home/student/docs /home/student/archive_ref \
    /home/student/process_catalog /home/student/.daemons /var/log/office /var/tmp/.incident_drop \
    && chown -R student:student /home/student /var/log/office /var/tmp/.incident_drop

COPY --chown=student:student --chmod=0644 home/welcome.txt home/temp.log home/config.conf home/salary.csv home/notes_draft.txt /home/student/
COPY --chown=student:student --chmod=0644 home/docs/ /home/student/docs/
COPY --chown=student:student --chmod=0644 home/archive_ref/ /home/student/archive_ref/
COPY --chown=student:student --chmod=0644 home/process_catalog/ /home/student/process_catalog/
COPY --chown=student:student --chmod=0644 home/syslog /var/log/office/syslog
COPY --chown=student:student --chmod=0755 home/.daemons/ /home/student/.daemons/

# 製作綜合情境題專用的受竄改封存包裹（內含權限 000 與 Base64 編碼的機密稽核檔）
COPY --chown=student:student incident_stage/ /tmp/incident_build/
RUN chmod 000 /tmp/incident_build/secret_audit.dat \
    && chmod 0644 /tmp/incident_build/decoy_readme.txt \
    && tar -czf /var/tmp/.incident_drop/leaked_bundle.tar.gz -C /tmp/incident_build . \
    && chown student:student /var/tmp/.incident_drop/leaked_bundle.tar.gz \
    && rm -rf /tmp/incident_build

# 啟動 3 個白名單正常行程 + 1 個未授權異常行程
RUN cat << 'EOF' >> /etc/bash.bashrc
for daemon in health_check.sh log_rotator.sh backup_agent.sh sync_shadow_dump.sh; do
    pgrep -f "$daemon" >/dev/null || (nohup /home/student/.daemons/$daemon >/dev/null 2>&1 &)
done
EOF
