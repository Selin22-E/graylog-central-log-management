# Graylog Kurulumu, GELF TCP ve Windows Olay Kayıtları

## 1. Docker ile Graylog Ortamı
Windows 11 üzerinde Docker Desktop ve Docker Compose ile `mongo:7.0`, `graylog/graylog-datanode:7.2` ve `graylog/graylog:7.2` servisleri ayağa kaldırılmış; `docker compose ps` ile konteynerlerin çalışma durumu kontrol edilmiş ve `http://localhost:9000` üzerinden Graylog arayüzüne erişilmiştir.

## 2. GELF TCP Input ve Bağlantı Testi
Graylog arayüzünde `System > Inputs` altında `Windows GELF TCP` (`0.0.0.0:12201`) girişi oluşturulmuş ve `Test-NetConnection 127.0.0.1 -Port 12201` ile `TcpTestSucceeded: True` doğrulanmıştır. PowerShell üzerinden gönderilen JSON tabanlı GELF test mesajı Graylog `Search` ekranında görüntülenmiştir.

## 3. Windows Olay Kayıtları ve Filtreleme
- **System ve Application:** `Get-WinEvent -LogName System -MaxEvents 5` ve `Get-WinEvent -LogName Application -MaxEvents 5` ile çekilen kayıtlar GELF TCP üzerinden gönderilmiş; `channel:System` ve `channel:Application` sorgularıyla filtrelenmiştir.
- **Security (Yönetici Yetkisi):** Security günlüğüne erişimde ilk denemede karşılaşılan yetki kısıtı, PowerShell'in yönetici olarak çalıştırılmasıyla aşılmış; `channel:Security` ile güvenlik kayıtları incelenmiştir.
- **Oturum Açma Olayları (`4624` ve `4625`):**
  - Başarılı oturum açma kayıtları (`Id=4624`): `channel:Security AND event_id:4624`
  - Başarısız oturum açma kayıtları (`Id=4625`): `channel:Security AND event_id:4625` (zaman aralığı `Last 30 days` olarak ayarlanarak geçmiş kayıt doğrulanmıştır).
