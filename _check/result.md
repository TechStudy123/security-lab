
## 環境

```
$ uname -a; nproc; free -h; df -h /workspaces /tmp | cat; id; echo USER=$USER; pwd; ls -ld /workspaces/*
Linux codespaces-567f4a 6.8.0-1070-azure #78~22.04.1-Ubuntu SMP Thu Sep 24 18:46:45 UTC 2026 x86_64 x86_64 x86_64 GNU/Linux
2
               total        used        free      shared  buff/cache   available
Mem:           7.8Gi       2.1Gi       139Mi        63Mi       5.8Gi       5.6Gi
Swap:             0B          0B          0B
Filesystem      Size  Used Avail Use% Mounted on
/dev/loop4       32G   16G   15G  52% /workspaces
/dev/sdb1        44G  3.0G   39G   8% /tmp
uid=1000(vscode) gid=1000(vscode) groups=1000(vscode)
USER=vscode
/workspaces/security-lab/_check
drwxrwxrwx+ 5 vscode root 4096 Dec  8 04:37 /workspaces/security-lab
[rc=0 time=0.02s]
```
```
$ openssl version; python3 --version; nft --version; dig -v; curl --version | head -1; pip-audit --version; sha256sum --version | head -1; git --version
OpenSSL 3.0.13 30 Jan 2024 (Library: OpenSSL 3.0.13 30 Jan 2024)
Python 3.12.3
nftables v1.0.9 (Old Doc Yak #3)
DiG 9.18.39-0ubuntu0.24.04.9-Ubuntu
curl 8.5.0 (x86_64-pc-linux-gnu) libcurl/8.5.0 OpenSSL/3.0.13 zlib/1.3 brotli/1.1.0 zstd/1.5.5 libidn2/2.3.7 libpsl/0.21.2 (+libidn2/2.3.7) libssh/0.10.6/openssl/zlib nghttp2/1.59.0 librtmp/2.3 OpenLDAP/2.6.7
pip-audit 2.10.1
sha256sum (GNU coreutils) 9.4
git version 2.51.1
[rc=0 time=1.04s]
```

## H5b openssl enc

```
$ cd work && echo 'meeting at 3pm' > plain.txt && openssl enc -aes-256-cbc -pbkdf2 -in plain.txt -out a.enc -pass pass:abc && openssl enc -aes-256-cbc -pbkdf2 -in plain.txt -out b.enc -pass pass:abc && xxd a.enc | head -3 && xxd b.enc | head -3 && cmp a.enc b.enc; openssl enc -d -aes-256-cbc -pbkdf2 -in a.enc -pass pass:abc; openssl enc -d -aes-256-cbc -pbkdf2 -in a.enc -pass pass:xyz; echo rc=$?
bash: line 1: xxd: command not found
bash: line 1: xxd: command not found
a.enc b.enc differ: byte 9, line 1
meeting at 3pm
bad decrypt
40E7BC05D3730000:error:1C800064:Provider routines:ossl_cipher_unpadblock:bad decrypt:../providers/implementations/ciphers/ciphercommon_block.c:124:
rc=1
[rc=0 time=0.05s]
```
```
$ cd work && openssl enc -aes-256-cbc -pbkdf2 -in plain.txt -out p.enc -pass pass:abc -a && cat p.enc
U2FsdGVkX1+aPVELDYOdTYuDl/wcTTsn9DsVEmJzkCw=
[rc=0 time=0.03s]
```

## H5c sha256sum

```
$ cd work && echo 'price: 1000' > m1.txt && echo 'price: 9000' > m2.txt && sha256sum m1.txt m2.txt && sha256sum m1.txt > m1.sha256 && sha256sum -c m1.sha256 && cp m2.txt m1.txt && sha256sum -c m1.sha256
916b54c7e5c2128ee7e1c4d63d5325abd5938b6d882087850d29c38e56bec86e  m1.txt
fa97d131acdc11322a3933bb7b74bb90dcc4f62fb4768dcb581db1d90225ccfd  m2.txt
m1.txt: OK
m1.txt: FAILED
sha256sum: WARNING: 1 computed checksum did NOT match
[rc=1 time=0.02s]
```

