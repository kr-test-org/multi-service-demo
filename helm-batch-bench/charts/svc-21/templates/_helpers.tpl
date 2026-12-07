{{- define "svc-21.fullname" -}}
{{ .Release.Name }}-svc-21
{{- end -}}
{{- define "svc-21.labels" -}}
app.kubernetes.io/name: svc-21
app.kubernetes.io/instance: {{ .Release.Name }}
app.kubernetes.io/version: {{ .Chart.AppVersion | quote }}
app.kubernetes.io/managed-by: {{ .Release.Service }}
{{- end -}}
