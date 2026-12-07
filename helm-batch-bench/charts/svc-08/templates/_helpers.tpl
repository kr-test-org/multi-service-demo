{{- define "svc-08.fullname" -}}
{{ .Release.Name }}-svc-08
{{- end -}}
{{- define "svc-08.labels" -}}
app.kubernetes.io/name: svc-08
app.kubernetes.io/instance: {{ .Release.Name }}
app.kubernetes.io/version: {{ .Chart.AppVersion | quote }}
app.kubernetes.io/managed-by: {{ .Release.Service }}
{{- end -}}
