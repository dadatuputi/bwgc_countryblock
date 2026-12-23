# Bitwarden on Google Cloud Docker Image - Countryblock

Docker container that blocks IPs from specified countries from accessing the host, by using `iptables`. Used in the [Bitwarden self-hosted on Google Cloud for Free](https://github.com/dadatuputi/bitwarden_gcloud) project, however this image may be used stand-alone.

## Image tags

Follow the major tag, for example `ghcr.io/dadatuputi/bwgc_countryblock:1`. It moves only to a compatible release or to a nightly security rebuild of one.

The `:master` tag, which bitwarden_gcloud deployments older than v3.1.0 use, keeps getting nightly security rebuilds until **June 30, 2027**, then stops. Move to `:1` before then; see [Updating Your Deployment](https://github.com/dadatuputi/bitwarden_gcloud/wiki/Updating-Your-Deployment).

# Container Requirements

* Capabilities (`cap_add`):
  * `NET_ADMIN`
  * `NET_RAW`
* `network_mode: "host"`


# Environmental Variables

| Environmental Variable | Description                                                                 |
| ---------------------- | --------------------------------------------------------------------------- |
| COUNTRIES              | Space separated list of countries' ISO 3166-1 alpha-2 code (e.g., CN HK AU) |
| COUNTRYBLOCK_SCHEDULE  | Cron expression for when to update the IP block list (e.g., 0 0 \* \* \*)   |
| TZ                     | Timezone, optional                                                          |
| IPTABLES               | Optional: `iptables-nft` or `iptables-legacy`, to override the backend the container detects |
