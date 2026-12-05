# microservices-intro
Microservices Intro program, pre-requisite for Kubernetes educational program: https://learn.epam.com/catalog/detailsPage?id=550944b4-72c9-4c2d-93ef-545b6e569f61

## Homework 3 Review guide

Helm chart: [`k8s-program-app/`](k8s-program-app). Tested on Rancher Desktop (locally built images
`songs-image:0.2` / `resources-image:0.2` are visible to the cluster, no registry needed).

| File | What to look at |
|---|---|
| [`values.yaml`](k8s-program-app/values.yaml) | Default values: `songs_ms.replicas`, `resources_ms.replicas` |
| [`templates/*.yaml`](k8s-program-app/templates) | Namespace → `{{ .Release.Namespace }}` (set via `-n`), replicas → `{{ .Values.*.replicas }}` |
| [`templates/_helpers.tpl`](k8s-program-app/templates/_helpers.tpl) | `k8s-program-config.labels`: `date` (`now \| htmlDate`), `version` (`.Chart.AppVersion`) |
| [`templates/songs-config-map.yaml`](k8s-program-app/templates/songs-config-map.yaml) | Uses the labels via `include` |

### Sub-task 1: default values

```bash
helm install k8s-program-app ./k8s-program-app -n k8s-program --create-namespace
kubectl -n k8s-program get pods          # 2 replicas per service
```

### Sub-task 1.5: non-default namespace & replicas

StorageClass and PersistentVolume are cluster-scoped, so uninstall the first release before installing again:

```bash
helm uninstall k8s-program-app -n k8s-program
helm install k8s-program-app ./k8s-program-app -n k8s-program-demo-ns --create-namespace \
  --set songs_ms.replicas=1 --set resources_ms.replicas=3
kubectl -n k8s-program-demo-ns get pods
```

### Sub-task 2: helpers / labels

```bash
helm template k8s-program-app ./k8s-program-app -s templates/songs-config-map.yaml
kubectl -n k8s-program-demo-ns get cm songs-config-map --show-labels
```

### Cleanup

```bash
helm uninstall k8s-program-app -n k8s-program-demo-ns
```

### Commits

Branch `homework-3`; one commit per sub-task:

| Commit | Content |
|---|---|
| `hw3 sub-task 1: …` | Helm chart, `values.yaml`, namespace & replicas templated |
| `hw3 sub-task 2: …` | `_helpers.tpl` labels, used in songs config map |

Earlier commits (`hw2-…`, `no-task: …`) belong to previous homeworks.
