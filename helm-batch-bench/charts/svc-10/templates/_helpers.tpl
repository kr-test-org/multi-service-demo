{{- define "svc-10.fullname" -}}
{{ .Release.Name }}-svc-10
{{- end -}}
{{- define "svc-10.labels" -}}
app.kubernetes.io/name: svc-10
app.kubernetes.io/instance: {{ .Release.Name }}
app.kubernetes.io/version: {{ .Chart.AppVersion | quote }}
app.kubernetes.io/managed-by: {{ .Release.Service }}
{{- end -}}