## H5d 署名と検証

```
$ cd work && openssl genpkey -algorithm RSA -pkeyopt rsa_keygen_bits:2048 -out key.pem && openssl pkey -in key.pem -pubout -out pub.pem && head -2 pub.pem && echo 'transfer 100 yen' > msg.txt && openssl dgst -sha256 -sign key.pem -out msg.sig msg.txt && openssl dgst -sha256 -verify pub.pem -signature msg.sig msg.txt; echo 'transfer 900 yen' > msg.txt; openssl dgst -sha256 -verify pub.pem -signature msg.sig msg.txt; echo rc=$?
..........+...+...+.......+..+....+..+...+......+...+...+.......+......+.....+....+...+..+..........+.....+.+............+.....+....+......+.........+......+.....+..........+..+.......+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++*..+.....+......+..........+...+.....+.+............+..+...+...+.+...+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++*..+.......+...........+......+.+..+.......+...+...............+..+......+.......+........+.........+......+..................+....+..+.+...+.....+......+.+..+............+...+......+......+.............+.....+.......+.....+......+....+......+..+.+..+....+........+................+......+...+.....+...+..........+........+....+........+.........+......+.......+......+.....+....+.....+.+.....+.........+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
......+.......+..+.+..+....+.........+......+......+..+.+..+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++*..+..+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++*......+...+...+............+...+..+..................+.......+............+...+..................+.....+..................+..........+...........+.+..+...+.......+......+.....+.+...........+...+.+.....+....+.....+......+...+......+.+...+........+..........+.....+.........+.+...+.........+..+................+........+.+...+....................+.............+..+...........................+...+.......+...+..+.........+.+...+........+....+........+.+...........+.+...+.....+....+...+............+......+.....+......+.................................+.+......+........+.+...............+......+...+...+.....+.......+......+.....+............+....+.........+..+...+....+...........+....+...+........+.+......+..+......+......+......+....+...+.......................+....+.........+..+..........+........+................+.....+......+....+.....+......+.......+..+.+...+.........+...+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
-----BEGIN PUBLIC KEY-----
MIIBIjANBgkqhkiG9w0BAQEFAAOCAQ8AMIIBCgKCAQEAqYnr1yM7z9qsZxy9CTTI
Verified OK
4047684D42760000:error:02000068:rsa routines:ossl_rsa_verify:bad signature:../crypto/rsa/rsa_sign.c:430:
4047684D42760000:error:1C880004:Provider routines:rsa_verify:RSA lib:../providers/implementations/signature/rsa_sig.c:774:
Verification failure
rc=1
[rc=0 time=0.54s]
```
```
$ cd work && openssl genpkey -algorithm ED25519 -out ed.pem && openssl pkey -in ed.pem -pubout -out edpub.pem && openssl pkeyutl -sign -inkey ed.pem -rawin -in msg.txt -out ed.sig && openssl pkeyutl -verify -pubin -inkey edpub.pem -rawin -in msg.txt -sigfile ed.sig
Signature Verified Successfully
[rc=0 time=0.03s]
```

## H6a 証明書

