# ZAP Scanning Report

ZAP by [Checkmarx](https://checkmarx.com/).


## Summary of Alerts

| Risk Level | Number of Alerts |
| --- | --- |
| High | 1 |
| Medium | 3 |
| Low | 4 |
| Informational | 1 |




## Insights

| Level | Reason | Site | Description | Statistic |
| --- | --- | --- | --- | --- |
| Low | Warning |  | ZAP warnings logged - see the zap.log file for details | 4    |
| Info | Informational |  | Percentage of network failures | 1 % |
| Info | Informational | http://192.168.1.7 | Percentage of responses with status code 2xx | 54 % |
| Info | Informational | http://192.168.1.7 | Percentage of responses with status code 4xx | 45 % |
| Info | Informational | http://192.168.1.7 | Percentage of endpoints with content type text/html | 100 % |
| Info | Informational | http://192.168.1.7 | Percentage of endpoints with method GET | 100 % |
| Info | Informational | http://192.168.1.7 | Count of total endpoints | 1    |
| Info | Informational | http://192.168.1.7 | Percentage of slow responses | 3 % |
| Info | Informational | https://192.168.1.7 | Percentage of endpoints with method GET | 100 % |
| Info | Informational | https://192.168.1.7 | Count of total endpoints | 1    |







## Alerts

| Name | Risk Level | Number of Instances |
| --- | --- | --- |
| Apache HTTP Server Version with Known Vulnerabilities | High | 1 |
| Content Security Policy (CSP) Header Not Set | Medium | 1 |
| HTTP Only Site | Medium | 1 |
| Missing Anti-clickjacking Header | Medium | 1 |
| Cookie No HttpOnly Flag | Low | 1 |
| Cookie without SameSite Attribute | Low | 1 |
| Server Leaks Version Information via "Server" HTTP Response Header Field | Low | 1 |
| X-Content-Type-Options Header Missing | Low | 1 |
| Session Management Response Identified | Informational | 1 |




## Alert Detail



### [ Apache HTTP Server Version with Known Vulnerabilities ](https://www.zaproxy.org/docs/alerts/20020/)



##### High (Low)

### Description

The server disclosed the version of a server side technology it is running via an HTTP response header, and that version is affected by known vulnerabilities. The version, header and vulnerabilities, listed by severity, are given in the other info. See the references for the details of each.
Note that some distributions backport security fixes without changing the version number, so check whether the fixes have actually been applied before reporting these as confirmed.

* URL: http://192.168.1.7/
  * Node Name: `http://192.168.1.7/`
  * Method: `GET`
  * Parameter: ``
  * Attack: ``
  * Evidence: `Apache/2.4.25`
  * Other Info: `The server disclosed that it is running Apache HTTP Server version 2.4.25 via the "Server" HTTP response header.

The version is followed by "Debian", so this is probably a distribution package. Distributions usually backport security fixes without changing the version, so some or all of the vulnerabilities listed may already be fixed.

118 known vulnerabilities: 0 critical, 20 high, 40 medium, 58 low.

High: CVE-2017-3167, CVE-2017-3169, CVE-2017-7659, CVE-2017-7668, CVE-2017-7679, CVE-2017-9788, CVE-2019-0211, CVE-2019-0217, CVE-2020-9490, CVE-2021-40438, CVE-2021-44790, CVE-2022-22720, CVE-2022-23943, CVE-2023-25690, CVE-2024-38472, CVE-2024-38474, CVE-2024-38475, CVE-2024-38476, CVE-2024-38477, CVE-2024-40898

Medium: CVE-2006-20001, CVE-2018-1283, CVE-2019-10081, CVE-2019-10082, CVE-2019-17567, CVE-2019-9517, CVE-2020-11993, CVE-2020-13938, CVE-2021-33193, CVE-2021-34798, CVE-2021-44224, CVE-2022-22719, CVE-2022-26377, CVE-2022-36760, CVE-2022-37436, CVE-2023-38709, CVE-2023-45802, CVE-2024-27316, CVE-2024-38473, CVE-2024-39573, CVE-2024-42516, CVE-2024-43394, CVE-2025-49812, CVE-2025-53020, CVE-2025-58098, CVE-2025-59775, CVE-2025-66200, CVE-2026-24072, CVE-2026-33006, CVE-2026-34355, CVE-2026-42528, CVE-2026-42535, CVE-2026-43951, CVE-2026-44119, CVE-2026-44186, CVE-2026-49975, CVE-2026-57941, CVE-2026-59685, CVE-2026-63292, CVE-2026-93546

Low: CVE-2017-15710, CVE-2017-15715, CVE-2017-9798, CVE-2018-11763, CVE-2018-1301, CVE-2018-1302, CVE-2018-1303, CVE-2018-1312, CVE-2018-1333, CVE-2018-17189, CVE-2018-17199, CVE-2019-0196, CVE-2019-0220, CVE-2019-10092, CVE-2019-10098, CVE-2020-1927, CVE-2020-1934, CVE-2020-35452, CVE-2021-26690, CVE-2021-26691, CVE-2021-39275, CVE-2022-22721, CVE-2022-28330, CVE-2022-28614, CVE-2022-28615, CVE-2022-29404, CVE-2022-30556, CVE-2022-31813, CVE-2023-31122, CVE-2024-24795, CVE-2024-43204, CVE-2024-47252, CVE-2025-65082, CVE-2026-28780, CVE-2026-29167, CVE-2026-29169, CVE-2026-29170, CVE-2026-33007, CVE-2026-33523, CVE-2026-33857, CVE-2026-34032, CVE-2026-34059, CVE-2026-34356, CVE-2026-42536, CVE-2026-44185, CVE-2026-44631, CVE-2026-46729, CVE-2026-47360, CVE-2026-48005, CVE-2026-56153, CVE-2026-56154, CVE-2026-58415, CVE-2026-59797, CVE-2026-63045, CVE-2026-63686, CVE-2026-73636, CVE-2026-73637, CVE-2026-79768`


Instances: 1

### Solution

Upgrade Apache HTTP Server to a supported version which includes fixes for the listed vulnerabilities. Also configure the server not to disclose its version, e.g. by setting "ServerTokens Prod" and "ServerSignature Off".

### Reference


* [ https://httpd.apache.org/security/vulnerabilities_24.html ](https://httpd.apache.org/security/vulnerabilities_24.html)
* [ https://httpd.apache.org/security/ ](https://httpd.apache.org/security/)
* [ https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2017-3167 ](https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2017-3167)
* [ https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2017-3169 ](https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2017-3169)
* [ https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2017-7659 ](https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2017-7659)
* [ https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2017-7668 ](https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2017-7668)
* [ https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2017-7679 ](https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2017-7679)
* [ https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2017-9788 ](https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2017-9788)
* [ https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2019-0211 ](https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2019-0211)
* [ https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2019-0217 ](https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2019-0217)
* [ https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2020-9490 ](https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2020-9490)
* [ https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2021-40438 ](https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2021-40438)
* [ https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2021-44790 ](https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2021-44790)
* [ https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2022-22720 ](https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2022-22720)
* [ https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2022-23943 ](https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2022-23943)
* [ https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2023-25690 ](https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2023-25690)
* [ https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2024-38472 ](https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2024-38472)
* [ https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2024-38474 ](https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2024-38474)
* [ https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2024-38475 ](https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2024-38475)
* [ https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2024-38476 ](https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2024-38476)
* [ https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2024-38477 ](https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2024-38477)
* [ https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2024-40898 ](https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2024-40898)
* [ https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2006-20001 ](https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2006-20001)
* [ https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2018-1283 ](https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2018-1283)
* [ https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2019-10081 ](https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2019-10081)
* [ https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2019-10082 ](https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2019-10082)
* [ https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2019-17567 ](https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2019-17567)
* [ https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2019-9517 ](https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2019-9517)
* [ https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2020-11993 ](https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2020-11993)
* [ https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2020-13938 ](https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2020-13938)
* [ https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2021-33193 ](https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2021-33193)
* [ https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2021-34798 ](https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2021-34798)
* [ https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2021-44224 ](https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2021-44224)
* [ https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2022-22719 ](https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2022-22719)
* [ https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2022-26377 ](https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2022-26377)
* [ https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2022-36760 ](https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2022-36760)
* [ https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2022-37436 ](https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2022-37436)
* [ https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2023-38709 ](https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2023-38709)
* [ https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2023-45802 ](https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2023-45802)
* [ https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2024-27316 ](https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2024-27316)
* [ https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2024-38473 ](https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2024-38473)
* [ https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2024-39573 ](https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2024-39573)
* [ https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2024-42516 ](https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2024-42516)
* [ https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2024-43394 ](https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2024-43394)
* [ https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2025-49812 ](https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2025-49812)
* [ https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2025-53020 ](https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2025-53020)
* [ https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2025-58098 ](https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2025-58098)
* [ https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2025-59775 ](https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2025-59775)
* [ https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2025-66200 ](https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2025-66200)
* [ https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2026-24072 ](https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2026-24072)
* [ https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2026-33006 ](https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2026-33006)
* [ https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2026-34355 ](https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2026-34355)
* [ https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2026-42528 ](https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2026-42528)
* [ https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2026-42535 ](https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2026-42535)
* [ https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2026-43951 ](https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2026-43951)
* [ https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2026-44119 ](https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2026-44119)
* [ https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2026-44186 ](https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2026-44186)
* [ https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2026-49975 ](https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2026-49975)
* [ https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2026-57941 ](https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2026-57941)
* [ https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2026-59685 ](https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2026-59685)
* [ https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2026-63292 ](https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2026-63292)
* [ https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2026-93546 ](https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2026-93546)
* [ https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2017-15710 ](https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2017-15710)
* [ https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2017-15715 ](https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2017-15715)
* [ https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2017-9798 ](https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2017-9798)
* [ https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2018-11763 ](https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2018-11763)
* [ https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2018-1301 ](https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2018-1301)
* [ https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2018-1302 ](https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2018-1302)
* [ https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2018-1303 ](https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2018-1303)
* [ https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2018-1312 ](https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2018-1312)
* [ https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2018-1333 ](https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2018-1333)
* [ https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2018-17189 ](https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2018-17189)
* [ https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2018-17199 ](https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2018-17199)
* [ https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2019-0196 ](https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2019-0196)
* [ https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2019-0220 ](https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2019-0220)
* [ https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2019-10092 ](https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2019-10092)
* [ https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2019-10098 ](https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2019-10098)
* [ https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2020-1927 ](https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2020-1927)
* [ https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2020-1934 ](https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2020-1934)
* [ https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2020-35452 ](https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2020-35452)
* [ https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2021-26690 ](https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2021-26690)
* [ https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2021-26691 ](https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2021-26691)
* [ https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2021-39275 ](https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2021-39275)
* [ https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2022-22721 ](https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2022-22721)
* [ https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2022-28330 ](https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2022-28330)
* [ https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2022-28614 ](https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2022-28614)
* [ https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2022-28615 ](https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2022-28615)
* [ https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2022-29404 ](https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2022-29404)
* [ https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2022-30556 ](https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2022-30556)
* [ https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2022-31813 ](https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2022-31813)
* [ https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2023-31122 ](https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2023-31122)
* [ https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2024-24795 ](https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2024-24795)
* [ https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2024-43204 ](https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2024-43204)
* [ https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2024-47252 ](https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2024-47252)
* [ https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2025-65082 ](https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2025-65082)
* [ https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2026-28780 ](https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2026-28780)
* [ https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2026-29167 ](https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2026-29167)
* [ https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2026-29169 ](https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2026-29169)
* [ https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2026-29170 ](https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2026-29170)
* [ https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2026-33007 ](https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2026-33007)
* [ https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2026-33523 ](https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2026-33523)
* [ https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2026-33857 ](https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2026-33857)
* [ https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2026-34032 ](https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2026-34032)
* [ https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2026-34059 ](https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2026-34059)
* [ https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2026-34356 ](https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2026-34356)
* [ https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2026-42536 ](https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2026-42536)
* [ https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2026-44185 ](https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2026-44185)
* [ https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2026-44631 ](https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2026-44631)
* [ https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2026-46729 ](https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2026-46729)
* [ https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2026-47360 ](https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2026-47360)
* [ https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2026-48005 ](https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2026-48005)
* [ https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2026-56153 ](https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2026-56153)
* [ https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2026-56154 ](https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2026-56154)
* [ https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2026-58415 ](https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2026-58415)
* [ https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2026-59797 ](https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2026-59797)
* [ https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2026-63045 ](https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2026-63045)
* [ https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2026-63686 ](https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2026-63686)
* [ https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2026-73636 ](https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2026-73636)
* [ https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2026-73637 ](https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2026-73637)
* [ https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2026-79768 ](https://www.zaproxy.org/docs/desktop/addons/passive-scan-rules/apache-known-vulnerabilities/#cve-2026-79768)


#### CWE Id: [ 1395 ](https://cwe.mitre.org/data/definitions/1395.html)


#### WASC Id: 13

#### Source ID: 3

### [ Content Security Policy (CSP) Header Not Set ](https://www.zaproxy.org/docs/alerts/10038/)



##### Medium (High)

### Description

Content Security Policy (CSP) is an added layer of security that helps to detect and mitigate certain types of attacks, including Cross Site Scripting (XSS) and data injection attacks. These attacks are used for everything from data theft to site defacement or distribution of malware. CSP provides a set of standard HTTP headers that allow website owners to declare approved sources of content that browsers should be allowed to load on that page — covered types are JavaScript, CSS, HTML frames, fonts, images and embeddable objects such as Java applets, ActiveX, audio and video files.

* URL: http://192.168.1.7/
  * Node Name: `http://192.168.1.7/`
  * Method: `GET`
  * Parameter: ``
  * Attack: ``
  * Evidence: ``
  * Other Info: ``


Instances: 1

### Solution

Ensure that your web server, application server, load balancer, etc. is configured to set the Content-Security-Policy header.

### Reference


* [ https://developer.mozilla.org/en-US/docs/Web/HTTP/Guides/CSP ](https://developer.mozilla.org/en-US/docs/Web/HTTP/Guides/CSP)
* [ https://cheatsheetseries.owasp.org/cheatsheets/Content_Security_Policy_Cheat_Sheet.html ](https://cheatsheetseries.owasp.org/cheatsheets/Content_Security_Policy_Cheat_Sheet.html)
* [ https://www.w3.org/TR/CSP/ ](https://www.w3.org/TR/CSP/)
* [ https://w3c.github.io/webappsec-csp/ ](https://w3c.github.io/webappsec-csp/)
* [ https://web.dev/articles/csp ](https://web.dev/articles/csp)
* [ https://caniuse.com/#feat=contentsecuritypolicy ](https://caniuse.com/#feat=contentsecuritypolicy)
* [ https://content-security-policy.com/ ](https://content-security-policy.com/)


#### CWE Id: [ 693 ](https://cwe.mitre.org/data/definitions/693.html)


#### WASC Id: 15

#### Source ID: 3

### [ HTTP Only Site ](https://www.zaproxy.org/docs/alerts/10106/)



##### Medium (Medium)

### Description

The site is only served under HTTP and not HTTPS.

* URL: http://192.168.1.7/
  * Node Name: `https://192.168.1.7/`
  * Method: `GET`
  * Parameter: ``
  * Attack: ``
  * Evidence: ``
  * Other Info: `Failed to connect.
ZAP attempted to connect via: https://192.168.1.7/`


Instances: 1

### Solution

Configure your web or application server to use SSL (https).

### Reference


* [ https://cheatsheetseries.owasp.org/cheatsheets/Transport_Layer_Protection_Cheat_Sheet.html ](https://cheatsheetseries.owasp.org/cheatsheets/Transport_Layer_Protection_Cheat_Sheet.html)
* [ https://letsencrypt.org/ ](https://letsencrypt.org/)


#### CWE Id: [ 311 ](https://cwe.mitre.org/data/definitions/311.html)


#### WASC Id: 4

#### Source ID: 1

### [ Missing Anti-clickjacking Header ](https://www.zaproxy.org/docs/alerts/10020/)



##### Medium (Medium)

### Description

The response does not protect against 'ClickJacking' attacks. It should include either Content-Security-Policy with 'frame-ancestors' directive or X-Frame-Options.

* URL: http://192.168.1.7/
  * Node Name: `http://192.168.1.7/`
  * Method: `GET`
  * Parameter: `x-frame-options`
  * Attack: ``
  * Evidence: ``
  * Other Info: ``


Instances: 1

### Solution

Modern Web browsers support the Content-Security-Policy and X-Frame-Options HTTP headers. Ensure one of them is set on all web pages returned by your site/app.
If you expect the page to be framed only by pages on your server (e.g. it's part of a FRAMESET) then you'll want to use SAMEORIGIN, otherwise if you never expect the page to be framed, you should use DENY. Alternatively consider implementing Content Security Policy's "frame-ancestors" directive.

### Reference


* [ https://developer.mozilla.org/en-US/docs/Web/HTTP/Reference/Headers/X-Frame-Options ](https://developer.mozilla.org/en-US/docs/Web/HTTP/Reference/Headers/X-Frame-Options)


#### CWE Id: [ 1021 ](https://cwe.mitre.org/data/definitions/1021.html)


#### WASC Id: 15

#### Source ID: 3

### [ Cookie No HttpOnly Flag ](https://www.zaproxy.org/docs/alerts/10010/)



##### Low (Medium)

### Description

A cookie has been set without the HttpOnly flag, which means that the cookie can be accessed by JavaScript. If a malicious script can be run on this page then the cookie will be accessible and can be transmitted to another site. If this is a session cookie then session hijacking may be possible.

* URL: http://192.168.1.7/
  * Node Name: `http://192.168.1.7/`
  * Method: `GET`
  * Parameter: `PHPSESSID`
  * Attack: ``
  * Evidence: `Set-Cookie: PHPSESSID`
  * Other Info: ``


Instances: 1

### Solution

Ensure that the HttpOnly flag is set for all cookies.

### Reference


* [ https://community.owasp.org/HttpOnly ](https://community.owasp.org/HttpOnly)


#### CWE Id: [ 1004 ](https://cwe.mitre.org/data/definitions/1004.html)


#### WASC Id: 13

#### Source ID: 3

### [ Cookie without SameSite Attribute ](https://www.zaproxy.org/docs/alerts/10054/)



##### Low (Medium)

### Description

A cookie has been set without the SameSite attribute, which means that the cookie can be sent as a result of a 'cross-site' request. The SameSite attribute is an effective counter measure to cross-site request forgery, cross-site script inclusion, and timing attacks.

* URL: http://192.168.1.7/
  * Node Name: `http://192.168.1.7/`
  * Method: `GET`
  * Parameter: `PHPSESSID`
  * Attack: ``
  * Evidence: `Set-Cookie: PHPSESSID`
  * Other Info: ``


Instances: 1

### Solution

Ensure that the SameSite attribute is set to either 'lax' or ideally 'strict' for all cookies.

### Reference


* [ https://datatracker.ietf.org/doc/html/draft-ietf-httpbis-cookie-same-site ](https://datatracker.ietf.org/doc/html/draft-ietf-httpbis-cookie-same-site)


#### CWE Id: [ 1275 ](https://cwe.mitre.org/data/definitions/1275.html)


#### WASC Id: 13

#### Source ID: 3

### [ Server Leaks Version Information via "Server" HTTP Response Header Field ](https://www.zaproxy.org/docs/alerts/10036/)



##### Low (High)

### Description

The web/application server is leaking version information via the "Server" HTTP response header. Access to such information may facilitate attackers identifying other vulnerabilities your web/application server is subject to.

* URL: http://192.168.1.7/
  * Node Name: `http://192.168.1.7/`
  * Method: `GET`
  * Parameter: ``
  * Attack: ``
  * Evidence: `Apache/2.4.25 (Debian)`
  * Other Info: ``


Instances: 1

### Solution

Ensure that your web server, application server, load balancer, etc. is configured to suppress the "Server" header or provide generic details.

### Reference


* [ https://httpd.apache.org/docs/current/mod/core.html#servertokens ](https://httpd.apache.org/docs/current/mod/core.html#servertokens)
* [ https://learn.microsoft.com/en-us/previous-versions/msp-n-p/ff648552(v=pandp.10) ](https://learn.microsoft.com/en-us/previous-versions/msp-n-p/ff648552(v=pandp.10))
* [ https://www.troyhunt.com/shhh-dont-let-your-response-headers/ ](https://www.troyhunt.com/shhh-dont-let-your-response-headers/)


#### CWE Id: [ 497 ](https://cwe.mitre.org/data/definitions/497.html)


#### WASC Id: 13

#### Source ID: 3

### [ X-Content-Type-Options Header Missing ](https://www.zaproxy.org/docs/alerts/10021/)



##### Low (Medium)

### Description

The Anti-MIME-Sniffing header X-Content-Type-Options was not set to 'nosniff'. This allows older versions of Internet Explorer and Chrome to perform MIME-sniffing on the response body, potentially causing the response body to be interpreted and displayed as a content type other than the declared content type. Current (early 2014) and legacy versions of Firefox will use the declared content type (if one is set), rather than performing MIME-sniffing.

* URL: http://192.168.1.7/
  * Node Name: `http://192.168.1.7/`
  * Method: `GET`
  * Parameter: `x-content-type-options`
  * Attack: ``
  * Evidence: ``
  * Other Info: `This issue still applies to error type pages (401, 403, 500, etc.) as those pages are often still affected by injection issues, in which case there is still concern for browsers sniffing pages away from their actual content type.
At "High" threshold this scan rule will not alert on client or server error responses.`


Instances: 1

### Solution

Ensure that the application/web server sets the Content-Type header appropriately, and that it sets the X-Content-Type-Options header to 'nosniff' for all web pages.
If possible, ensure that the end user uses a standards-compliant and modern web browser that does not perform MIME-sniffing at all, or that can be directed by the web application/web server to not perform MIME-sniffing.

### Reference


* [ https://learn.microsoft.com/en-us/previous-versions/windows/internet-explorer/ie-developer/compatibility/gg622941(v=vs.85) ](https://learn.microsoft.com/en-us/previous-versions/windows/internet-explorer/ie-developer/compatibility/gg622941(v=vs.85))
* [ https://community.owasp.org/Security_Headers ](https://community.owasp.org/Security_Headers)


#### CWE Id: [ 693 ](https://cwe.mitre.org/data/definitions/693.html)


#### WASC Id: 15

#### Source ID: 3

### [ Session Management Response Identified ](https://www.zaproxy.org/docs/alerts/10112/)



##### Informational (Medium)

### Description

The given response has been identified as containing a session management token. The 'Other Info' field contains a set of header tokens that can be used in the Header Based Session Management Method. If the request is in a context which has a Session Management Method set to "Auto-Detect" then this rule will change the session management to use the tokens identified.

* URL: http://192.168.1.7/
  * Node Name: `http://192.168.1.7/`
  * Method: `GET`
  * Parameter: `PHPSESSID`
  * Attack: ``
  * Evidence: `PHPSESSID`
  * Other Info: `cookie:PHPSESSID`


Instances: 1

### Solution

This is an informational alert rather than a vulnerability and so there is nothing to fix.

### Reference


* [ https://www.zaproxy.org/docs/desktop/addons/authentication-helper/session-mgmt-id/ ](https://www.zaproxy.org/docs/desktop/addons/authentication-helper/session-mgmt-id/)



#### Source ID: 3


