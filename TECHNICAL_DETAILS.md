# Trip.com CDN Origin Misconfiguration

## Vulnerability
23+ CDN origin servers (`dimg*.c-ctrip.com`, `images*.c-ctrip.com`) are publicly accessible and serve the default AlmaLinux test page (HTTP 200).

## Impact
- Origin servers exposed (bypass CDN protection)
- Default AlmaLinux page = server not hardened
- Potential for:
  - Direct origin attacks
  - Bypassing WAF/CDN security layers
  - Server fingerprinting (AlmaLinux version)
  - Resource enumeration

## Affected Infrastructure
- CDN: CloudFront (AWS)
- Origin OS: AlmaLinux
- Port: 80 (HTTP)
- DNS: *.c-ctrip.com
