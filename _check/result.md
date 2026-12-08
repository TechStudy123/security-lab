
## 環境

```
$ uname -a; nproc; free -h; df -h /workspaces /tmp | cat; id; echo USER=$USER; pwd; ls -ld /workspaces/*
Linux codespaces-1d9235 6.8.0-1070-azure #78~22.04.1-Ubuntu SMP Thu Sep 24 18:46:45 UTC 2026 x86_64 x86_64 x86_64 GNU/Linux
2
               total        used        free      shared  buff/cache   available
Mem:           7.8Gi       2.2Gi       166Mi        62Mi       5.8Gi       5.6Gi
Swap:             0B          0B          0B
Filesystem      Size  Used Avail Use% Mounted on
/dev/loop4       32G   18G   12G  60% /workspaces
/dev/sda1        44G  3.0G   39G   8% /tmp
uid=1000(vscode) gid=1000(vscode) groups=1000(vscode)
USER=vscode
/workspaces/security-lab/_check
drwxrwxrwx+ 5 vscode root 4096 Dec  8 04:30 /workspaces/security-lab
[rc=0 time=0.04s]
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
[rc=0 time=1.2s]
```

## H5b openssl enc

```
$ cd work && echo 'meeting at 3pm' > plain.txt && openssl enc -aes-256-cbc -pbkdf2 -in plain.txt -out a.enc -pass pass:abc && openssl enc -aes-256-cbc -pbkdf2 -in plain.txt -out b.enc -pass pass:abc && xxd a.enc | head -3 && xxd b.enc | head -3 && cmp a.enc b.enc; openssl enc -d -aes-256-cbc -pbkdf2 -in a.enc -pass pass:abc; openssl enc -d -aes-256-cbc -pbkdf2 -in a.enc -pass pass:xyz; echo rc=$?
bash: line 1: xxd: command not found
bash: line 1: xxd: command not found
a.enc b.enc differ: byte 9, line 1
meeting at 3pm
bad decrypt
40973F6D47750000:error:1C800064:Provider routines:ossl_cipher_unpadblock:bad decrypt:../providers/implementations/ciphers/ciphercommon_block.c:124:
rc=1
[rc=0 time=0.07s]
```
```
$ cd work && openssl enc -aes-256-cbc -pbkdf2 -in plain.txt -out p.enc -pass pass:abc -a && cat p.enc
U2FsdGVkX18oF3AFIvfRUd0F28P5dRVM+UN+Cpd7sQo=
[rc=0 time=0.02s]
```

## H5c sha256sum

```
$ cd work && echo 'price: 1000' > m1.txt && echo 'price: 9000' > m2.txt && sha256sum m1.txt m2.txt && sha256sum m1.txt > m1.sha256 && sha256sum -c m1.sha256 && cp m2.txt m1.txt && sha256sum -c m1.sha256
916b54c7e5c2128ee7e1c4d63d5325abd5938b6d882087850d29c38e56bec86e  m1.txt
fa97d131acdc11322a3933bb7b74bb90dcc4f62fb4768dcb581db1d90225ccfd  m2.txt
m1.txt: OK
m1.txt: FAILED
sha256sum: WARNING: 1 computed checksum did NOT match
[rc=1 time=0.06s]
```

## H5d 署名と検証

