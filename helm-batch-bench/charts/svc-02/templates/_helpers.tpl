{{- define "svc-02.fullname" -}}
{{ .Release.Name }}-svc-02
{{- end -}}
{{- define "svc-02.labels" -}}
app.kubernetes.io/name: svc-02
app.kubernetes.io/instance: {{ .Release.Name }}
app.kubernetes.io/version: {{ .Chart.AppVersion | quote }}
app.kubernetes.io/managed-by: {{ .Release.Service }}
{{- end -}}
