{{- define "svc-12.fullname" -}}
{{ .Release.Name }}-svc-12
{{- end -}}
{{- define "svc-12.labels" -}}
app.kubernetes.io/name: svc-12
app.kubernetes.io/instance: {{ .Release.Name }}
app.kubernetes.io/version: {{ .Chart.AppVersion | quote }}
app.kubernetes.io/managed-by: {{ .Release.Service }}
{{- end -}}
