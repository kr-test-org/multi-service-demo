{{- define "svc-26.fullname" -}}
{{ .Release.Name }}-svc-26
{{- end -}}
{{- define "svc-26.labels" -}}
app.kubernetes.io/name: svc-26
app.kubernetes.io/instance: {{ .Release.Name }}
app.kubernetes.io/version: {{ .Chart.AppVersion | quote }}
app.kubernetes.io/managed-by: {{ .Release.Service }}
{{- end -}}
