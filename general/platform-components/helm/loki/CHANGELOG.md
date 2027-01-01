# Changelog
All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [2.1.3] - 2027-01-01
### Changed
- Updated chart dependency version: loki 22.8.3 → 22.8.4

## [2.1.2] - 2026-12-31
### Changed
- Updated chart dependency version: loki 22.8.2 → 22.8.3

## [2.1.1] - 2026-12-31
### Changed
- Updated chart dependency version: loki 22.8.1 → 22.8.2

## [2.1.0] - 2026-12-30
### Changed
- Updated chart dependency version: loki 22.0.1 → 22.8.1

## [2.0.0] - 2026-12-30
### Changed
- Migrated `loki` chart dependency from `https://grafana.github.io/helm-charts` to `oci://ghcr.io/grafana-community/helm-charts` (`loki 7.8.0 → 22.0.1`, includes security fix for GHSA-jmcf-mrh6-hp33)
- Updated `deploymentMode` from `SingleBinary` to `Monolithic` in `values.generated.yaml.tplt`

### Removed
- Removed deprecated/removed `minio` and `bloomCompactor` keys from `values.generated.yaml.tplt` for compatibility with strict `values.schema.json` validation

## [1.18.0] - 2026-12-24
### Changed
- Updated chart dependency version: loki 7.7.0 → 7.8.0

## [1.17.0] - 2026-12-14
### Changed
- Updated chart dependency version: alloy 1.16.1 → 1.17.0

## [1.16.1] - 2026-12-10
### Changed
- Updated chart dependency version: alloy 1.16.0 → 1.16.1

## [1.16.0] - 2026-11-19
### Changed
- Updated chart dependency version: loki 7.6.0 → 7.7.0

## [1.15.0] - 2026-11-13
### Changed
- Updated chart dependency version: alloy 1.15.0 → 1.16.0

## [1.14.0] - 2026-11-10
### Changed
- Updated chart dependency version: loki 7.5.0 → 7.6.0

## [1.13.1] - 2026-11-10
### Changed
- Updated chart dependency version: template-library 0.4.0 → 0.5.0

## [1.13.0] - 2026-10-30
### Changed
- Updated chart dependency version: alloy 1.14.4 → 1.15.0

## [1.12.3] - 2026-10-28
### Changed
- Updated chart dependency version: alloy 1.14.3 → 1.14.4

## [1.12.2] - 2026-10-23
### Changed
- Updated chart dependency version: alloy 1.14.2 → 1.14.3

## [1.12.1] - 2026-10-22
### Changed
- Updated chart dependency version: alloy 1.14.1 → 1.14.2

## [1.12.0] - 2026-10-22
### Changed
- Updated chart dependency version: loki 7.3.0 → 7.5.0

## [1.11.1] - 2026-10-21
### Changed
- Updated chart dependency version: alloy 1.14.0 → 1.14.1

## [1.11.0] - 2026-10-19
### Changed
- Updated chart dependency version: alloy 1.13.1 → 1.14.0

## [1.10.2] - 2026-10-08
### Changed
- Updated chart dependency version: alloy 1.13.0 → 1.13.1

## [1.10.0] - 2026-09-25
### Changed
- Updated chart dependency version: alloy 1.12.1 → 1.13.0

## [1.9.3] - 2026-08-31
### Changed
- Updated chart dependency version: template-library 0.3.0 → 0.4.0

## [1.9.2] - 2026-08-31
### Changed
- Updated chart dependency version: template-library 0.2.1 → 0.3.0

## [1.9.1] - 2026-08-27
### Changed
- Updated chart dependency version: alloy 1.12.0 → 1.12.1

## [1.9.0] - 2026-08-24
### Changed
- Updated chart dependency version: alloy 1.11.1 → 1.12.0

## [1.8.1] - 2026-08-11
### Changed
- Updated chart dependency version: template-library 0.2.0 → 0.2.1

## [1.8.0] - 2026-08-10
### Changed
- Updated chart dependency version: loki 7.2.0 → 7.3.0

## [1.7.1] - 2026-08-07
### Changed
- Updated chart dependency version: alloy 1.11.0 → 1.11.1

## [1.7.0] - 2026-08-03
### Changed
- Updated chart dependency version: loki 7.1.0 → 7.2.0

## [1.6.0] - 2026-07-23
### Changed
- Updated chart dependency version: alloy 1.10.1 → 1.11.0
- Updated chart dependency version: loki 7.0.0 → 7.1.0

## [1.5.1] - 2026-07-13
### Changed
- Updated chart dependency version: alloy 1.10.0 → 1.10.1

## [1.5.0] - 2026-07-10
### Changed
- Bump template-library dependency to 0.2.0

## [1.4.0] - 2026-06-15
### Changed
- Updated chart dependency version: alloy 1.9.0 → 1.10.0

## [1.3.0] - 2026-06-12
### Changed
- Updated chart dependency version: alloy 1.8.2 → 1.9.0

## [1.2.2] - 2026-06-01
### Changed
- Updated chart dependency version: alloy 1.8.1 → 1.8.2

## [1.2.1] - 2026-05-17
### Changed
- Updated chart dependency version: alloy 1.8.0 → 1.8.1

## [1.2.0] - 2026-05-04
### Changed
- Updated chart dependency version: alloy 1.7.0 → 1.8.0

## [1.1.0] - 2026-04-30
### Changed
- Migrate from discontinued Promtail to Alloy

## [1.0.0] - 2026-04-27
### Changed
- Updated chart dependency version: loki 6.55.0 → 7.0.0

## [0.8.0] - 2026-03-12
### Changed
- Updated chart dependency version: loki 6.53.0 → 6.55.0

## [0.7.0] - 2026-02-23
### Changed
- Updated chart dependency version: loki 6.52.0 → 6.53.0

## [0.6.1] - 2026-02-05
### Changed
- Updated chart dependency version: template-library 0.0.4 → 0.0.5

## [0.6.0] - 2026-02-05
### Changed
- Updated chart dependency version: loki 6.51.0 → 6.52.0

## [0.5.0] - 2026-01-22
### Changed
- Updated chart dependency version: loki 6.49.0 → 6.51.0

## [0.4.1] - 2026-01-08
### Changed
- Use consistent naming scheme for change-me value

## [0.4.0] - 2025-12-13
### Changed
- Updated chart dependency version: loki 6.46.0 → 6.49.0

## [0.3.0] - 2025-11-13
### Changed
- Updated chart dependency version: loki 6.45.2 → 6.46.0

## [0.2.0] - 2025-11-01
### Changed
- Updated chart dependency version: loki 6.43.0 → 6.45.2

## [0.1.1] - 2025-11-01
### Changed
- Updated chart dependency version: promtail 6.17.0 → 6.17.1

## [0.1.0] - 2025-10-17
### Changed
- Updated chart dependency version: loki 6.40.0 → 6.43.0

## [0.0.2] - 2025-09-24
### Changed
- Updated chart dependency version: template-library 0.0.2 → 0.0.3

## [0.0.1] - 2025-04-28
### Added
- Initial blueprint version