```
$ echo | openssl s_client -connect www.ipa.go.jp:443 -servername www.ipa.go.jp -showcerts 2>/dev/null | grep -E 's:|i:|Verify return' 
 0 s:businessCategory = Private Organization, serialNumber = 0100-05-007126, jurisdictionC = JP, C = JP, ST = Tokyo, L = Bunkyo-ku, O = "INNOVATION PLATFORM AGENCY, JAPAN", CN = www.ipa.go.jp
   i:C = BE, O = GlobalSign nv-sa, CN = GlobalSign GCC R46 EV TLS CA 2025
 1 s:C = BE, O = GlobalSign nv-sa, CN = GlobalSign GCC R46 EV TLS CA 2025
   i:C = BE, O = GlobalSign nv-sa, CN = GlobalSign Root R46
Verify return code: 0 (ok)
[rc=0 time=0.2s]
```
```
$ echo | openssl s_client -connect www.ipa.go.jp:443 -servername www.ipa.go.jp 2>/dev/null | openssl x509 -noout -subject -issuer -dates -ext subjectAltName
subject=businessCategory = Private Organization, serialNumber = 0100-05-007126, jurisdictionC = JP, C = JP, ST = Tokyo, L = Bunkyo-ku, O = "INNOVATION PLATFORM AGENCY, JAPAN", CN = www.ipa.go.jp
issuer=C = BE, O = GlobalSign nv-sa, CN = GlobalSign GCC R46 EV TLS CA 2025
notBefore=Nov  6 10:00:19 2026 GMT
notAfter=May 24 10:00:19 2027 GMT
X509v3 Subject Alternative Name: 
    DNS:www.ipa.go.jp, DNS:ipa.go.jp
[rc=0 time=0.07s]
```

## H6b curl -v と名前の違う証明書

```
$ curl -sv -o /dev/null https://www.ipa.go.jp/ 2>&1 | grep -E '^\* (SSL|TLS|ALPN|Server certificate|  subject|  start|  expire|  issuer|  subjectAltName|Connected)|^< HTTP' | head -30
* Connected to www.ipa.go.jp (108.156.144.25) port 443
* ALPN: curl offers h2,http/1.1
* TLSv1.3 (OUT), TLS handshake, Client hello (1):
* TLSv1.3 (IN), TLS handshake, Server hello (2):
* TLSv1.3 (IN), TLS handshake, Encrypted Extensions (8):
* TLSv1.3 (IN), TLS handshake, Certificate (11):
* TLSv1.3 (IN), TLS handshake, CERT verify (15):
* TLSv1.3 (IN), TLS handshake, Finished (20):
* TLSv1.3 (OUT), TLS change cipher, Change cipher spec (1):
* TLSv1.3 (OUT), TLS handshake, Finished (20):
* SSL connection using TLSv1.3 / TLS_AES_128_GCM_SHA256 / X25519 / RSASSA-PSS
* ALPN: server accepted h2
* Server certificate:
* TLSv1.3 (IN), TLS handshake, Newsession Ticket (4):
< HTTP/2 200 
[rc=0 time=0.19s]
```
```
$ curl -sv -o /dev/null https://wrong.host.badssl.com/ 2>&1 | tail -8
*  start date: Dec  1 20:02:53 2026 GMT
*  expire date: Mar  1 20:02:52 2027 GMT
*  subjectAltName does not match wrong.host.badssl.com
* SSL: no alternative certificate subject name matches target host name 'wrong.host.badssl.com'
* Closing connection
} [5 bytes data]
* TLSv1.2 (OUT), TLS alert, close notify (256):
} [2 bytes data]
[rc=0 time=3.25s]
```
```
$ curl -sv -o /dev/null https://expired.badssl.com/ 2>&1 | tail -6
* TLSv1.2 (IN), TLS handshake, Certificate (11):
{ [4323 bytes data]
* TLSv1.2 (OUT), TLS alert, certificate expired (557):
} [2 bytes data]
* SSL certificate problem: certificate has expired
* Closing connection
[rc=0 time=1.66s]
```
```
$ curl -sv -o /dev/null https://self-signed.badssl.com/ 2>&1 | tail -6
* TLSv1.2 (IN), TLS handshake, Certificate (11):
{ [903 bytes data]
* TLSv1.2 (OUT), TLS alert, unknown CA (560):
} [2 bytes data]
* SSL certificate problem: self-signed certificate
* Closing connection
[rc=0 time=0.65s]
```

## H7a パスワードの強さ（計算）