```
$ cd work && openssl genpkey -algorithm RSA -pkeyopt rsa_keygen_bits:2048 -out key.pem && openssl pkey -in key.pem -pubout -out pub.pem && head -2 pub.pem && echo 'transfer 100 yen' > msg.txt && openssl dgst -sha256 -sign key.pem -out msg.sig msg.txt && openssl dgst -sha256 -verify pub.pem -signature msg.sig msg.txt; echo 'transfer 900 yen' > msg.txt; openssl dgst -sha256 -verify pub.pem -signature msg.sig msg.txt; echo rc=$?
.................+...+.......+........+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++*....+...+...+......+...+..+...+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++*...+..............+..................+...+..........+..+...............+....+........+..........+...+.....+.................................+....+...........+......+.+...+..+.........+.+..+..........+........+....+..............+.+........+............+.........+................+...+..+....+............+..................+..............+......+.......+...+...............+..+.......+...+............+..+.............+..+.+..+.......+...+........+..........+.....+...+.......+..+.......+.....+.+...+..+..........+..+......+....+......+.....+.......+...+..+....+........+.+..+....+...+.....+.+......+.....................+..+...+.......+.....+.............+........+....+......+......+.........+..+....+......+.....+...+....+..+...+.......+.........+..+...+.........+................+..............+...+....+...+......+..+....+........+......+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
.+.....+....+.........+.....+...+....+........+.......+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++*...+......+..............+....+...+........+.......+...+..+...+.......+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++*....+............+........+.+......+..............+.+.....+....+.....+.+............+.....+.+..+....+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
-----BEGIN PUBLIC KEY-----
MIIBIjANBgkqhkiG9w0BAQEFAAOCAQ8AMIIBCgKCAQEAv4YQZF3PJ/pHVownl2h9
Verified OK
4037398AAE700000:error:02000068:rsa routines:ossl_rsa_verify:bad signature:../crypto/rsa/rsa_sign.c:430:
4037398AAE700000:error:1C880004:Provider routines:rsa_verify:RSA lib:../providers/implementations/signature/rsa_sig.c:774:
Verification failure
rc=1
[rc=0 time=0.52s]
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
[rc=0 time=0.19s]
```
```
$ echo | openssl s_client -connect www.ipa.go.jp:443 -servername www.ipa.go.jp 2>/dev/null | openssl x509 -noout -subject -issuer -dates -ext subjectAltName
subject=businessCategory = Private Organization, serialNumber = 0100-05-007126, jurisdictionC = JP, C = JP, ST = Tokyo, L = Bunkyo-ku, O = "INNOVATION PLATFORM AGENCY, JAPAN", CN = www.ipa.go.jp
issuer=C = BE, O = GlobalSign nv-sa, CN = GlobalSign GCC R46 EV TLS CA 2025
notBefore=Nov  6 10:00:19 2026 GMT
notAfter=May 24 10:00:19 2027 GMT
X509v3 Subject Alternative Name: 
    DNS:www.ipa.go.jp, DNS:ipa.go.jp
[rc=0 time=0.13s]
```

## H6b curl -v と名前の違う証明書

```
$ curl -sv -o /dev/null https://www.ipa.go.jp/ 2>&1 | grep -E '^\* (SSL|TLS|ALPN|Server certificate|  subject|  start|  expire|  issuer|  subjectAltName|Connected)|^< HTTP' | head -30
* Connected to www.ipa.go.jp (108.156.144.125) port 443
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
[rc=0 time=0.47s]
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
[rc=0 time=5.98s]
```
```
$ curl -sv -o /dev/null https://expired.badssl.com/ 2>&1 | tail -6
* TLSv1.2 (IN), TLS handshake, Certificate (11):
{ [4323 bytes data]
* TLSv1.2 (OUT), TLS alert, certificate expired (557):
} [2 bytes data]
* SSL certificate problem: certificate has expired
* Closing connection
[rc=0 time=0.66s]
```
```
$ curl -sv -o /dev/null https://self-signed.badssl.com/ 2>&1 | tail -6
* TLSv1.2 (IN), TLS handshake, Certificate (11):
{ [903 bytes data]
* TLSv1.2 (OUT), TLS alert, unknown CA (560):
} [2 bytes data]
* SSL certificate problem: self-signed certificate
* Closing connection
[rc=0 time=7.39s]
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
9d89e65b77703bb5e046472222889b81 d7f5736821129d4d3b3db95cb4266fe7ac475890c3d905f0d08e14cfbcb96dd8
ac7ec5614c2f580f305e97f7512e85c3 fbb8f3d4dcfb1505cff42363f66d39e7760c59fa43ee9f922f693155efebe8fc
1 0.0
10000 0.004
100000 0.035
600000 0.225
[rc=0 time=0.29s]
```

## H7c Linux の権限

```
$ sudo useradd -m alice && sudo useradd -m bob && sudo groupadd sales && sudo usermod -aG sales alice && sudo mkdir -p /srv/share && echo secret | sudo tee /srv/share/plan.txt >/dev/null && sudo chown alice:sales /srv/share/plan.txt && sudo chmod 640 /srv/share/plan.txt && ls -l /srv/share && sudo -u alice cat /srv/share/plan.txt; sudo -u bob cat /srv/share/plan.txt; echo rc=$?; id alice; id bob
total 4
-rw-r----- 1 alice sales 7 Dec  8 04:33 plan.txt
sudo: a password is required
sudo: 1 incorrect password attempt
rc=1
uid=1001(alice) gid=1001(alice) groups=1001(alice),1003(sales)
uid=1002(bob) gid=1002(bob) groups=1002(bob)
