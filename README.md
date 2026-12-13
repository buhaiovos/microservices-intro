# microservices-intro
Microservices Intro program, pre-requisite for Kubernetes educational program: https://learn.epam.com/catalog/detailsPage?id=550944b4-72c9-4c2d-93ef-545b6e569f61

## Homework 4 Review guide

Helm chart: [`k8s-program-app/`](k8s-program-app). Local context: `rancher-desktop`;
release `k8s-program-app` in namespace `k8s-program-demo-ns`.
Gateway API CRDs are installed; bundled Traefik's Gateway provider was enabled via
`HelmChartConfig`. This cluster prerequisite is outside the branch commits.

| File | What to look at |
|---|---|
| [`templates/songs-ms-service.yaml`](k8s-program-app/templates/songs-ms-service.yaml), [`templates/resources-ms-service.yaml`](k8s-program-app/templates/resources-ms-service.yaml) | `ClusterIP` services; ports `8081` / `8080` |
| [`templates/gateway.yaml`](k8s-program-app/templates/gateway.yaml) | `public-gateway`, class `traefik`, HTTP listener on internal port `8000` |
| [`templates/http-route.yaml`](k8s-program-app/templates/http-route.yaml) | `/songs` / `/resources` select backends; `URLRewrite` strips the matched prefix |

### Verify locally

```bash
kubectl --context rancher-desktop get gatewayclass traefik
kubectl --context rancher-desktop -n k8s-program-demo-ns get gateway public-gateway
kubectl --context rancher-desktop -n k8s-program-demo-ns describe httproute public-routes

curl -i http://localhost/songs/health
curl -i http://localhost/resources/health
curl -i 'http://localhost/songs/songs?genre=rock'
curl -i http://localhost/songs/songs/1
curl --fail http://localhost/resources/resources/1 --output resource.mp3
```

Expect GatewayClass `Accepted=True`, Gateway `Programmed=True`, and HTTPRoute
`Accepted=True` / `ResolvedRefs=True`. Health checks return `200 OK`; ID queries
require existing records. Traefik exposes HTTP on localhost port `80`; no hostname
is required. API prefixes repeat because rewriting removes the service-routing
prefix, while the controllers still expect `/songs` or `/resources`.

### Commits

Branch `homework-4`; one commit per task:

| Commit | Content |
|---|---|
| `f12e6e4` — `hw4 task 2: remove node ports` | Change both API services to `ClusterIP` |
| `b95ede8` — `hw4 task 3: add gateway & route` | Add Traefik Gateway and path-based HTTPRoute |
| `f22a64b` — `hw4 task 4: add url rewrite` | Strip routing prefixes before forwarding to backends |

Earlier commits (`hw3…`, `hw2…`, `no-task: …`) belong to previous homeworks.
