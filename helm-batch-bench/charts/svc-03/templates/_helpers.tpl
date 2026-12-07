{{- define "svc-03.fullname" -}}
{{ .Release.Name }}-svc-03
{{- end -}}
{{- define "svc-03.labels" -}}
app.kubernetes.io/name: svc-03
app.kubernetes.io/instance: {{ .Release.Name }}
app.kubernetes.io/version: {{ .Chart.AppVersion | quote }}
app.kubernetes.io/managed-by: {{ .Release.Service }}
{{- end -}}
