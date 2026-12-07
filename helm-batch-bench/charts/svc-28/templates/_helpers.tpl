{{- define "svc-28.fullname" -}}
{{ .Release.Name }}-svc-28
{{- end -}}
{{- define "svc-28.labels" -}}
app.kubernetes.io/name: svc-28
app.kubernetes.io/instance: {{ .Release.Name }}
app.kubernetes.io/version: {{ .Chart.AppVersion | quote }}
app.kubernetes.io/managed-by: {{ .Release.Service }}
{{- end -}}
