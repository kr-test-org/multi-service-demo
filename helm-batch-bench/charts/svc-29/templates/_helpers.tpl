{{- define "svc-29.fullname" -}}
{{ .Release.Name }}-svc-29
{{- end -}}
{{- define "svc-29.labels" -}}
app.kubernetes.io/name: svc-29
app.kubernetes.io/instance: {{ .Release.Name }}
app.kubernetes.io/version: {{ .Chart.AppVersion | quote }}
app.kubernetes.io/managed-by: {{ .Release.Service }}
{{- end -}}
