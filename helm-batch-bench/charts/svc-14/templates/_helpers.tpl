{{- define "svc-14.fullname" -}}
{{ .Release.Name }}-svc-14
{{- end -}}
{{- define "svc-14.labels" -}}
app.kubernetes.io/name: svc-14
app.kubernetes.io/instance: {{ .Release.Name }}
app.kubernetes.io/version: {{ .Chart.AppVersion | quote }}
app.kubernetes.io/managed-by: {{ .Release.Service }}
{{- end -}}
