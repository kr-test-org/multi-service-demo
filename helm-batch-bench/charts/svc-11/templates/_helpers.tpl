{{- define "svc-11.fullname" -}}
{{ .Release.Name }}-svc-11
{{- end -}}
{{- define "svc-11.labels" -}}
app.kubernetes.io/name: svc-11
app.kubernetes.io/instance: {{ .Release.Name }}
app.kubernetes.io/version: {{ .Chart.AppVersion | quote }}
app.kubernetes.io/managed-by: {{ .Release.Service }}
{{- end -}}
