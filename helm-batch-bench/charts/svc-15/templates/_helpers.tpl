{{- define "svc-15.fullname" -}}
{{ .Release.Name }}-svc-15
{{- end -}}
{{- define "svc-15.labels" -}}
app.kubernetes.io/name: svc-15
app.kubernetes.io/instance: {{ .Release.Name }}
app.kubernetes.io/version: {{ .Chart.AppVersion | quote }}
app.kubernetes.io/managed-by: {{ .Release.Service }}
{{- end -}}
