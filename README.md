# Graylog ile Merkezi Log Yönetimi ve Windows Olay Analizi

Bu depo; **Docker Desktop** üzerinde **Graylog 7.2**, **Graylog Data Node 7.2** ve **MongoDB 7.0** bileşenlerinin çalıştırılmasını, **GELF TCP (`12201`)** girişi üzerinden Windows olay kayıtlarının (`System`, `Application`, `Security`, `4624`, `4625`) aktarılıp filtrelenmesini ve ödev kapsamındaki diğer log kaynakları/web sunucuları (Apache, Nginx, LiteSpeed, Caddy) için genişletilebilir dokümantasyon yapısını içerir.

> **Kapsam Notu:** Mevcut raporda Graylog kurulumu, GELF TCP girişi ve Windows olay kayıtlarının (`System`, `Application`, `Security`, başarılı `4624` ve başarısız `4625` oturum açma) aktarılıp sorgulanması yer almaktadır. Winlogbeat/NXLog, GNS3 Syslog ve Apache/Nginx/LiteSpeed/Caddy log ayrıştırma adımları için genişletme bölümleri eklenmiştir.

---

## Ortam ve Bileşenler

- **Graylog Web Arayüzü:** `http://localhost:9000`
- **Konteynerler:** `graylog-mongodb-1` (`mongo:7.0`), `graylog-datanode-1` (`graylog/graylog-datanode:7.2`), `graylog-graylog-1` (`graylog/graylog:7.2`)
- **GELF TCP Input:** `Windows GELF TCP` (`0.0.0.0`, port `12201`, TLS kapalı, `Default Stream`)

---

## Kullanılan Graylog Arama Sorguları

| Analiz Amacı | Graylog Search Sorgusu |
| :--- | :--- |
| System kayıtları | `channel:System` |
| Application kayıtları | `channel:Application` |
| Security kayıtları | `channel:Security` |
| Başarılı oturum açma | `channel:Security AND event_id:4624` |
| Başarısız oturum açma | `channel:Security AND event_id:4625` |

---

## Depo İçeriği

- `README.md` — Genel özet, ortam bilgileri, arama sorguları ve depo haritası.
- `docs/graylog-windows-log-analizi.md` — Kurulum, GELF TCP testleri, Windows olay aktarımları ve filtreleme bulguları.
- `docs/ek-kaynaklar-ve-web-sunucu-loglari.md` — Winlogbeat/NXLog, GNS3 Syslog ve Apache, Nginx, LiteSpeed, Caddy log ayrıştırma çalışma alanı.
- `scripts/send-gelf-test.ps1` — GELF TCP üzerinden test mesajı göndermeye yönelik PowerShell örneği.
