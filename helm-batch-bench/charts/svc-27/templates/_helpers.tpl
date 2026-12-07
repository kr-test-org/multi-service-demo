{{- define "svc-27.fullname" -}}
{{ .Release.Name }}-svc-27
{{- end -}}
{{- define "svc-27.labels" -}}
app.kubernetes.io/name: svc-27
app.kubernetes.io/instance: {{ .Release.Name }}
app.kubernetes.io/version: {{ .Chart.AppVersion | quote }}
app.kubernetes.io/managed-by: {{ .Release.Service }}
{{- end -}}
