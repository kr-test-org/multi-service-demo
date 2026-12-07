{{- define "svc-16.fullname" -}}
{{ .Release.Name }}-svc-16
{{- end -}}
{{- define "svc-16.labels" -}}
app.kubernetes.io/name: svc-16
app.kubernetes.io/instance: {{ .Release.Name }}
app.kubernetes.io/version: {{ .Chart.AppVersion | quote }}
app.kubernetes.io/managed-by: {{ .Release.Service }}
{{- end -}}
