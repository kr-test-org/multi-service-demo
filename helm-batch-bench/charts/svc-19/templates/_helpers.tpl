{{- define "svc-19.fullname" -}}
{{ .Release.Name }}-svc-19
{{- end -}}
{{- define "svc-19.labels" -}}
app.kubernetes.io/name: svc-19
app.kubernetes.io/instance: {{ .Release.Name }}
app.kubernetes.io/version: {{ .Chart.AppVersion | quote }}
app.kubernetes.io/managed-by: {{ .Release.Service }}
{{- end -}}
