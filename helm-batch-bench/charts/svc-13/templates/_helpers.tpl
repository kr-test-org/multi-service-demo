{{- define "svc-13.fullname" -}}
{{ .Release.Name }}-svc-13
{{- end -}}
{{- define "svc-13.labels" -}}
app.kubernetes.io/name: svc-13
app.kubernetes.io/instance: {{ .Release.Name }}
app.kubernetes.io/version: {{ .Chart.AppVersion | quote }}
app.kubernetes.io/managed-by: {{ .Release.Service }}
{{- end -}}