```
$ python3 -c 'import math
for n,c in [(8,26),(8,62),(12,62),(16,26),(16,94)]:
  print(n,c,f"{c**n:.2e}", round(n*math.log2(c),1))'
8 26 2.09e+11 37.6
8 62 2.18e+14 47.6
12 62 3.23e+21 71.5
16 26 4.36e+22 75.2
16 94 3.72e+31 104.9
[rc=0 time=0.02s]
```

## H7b ソルトとストレッチング

```
$ python3 -c 'import hashlib,os,time
pw=b"sakura2026"
print(hashlib.sha256(pw).hexdigest())
for i in range(2):
  s=os.urandom(16); print(s.hex(), hashlib.sha256(s+pw).hexdigest())
for it in [1,10000,100000,600000]:
  t=time.time(); hashlib.pbkdf2_hmac("sha256",pw,b"salt",it); print(it, round(time.time()-t,3))'
3decd4ab19dee100b40b5ec12d04da2f15fe15367564bb000424faa47bacf2ab
59bfebfedb46ae174117c0696afbe514 628fff5fb6c6d627eb64cc762c51d7c35339580a88af05ff1734b7843e318a46
59ddc93d1aab885fd02dd7fafe765549 bc97c44edb0e7a1445451184d777399421b490ffac30ae2fd1a938d4e1f8b49c
1 0.0
10000 0.004
100000 0.03
600000 0.212
[rc=0 time=0.27s]
```

## H7c Linux の権限

```
$ sudo userdel -r alice 2>/dev/null; sudo userdel -r bob 2>/dev/null; sudo groupdel sales 2>/dev/null; sudo rm -rf /srv/share; sudo -n -l | tail -2
User vscode may run the following commands on codespaces-567f4a:
    (ALL : ALL) NOPASSWD: ALL
[rc=0 time=0.08s]
```
```
$ sudo useradd -m alice && sudo useradd -m bob && sudo groupadd sales && sudo usermod -aG sales alice && sudo mkdir -p /srv/share && echo secret | sudo tee /srv/share/plan.txt >/dev/null && sudo chown alice:sales /srv/share/plan.txt && sudo chmod 640 /srv/share/plan.txt && ls -l /srv/share && sudo -u alice cat /srv/share/plan.txt; sudo -u bob cat /srv/share/plan.txt; echo rc=$?; id alice; id bob
total 4
-rw-r----- 1 alice sales 7 Dec  8 04:39 plan.txt
secret
cat: /srv/share/plan.txt: Permission denied
rc=1
uid=1001(alice) gid=1001(alice) groups=1001(alice),1003(sales)
uid=1002(bob) gid=1002(bob) groups=1002(bob)
[rc=0 time=0.46s]
```
```
$ sudo userdel -r alice; sudo userdel -r bob; sudo groupdel sales; sudo rm -rf /srv/share; echo cleaned
userdel: alice mail spool (/var/mail/alice) not found
userdel: bob mail spool (/var/mail/bob) not found
cleaned
[rc=0 time=0.18s]
```

## H8a nftables

