# 🐳 dockervm — Hardened Immutable Docker Host VM & Rootless Sandbox

Production-grade **Infrastructure-as-Code** and **DevSecOps** blueprint for building, provisioning, and auditing CIS-hardened immutable Docker host VMs with **Packer**, **Cloud-Init**, **Ansible**, and **Rootless Containers**.

## 🛡️ Security & Architecture Highlights

* **Immutable Image Pipeline (Packer):** Builds reproducible Ubuntu 24.04 LTS AWS AMIs pre-baked with containerd, rootless Docker Engine, and CIS Level 1 OS hardening.
* **Zero-Trust Provisioning (Cloud-Init):** Bootstraps hosts with UFW strict ingress, Fail2ban, automatic unattended security patches, and hardened kernel `sysctl` parameters.
* **CIS Docker Benchmark Enforcement (Ansible):** Configures `/etc/docker/daemon.json` with `userns-remap`, `no-new-privileges`, `icc: false`, `live-restore`, and bounded JSON logging.
* **Hardened Runtime Stack (Docker Compose):** Deploys Traefik + cAdvisor + Node Exporter with `read_only: true`, `cap_drop: [ALL]`, and non-root execution.
* **Automated Compliance Audit:** Includes `scripts/cis-docker-audit.sh` for continuous host & daemon posture verification.

## 📁 Repository Structure

```text
├── packer/
│   └── ubuntu-docker-host.pkr.hcl   # Immutable AMI builder (Packer HCL2)
├── cloud-init/
│   └── user-data.yaml               # Hardened cloud-init bootstrap & daemon config
├── ansible/
│   └── docker-hardening.yml         # CIS Docker Benchmark Ansible playbook
├── compose/
│   └── docker-compose.yml           # Rootless hardened observability & proxy stack
├── scripts/
│   └── cis-docker-audit.sh          # Automated host & Docker CIS posture verifier
└── .github/workflows/
    └── ci.yml                       # Automated Packer, Ansible, ShellCheck & Trivy CI
```

## 🚀 Quickstart & Verification

### 1. Validate Packer Template
```bash
packer init packer/
packer fmt -check packer/
packer validate -syntax-only packer/ubuntu-docker-host.pkr.hcl
```

### 2. Run CIS Docker & Host Hardening Playbook
```bash
ansible-playbook -i inventory.ini ansible/docker-hardening.yml --check --diff
```

### 3. Run Local Security & Compliance Audit
```bash
chmod +x scripts/cis-docker-audit.sh
./scripts/cis-docker-audit.sh
```
