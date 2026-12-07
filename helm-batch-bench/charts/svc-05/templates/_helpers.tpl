{{- define "svc-05.fullname" -}}
{{ .Release.Name }}-svc-05
{{- end -}}
{{- define "svc-05.labels" -}}
app.kubernetes.io/name: svc-05
app.kubernetes.io/instance: {{ .Release.Name }}
app.kubernetes.io/version: {{ .Chart.AppVersion | quote }}
app.kubernetes.io/managed-by: {{ .Release.Service }}
{{- end -}}
