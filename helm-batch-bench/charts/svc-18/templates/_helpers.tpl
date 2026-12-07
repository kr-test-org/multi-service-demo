{{- define "svc-18.fullname" -}}
{{ .Release.Name }}-svc-18
{{- end -}}
{{- define "svc-18.labels" -}}
app.kubernetes.io/name: svc-18
app.kubernetes.io/instance: {{ .Release.Name }}
app.kubernetes.io/version: {{ .Chart.AppVersion | quote }}
app.kubernetes.io/managed-by: {{ .Release.Service }}
{{- end -}}
