{{- define "svc-20.fullname" -}}
{{ .Release.Name }}-svc-20
{{- end -}}
{{- define "svc-20.labels" -}}
app.kubernetes.io/name: svc-20
app.kubernetes.io/instance: {{ .Release.Name }}
app.kubernetes.io/version: {{ .Chart.AppVersion | quote }}
app.kubernetes.io/managed-by: {{ .Release.Service }}
{{- end -}}
