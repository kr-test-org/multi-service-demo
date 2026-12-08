{{- define "common-addon.fullname" -}}
{{ .Release.Name }}-{{ .Values.serviceName }}-addon
{{- end -}}
