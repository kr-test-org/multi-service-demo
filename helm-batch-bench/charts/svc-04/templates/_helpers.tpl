{{- define "svc-04.fullname" -}}
{{ .Release.Name }}-svc-04
{{- end -}}
{{- define "svc-04.labels" -}}
app.kubernetes.io/name: svc-04
app.kubernetes.io/instance: {{ .Release.Name }}
app.kubernetes.io/version: {{ .Chart.AppVersion | quote }}
app.kubernetes.io/managed-by: {{ .Release.Service }}
{{- end -}}
