{{- define "svc-17.fullname" -}}
{{ .Release.Name }}-svc-17
{{- end -}}
{{- define "svc-17.labels" -}}
app.kubernetes.io/name: svc-17
app.kubernetes.io/instance: {{ .Release.Name }}
app.kubernetes.io/version: {{ .Chart.AppVersion | quote }}
app.kubernetes.io/managed-by: {{ .Release.Service }}
{{- end -}}
