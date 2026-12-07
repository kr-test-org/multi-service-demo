{{- define "svc-30.fullname" -}}
{{ .Release.Name }}-svc-30
{{- end -}}
{{- define "svc-30.labels" -}}
app.kubernetes.io/name: svc-30
app.kubernetes.io/instance: {{ .Release.Name }}
app.kubernetes.io/version: {{ .Chart.AppVersion | quote }}
app.kubernetes.io/managed-by: {{ .Release.Service }}
{{- end -}}
