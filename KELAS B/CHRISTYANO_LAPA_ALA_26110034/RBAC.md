# Kebijakan Hak Akses (RBAC)

Namespace: `mini-platform` (berkas `k8s/06-rbac-roles.yaml`)

| Role | Pengguna | Izin |
|------|----------|------|
| developer | student | get, list, watch, create, update, patch pada pods, services, deployments, configmaps; get dan list pods/log |
| viewer | guest | get, list, watch pada pods, services, deployments (hanya baca) |

Uji izin:
```
kubectl auth can-i create deployments --as=student -n mini-platform
kubectl auth can-i create deployments --as=guest -n mini-platform
```
