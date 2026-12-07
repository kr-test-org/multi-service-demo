{{- define "svc-24.fullname" -}}
{{ .Release.Name }}-svc-24
{{- end -}}
{{- define "svc-24.labels" -}}
app.kubernetes.io/name: svc-24
app.kubernetes.io/instance: {{ .Release.Name }}
app.kubernetes.io/version: {{ .Chart.AppVersion | quote }}
app.kubernetes.io/managed-by: {{ .Release.Service }}
{{- end -}}