```
$ sudo nft list ruleset | head -20; echo ---; (cd work && nohup python3 -m http.server 8080 >/dev/null 2>&1 & nohup python3 -m http.server 8081 --directory /tmp >/dev/null 2>&1 &) ; sleep 2; curl -s -o /dev/null -w '8080:%{http_code}\n' http://127.0.0.1:8080/; curl -s -o /dev/null -w '8081:%{http_code}\n' http://127.0.0.1:8081/
---
8080:200
8081:200
[rc=0 time=2.05s]
```
```
$ sudo nft add table inet lab && sudo nft add chain inet lab input '{ type filter hook input priority 0; policy accept; }' && sudo nft add rule inet lab input tcp dport 8081 drop && sudo nft list table inet lab && curl -s -o /dev/null --max-time 3 -w '8080:%{http_code}\n' http://127.0.0.1:8080/; curl -s -o /dev/null --max-time 3 -w '8081:%{http_code}\n' http://127.0.0.1:8081/; echo rc=$?
table inet lab {
	chain input {
		type filter hook input priority filter; policy accept;
		tcp dport 8081 drop
	}
}
8080:200
8081:000
rc=28
[rc=0 time=3.09s]
```
```
$ sudo nft insert rule inet lab input tcp dport 8081 accept && sudo nft -a list table inet lab && curl -s -o /dev/null --max-time 3 -w '8081:%{http_code}\n' http://127.0.0.1:8081/
table inet lab { # handle 1
	chain input { # handle 1
		type filter hook input priority filter; policy accept;
		tcp dport 8081 accept # handle 3
		tcp dport 8081 drop # handle 2
	}
}
8081:200
[rc=0 time=0.04s]
```
```
$ sudo nft delete table inet lab; sudo nft add table inet lab2 && sudo nft add chain inet lab2 input '{ type filter hook input priority 0; policy drop; }' && sudo nft add rule inet lab2 input iif lo tcp dport 8080 accept && curl -s -o /dev/null --max-time 3 -w '8080:%{http_code}\n' http://127.0.0.1:8080/; curl -s -o /dev/null --max-time 3 -w '8081:%{http_code}\n' http://127.0.0.1:8081/; sudo nft delete table inet lab2; echo deleted; pkill -f 'http.server 808' ; echo stopped
8080:000
8081:000
deleted
[rc=143 time=6.09s]
```
```
$ ss -ltnp | head; unshare -rn true && echo unshare_ok
State  Recv-Q Send-Q Local Address:Port  Peer Address:PortProcess                              
LISTEN 0      4096       127.0.0.1:39933      0.0.0.0:*                                        
LISTEN 0      511        127.0.0.1:39559      0.0.0.0:*    users:(("MainThread",pid=451,fd=21))
LISTEN 0      128          0.0.0.0:2000       0.0.0.0:*                                        
LISTEN 0      4096   127.0.0.53%lo:53         0.0.0.0:*                                        
LISTEN 0      511        127.0.0.1:45780      0.0.0.0:*    users:(("MainThread",pid=516,fd=31))
LISTEN 0      4096       127.0.0.1:13005      0.0.0.0:*                                        
LISTEN 0      4096       127.0.0.1:12563      0.0.0.0:*                                        
LISTEN 0      512        127.0.0.1:16636      0.0.0.0:*                                        
LISTEN 0      512        127.0.0.1:16635      0.0.0.0:*                                        
unshare: unshare failed: Operation not permitted
[rc=1 time=0.06s]
```

## H8b dig SPF DMARC

