# Graylog GELF TCP (12201) portuna örnek test logu gönderme betiği
$gelf = @{
    version       = "1.1"
    host          = "Windows-PC"
    short_message = "Graylog test log Windows GELF TCP"
    timestamp     = [DateTimeOffset]::UtcNow.ToUnixTimeSeconds()
    level         = 6
} | ConvertTo-Json -Compress

$client = [System.Net.Sockets.TcpClient]::new("127.0.0.1", 12201)
$stream = $client.GetStream()
$payload = [System.Text.Encoding]::UTF8.GetBytes($gelf + [char]0)
$stream.Write($payload, 0, $payload.Length)
$stream.Close()
$client.Close()
