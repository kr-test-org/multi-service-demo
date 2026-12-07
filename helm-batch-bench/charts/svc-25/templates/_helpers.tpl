{{- define "svc-25.fullname" -}}
{{ .Release.Name }}-svc-25
{{- end -}}
{{- define "svc-25.labels" -}}
app.kubernetes.io/name: svc-25
app.kubernetes.io/instance: {{ .Release.Name }}
app.kubernetes.io/version: {{ .Chart.AppVersion | quote }}
app.kubernetes.io/managed-by: {{ .Release.Service }}
{{- end -}}
