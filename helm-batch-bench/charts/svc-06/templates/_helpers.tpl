{{- define "svc-06.fullname" -}}
{{ .Release.Name }}-svc-06
{{- end -}}
{{- define "svc-06.labels" -}}
app.kubernetes.io/name: svc-06
app.kubernetes.io/instance: {{ .Release.Name }}
app.kubernetes.io/version: {{ .Chart.AppVersion | quote }}
app.kubernetes.io/managed-by: {{ .Release.Service }}
{{- end -}}