```
$ dig +short TXT ipa.go.jp; dig +short TXT _dmarc.ipa.go.jp; dig +short MX ipa.go.jp; dig +short TXT _dmarc.gmail.com
"ms-domain-verification=b6a219ae-62cd-439c-be6e-8dc35635d1ab"
"ri43gt2es2iath7tcvd1n4n9ha"
"n5bb8v4ke9bk0638m5h78cv168"
"ms-domain-verification=6a9ce6b6-741d-4aea-8ccb-9c59b8bbc4d9"
"v=spf1 mx ip4:192.218.88.1 ip4:192.218.88.4 ip4:192.218.88.11 ip4:192.218.88.231 ip4:202.176.10.23 ip4:202.229.31.220 ip4:202.229.63.232 ip4:202.229.63.234 ip4:202.229.63.238 ip4:202.229.63.243 ip4:210.168.45.67 ip4:133.163.199.192/28 ip4:165.76.159.196/3" "0 include:44875663.spf10.hubspotemail.net include:crmstyle.com include:spf.protection.outlook.com -all"
"google-site-verification=l2wgilbbFBL7iu4fYIyQcyqnVtLILHqcoxLaDW6sIk0"
"i3gj5l33v2e5rkflquph70l6mp"
"MS=ms80859861"
"tpklgoudnjps8rbnr5dlqrjd18"
"google-site-verification=GlzIvwsvbHNxg6ClkukhAzg_atT16-v36aOSvvI0dlQ"
"v=DMARC1; p=none;"
10 ipa-sfw11.ipa.go.jp.
10 ipa-sfw12.ipa.go.jp.
"v=DMARC1; p=none; sp=quarantine; rua=mailto:mailauth-reports@google.com"
[rc=0 time=0.56s]
```
```
$ dig TXT _dmarc.ipa.go.jp | sed -n '1,30p'

; <<>> DiG 9.18.39-0ubuntu0.24.04.9-Ubuntu <<>> TXT _dmarc.ipa.go.jp
;; global options: +cmd
;; Got answer:
;; ->>HEADER<<- opcode: QUERY, status: NOERROR, id: 37647
;; flags: qr rd ra; QUERY: 1, ANSWER: 1, AUTHORITY: 0, ADDITIONAL: 1

;; OPT PSEUDOSECTION:
; EDNS: version: 0, flags:; udp: 65494
;; QUESTION SECTION:
;_dmarc.ipa.go.jp.		IN	TXT

;; ANSWER SECTION:
_dmarc.ipa.go.jp.	1799	IN	TXT	"v=DMARC1; p=none;"

;; Query time: 0 msec
;; SERVER: 127.0.0.53#53(127.0.0.53) (UDP)
;; WHEN: Tue Dec 08 04:40:07 UTC 2026
;; MSG SIZE  rcvd: 75

[rc=0 time=0.03s]
```

## H9a 依存関係の脆弱性

```
$ cd work && printf 'requests==2.19.1\njinja2==2.10\nurllib3==1.24.1\npyyaml==5.3\n' > requirements.txt && pip-audit -r requirements.txt --no-deps --progress-spinner off; echo rc=$?
WARNING:pip_audit._cli:--no-deps is supported, but users are encouraged to fully hash their pinned dependencies
WARNING:pip_audit._cli:Consider using a tool like `pip-compile`: https://pip-tools.readthedocs.io/en/latest/#using-hashes
ERROR:pip_audit._virtual_env:internal pip failure: ERROR: Cannot install -r requirements.txt (line 1) and urllib3==1.24.1 because these package versions have conflicting dependencies.
ERROR: ResolutionImpossible: for help visit https://pip.pypa.io/en/latest/topics/dependency-resolution/#dealing-with-dependency-conflicts

ERROR:pip_audit._cli:Failed to install packages: ['/tmp/tmppp82davb/bin/python3.12', '-m', 'pip', 'install', '--no-input', '--keyring-provider=subprocess', '--dry-run', '--report', '/tmp/tmpnc94deml/tmptc4x5y3i', '-r', 'requirements.txt']
rc=1
[rc=0 time=13.43s]
```
```
$ cd work && pip-audit -r requirements.txt --progress-spinner off -f json -o audit.json; echo rc=$?; python3 -c 'import json;d=json.load(open("audit.json"));print(sum(len(x["vulns"]) for x in d["dependencies"]))'
ERROR:pip_audit._virtual_env:internal pip failure: ERROR: Cannot install -r requirements.txt (line 1) and urllib3==1.24.1 because these package versions have conflicting dependencies.
ERROR: ResolutionImpossible: for help visit https://pip.pypa.io/en/latest/topics/dependency-resolution/#dealing-with-dependency-conflicts

ERROR:pip_audit._cli:Failed to install packages: ['/tmp/tmpsrhk1e93/bin/python3.12', '-m', 'pip', 'install', '--no-input', '--keyring-provider=subprocess', '--dry-run', '--report', '/tmp/tmp4zyojmp5/tmp_j8f1cg2', '-r', 'requirements.txt']
rc=1
Traceback (most recent call last):
  File "<string>", line 1, in <module>
FileNotFoundError: [Errno 2] No such file or directory: 'audit.json'
[rc=1 time=12.36s]
```
```
$ curl -s -o /tmp/kev.json -w '%{http_code} %{size_download}\n' https://www.cisa.gov/sites/default/files/feeds/known_exploited_vulnerabilities.json; python3 -c 'import json;d=json.load(open("/tmp/kev.json"));print(d["catalogVersion"],d["count"])'
200 1917494
2026.12.07 1815
[rc=0 time=0.19s]
```
```
$ curl -s https://api.osv.dev/v1/vulns/GHSA-j8r2-6x86-q33q | python3 -c 'import json,sys;d=json.load(sys.stdin);print(d["id"],d.get("aliases"),d.get("severity"))'
GHSA-j8r2-6x86-q33q ['CVE-2023-32681', 'PYSEC-2023-74'] [{'type': 'CVSS_V3', 'score': 'CVSS:3.1/AV:N/AC:H/PR:N/UI:R/S:C/C:H/I:N/A:N'}]
[rc=0 time=0.36s]
```
```
$ curl -s 'https://api.first.org/data/v1/epss?cve=CVE-2018-18074' | head -c 300; echo
{"status":"OK","status-code":200,"version":"1.0","access":"public","total":1,"offset":0,"limit":100,"data":[{"cve":"CVE-2018-18074","epss":"0.069250000","percentile":"0.942830000","date":"2026-12-07"}]}

[rc=0 time=0.8s]
```

