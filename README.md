# metis-new-employee-lab

[METIS](https://github.com/codedriven101/metis) 的 Linux 基礎與資安入門關卡映像：以新進員工視角完成 10 項日常工作任務（報到打卡、環境探索、檔案新增/改寫/複製/移動/清理、日誌檢視、設定編輯、打包解壓、權限收斂、行程排查），最後進入綜合情境題進行異常排查與 Flag 回報。

本專案結構對齊 `metis-linux-basics` 範本，包含 `.github/workflows/build-image.yml`、`home/`、`Dockerfile` 與 `README.md`，並內建 `vim` 與 `nano` 方便文字編輯。

## 映像

```
ghcr.io/howard20260413-art/metis-new-employee-lab:v1.0.0
```

推送 `v*` tag 時由 GitHub Actions（`.github/workflows/build-image.yml`）自動建置並推送至 `ghcr.io`。

## 在關卡編輯器怎麼填

| 欄位 | 填什麼 |
| :-- | :-- |
| 目標 → 類型 | Linux 主機 |
| 映像 | `ghcr.io/howard20260413-art/metis-new-employee-lab:v1.0.0` |
| 登入使用者 | `student`（預設） |
| shell | `/bin/bash`（預設） |
| 難度／預估時間 | easy／30m |

### 關卡流程與題目設定

* **通知與任務引導**：員工進入關卡後查看入職通知與工作清單，依序完成任務 1～10。
* **題目 1（連線打卡上班）**：確認帳號與路徑，完成報到打卡。
* **題目 2～5（工作環境探索與檔案整理）**：找到 `welcome.txt`、建立 `working/` 與 `today_log.txt`、備份 `welcome.txt` 並將 `today_log.txt` 改名為 `daily_report.txt`、清理 `temp.log` 與空目錄 `old_backup/`。
* **題目 6～10（日常維運與系統排查）**：檢視 `/var/log/office/syslog` 前後段、更新 `config.conf` 的 `PORT` 為 `8080`、打包 `backup_day1.tar.gz` 並解壓至 `test/`、將 `salary.csv` 權限設為 `600`、終止背景行程 `worker_monitor.sh`。
* **綜合情境題（定期考核：異常排查與 Flag 回報）**：完成前 10 題後依日誌與系統線索排查異常並復原狀態，提交考核 Flag（`<conceptual_placeholder>`）。

## 映像裡有什麼

| 路徑 | 擁有者／權限 | 用途 |
| :-- | :-- | :-- |
| `/home/student/welcome.txt` | student / 644 | 新進員工入職通知與 10 題任務指引 |
| `/home/student/temp.log`、`old_backup/` | student / 644 | 第 5 題需清理的暫存檔與空目錄 |
| `/home/student/notes_draft.txt`、`docs/*`、`archive_ref/*` | student / 644 | 干擾檔案與參考文件 |
| `/home/student/config.conf` | student / 644 | 服務設定檔（第 7 題需將 `PORT` 更新為 `8080`） |
| `/home/student/salary.csv` | student / 644 | 第 9 題需收斂權限為 `600` 的檔案 |
| `/var/log/office/syslog` | student / 644 | 模擬日誌與線索來源 |
| `/home/student/.system_audit/worker_monitor.sh` | student / 755 | 第 10 題與綜合考核需排查終止的背景行程腳本 |
| `/home/student/.system_audit/audit_clue.txt` | student / 644 | 綜合情境題排查線索與復原檢查說明 |

## 本機建置與驗證

```sh
docker build -t metis-new-employee-lab:dev .
docker run --rm -it -u student -w /home/student metis-new-employee-lab:dev bash
```
