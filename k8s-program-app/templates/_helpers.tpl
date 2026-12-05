{{- define "k8s-program-config.labels" }}
date: {{ now | htmlDate }}
version: {{ .Chart.AppVersion }}
{{- end }}
