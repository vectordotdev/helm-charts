# Changelog
All notable changes to this project will be documented in this file.

This project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html)

## [vector-0.64.0] - 2026-12-14

### Releasing

#### Other

- Bump chart version to 0.64.0 ([443f669](https://github.com/vectordotdev/helm-charts/commit/443f66948a14cf8699c4e47087564bf1f4dd6f48))

### Vector

#### Documentation

- Document GitOps rollouts for parent-managed ConfigMaps (#631) ([6ddf32f](https://github.com/vectordotdev/helm-charts/commit/6ddf32ffe233a76f3a96d27370e32c209e8288a9))

#### Features

- Bump Vector to 0.64.0 and update Helm docs ([7ac480c](https://github.com/vectordotdev/helm-charts/commit/7ac480ce995ece0d62d8e6538586d0f5700cb183))

## [vector-0.63.0] - 2026-11-30

### Other

#### Other

- Test in-place chart upgrades from the latest release and the PR base (#627) ([8568dde](https://github.com/vectordotdev/helm-charts/commit/8568ddee1a0584ac5dc22ee6cc02fe9162155bb0))

### Releasing

#### Other

- Bump chart version to 0.63.0 (#625) ([5c78808](https://github.com/vectordotdev/helm-charts/commit/5c78808077fe5a5560744ed1c58232e57f5081f6))

### Vector

#### Bug Fixes

- Reject invalid role values (#628) ([31f92b9](https://github.com/vectordotdev/helm-charts/commit/31f92b9caca69a93414846008ad31c7f9c437885))
  - **BREAKING**: reject invalid role values (#628)
- Use dedicated annotations for headless service (#536) ([0a2c8a3](https://github.com/vectordotdev/helm-charts/commit/0a2c8a3c736e51930a44754e5d1c6e948712fc3c))

#### Features

- Bump Vector to 0.63.0 and update Helm docs ([b0c5ebf](https://github.com/vectordotdev/helm-charts/commit/b0c5ebf728484cd8fb79766a1e0d14bf617de3a0))

## [vector-0.62.1] - 2026-11-16

### Releasing

#### Other

- Set chart version to 0.62.1 (#622) ([9696cee](https://github.com/vectordotdev/helm-charts/commit/9696ceee17146d1124da7ffa1f1365d1631e3abd))

### Vector

#### Bug Fixes

- Keep role casing in app.kubernetes.io/component selector label (#621) ([6273ced](https://github.com/vectordotdev/helm-charts/commit/6273ceda966dd66c4dca0a71c5beff9a9d4a2934))
  - 0.62.0 (#610) lowercased the role in the `app.kubernetes.io/component` label. This label is part of the immutable `spec.selector` of the DaemonSet, Deployment and StatefulSet, so `helm upgrade` from 0.61.0 to 0.62.0 fails with `field is immutable` (#620). This release restores the original role casing. Role matching stays case-insensitive.
  - Upgrading from 0.61.0 or earlier: no action. Keep the original role casing (`Agent`, `Aggregator` or `Stateless-Aggregator`). A failed upgrade to 0.62.0 leaves the Services and the PodDisruptionBudget with lowercase selectors that match no pods. Upgrading to 0.62.1 fixes this.
  - **BREAKING**: releases first installed on 0.62.0 have lowercase selectors, including releases that use the default `Aggregator`. To keep the existing selectors, set the role to lowercase (`role: agent`, `aggregator` or `stateless-aggregator`) before upgrading, and keep that value for later upgrades.

## [vector-0.62.0] - 2026-11-16

### Releasing

#### Other

- Bump chart version to 0.62.0 ([bb788ad](https://github.com/vectordotdev/helm-charts/commit/bb788adfdf0de4986c19607b13b1d7657383dab3))

### Vector

#### Features

- Enable case insensitivity for role (#610) ([1094fe9](https://github.com/vectordotdev/helm-charts/commit/1094fe983b10895ac0129df2668bafd2aaa7f43d))
- Add ability to provide a digest for haproxy (#524) ([b1943be](https://github.com/vectordotdev/helm-charts/commit/b1943beb6a824a938e5a2b58984553d9b1a34adc))
- Bump Vector to 0.62.0 and update Helm docs ([e06a782](https://github.com/vectordotdev/helm-charts/commit/e06a782cff70dc57b2192b7ecf6c60e09c56a16c))

## [vector-0.61.0] - 2026-10-29

### Releasing

#### Other

- Bump chart version to 0.61.0 ([a5a5723](https://github.com/vectordotdev/helm-charts/commit/a5a572375cd173381e7c415019f8e4153d9e4f5c))

### Vector

#### Documentation

- Describe chart as the Helm chart for Vector (#613) ([9f33b87](https://github.com/vectordotdev/helm-charts/commit/9f33b87e676f328c0284e5fe986a0fc5e3d6475a))

#### Features

- Bump Vector to 0.61.0 and update Helm docs ([0718d7d](https://github.com/vectordotdev/helm-charts/commit/0718d7d09fe0412d5e8632b27856c5db2333baa2))

## [vector-0.60.0] - 2026-10-19

### Releasing

#### Other

- Bump chart version to 0.60.0 ([674f603](https://github.com/vectordotdev/helm-charts/commit/674f603a0645b12b06d51eb2984f0f92a916509c))

### Vector

#### Features

- Support volumeAttributesClassName (#606) ([8359893](https://github.com/vectordotdev/helm-charts/commit/8359893c305e7f533b6d3ddd61a76ca51216632d))
- Add service loadBalancerSourceRanges field (#593) ([fe20e42](https://github.com/vectordotdev/helm-charts/commit/fe20e4262b404e7463239762d4129b5e3d6e67ff))
- Bump Vector to 0.60.0 and update Helm docs ([f6762e0](https://github.com/vectordotdev/helm-charts/commit/f6762e050f36385ba4f55461d9c04cde53098c99))

## [vector-0.59.0] - 2026-10-06

### Other

#### Other

- Dispatch Vector manifest refresh after chart release (#599) ([2f619d1](https://github.com/vectordotdev/helm-charts/commit/2f619d10c31e67a1a1f916297e582c04d99e87d2))
- Add CODEOWNERS file (#602) ([639aa12](https://github.com/vectordotdev/helm-charts/commit/639aa12b18646515453607abec06e551a3e60a06))

### Releasing

#### Bug Fixes

- Make post-release steps idempotent and retry-safe (#583) ([c0ffcd7](https://github.com/vectordotdev/helm-charts/commit/c0ffcd73a23593fb7d7a44e99d8ab51421997a26))

#### Features

- Release without pull requests during a release freeze (#601) ([5eed843](https://github.com/vectordotdev/helm-charts/commit/5eed843eb271d8d381e39a8a0c266e257e4614a4))

#### Other

- Bump chart version to 0.59.0 (#592) ([d78fa0b](https://github.com/vectordotdev/helm-charts/commit/d78fa0b6666c3888802d12cdba0612340d6559c9))
- Include non-conventional commits in changelog (#594) ([ecf9276](https://github.com/vectordotdev/helm-charts/commit/ecf9276ae2dffdfde1e8ae8ff2fe6caa4ad96c62))

### Unscoped

#### Documentation

- Trim down RELEASING.md (#603) ([9cccbf8](https://github.com/vectordotdev/helm-charts/commit/9cccbf8f55330ecfedd40c105f8b070635f175db))

### Vector

#### Features

- Allow templating pod annotations (#588) ([e5750a4](https://github.com/vectordotdev/helm-charts/commit/e5750a42b835d7e687cdaee0e40f8235337fa27d))
- Bump Vector to 0.59.0 and update Helm docs ([36687bb](https://github.com/vectordotdev/helm-charts/commit/36687bb7844f8fdc3be445dec45f8951e2632fbf))

## [vector-0.58.0] - 2026-08-26

### Vector

#### Features

- Add support for string templating in extraObjects (#512) ([97b043d](https://github.com/vectordotdev/helm-charts/commit/97b043d506d1a8f4fcf1d7182778927a8059e845))
- Add default selectorLabel to topologySpreadConstraints if not otherwise specified (#429) ([e626b5b](https://github.com/vectordotdev/helm-charts/commit/e626b5b5777144ea80afc6b808e64dbc39001c16))
- Add secret annotations (#480) ([762b90b](https://github.com/vectordotdev/helm-charts/commit/762b90bdfe61bdbdb78377274f73c2cadfa7de44))
- Bump Vector to 0.58.0 and update Helm docs ([9a876a4](https://github.com/vectordotdev/helm-charts/commit/9a876a4889232698d665cfc923a3cee8041d1aa1))

## [vector-0.57.0] - 2026-07-14

### Vector

#### Features

- Bump Vector to 0.57.0 and update Helm docs ([c50f225](https://github.com/vectordotdev/helm-charts/commit/c50f225afab20636f3d34f9dda91f3eb72f41d44))

## [vector-0.56.0] - 2026-06-03

### Releasing

#### Bug Fixes

- Bump develop chart version to 0.56.0 (#566) ([2456205](https://github.com/vectordotdev/helm-charts/commit/2456205027e414b36786b5b866e4f05d7767e6f9))

#### Features

- Lockstep chart version with Vector version (#561) ([f2c7ef2](https://github.com/vectordotdev/helm-charts/commit/f2c7ef276df20929b42f05d79b888cdef4d68760))

### Vector

#### Features

- Add support for custom annotations on sts pvc (#552) ([ed76b0d](https://github.com/vectordotdev/helm-charts/commit/ed76b0d036b16aa90f5bc556db91a5ac7d8ed5d1))
- Bump Vector to 0.56.0 and update Helm docs ([94dbe2d](https://github.com/vectordotdev/helm-charts/commit/94dbe2d48dc4dc4b375ada3c46522621955d73cc))

## [vector-0.52.0] - 2026-04-22

### Releasing

#### Features

- Update Vector version to 0.55.0 and Helm docs (#558) ([6ce3699](https://github.com/vectordotdev/helm-charts/commit/6ce36995480f6dcafd81c162e4377f5e0a6035eb))

### Vector

#### Bug Fixes

- Use haproxy podPriorityClassName in haproxy deployment (#538) ([889084a](https://github.com/vectordotdev/helm-charts/commit/889084aca571c176abb553f86ee600b739bf4289))
- Set haproxy terminationGracePeriodSeconds on pod spec (#539) ([b261a43](https://github.com/vectordotdev/helm-charts/commit/b261a432e9fac7afbabf5ace5625eef7dbf63f14))
- Add missing namespace to HPA and PDB templates (#537) ([40adbf7](https://github.com/vectordotdev/helm-charts/commit/40adbf7c21d895c9e217ef0f33073186c415cc49))

#### Features

- Add startupProbe option to pod template (#550) ([e3ce248](https://github.com/vectordotdev/helm-charts/commit/e3ce248883d3ddcde9c5bb4ea66bbfe61cdaefd1))
- Default API bind and readiness for chart-managed config (#540) ([82773e7](https://github.com/vectordotdev/helm-charts/commit/82773e79041172ddeed13efe7ab679a79fb72fa7))

## [vector-0.51.0] - 2026-03-10

### Vector

#### Features

- Update Vector version to 0.54.0 and Helm docs (#541) ([50b5922](https://github.com/vectordotdev/helm-charts/commit/50b59229fb81044a4dcd5020cd7d53788375d2c2))

## [vector-0.50.0] - 2026-01-27

### Vector

#### Features

- Bump Vector to 0.53.0 and update Helm docs ([ebe4be6](https://github.com/vectordotdev/helm-charts/commit/ebe4be6421a9aaeadff0f0ab77ae2f29312af2f0))

## [vector-0.49.0] - 2025-12-16

### Releasing

#### Features

- Update Vector version to 0.52.0 and Helm docs (#525) ([9474ee8](https://github.com/vectordotdev/helm-charts/commit/9474ee81b8f38debbc65df650d9a044d4d9b8804))

## [vector-0.48.0] - 2025-11-13

### Releasing

#### Features

- Update Vector version to 0.51.1 and Helm docs (#518) ([354e8b1](https://github.com/vectordotdev/helm-charts/commit/354e8b137d18c66727aa89c056aecdaa71ada178))

## [vector-0.47.0] - 2025-11-04

### Releasing

#### Features

- Update Vector version to 0.51.0 and Helm docs (#513) ([b1394e3](https://github.com/vectordotdev/helm-charts/commit/b1394e34c527e45c3a372be0f0212a46214f9344))

## [vector-0.46.0] - 2025-09-23

### Releasing

#### Features

- Update Vector version to 0.50.0 and Helm docs (#498) ([02a7d06](https://github.com/vectordotdev/helm-charts/commit/02a7d069d4c90262971d24fa0c99118d25aa4e68))

### Vector

#### Features

- Allow specifying additional ClusterRole rules (#495) ([23f60fe](https://github.com/vectordotdev/helm-charts/commit/23f60fec2332b20a301796c80bf7c5b49b383045))

## [vector-0.45.0] - 2025-08-12

### Releasing

#### Features

- Update Vector version to 0.49.0 and Helm docs (#489) ([3c8c2d3](https://github.com/vectordotdev/helm-charts/commit/3c8c2d3918d086d0cae569c64283383b76ace45e))

### Vector

#### Features

- Bump Vector to v0.49.0 ([9107539](https://github.com/vectordotdev/helm-charts/commit/9107539199a0970b65603220dad2c736d602fe94))

## [vector-0.44.0] - 2025-06-30

### Releasing

#### Features

- Update Vector version to 0.48.0 and Helm docs (#483) ([35b36a9](https://github.com/vectordotdev/helm-charts/commit/35b36a9610809b2d512403a69570fa4536c92d32))

### Vector

#### Features

- Allow configuration of service `trafficDistribution` (#481) ([ae7b2f3](https://github.com/vectordotdev/helm-charts/commit/ae7b2f3a76b89e16c5db48216818531989c72cf3))

## [vector-0.43.0] - 2025-05-20

### Vector

#### Features

- Update Vector version to 0.47.0 and Helm docs (#478) ([fbb9d0c](https://github.com/vectordotdev/helm-charts/commit/fbb9d0cf8ba7c3b47337b1eb5fdf1ada7751c5c0))

## [vector-0.42.1] - 2025-04-15

### Vector

#### Bug Fixes

- Bump Vector to v0.46.1 (#475) ([174cc6a](https://github.com/vectordotdev/helm-charts/commit/174cc6a76d182cd9aded8886042db3edeae71817))


## [vector-0.42.0] - 2025-04-08

### Vector

#### Bug Fixes

- Quote namespace strings (#464) ([f7530f3](https://github.com/vectordotdev/helm-charts/commit/f7530f3c457773cd51e30be78772d7197e24496b))
- Set podmonitor namespace (#451) ([93b30c0](https://github.com/vectordotdev/helm-charts/commit/93b30c0a8feb1c63c520977f58fcfdd603dafc69))
- Quote namespace strings (#465) ([d11451c](https://github.com/vectordotdev/helm-charts/commit/d11451c72148735d9fd2cb4a4a250e913663386e))

#### Features

- Support tpl for init and extra containers. (#469) ([a3878ea](https://github.com/vectordotdev/helm-charts/commit/a3878eab9efc2477c4a97cc5a0e5920132836177))
- Update Vector version to 0.46.0 (#471) ([7af43f5](https://github.com/vectordotdev/helm-charts/commit/7af43f5c299505451869261d2efd8e1dbfb018fe))
- Regenerate CHANGELOG for 0.46.0 ([6c37e82](https://github.com/vectordotdev/helm-charts/commit/6c37e828c80044ac4a94fc8acffcc465ce1aefe0))

## [vector-0.41.0] - 2025-02-24

### Releasing

### Vector

#### Bug Fixes

- Use `.KubeVersion.Version` rather than `.KubeVersion.GitVersion` for capability detection (#449) ([931fa10](https://github.com/vectordotdev/helm-charts/commit/931fa10afe7b04cf7e32a65768196a7bdf02a01e))

## [vector-0.40.0] - 2025-01-14

### Vector

#### Features

- Bump Vector to v0.44.0 (#444) ([ba156f0](https://github.com/vectordotdev/helm-charts/commit/ba156f0c6efa4086175293d99d47bb6c2eac91e6))

## [vector-0.39.0] - 2025-01-09

### Vector

#### Features

- Add option to roll vector pods on secrets and extra objects change (#439) ([d7a05fc](https://github.com/vectordotdev/helm-charts/commit/d7a05fc597714cb791a51afd4b2bff2d21d60be3))
- Add `namespace` to manifests (#441) ([30ea8ff](https://github.com/vectordotdev/helm-charts/commit/30ea8ff9e8c0e698901ce39f0d2313a1c55b5e1c))

## [vector-0.38.1] - 2024-12-11

### Vector

#### Bug Fixes

- Allow empty workloadResourceAnnotations (#435) ([516885f](https://github.com/vectordotdev/helm-charts/commit/516885fb923d68023ed3b4f07bf919d3408de6bb))

#### Features

- Bump Vector to v0.43.1 (#437) ([61659e8](https://github.com/vectordotdev/helm-charts/commit/61659e812d036bdf3cd23305dcaebf5aa9fc5432))

## [vector-0.38.0] - 2024-12-04

### Vector

#### Features

- Bump Vector to v0.43.0 (#430) ([630594c](https://github.com/vectordotdev/helm-charts/commit/630594cbbc1051d8a8fd1686249173882a91ad3a))

## [vector-0.37.0] - 2024-10-21

### Vector

#### Features

- Add `persistence.retentionPolicy` for configuring Statefulset PVC retention policy (#347) ([ab8df81](https://github.com/vectordotdev/helm-charts/commit/ab8df816a041ade43cdb659770fb4d2503f13beb))
- Bump Vector to v0.42.0 (#420) ([3304a80](https://github.com/vectordotdev/helm-charts/commit/3304a8069da8ff194a8579fa95c2ed4a5bd394ad))
- Add OCI registry support for Helm chart (#419) ([c03515e8](https://github.com/vectordotdev/helm-charts/commit/c03515e8fa5a4506239b4db726c1462ac58d2166))

## [vector-0.36.1] - 2024-09-11

### Vector

#### Bug Fixes

- Bump Vector to v0.41.1 (#413) ([a9aeafb](https://github.com/vectordotdev/helm-charts/commit/a9aeafbf6a7d9e647d77eb6b873e3674f5b4dd07))

## [vector-0.36.0] - 2024-09-09

### Vector

#### Features

- Update to v0.41.0 of Vector (#411) ([ceb86bd](https://github.com/vectordotdev/helm-charts/commit/ceb86bd98f051eec5cbf2ee0c01f3b7aa7aeaef2))

## [vector-0.35.3] - 2024-09-09

### Vector

#### Bug Fixes

- Bump Vector to v0.40.2 (#409) ([8618426](https://github.com/vectordotdev/helm-charts/commit/86184265d67e8d9c2bab0db63005f2704516e065))

## [vector-0.35.2] - 2024-09-03

### Vector

#### Bug Fixes

- InternalTrafficPolicy on service (#405) ([0c53d3a](https://github.com/vectordotdev/helm-charts/commit/0c53d3af5545b69171ce6dfee88a51dd363a973a))

## [vector-0.35.1] - 2024-08-26

### Vector

#### Bug Fixes

- Bump to Vector v0.40.1 ([585e87d](https://github.com/vectordotdev/helm-charts/commit/585e87d66c914ea18ff387f2a21c4ce1d3df8f03))

## [vector-0.35.0] - 2024-07-29

### Vector

#### Features

- Update Vector to v0.40.0 ([037dce3](https://github.com/vectordotdev/helm-charts/commit/037dce3159263fffbda3e03f00084b12db083cdd))

## [vector-0.34.0] - 2024-06-17

### Vector

#### Bug Fixes

- Fix indentation for haproxy.initContainers (#390) ([8e4cb99](https://github.com/vectordotdev/helm-charts/commit/8e4cb993464eed061472cf645bab1584632e6cb5))

#### Features

- Bump Vector to v0.39.0 ([a83c4d6](https://github.com/vectordotdev/helm-charts/commit/a83c4d6e765de44491ea7c37dd0f75c9324c8efe))

## [vector-0.33.0] - 2024-05-07

### Vector

#### Bug Fixes

- Have psp support hostNetwork: true when podHostNetwork is true (#385) ([b23cf1f](https://github.com/vectordotdev/helm-charts/commit/b23cf1f1b2302209ebacea23c73c547599f44724))

#### Features

- Bump Vector version to v0.38.0 ([f430315](https://github.com/vectordotdev/helm-charts/commit/f430315f551eb25d1ba00bed31d5fe2c2bed67e4))

## [vector-0.32.1] - 2024-04-09

### Vector

#### Bug Fixes

- Bump Vector to v0.37.1 ([093f707](https://github.com/vectordotdev/helm-charts/commit/093f70727c2e98e603a03b2143eeb9f3b0c7945b))

## [vector-0.32.0] - 2024-03-26

### Vector

#### Features

- Bump Vector to v0.37.0 ([1a01b88](https://github.com/vectordotdev/helm-charts/commit/1a01b88a1de3387b33a980ffa34e4a23a472bb0e))

## [vector-0.31.1] - 2024-03-11

### Vector

#### Bug Fixes

- Add minReadySeconds to StatefulSet and Deployment specs (#367) ([b9e67eb](https://github.com/vectordotdev/helm-charts/commit/b9e67ebda2596498fbb285c2a74d8fcb29f7ec70))
- Rename `mountPoints` to `mountpoints` (#377) ([da10d25](https://github.com/vectordotdev/helm-charts/commit/da10d25c5bd98597adff759330912ff0ecf5fc70))
- Bump Vector version to v0.36.1 ([96b56a5](https://github.com/vectordotdev/helm-charts/commit/96b56a5985205f79d54849e09a1d2431336fdb6a))

## [vector-0.31.0] - 2024-02-13

### Vector

#### Features

- Bump Vector version to v0.36.0 ([a2f8c8a](https://github.com/vectordotdev/helm-charts/commit/a2f8c8a663106ff7985c421edc33c37aa248637a))

## [vector-0.30.2] - 2024-02-12

### Vector

#### Bug Fixes

- Apply `logLevel` config option (#362) ([96e3c2e](https://github.com/vectordotdev/helm-charts/commit/96e3c2e5f3435532a549847edf5264ce9513451f))
- Bump to Vector v0.35.1 ([4a0a2a8](https://github.com/vectordotdev/helm-charts/commit/4a0a2a8c7c59bec7b6595966f9a43f7389135ffa))

## [vector-0.30.1] - 2024-02-01

### Vector

#### Bug Fixes

- Apply `logLevel` config option ([2225c94](https://github.com/vectordotdev/helm-charts/commit/2225c9454c325ef01d0c48a2eb35c0e2b0acf60c))

## [vector-0.30.0] - 2024-01-08

### Vector

#### Features

- Bump Vector to v0.35.0 ([1fae6dc](https://github.com/vectordotdev/helm-charts/commit/1fae6dc128a1ebb0042b12ab5cf35f2d2fd927c8))

## [vector-0.29.1] - 2024-01-02

### Vector

#### Features

- Bump to Vector v0.34.2 ([cbe5d57](https://github.com/vectordotdev/helm-charts/commit/cbe5d57726b3b23d40e0a9531ee46b746a7814be))

## [vector-0.29.0] - 2023-11-16

### Vector

#### Bug Fixes

- Bump Vector to 0.34.1 (#343) ([a193ebf](https://github.com/vectordotdev/helm-charts/commit/a193ebf416bae0f1c3010d3bb26a24296e1db57c))

#### Features

- Add `autoscaling.annotations ` field for configuring annotations on Vector's HPA (#336) ([98c202a](https://github.com/vectordotdev/helm-charts/commit/98c202a8b658a3783497e76e12bbde290b4c057b))

## [vector-0.28.0] - 2023-11-07

### Vector

#### Features

- Bump to Vector v0.34.0 ([94902f9](https://github.com/vectordotdev/helm-charts/commit/94902f98d6a49d3e62df809bc57e964c15946ef8))

## [vector-0.27.0] - 2023-10-30

### Vector

#### Features

- Bump charts to Vector v0.33.1 ([49b8d44](https://github.com/vectordotdev/helm-charts/commit/49b8d44b1f17ffbd8df38d0eb40a5591ee12816a))

## [vector-0.26.0] - 2023-09-27

### Vector

#### Features

- Bump Vector version to v0.33.0 ([f6521dd](https://github.com/vectordotdev/helm-charts/commit/f6521dda317d2970dc0bc62e280c16224e626d00))

## [vector-0.25.0] - 2023-09-20

### Vector

#### Bug Fixes

- Bump Vector version ([cf2db4a](https://github.com/vectordotdev/helm-charts/commit/cf2db4a48130aa2d66eb283b9f66b62620c0c8e4))

#### Features

- Add podMonitor.podTargetLabels (#319) ([25fa9d2](https://github.com/vectordotdev/helm-charts/commit/25fa9d230fd39b58c1432d431a4882b9334527a3))
- Add internalTrafficPolicy to headless service (#320) ([5578f21](https://github.com/vectordotdev/helm-charts/commit/5578f216fb5e965a65a0017bc9180c36921d4959))

## [vector-0.24.1] - 2023-08-21

### Vector

#### Bug Fixes

- Bump Vector to 0.32.1 ([0680932](https://github.com/vectordotdev/helm-charts/commit/068093244d58eb53a82043e80037d4ef89248c21))

## [vector-0.24.0] - 2023-08-15

### Vector

#### Features

- Bump Vector to 0.32.0 ([9419dc4](https://github.com/vectordotdev/helm-charts/commit/9419dc4fb77e1845b611764b478f730b8b5b8bc2))

## [vector-0.23.0] - 2023-07-06

### Vector

#### Features

- Volumes/volumeMounts, logLevel and dataDir (#310) ([f6e2b3e](https://github.com/vectordotdev/helm-charts/commit/f6e2b3ef8a65f82702e1f9414c54db1343ed7481))
- Bump Vector image to 0.31.0 ([fe13660](https://github.com/vectordotdev/helm-charts/commit/fe13660efdd1766a34dd0cdde85fac4196ede64a))

## [vector-0.22.1] - 2023-06-15

### Vector

#### Bug Fixes

- Move minReadySeconds to global scope (#305) ([dfd5b2c](https://github.com/vectordotdev/helm-charts/commit/dfd5b2cff934be11ac7975ad5ac5967496b83697))

## [vector-0.22.0] - 2023-05-22

### Vector

#### Bug Fixes

- Fix default/missing storageClassName (#302) ([9ac6f1b](https://github.com/vectordotdev/helm-charts/commit/9ac6f1bd3e935953c3b397a875b8b948249fee61))

#### Features

- Add minReadySeconds for daemonsets (#291) ([af8367c](https://github.com/vectordotdev/helm-charts/commit/af8367c7d946194f2c3a1b664fd5cb7d5bb3d1f2))
- Bump Vector version to 0.30.0 ([d37033b](https://github.com/vectordotdev/helm-charts/commit/d37033b6e890d98b47e2627e2befd33404bb3eea))

## [vector-0.21.1] - 2023-04-20

### Vector

#### Bug Fixes

- Bump Vector to v0.29.1 ([a8cc94b](https://github.com/vectordotdev/helm-charts/commit/a8cc94b34694121321abac52b1e26f6dc51af7fb))

## [vector-0.21.0] - 2023-04-12

### Vector

#### Features

- Bump Vector to 0.29.0 ([94ac584](https://github.com/vectordotdev/helm-charts/commit/94ac5848d074285120fbfe643b44f411c6a223f1))

## [vector-0.20.2] - 2023-04-10

### Vector

#### Bug Fixes

- Vector PodMonitor interval configuration (#286) ([ddaf7ef](https://github.com/vectordotdev/helm-charts/commit/ddaf7ef160fbbe20099be3ca989904fb252fb402))
- Bump Vector chart to 0.28.2 ([cc09e7c](https://github.com/vectordotdev/helm-charts/commit/cc09e7c9c8bc2631d8a7ff615b02f8816a8a6502))

## [vector-0.20.1] - 2023-03-06

### Vector

#### Bug Fixes

- Bump Vector to 0.28.1 ([6715458](https://github.com/vectordotdev/helm-charts/commit/6715458f1f0f270b9efbf9a1222d1b3431b747cd))

## [vector-0.20.0] - 2023-02-27

### Vector

#### Features

- Bump Vector version to 0.28.0 ([59413e8](https://github.com/vectordotdev/helm-charts/commit/59413e85ec820a381a73f30dea977af9f9c09284))

## [vector-0.19.2] - 2023-02-22

### Vector

#### Bug Fixes

- Bump Vector to 0.27.1 (#284) ([bca819f](https://github.com/vectordotdev/helm-charts/commit/bca819f25e4ee3733b9f20d8ddfc7bf35ae5db1f))

#### Features

- Add annotations for deployment, daemonset, statefulset (#280) ([bce0b77](https://github.com/vectordotdev/helm-charts/commit/bce0b77319df7bac0b0ba0743438f0e0ce338dda))

## [vector-0.19.0] - 2023-01-18

### Vector

#### Features

- Bump to v0.27.0 release of Vector ([6a987bc](https://github.com/vectordotdev/helm-charts/commit/6a987bc7521dd898312402179fc87bc20a83d0e5))

## [vector-0.18.0] - 2022-12-05

### Vector

#### Features

- Upgrade chart to Vector 0.26.0 ([118473b](https://github.com/vectordotdev/helm-charts/commit/118473b468eb92ce4223e92f71afcb8de31a1a53))

## [vector-0.17.1] - 2022-11-30

### Vector

#### Bug Fixes

- Update to Vector 0.25.2 ([3638639](https://github.com/vectordotdev/helm-charts/commit/36386393a4c6f790f5c0dfb5bd74c6fe0f45ddc7))

## [vector-0.17.0] - 2022-11-16

### Vector

#### Bug Fixes

- Apply various suggested changes from JetBrains markdown and proofreading inspections (#256) ([b5a1a52](https://github.com/vectordotdev/helm-charts/commit/b5a1a52c5f4fe21454c5855e09c8a09010f8250e))
- Remove color codes in NOTES.txt (#255) ([42bf5b0](https://github.com/vectordotdev/helm-charts/commit/42bf5b0dad3f0e832838ae652583a9c6f553f7c2))
- Update haproxy to use image.pullSecrets (#265) ([d71856d](https://github.com/vectordotdev/helm-charts/commit/d71856d83160219a131525095af7e4197645634f))

#### Features

- Support enable for both the normal and headless service (#257) ([9842060](https://github.com/vectordotdev/helm-charts/commit/9842060229173076b2a316fca17c9273cde660be))
- Update Vector image to 0.24.2 (#259) ([f3ff02c](https://github.com/vectordotdev/helm-charts/commit/f3ff02c30acc257ebcad5b12617fe7c7e23a74c0))
- Refresh chart documentation and comments (#258) ([19af990](https://github.com/vectordotdev/helm-charts/commit/19af990992bcc4cac2caeab1aa552fc5eee083ee))
- Update Vector image to 0.25.1 ([c9d2f0e](https://github.com/vectordotdev/helm-charts/commit/c9d2f0e377676cf246fba5b0ed730d1075271729))

## [vector-0.16.3] - 2022-10-11

### Vector

#### Bug Fixes

- :bug: pod tpl ([73dddcd](https://github.com/vectordotdev/helm-charts/commit/73dddcded166d31b17f28a2a46b226cda403c8be))

## [vector-0.16.2] - 2022-10-11

### Ci

#### Bug Fixes

- Skip release if it already exists (#248) ([9435344](https://github.com/vectordotdev/helm-charts/commit/9435344a5e684b8bf0d7dfe2b14a69cfddef188f))

## [vector-0.16.1] - 2022-10-04

### Vector

#### Bug Fixes

- Fix typos in NOTES.txt (#242) ([29f99d7](https://github.com/vectordotdev/helm-charts/commit/29f99d7bdb3cea913cf43f7501c284d1b3185b78))
- Allow both extraContainers and extraVolumeMounts (#243) ([09a18dd](https://github.com/vectordotdev/helm-charts/commit/09a18dd5b4a55fa3d195664a1e38abfce0e529d2))

#### Features

- :sparkles: add envFrom support (#246) ([89be2e2](https://github.com/vectordotdev/helm-charts/commit/89be2e2a77e7f11c57c829c6c49809bc3ab26eda))

## [vector-0.16.0] - 2022-08-30

### Vector

#### Features

- Add support for setting the pod hostNetwork (#213) ([8b2e73a](https://github.com/vectordotdev/helm-charts/commit/8b2e73a3ef6bd175b9602f915dbf3684d244e126))
- Add extraContainers option for vector & haproxy pods (#230) ([0750512](https://github.com/vectordotdev/helm-charts/commit/07505124ba27f5ec5a23f9dcb5f29c07d92de475))
- Bump to Vector 0.24.0 ([8714641](https://github.com/vectordotdev/helm-charts/commit/87146419ba801e558fd4fe0c6b563c689757cb8a))

## [vector-0.15.1] - 2022-08-11

### Vector

#### Bug Fixes

- Bump to Vector v0.23.3 (#234) ([fae2f7a](https://github.com/vectordotdev/helm-charts/commit/fae2f7a70fc749d7d917caf946b311f8ac52da35))

## [vector-0.15.0] - 2022-08-10

### Vector

#### Features

- Add lifecycle ([2dc5602](https://github.com/vectordotdev/helm-charts/commit/2dc560265d9008157ce7389f1147a21f9d1fbeef))

## [vector-0.14.0] - 2022-07-11

### Vector

#### Features

- Bump Vector to 0.23.0 ([ba2fcd8](https://github.com/vectordotdev/helm-charts/commit/ba2fcd8fb6f918b8b853de45a8e43fea777e1295))

## [vector-0.13.2] - 2022-06-30

### Vector

#### Bug Fixes

- Bump Vector version to 0.22.3 ([3177be3](https://github.com/vectordotdev/helm-charts/commit/3177be318994dd2d4d8ce466e723d13266f1f271))

#### Features

- Allow enabling of collection vector container logs by vector (#222) ([a4e9b7a](https://github.com/vectordotdev/helm-charts/commit/a4e9b7adcf780928fb0a4f5f989c760f75e53d9d))

## [vector-0.13.1] - 2022-06-17

### Vector

#### Bug Fixes

- Bump Vector version v0.22.2 ([b91a76e](https://github.com/vectordotdev/helm-charts/commit/b91a76ec4ee78123597f66886012fbfece2ba382))

## [vector-0.13.0] - 2022-06-13

### Vector

#### Features

- Add digest option to vector image ([6e54a0a](https://github.com/vectordotdev/helm-charts/commit/6e54a0a463c47ec57e5f8b315e40a07ae584b878))

## [vector-0.12.0] - 2022-06-01

### Vector

#### Features

- Bump chart appVersion to 0.22.0 ([a6eb7fc](https://github.com/vectordotdev/helm-charts/commit/a6eb7fcdfceb981f9d133519fbc191f8f281045f))

## [vector-0.11.0] - 2022-05-20

### Vector

#### Features

- Add ability to list and watch nodes ([081fa33](https://github.com/vectordotdev/helm-charts/commit/081fa33118f63cfde6e6cae0c0e1a430e53948eb))

## [vector-0.10.3] - 2022-05-06

### Vector

#### Bug Fixes

- Bump to Vector 0.21.2 ([7150a1b](https://github.com/vectordotdev/helm-charts/commit/7150a1b56fd06f275d8fc0632469e9837ad26838))

## [vector-0.10.2] - 2022-04-27

### Vector

#### Bug Fixes

- No need to set replicas to Statefulset when using autoscaling ([9d4fdb3](https://github.com/vectordotdev/helm-charts/pull/203/commits/7d01231b484f080df31efda465dc0cb1b31262b5))

## [vector-0.10.1] - 2022-04-22

### Vector

#### Bug Fixes

- Bump image to 0.21.1 ([9d4fdb3](https://github.com/vectordotdev/helm-charts/commit/9d4fdb3fb89262d5f30f908abae70472e00b92f8))

## [vector-0.10.0] - 2022-04-14

### Vector

#### Features

- Switch policy version based on capabilities and k8s version (#197) ([347403e](https://github.com/vectordotdev/helm-charts/commit/347403e4ad810ccde77f2927b675ed04b6a2f322))
- Bump image to 0.21.0 ([28f48bd](https://github.com/vectordotdev/helm-charts/commit/28f48bd0577109395ccffad279e6d81a72bab1de))

## [vector-0.9.0] - 2022-04-12

### Vector

#### Bug Fixes

- Bump Vector to v0.20.1 ([8a03f17](https://github.com/vectordotdev/helm-charts/commit/8a03f1728c1007b02e8ad6e029a41bb01d1f2d8d))

#### Documentation

- Add quickstart values and docs (#176) ([ce17ab6](https://github.com/vectordotdev/helm-charts/commit/ce17ab665824768634fa1cab0c31d8b3b3e97b0e))

#### Features

- Improve help text printed by NOTES.txt and reduce duplication of internal templates (#189) ([e5d994c](https://github.com/vectordotdev/helm-charts/commit/e5d994c84a74be029061c55caa986d913b2f060a))
- Add help output for configurations with datadog_agent source (#178) ([13aadfb](https://github.com/vectordotdev/helm-charts/commit/13aadfb10163fa7c36698acd9a492b4023d73a7b))

## [vector-0.7.0] - 2022-03-23

### Vector

#### Bug Fixes

- Update app.kubernetes.io/version to be the `image.tag` if it is set. (#179) ([782a50a](https://github.com/vectordotdev/helm-charts/commit/782a50aebf7bbd4d73ca06dccd8a704b5e561b9b))
- Fix conditionals for existingConfigMaps and haproxy.existingConfigMap (#182) ([87ca537](https://github.com/vectordotdev/helm-charts/commit/87ca537b54f9956c434ddbbd3cfcc9942d7e9c07))
  - **BREAKING**: Several templates were referencing a previously removed `existingConfig`, they've been updated to use either `existingConfigMaps` or `haproxy.existingConfigMap`
- Use haproxy.image.tag as its version label value (#183) ([3983653](https://github.com/vectordotdev/helm-charts/commit/39836533d6f8c41c07ddb341641e0fe328537234))
  - **BREAKING**: Labels on HAProxy resources were being passed the `AppVersion` value, leading them to be labeled with Vector's version rather than HAProxy's version

#### Documentation

- Update comment for autoscaling.enabled (#169) ([d226dd2](https://github.com/vectordotdev/helm-charts/commit/d226dd224eef9e2e598a62702162d774562778ed))

#### Features

- Add list verb for upcoming kube-rs change (#166) ([068af80](https://github.com/vectordotdev/helm-charts/commit/068af80e688214ca84325717e4c13e09830c765c))

## [vector-0.7.0-rc.0] - 2022-03-08

### Vector

#### Features

- Add list verb for upcoming kube-rs change ([e390ead](https://github.com/vectordotdev/helm-charts/commit/e390ead62dcc5e2736d9fb7cb1f19ac7684f3d92))

## [vector-0.6.0] - 2022-02-11

### Vector

#### Features

- Update to use 0.20.0 (#164) ([e0f7573](https://github.com/vectordotdev/helm-charts/commit/e0f7573eb84ec2000b4601540076733d93b6148a))

## [vector-0.5.2] - 2022-02-11

## [vector-0.5.1] - 2022-02-09

### Vector

#### Documentation

- Update maintainer email (#161) ([a3dc59a])(https://github.com/vectordotdev/helm-charts/commit/a3dc59aaeaa36bd9f25c527023dbad394e0d3c58)

## [vector-0.5.0] - 2022-02-07

### Vector

#### Bug Fixes

- Include common labels on ClusterRole resource (#144) ([01773ba](https://github.com/vectordotdev/helm-charts/commit/01773baf98257c056f42793bb5f4c136a2926d2a))

#### Documentation

- Fix comment on autoscaling option (#145) ([9d1c3c2](https://github.com/vectordotdev/helm-charts/commit/9d1c3c29575c14b8d2d1a85fe611332d96816d18))
- Fix loki label ends with new line (#154) ([e59c63b](https://github.com/vectordotdev/helm-charts/commit/e59c63be55aa0712aa6b9a35e3c5901d27593770))

#### Features

- Add honorLabels and honorTimestamps to PodMonitor (#153) ([5a92272](https://github.com/vectordotdev/helm-charts/commit/5a9227209d33efc513f5e282d076d8df438205c6))
- Upgrade Vector to 0.19.1 (#157) ([be0dc41](https://github.com/vectordotdev/helm-charts/commit/be0dc411693bd2001b443a1545d9fb810403feeb))

## [vector-0.4.0] - 2022-01-12

### Vector

#### Bug Fixes

- Include common labels on ClusterRole resource (#144) ([01773ba](https://github.com/vectordotdev/helm-charts/commit/01773baf98257c056f42793bb5f4c136a2926d2a))

#### Documentation

- Fix comment on autoscaling option (#145) ([9d1c3c2](https://github.com/vectordotdev/helm-charts/commit/9d1c3c29575c14b8d2d1a85fe611332d96816d18))

## [vector-0.3.0] - 2021-12-28

### Vector

#### Documentation

- Fix example and CI for Vector templating (#126) ([e28ba32](https://github.com/vectordotdev/helm-charts/commit/e28ba3284089d26359d7ea7e87918dc5b9b33257))
- Clarify usage of secrets.generic and env (#129) ([1396dd4](https://github.com/vectordotdev/helm-charts/commit/1396dd42309c8aeded6d20be2a2cc2b9c4e26d1b))

#### Features

- Update charts to Vector 0.19.0 (#131) ([26f9779](https://github.com/vectordotdev/helm-charts/commit/26f9779f49dfc67d76c6b33cfd126f2458a8dc20))

### Vector-aggregator

#### Bug Fixes

- Fix the conditions for enable/disable SA on the HAProxy (#122) ([83cf509](https://github.com/vectordotdev/helm-charts/commit/83cf5091825fbff872819251e00808befc41a331))

## [vector-0.2.2] - 2021-11-30

### Vector

#### Features

- Upgrade Vector to 0.18.1. (#124) ([20f1f0e](https://github.com/vectordotdev/helm-charts/commit/20f1f0e91ac9142d958f112022c9448b62cd46ce))

## [vector-0.2.1] - 2021-11-23

### Vector

#### Bug Fixes

- Switch metric list order in HPA. (#117) ([0a214bb](https://github.com/vectordotdev/helm-charts/commit/0a214bb9f49cf35d4c7d891becdecf84433b9e25))
- Typo podPriorityClassName & StatefulSet (#116) ([31d7eb4](https://github.com/vectordotdev/helm-charts/commit/31d7eb4154fc7ebd81573d6dcbf6de35cd303771))

## [vector-0.2.0] - 2021-11-19

### Vector

#### Features

- Include option to add additionalLabels to PodMonitor (#111) ([0a71e9e](https://github.com/vectordotdev/helm-charts/commit/0a71e9e653431c02ac0273e0b5556fbf1e5e8ded))
- Upgrade Vector to 0.18.0 (#114) ([27b9e98](https://github.com/vectordotdev/helm-charts/commit/27b9e9804a26893a84a46affa69b6f6738ba3b31))

## [vector-0.1.1] - 2021-11-10

### Vector

#### Documentation

- Handle helm-docs processing of vector template example (#107) ([34cb0eb](https://github.com/vectordotdev/helm-charts/commit/34cb0ebeecde276b67ee943a7559543434508930))

## [vector-0.1.0] - 2021-11-09

### Vector

#### Bug Fixes

- Provide default value for only minAvailable in PDB (#98) ([6fcb9de](https://github.com/vectordotdev/helm-charts/commit/6fcb9de045f2c0b0b01bf99082413b7574114ed1))
- Fix type for podDisruptionBudget.maxUnavailable (#104) ([190c2b4](https://github.com/vectordotdev/helm-charts/commit/190c2b437eaea344d037622d8dc5b129e60626d2))
- Toggle both service and headless service with service.enabled (#101) ([a8b7daf](https://github.com/vectordotdev/helm-charts/commit/a8b7dafa4fc6e9bc93ca3669ece7c666a398dc88))

#### Documentation

- Add example customConfig in values.yaml (#102) ([59161b9](https://github.com/vectordotdev/helm-charts/commit/59161b94b1540699c87d18b2eb27a7f8ad4a7adc))
- Add upgrade docs (#75) ([a40bdcc](https://github.com/vectordotdev/helm-charts/commit/a40bdcc5673e7bfe295bcf80690dbc73d6221f43))

## [vector-0.1.0-beta.2] - 2021-11-02

### Vector

#### Bug Fixes

- Upgrade chart to 0.17.3 ([3cf1df5](https://github.com/vectordotdev/helm-charts/commit/3cf1df50ddd16a0db13924c4412fef8d5cc0ffef))
- Fix vector proto in haproxy config (#94) ([b0a7d7d](https://github.com/vectordotdev/helm-charts/commit/b0a7d7d6e430c93376e498ce1653ac9a331d5e60))

#### Documentation

- Document how to use Vector's template syntax in customConfig (#91) ([cf67558](https://github.com/vectordotdev/helm-charts/commit/cf675581854210d128160bd787e9040a96809538))

#### Features

- Add support for user defined initContainers for Vector Pods (#79) ([44a2e5e](https://github.com/vectordotdev/helm-charts/commit/44a2e5ed0877a12a4906947926ea8d576174f006))
- Update secrets.generic to take unencoded values (#84) ([5f66c18](https://github.com/vectordotdev/helm-charts/commit/5f66c1865851894df9d682ffea688f2c95662cf7))
  - **BREAKING**: Update `secrets.generic` to take unencoded values (#84)
- Ensure good feature parity for HAProxy (#85) ([0cb3798](https://github.com/vectordotdev/helm-charts/commit/0cb379805e464f5dc3ba4180636ba05eefb935ca))
- Update charts to Vector 0.17.2 (#89) ([de3cf26](https://github.com/vectordotdev/helm-charts/commit/de3cf2663eee09360286c15ac8bd85a7f3a0dec2))
- Allow HPA to be used with statefulsets (#92) ([73ae867](https://github.com/vectordotdev/helm-charts/commit/73ae867c31397db64765792a87b2c67c07873919))

## [vector-0.1.0-alpha.4] - 2021-10-01

### Unscoped

#### Documentation

- Clarify suggested usage (#76) ([0555fb0](https://github.com/vectordotdev/helm-charts/commit/0555fb0d339cef1a1815203198102f6e5b0153e7))

### Vector

#### Bug Fixes

- Fix ordering of `default` function in port helpers (#80) ([bc8401f](https://github.com/vectordotdev/helm-charts/commit/bc8401fa449c70845f922c89aa5c6067ffbf23cc))

#### Features

- Add optional PodDisruptionBudget resource for Vector (#57) ([ea65bd0](https://github.com/vectordotdev/helm-charts/commit/ea65bd095cb876b29a747954fdaef28370d87a22))
- Support injecting multiple ConfigMaps (#58) ([337d7d2](https://github.com/vectordotdev/helm-charts/commit/337d7d231ee1d307987fe4945a37bfa6f44c5342))
  - **BREAKING**: Renamed `existingConfigMap` to `existingConfig` and `haproxy.existingConfigMap` to `haproxy.existingConfig`
- Allow option PSP to be created for Agent role (#67) ([a2c535b](https://github.com/vectordotdev/helm-charts/commit/a2c535be68f8fb57ab19e9f852e10312405c6a19))
- Allow for manually setting ports for container and services (#68) ([5901de8](https://github.com/vectordotdev/helm-charts/commit/5901de8e6e68aaff976105f3be59b89f06732c43))
- Create checksum annotations for existingConfig and extraConfigs (#69) ([26a1bd5](https://github.com/vectordotdev/helm-charts/commit/26a1bd52c70dc849ef69ba78f8a60dcde0092f5d))
- Consolidate existing/extraConfig options (#71) ([17c94b8](https://github.com/vectordotdev/helm-charts/commit/17c94b8cbf21e6b1f1dedf329f74f8b928be5d46))
  - **BREAKING**: Renamed existingConfig to existingConfigMaps, renamed haproxy.existingConfig to haproxy.existingConfigMaps removed extraConfigs
- Add parameter to include additional labels on all resources (#73) ([6d1426b](https://github.com/vectordotdev/helm-charts/commit/6d1426b89323d85dd6a9d698aaba550194ce21e4))
- Add extraVolumes and extraVolumeMounts parameters (#74) ([895354f](https://github.com/vectordotdev/helm-charts/commit/895354f4e3ef47a29b36d172187e350add40b535))

## [vector-0.1.0-alpha.3] - 2021-09-17

### Vector

#### Bug Fixes

- Create ports for api from customConfig (#51) ([b82c6b6](https://github.com/vectordotdev/helm-charts/commit/b82c6b62f1f73febbd5ec6ce787e829148f6ef22))

#### Features

- Add override for default Vector command (#49) ([29710f3](https://github.com/vectordotdev/helm-charts/commit/29710f33339f9a9645ffb21e045a391fc13ac335))
- Add support for topologyKeys on all Services (#50) ([47f9e2b](https://github.com/vectordotdev/helm-charts/commit/47f9e2b9ee482d073b99a353fa6d403787a935f6))
- Add optional Ingress resource (#53) ([2b87bf0](https://github.com/vectordotdev/helm-charts/commit/2b87bf01596bb7d4c2583deb4ba8d7a13cb4074f))

<!-- generated by git-cliff -->
