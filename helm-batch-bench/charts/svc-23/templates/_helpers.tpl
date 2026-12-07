{{- define "svc-23.fullname" -}}
{{ .Release.Name }}-svc-23
{{- end -}}
{{- define "svc-23.labels" -}}
app.kubernetes.io/name: svc-23
app.kubernetes.io/instance: {{ .Release.Name }}
app.kubernetes.io/version: {{ .Chart.AppVersion | quote }}
app.kubernetes.io/managed-by: {{ .Release.Service }}
{{- end -}}
