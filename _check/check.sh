#!/usr/bin/env bash
# 実機確認用（確認が済んだらリポジトリから消す）
cd "$(dirname "$0")"
OUT=result.md
W=work; rm -rf $W; mkdir -p $W
: > $OUT
sec(){ echo -e "\n## $1\n" >> $OUT; }
run(){ echo '```' >> $OUT; echo "\$ $*" >> $OUT; local s=$(date +%s.%N); bash -c "$*" >> $OUT 2>&1; local rc=$?; local e=$(date +%s.%N); echo "[rc=$rc time=$(python3 -c "print(round($e-$s,2))")s]" >> $OUT; echo '```' >> $OUT; }
T0=$(date +%s)
sec "環境"
run "uname -a; nproc; free -h; df -h /workspaces /tmp | cat; id; echo USER=\$USER; pwd; ls -ld /workspaces/*"
run "openssl version; python3 --version; nft --version; dig -v; curl --version | head -1; pip-audit --version; sha256sum --version | head -1; git --version"
sec "H5b openssl enc"
run "cd $W && echo 'meeting at 3pm' > plain.txt && openssl enc -aes-256-cbc -pbkdf2 -in plain.txt -out a.enc -pass pass:abc && openssl enc -aes-256-cbc -pbkdf2 -in plain.txt -out b.enc -pass pass:abc && xxd a.enc | head -3 && xxd b.enc | head -3 && cmp a.enc b.enc; openssl enc -d -aes-256-cbc -pbkdf2 -in a.enc -pass pass:abc; openssl enc -d -aes-256-cbc -pbkdf2 -in a.enc -pass pass:xyz; echo rc=\$?"
run "cd $W && openssl enc -aes-256-cbc -pbkdf2 -in plain.txt -out p.enc -pass pass:abc -a && cat p.enc"
sec "H5c sha256sum"
run "cd $W && echo 'price: 1000' > m1.txt && echo 'price: 9000' > m2.txt && sha256sum m1.txt m2.txt && sha256sum m1.txt > m1.sha256 && sha256sum -c m1.sha256 && cp m2.txt m1.txt && sha256sum -c m1.sha256"
sec "H5d 署名と検証"
run "cd $W && openssl genpkey -algorithm RSA -pkeyopt rsa_keygen_bits:2048 -out key.pem && openssl pkey -in key.pem -pubout -out pub.pem && head -2 pub.pem && echo 'transfer 100 yen' > msg.txt && openssl dgst -sha256 -sign key.pem -out msg.sig msg.txt && openssl dgst -sha256 -verify pub.pem -signature msg.sig msg.txt; echo 'transfer 900 yen' > msg.txt; openssl dgst -sha256 -verify pub.pem -signature msg.sig msg.txt; echo rc=\$?"
run "cd $W && openssl genpkey -algorithm ED25519 -out ed.pem && openssl pkey -in ed.pem -pubout -out edpub.pem && openssl pkeyutl -sign -inkey ed.pem -rawin -in msg.txt -out ed.sig && openssl pkeyutl -verify -pubin -inkey edpub.pem -rawin -in msg.txt -sigfile ed.sig"
sec "H6a 証明書"
run "echo | openssl s_client -connect www.ipa.go.jp:443 -servername www.ipa.go.jp -showcerts 2>/dev/null | grep -E 's:|i:|Verify return' "
run "echo | openssl s_client -connect www.ipa.go.jp:443 -servername www.ipa.go.jp 2>/dev/null | openssl x509 -noout -subject -issuer -dates -ext subjectAltName"
sec "H6b curl -v と名前の違う証明書"
run "curl -sv -o /dev/null https://www.ipa.go.jp/ 2>&1 | grep -E '^\* (SSL|TLS|ALPN|Server certificate|  subject|  start|  expire|  issuer|  subjectAltName|Connected)|^< HTTP' | head -30"
run "curl -sv -o /dev/null https://wrong.host.badssl.com/ 2>&1 | tail -8"
run "curl -sv -o /dev/null https://expired.badssl.com/ 2>&1 | tail -6"
run "curl -sv -o /dev/null https://self-signed.badssl.com/ 2>&1 | tail -6"
sec "H7a パスワードの強さ（計算）"
run "python3 -c 'import math
for n,c in [(8,26),(8,62),(12,62),(16,26),(16,94)]:
  print(n,c,f\"{c**n:.2e}\", round(n*math.log2(c),1))'"
sec "H7b ソルトとストレッチング"
run "python3 -c 'import hashlib,os,time
pw=b\"sakura2026\"
print(hashlib.sha256(pw).hexdigest())
for i in range(2):
  s=os.urandom(16); print(s.hex(), hashlib.sha256(s+pw).hexdigest())
for it in [1,10000,100000,600000]:
  t=time.time(); hashlib.pbkdf2_hmac(\"sha256\",pw,b\"salt\",it); print(it, round(time.time()-t,3))'"
sec "H7c Linux の権限"
run "sudo userdel -r alice 2>/dev/null; sudo userdel -r bob 2>/dev/null; sudo groupdel sales 2>/dev/null; sudo rm -rf /srv/share; sudo -n -l | tail -2"
run "sudo useradd -m alice && sudo useradd -m bob && sudo groupadd sales && sudo usermod -aG sales alice && sudo mkdir -p /srv/share && echo secret | sudo tee /srv/share/plan.txt >/dev/null && sudo chown alice:sales /srv/share/plan.txt && sudo chmod 640 /srv/share/plan.txt && ls -l /srv/share && sudo -u alice cat /srv/share/plan.txt; sudo -u bob cat /srv/share/plan.txt; echo rc=\$?; id alice; id bob"
run "sudo userdel -r alice; sudo userdel -r bob; sudo groupdel sales; sudo rm -rf /srv/share; echo cleaned"
sec "H8a nftables"
run "sudo nft list ruleset | head -20; echo ---; (cd $W && nohup python3 -m http.server 8080 >/dev/null 2>&1 & nohup python3 -m http.server 8081 --directory /tmp >/dev/null 2>&1 &) ; sleep 2; curl -s -o /dev/null -w '8080:%{http_code}\n' http://127.0.0.1:8080/; curl -s -o /dev/null -w '8081:%{http_code}\n' http://127.0.0.1:8081/"
run "sudo nft add table inet lab && sudo nft add chain inet lab input '{ type filter hook input priority 0; policy accept; }' && sudo nft add rule inet lab input tcp dport 8081 drop && sudo nft list table inet lab && curl -s -o /dev/null --max-time 3 -w '8080:%{http_code}\n' http://127.0.0.1:8080/; curl -s -o /dev/null --max-time 3 -w '8081:%{http_code}\n' http://127.0.0.1:8081/; echo rc=\$?"
run "sudo nft insert rule inet lab input tcp dport 8081 accept && sudo nft -a list table inet lab && curl -s -o /dev/null --max-time 3 -w '8081:%{http_code}\n' http://127.0.0.1:8081/"
run "sudo nft delete table inet lab; sudo nft add table inet lab2 && sudo nft add chain inet lab2 input '{ type filter hook input priority 0; policy drop; }' && sudo nft add rule inet lab2 input iif lo tcp dport 8080 accept && curl -s -o /dev/null --max-time 3 -w '8080:%{http_code}\n' http://127.0.0.1:8080/; curl -s -o /dev/null --max-time 3 -w '8081:%{http_code}\n' http://127.0.0.1:8081/; sudo nft delete table inet lab2; echo deleted; pkill -f 'http.server 808' ; echo stopped"
run "ss -ltnp | head; unshare -rn true && echo unshare_ok"
sec "H8b dig SPF DMARC"
run "dig +short TXT ipa.go.jp; dig +short TXT _dmarc.ipa.go.jp; dig +short MX ipa.go.jp; dig +short TXT _dmarc.gmail.com"
run "dig TXT _dmarc.ipa.go.jp | sed -n '1,30p'"
sec "H9a 依存関係の脆弱性"
run "cd $W && printf 'requests==2.19.1\njinja2==2.10\nurllib3==1.24.1\npyyaml==5.3\n' > requirements.txt && pip-audit -r requirements.txt --no-deps --progress-spinner off; echo rc=\$?"
run "cd $W && pip-audit -r requirements.txt --progress-spinner off -f json -o audit.json; echo rc=\$?; python3 -c 'import json;d=json.load(open(\"audit.json\"));print(sum(len(x[\"vulns\"]) for x in d[\"dependencies\"]))'"
run "curl -s -o /tmp/kev.json -w '%{http_code} %{size_download}\n' https://www.cisa.gov/sites/default/files/feeds/known_exploited_vulnerabilities.json; python3 -c 'import json;d=json.load(open(\"/tmp/kev.json\"));print(d[\"catalogVersion\"],d[\"count\"])'"
run "curl -s https://api.osv.dev/v1/vulns/GHSA-j8r2-6x86-q33q | python3 -c 'import json,sys;d=json.load(sys.stdin);print(d[\"id\"],d.get(\"aliases\"),d.get(\"severity\"))'"
run "curl -s 'https://api.first.org/data/v1/epss?cve=CVE-2018-18074' | head -c 300; echo"
sec "H9b セキュリティヘッダ"
run "curl -sI https://www.ipa.go.jp/ | head -30"
run "curl -sI https://github.com/ | grep -iE '^(strict|content-security|x-frame|x-content)' "
sec "H10 ログ"
run "printf 'Dec  1 09:01:02 web sshd[1]: Failed password for admin from 203.0.113.5 port 5022 ssh2\nDec  1 09:01:03 web sshd[1]: Failed password for admin from 203.0.113.5 port 5023 ssh2\nDec  1 09:01:09 web sshd[1]: Accepted password for admin from 203.0.113.5 port 5030 ssh2\n' > $W/auth.log && grep 'Failed' $W/auth.log | awk '{print \$11}' | sort | uniq -c | sort -rn"
echo -e "\n合計 $(( $(date +%s) - T0 )) 秒" >> $OUT
rm -rf $W
