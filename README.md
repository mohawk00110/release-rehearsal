# release-rehearsal

A throwaway repository that rehearses a signed release pipeline with a placeholder package. It builds a wheel and
sdist, signs their build provenance, builds and scans a container image, attaches a CycloneDX SBOM, signs the image
and SBOM, and publishes a GitHub Release. Nothing here is a real tool. The repository is archived after the rehearsal.

## Verify a release

```sh
shasum -a 256 -c SHA256SUMS.txt --ignore-missing
gh attestation verify release_rehearsal-0.0.1-py3-none-any.whl --owner mohawk00110
gh attestation verify oci://ghcr.io/mohawk00110/release-rehearsal:0.0.1 --owner mohawk00110
```
