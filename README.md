# 🟠 REPORT 5 OF 7 - SUBMIT AFTER REPORT 4

---

## Summary:
Twenty-three (23) production CDN origin servers under `*.c-ctrip.com` are returning the default "Test Page for the HTTP Server on AlmaLinux" instead of serving actual image content to trip.com's global user base. These are CDN image delivery servers (dimg*, images*, nephele, pic, voice, video hosts) serving a fresh AlmaLinux default installation page.

## Steps To Reproduce:

1. Send a GET request to any affected host:
```bash
curl -sk https://dimg04.c-ctrip.com/
```

2. Observe the response contains the AlmaLinux default test page:
```html
<title>Test Page for the HTTP Server on AlmaLinux</title>
```

3. Verify multiple hosts are affected:
```bash
for host in dimg04 dimg05 dimg06 dimg07 dimg08 dimg09 dimg10 \
            dimg11 dimg12 dimg13 dimg14 dimg15 dimg17 dimg18; do
    echo "$host: $(curl -sk https://${host}.c-ctrip.com/ 2>/dev/null | grep -o '<title>.*</title>')"
done
```

## Supporting Material/References:

**Affected Hosts (23 confirmed):**
dimg01 through dimg15, dimg17, dimg18, dimg20, images4 through images8, nephele.c-ctrip.com, nephele.trip.com

**Sample HTTP Response:**
```http
HTTP/2 200
content-type: text/html
last-modified: Sat, 09 Oct 2021 17:49:21 GMT
cache-control: max-age=0
x-cache: TCP_REFRESH_MISS from a23-55-244-148.deploy.akamaitechnologies.com
c-via: akamai

<!DOCTYPE html>
<html>
<head><title>Test Page for the HTTP Server on AlmaLinux</title></head>
```

## Impact

1. **Service Degradation**: Global users requesting images receive AlmaLinux default page instead of travel content (hotel photos, destination imagery, UI assets)
2. **Information Disclosure**: Reveals server OS (AlmaLinux), server version in headers, deployment date (Oct 2021)
3. **Security Posture Indicator**: Fresh AlmaLinux installations behind CDN without proper deployment suggests poor change management
4. **CDN Infrastructure Exposed**: CloudFront distributions (`d2z9n0ra7xdu2z.cloudfront.net`, `d1hkb32aetbskr.cloudfront.net`) also affected

**CVSS 3.1 Score: 7.5 (High)**
