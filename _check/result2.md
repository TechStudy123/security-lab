```
$ cd work2 && printf 'requests==2.19.1\nurllib3==1.23\njinja2==2.10\nflask==0.12.2\n' > requirements.txt && pip-audit -r requirements.txt --no-deps --disable-pip --progress-spinner off; echo rc=$?
WARNING:pip_audit._cli:--no-deps is supported, but users are encouraged to fully hash their pinned dependencies
WARNING:pip_audit._cli:Consider using a tool like `pip-compile`: https://pip-tools.readthedocs.io/en/latest/#using-hashes
Found 53 known vulnerabilities in 4 packages
Name     Version ID              Fix Versions
-------- ------- --------------- -------------
requests 2.19.1  PYSEC-2018-28   2.20.0
requests 2.19.1  PYSEC-2018-28   2.20.0
requests 2.19.1  PYSEC-2023-74   2.31.0
requests 2.19.1  PYSEC-2023-74   2.31.0
requests 2.19.1  PYSEC-2026-1873 2.32.0
requests 2.19.1  PYSEC-2026-1872 2.32.4
requests 2.19.1  PYSEC-2026-2275 2.33.0
requests 2.19.1  PYSEC-2026-1873 2.32.0
requests 2.19.1  PYSEC-2026-1872 2.32.4
requests 2.19.1  PYSEC-2026-2275 2.33.0
urllib3  1.23    PYSEC-2019-133  1.24.2
urllib3  1.23    PYSEC-2019-132  1.24.3
urllib3  1.23    PYSEC-2020-148  1.25.9
urllib3  1.23    PYSEC-2019-133  1.24.2
urllib3  1.23    PYSEC-2020-148  1.25.9
urllib3  1.23    PYSEC-2019-132  1.24.3
urllib3  1.23    PYSEC-2026-1995 1.26.19,2.2.2
urllib3  1.23    PYSEC-2023-192  1.26.17,2.0.6
urllib3  1.23    PYSEC-2023-192  1.26.17,2.0.6
urllib3  1.23    PYSEC-2023-207  1.24.2
urllib3  1.23    PYSEC-2023-212  1.26.18,2.0.7
urllib3  1.23    PYSEC-2023-207  1.24.2
urllib3  1.23    PYSEC-2023-212  1.26.18,2.0.7
urllib3  1.23    PYSEC-2026-1999 2.5.0
urllib3  1.23    PYSEC-2026-1994 2.6.0
urllib3  1.23    PYSEC-2026-1996 2.6.3
urllib3  1.23    PYSEC-2026-141  2.7.0
urllib3  1.23    PYSEC-2026-141  2.7.0
urllib3  1.23    PYSEC-2026-1999 2.5.0
urllib3  1.23    PYSEC-2026-1995 1.26.19,2.2.2
urllib3  1.23    PYSEC-2026-1994 2.6.0
urllib3  1.23    PYSEC-2026-1996 2.6.3
urllib3  1.23    PYSEC-2026-4177 2.8.0
jinja2   2.10    PYSEC-2021-66   2.11.3
jinja2   2.10    PYSEC-2019-217  2.10.1
jinja2   2.10    PYSEC-2019-217  2.10.1
jinja2   2.10    PYSEC-2021-66   2.11.3
jinja2   2.10    PYSEC-2026-1473 3.1.3
jinja2   2.10    PYSEC-2026-1474 3.1.4
jinja2   2.10    PYSEC-2026-1475 3.1.5
jinja2   2.10    PYSEC-2026-1471 3.1.6
jinja2   2.10    PYSEC-2026-1473 3.1.3
jinja2   2.10    PYSEC-2026-1471 3.1.6
jinja2   2.10    PYSEC-2026-1474 3.1.4
jinja2   2.10    PYSEC-2026-1475 3.1.5
flask    0.12.2  PYSEC-2019-179  1.0
flask    0.12.2  PYSEC-2018-66   0.12.3
flask    0.12.2  PYSEC-2019-179  1.0
flask    0.12.2  PYSEC-2018-66   0.12.3
flask    0.12.2  PYSEC-2023-62   2.2.5,2.3.2
flask    0.12.2  PYSEC-2023-62   2.2.5,2.3.2
flask    0.12.2  PYSEC-2026-2151 3.1.3
flask    0.12.2  PYSEC-2026-2151 3.1.3
rc=1
[rc=0 time=1.45s]
```
```
$ cd work2 && pip-audit -r requirements.txt --progress-spinner off; echo rc=$?
Found 57 known vulnerabilities in 5 packages
Name     Version ID              Fix Versions
-------- ------- --------------- -------------
requests 2.19.1  PYSEC-2018-28   2.20.0
requests 2.19.1  PYSEC-2018-28   2.20.0
requests 2.19.1  PYSEC-2023-74   2.31.0
requests 2.19.1  PYSEC-2023-74   2.31.0
requests 2.19.1  PYSEC-2026-1873 2.32.0
requests 2.19.1  PYSEC-2026-1872 2.32.4
requests 2.19.1  PYSEC-2026-2275 2.33.0
requests 2.19.1  PYSEC-2026-1873 2.32.0
requests 2.19.1  PYSEC-2026-1872 2.32.4
requests 2.19.1  PYSEC-2026-2275 2.33.0
urllib3  1.23    PYSEC-2019-133  1.24.2
urllib3  1.23    PYSEC-2019-132  1.24.3
urllib3  1.23    PYSEC-2020-148  1.25.9
urllib3  1.23    PYSEC-2019-133  1.24.2
urllib3  1.23    PYSEC-2020-148  1.25.9
urllib3  1.23    PYSEC-2019-132  1.24.3
urllib3  1.23    PYSEC-2026-1995 1.26.19,2.2.2
urllib3  1.23    PYSEC-2023-192  1.26.17,2.0.6
urllib3  1.23    PYSEC-2023-192  1.26.17,2.0.6
urllib3  1.23    PYSEC-2023-207  1.24.2
urllib3  1.23    PYSEC-2023-212  1.26.18,2.0.7
urllib3  1.23    PYSEC-2023-207  1.24.2
urllib3  1.23    PYSEC-2023-212  1.26.18,2.0.7
urllib3  1.23    PYSEC-2026-1999 2.5.0
urllib3  1.23    PYSEC-2026-1994 2.6.0
urllib3  1.23    PYSEC-2026-1996 2.6.3
urllib3  1.23    PYSEC-2026-141  2.7.0
urllib3  1.23    PYSEC-2026-141  2.7.0
urllib3  1.23    PYSEC-2026-1999 2.5.0
urllib3  1.23    PYSEC-2026-1995 1.26.19,2.2.2
urllib3  1.23    PYSEC-2026-1994 2.6.0
urllib3  1.23    PYSEC-2026-1996 2.6.3
urllib3  1.23    PYSEC-2026-4177 2.8.0
jinja2   2.10    PYSEC-2021-66   2.11.3
jinja2   2.10    PYSEC-2019-217  2.10.1
jinja2   2.10    PYSEC-2019-217  2.10.1
jinja2   2.10    PYSEC-2021-66   2.11.3
jinja2   2.10    PYSEC-2026-1473 3.1.3
jinja2   2.10    PYSEC-2026-1474 3.1.4
jinja2   2.10    PYSEC-2026-1475 3.1.5
jinja2   2.10    PYSEC-2026-1471 3.1.6
jinja2   2.10    PYSEC-2026-1473 3.1.3
jinja2   2.10    PYSEC-2026-1471 3.1.6
jinja2   2.10    PYSEC-2026-1474 3.1.4
jinja2   2.10    PYSEC-2026-1475 3.1.5
flask    0.12.2  PYSEC-2019-179  1.0
flask    0.12.2  PYSEC-2018-66   0.12.3
flask    0.12.2  PYSEC-2019-179  1.0
flask    0.12.2  PYSEC-2018-66   0.12.3
flask    0.12.2  PYSEC-2023-62   2.2.5,2.3.2
flask    0.12.2  PYSEC-2023-62   2.2.5,2.3.2
flask    0.12.2  PYSEC-2026-2151 3.1.3
flask    0.12.2  PYSEC-2026-2151 3.1.3
idna     2.7     PYSEC-2024-60   3.7
idna     2.7     PYSEC-2024-60   3.7
idna     2.7     PYSEC-2026-215  3.15
idna     2.7     PYSEC-2026-215  3.15
rc=1
[rc=0 time=7.64s]
```
```
$ cd work2 && pip-audit -r requirements.txt --no-deps --disable-pip --progress-spinner off -f json -o a.json; python3 -c 'import json;d=json.load(open("a.json"));[print(x["name"],x["version"],v["id"],v.get("aliases"),v.get("fix_versions")) for x in d["dependencies"] for v in x.get("vulns",[])]'
WARNING:pip_audit._cli:--no-deps is supported, but users are encouraged to fully hash their pinned dependencies
WARNING:pip_audit._cli:Consider using a tool like `pip-compile`: https://pip-tools.readthedocs.io/en/latest/#using-hashes
Found 53 known vulnerabilities in 4 packages
requests 2.19.1 PYSEC-2018-28 ['CVE-2018-18074', 'GHSA-x84v-xcm2-53pg'] ['2.20.0']
requests 2.19.1 PYSEC-2018-28 ['CVE-2018-18074', 'GHSA-x84v-xcm2-53pg'] ['2.20.0']
requests 2.19.1 PYSEC-2023-74 ['CVE-2023-32681', 'GHSA-j8r2-6x86-q33q'] ['2.31.0']
requests 2.19.1 PYSEC-2023-74 ['CVE-2023-32681', 'GHSA-j8r2-6x86-q33q'] ['2.31.0']
requests 2.19.1 PYSEC-2026-1873 ['CVE-2024-35195', 'GHSA-9wx4-h78v-vm56'] ['2.32.0']
requests 2.19.1 PYSEC-2026-1872 ['CVE-2024-47081', 'GHSA-9hjg-9r4m-mvj7'] ['2.32.4']
requests 2.19.1 PYSEC-2026-2275 ['CVE-2026-25645', 'GHSA-gc5v-m9x4-r6x2'] ['2.33.0']
requests 2.19.1 PYSEC-2026-1873 ['CVE-2024-35195', 'GHSA-9wx4-h78v-vm56'] ['2.32.0']
requests 2.19.1 PYSEC-2026-1872 ['CVE-2024-47081', 'GHSA-9hjg-9r4m-mvj7'] ['2.32.4']
requests 2.19.1 PYSEC-2026-2275 ['CVE-2026-25645', 'GHSA-gc5v-m9x4-r6x2'] ['2.33.0']
urllib3 1.23 PYSEC-2019-133 ['GHSA-mh33-7rrq-662w', 'CVE-2019-11324'] ['1.24.2']
urllib3 1.23 PYSEC-2019-132 ['GHSA-r64q-w8jr-g9qp', 'CVE-2019-11236'] ['1.24.3']
urllib3 1.23 PYSEC-2020-148 ['CVE-2020-26137', 'GHSA-wqvq-5m8c-6g24'] ['1.25.9']
urllib3 1.23 PYSEC-2019-133 ['GHSA-mh33-7rrq-662w', 'CVE-2019-11324'] ['1.24.2']
urllib3 1.23 PYSEC-2020-148 ['CVE-2020-26137', 'GHSA-wqvq-5m8c-6g24'] ['1.25.9']
urllib3 1.23 PYSEC-2019-132 ['GHSA-r64q-w8jr-g9qp', 'CVE-2019-11236'] ['1.24.3']
urllib3 1.23 PYSEC-2026-1995 ['CVE-2024-37891', 'GHSA-34jh-p97f-mpxf'] ['1.26.19', '2.2.2']
urllib3 1.23 PYSEC-2023-192 ['CVE-2023-43804', 'GHSA-v845-jxx5-vc9f'] ['1.26.17', '2.0.6']
urllib3 1.23 PYSEC-2023-192 ['CVE-2023-43804', 'GHSA-v845-jxx5-vc9f'] ['1.26.17', '2.0.6']
urllib3 1.23 PYSEC-2023-207 ['CVE-2018-25091', 'GHSA-gwvm-45gx-3cf8'] ['1.24.2']
urllib3 1.23 PYSEC-2023-212 ['GHSA-g4mx-q9vg-27p4', 'CVE-2023-45803'] ['1.26.18', '2.0.7']
urllib3 1.23 PYSEC-2023-207 ['CVE-2018-25091', 'GHSA-gwvm-45gx-3cf8'] ['1.24.2']
urllib3 1.23 PYSEC-2023-212 ['GHSA-g4mx-q9vg-27p4', 'CVE-2023-45803'] ['1.26.18', '2.0.7']
urllib3 1.23 PYSEC-2026-1999 ['CVE-2025-50181', 'GHSA-pq67-6m6q-mj2v'] ['2.5.0']
urllib3 1.23 PYSEC-2026-1994 ['CVE-2025-66471', 'GHSA-2xpw-w6gg-jr37'] ['2.6.0']
urllib3 1.23 PYSEC-2026-1996 ['CVE-2026-21441', 'GHSA-38jv-5279-wg99'] ['2.6.3']
urllib3 1.23 PYSEC-2026-141 ['CVE-2026-44431', 'GHSA-qccp-gfcp-xxvc'] ['2.7.0']
urllib3 1.23 PYSEC-2026-141 ['CVE-2026-44431', 'GHSA-qccp-gfcp-xxvc'] ['2.7.0']
urllib3 1.23 PYSEC-2026-1999 ['CVE-2025-50181', 'GHSA-pq67-6m6q-mj2v'] ['2.5.0']
urllib3 1.23 PYSEC-2026-1995 ['CVE-2024-37891', 'GHSA-34jh-p97f-mpxf'] ['1.26.19', '2.2.2']
urllib3 1.23 PYSEC-2026-1994 ['CVE-2025-66471', 'GHSA-2xpw-w6gg-jr37'] ['2.6.0']
urllib3 1.23 PYSEC-2026-1996 ['CVE-2026-21441', 'GHSA-38jv-5279-wg99'] ['2.6.3']
urllib3 1.23 PYSEC-2026-4177 ['GHSA-vxq7-64xx-v4gw', 'CVE-2026-97689'] ['2.8.0']
jinja2 2.10 PYSEC-2021-66 ['CVE-2020-28493', 'SNYK-PYTHON-JINJA2-1012994', 'GHSA-g3rq-g295-4j3m'] ['2.11.3']
jinja2 2.10 PYSEC-2019-217 ['GHSA-462w-v97r-4m45', 'CVE-2019-10906'] ['2.10.1']
jinja2 2.10 PYSEC-2019-217 ['GHSA-462w-v97r-4m45', 'CVE-2019-10906'] ['2.10.1']
jinja2 2.10 PYSEC-2021-66 ['CVE-2020-28493', 'GHSA-g3rq-g295-4j3m', 'SNYK-PYTHON-JINJA2-1012994'] ['2.11.3']
jinja2 2.10 PYSEC-2026-1473 ['GHSA-h5c8-rqwp-cp95', 'CVE-2024-22195'] ['3.1.3']
jinja2 2.10 PYSEC-2026-1474 ['CVE-2024-34064', 'GHSA-h75v-3vvj-5mfj'] ['3.1.4']
jinja2 2.10 PYSEC-2026-1475 ['GHSA-q2x7-8rv6-6q7h', 'CVE-2024-56326'] ['3.1.5']
jinja2 2.10 PYSEC-2026-1471 ['GHSA-cpwx-vrp4-4pq7', 'CVE-2025-27516'] ['3.1.6']
jinja2 2.10 PYSEC-2026-1473 ['GHSA-h5c8-rqwp-cp95', 'CVE-2024-22195'] ['3.1.3']
jinja2 2.10 PYSEC-2026-1471 ['GHSA-cpwx-vrp4-4pq7', 'CVE-2025-27516'] ['3.1.6']
jinja2 2.10 PYSEC-2026-1474 ['CVE-2024-34064', 'GHSA-h75v-3vvj-5mfj'] ['3.1.4']
jinja2 2.10 PYSEC-2026-1475 ['GHSA-q2x7-8rv6-6q7h', 'CVE-2024-56326'] ['3.1.5']
flask 0.12.2 PYSEC-2019-179 ['CVE-2019-1010083', 'GHSA-5wv5-4vpf-pj6m'] ['1.0']
flask 0.12.2 PYSEC-2018-66 ['GHSA-562c-5r94-xh97', 'CVE-2018-1000656'] ['0.12.3']
flask 0.12.2 PYSEC-2019-179 ['CVE-2019-1010083', 'GHSA-5wv5-4vpf-pj6m'] ['1.0']
flask 0.12.2 PYSEC-2018-66 ['GHSA-562c-5r94-xh97', 'CVE-2018-1000656'] ['0.12.3']
flask 0.12.2 PYSEC-2023-62 ['CVE-2023-30861', 'GHSA-m2qf-hxjv-5gpq'] ['2.2.5', '2.3.2']
flask 0.12.2 PYSEC-2023-62 ['CVE-2023-30861', 'GHSA-m2qf-hxjv-5gpq'] ['2.2.5', '2.3.2']
flask 0.12.2 PYSEC-2026-2151 ['GHSA-68rp-wp8r-4726', 'CVE-2026-27205'] ['3.1.3']
flask 0.12.2 PYSEC-2026-2151 ['GHSA-68rp-wp8r-4726', 'CVE-2026-27205'] ['3.1.3']
[rc=0 time=0.64s]
```
```
$ (nohup python3 -m http.server 8080 >/dev/null 2>&1 &); (nohup python3 -m http.server 8081 --directory /tmp >/dev/null 2>&1 &); sleep 2; sudo nft add table inet lab && sudo nft add chain inet lab input '{ type filter hook input priority 0; policy accept; }' && sudo nft add rule inet lab input iif lo tcp dport 8080 accept && sudo nft add rule inet lab input iif lo tcp dport 8081 drop && sudo nft list table inet lab; curl -s -o /dev/null --max-time 3 -w '8080:%{http_code}\n' http://127.0.0.1:8080/; curl -s -o /dev/null --max-time 3 -w '8081:%{http_code}\n' http://127.0.0.1:8081/; sudo nft delete table inet lab; echo deleted
table inet lab {
	chain input {
		type filter hook input priority filter; policy accept;
		iif "lo" tcp dport 8080 accept
		iif "lo" tcp dport 8081 drop
	}
}
8080:200
8081:000
deleted
[rc=0 time=5.09s]
```
```
$ sudo nft add table inet lab3 && sudo nft add chain inet lab3 input '{ type filter hook input priority 0; policy accept; }' && sudo nft add rule inet lab3 input iif lo ct state established,related accept && sudo nft add rule inet lab3 input iif lo tcp dport 8080 accept && sudo nft add rule inet lab3 input iif lo drop && curl -s -o /dev/null --max-time 3 -w '8080:%{http_code}\n' http://127.0.0.1:8080/; curl -s -o /dev/null --max-time 3 -w '8081:%{http_code}\n' http://127.0.0.1:8081/; sudo nft delete table inet lab3; echo deleted; curl -s -o /dev/null --max-time 3 -w 'after 8081:%{http_code}\n' http://127.0.0.1:8081/
8080:200
8081:000
deleted
after 8081:200
[rc=0 time=3.16s]
```
```
$ pkill -f 'http.server 808' ; echo stopped
[rc=143 time=0.01s]
```
```
$ apt-cache policy xxd | head -3; od -An -tx1 -N16 /bin/ls
xxd:
  Installed: (none)
  Candidate: (none)
 7f 45 4c 46 02 01 01 00 00 00 00 00 00 00 00 00
[rc=0 time=0.03s]
```
