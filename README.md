# release-rehearsal

A throwaway repository that rehearses a signed release pipeline with a placeholder package. It builds a wheel and
sdist, signs their build provenance, builds and scans a container image, attaches a CycloneDX SBOM, signs the image
and SBOM, and publishes a GitHub Release. Nothing here is a real tool. The repository is archived after the rehearsal.

## Verify a release

Each release carries the wheel and sdist, `release-rehearsal-X.Y.Z.sbom.cdx.json` (package SBOM),
`release-rehearsal-X.Y.Z.cbom.cdx.json` (CBOM), `release-rehearsal-container.sbom.cdx.json` and `SHA256SUMS.txt`.

```sh
shasum -a 256 -c SHA256SUMS.txt --ignore-missing
gh attestation verify release_rehearsal-0.0.1-py3-none-any.whl --repo mohawk00110/release-rehearsal
gh attestation verify release-rehearsal-0.0.1.sbom.cdx.json --repo mohawk00110/release-rehearsal
gh attestation verify release-rehearsal-0.0.1.cbom.cdx.json --repo mohawk00110/release-rehearsal
gh attestation verify release_rehearsal-0.0.1-py3-none-any.whl --repo mohawk00110/release-rehearsal \
  --predicate-type https://cyclonedx.org/bom
gh attestation verify oci://ghcr.io/mohawk00110/release-rehearsal:0.0.1 --repo mohawk00110/release-rehearsal
```
