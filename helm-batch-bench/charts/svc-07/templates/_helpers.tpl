{{- define "svc-07.fullname" -}}
{{ .Release.Name }}-svc-07
{{- end -}}
{{- define "svc-07.labels" -}}
app.kubernetes.io/name: svc-07
app.kubernetes.io/instance: {{ .Release.Name }}
app.kubernetes.io/version: {{ .Chart.AppVersion | quote }}
app.kubernetes.io/managed-by: {{ .Release.Service }}
{{- end -}}