## H9b セキュリティヘッダ

```
$ curl -sI https://www.ipa.go.jp/ | head -30
HTTP/2 200 
content-type: text/html
content-length: 100614
date: Tue, 08 Dec 2026 04:40:35 GMT
cache-control: no-store
server: Apache
x-frame-options: SAMEORIGIN
last-modified: Tue, 08 Dec 2026 04:39:44 GMT
accept-ranges: bytes
x-xss-protection: 1; mode=block
x-content-type-options: nosniff
x-cache: Miss from cloudfront
via: 1.1 640c029eaafcc45b2e6409e9a34bbbe4.cloudfront.net (CloudFront)
x-amz-cf-pop: SIN2-P4
x-amz-cf-id: F6_k-KII_81GY82DkmwGf2AIHnbJBNyT3qFjDjeZCxiiRCe4KcMQbw==

[rc=0 time=0.31s]
```
```
$ curl -sI https://github.com/ | grep -iE '^(strict|content-security|x-frame|x-content)' 
strict-transport-security: max-age=31536000; includeSubdomains; preload
x-frame-options: deny
x-content-type-options: nosniff
content-security-policy: default-src 'none'; base-uri 'self'; child-src github.githubassets.com github.com/assets-cdn/worker/ github.com/assets/ gist.github.com/assets-cdn/worker/; connect-src 'self' uploads.github.com www.githubstatus.com collector.github.com raw.githubusercontent.com api.github.com github-cloud.s3.amazonaws.com github-production-repository-file-5c1aeb.s3.amazonaws.com github-production-upload-manifest-file-7fdce7.s3.amazonaws.com github-production-user-asset-6210df.s3.amazonaws.com *.rel.tunnels.api.visualstudio.com wss://*.rel.tunnels.api.visualstudio.com github.githubassets.com objects-origin.githubusercontent.com copilot-proxy.githubusercontent.com proxy.individual.githubcopilot.com proxy.business.githubcopilot.com proxy.enterprise.githubcopilot.com *.actions.githubusercontent.com wss://*.actions.githubusercontent.com productionresultssa0.blob.core.windows.net productionresultssa1.blob.core.windows.net productionresultssa2.blob.core.windows.net productionresultssa3.blob.core.windows.net productionresultssa4.blob.core.windows.net productionresultssa5.blob.core.windows.net productionresultssa6.blob.core.windows.net productionresultssa7.blob.core.windows.net productionresultssa8.blob.core.windows.net productionresultssa9.blob.core.windows.net productionresultssa10.blob.core.windows.net productionresultssa11.blob.core.windows.net productionresultssa12.blob.core.windows.net productionresultssa13.blob.core.windows.net productionresultssa14.blob.core.windows.net productionresultssa15.blob.core.windows.net productionresultssa16.blob.core.windows.net productionresultssa17.blob.core.windows.net productionresultssa18.blob.core.windows.net productionresultssa19.blob.core.windows.net productionresultssa30.blob.core.windows.net productionresultssa31.blob.core.windows.net productionresultssa32.blob.core.windows.net github-production-repository-image-32fea6.s3.amazonaws.com github-production-release-asset-2e65be.s3.amazonaws.com insights.github.com wss://alive.github.com wss://alive-staging.github.com api.githubcopilot.com api.individual.githubcopilot.com api.business.githubcopilot.com api.enterprise.githubcopilot.com wss://*.wps.githubcopilot.com wss://production-copilot-host.webpubsub.azure.com wss://production-copilot-host-centralus.webpubsub.azure.com wss://production-copilot-host-centralus-02.webpubsub.azure.com wss://production-copilot-host-westus.webpubsub.azure.com wss://production-copilot-host-westus3.webpubsub.azure.com wss://production-copilot-host-eastasia.webpubsub.azure.com wss://production-copilot-host-austriaeast.webpubsub.azure.com api.github.com/cmc_internal/api/ edge.fullstory.com rs.fullstory.com; font-src github.githubassets.com; form-action 'self' github.com gist.github.com copilot-workspace.githubnext.com objects-origin.githubusercontent.com; frame-ancestors 'none'; frame-src viewscreen.githubusercontent.com notebooks.githubusercontent.com www.youtube-nocookie.com; img-src 'self' data: blob: github.githubassets.com media.githubusercontent.com camo.githubusercontent.com identicons.github.com avatars.githubusercontent.com private-avatars.githubusercontent.com github-cloud.s3.amazonaws.com objects.githubusercontent.com release-assets.githubusercontent.com secured-user-images.githubusercontent.com user-images.githubusercontent.com private-user-images.githubusercontent.com opengraph.githubassets.com repository-images.githubusercontent.com marketplace-screenshots.githubusercontent.com copilotprodattachments.blob.core.windows.net/github-production-copilot-attachments/ github-production-user-asset-6210df.s3.amazonaws.com customer-stories-feed.github.com spotlights-feed.github.com explore-feed.github.com *.googleusercontent.com objects-origin.githubusercontent.com *.githubusercontent.com images.ctfassets.net/8aevphvgewt8/; manifest-src 'self'; media-src github.com user-images.githubusercontent.com secured-user-images.githubusercontent.com private-user-images.githubusercontent.com github-production-user-asset-6210df.s3.amazonaws.com gist.github.com github.githubassets.com assets.ctfassets.net/8aevphvgewt8/ videos.ctfassets.net/8aevphvgewt8/; script-src github.githubassets.com 'sha256-+GyWTppwx1Z6N80ATXyHRHVc8ohir1rSYt/+DJPqs6w='; style-src 'unsafe-inline' github.githubassets.com; upgrade-insecure-requests; worker-src github.githubassets.com github.com/assets-cdn/worker/ github.com/assets/ gist.github.com/assets-cdn/worker/
[rc=0 time=0.1s]
```

## H10 ログ

```
$ printf 'Dec  1 09:01:02 web sshd[1]: Failed password for admin from 203.0.113.5 port 5022 ssh2\nDec  1 09:01:03 web sshd[1]: Failed password for admin from 203.0.113.5 port 5023 ssh2\nDec  1 09:01:09 web sshd[1]: Accepted password for admin from 203.0.113.5 port 5030 ssh2\n' > work/auth.log && grep 'Failed' work/auth.log | awk '{print $11}' | sort | uniq -c | sort -rn
      2 203.0.113.5
[rc=0 time=0.01s]
```

合計 49 秒
