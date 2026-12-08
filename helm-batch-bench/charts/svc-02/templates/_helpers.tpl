{{- define "svc-02.fullname" -}}
{{ .Release.Name }}-svc-02
{{- end -}}

{{- define "svc-02.labels" -}}
app.kubernetes.io/name: svc-02
app.kubernetes.io/instance: {{ .Release.Name }}
app.kubernetes.io/version: {{ .Chart.AppVersion | quote }}
app.kubernetes.io/managed-by: {{ .Release.Service }}
helm.sh/chart: {{ printf "%s-%s" .Chart.Name .Chart.Version | replace "+" "_" }}
bench.zadig.io/tier: "complex-v3"
{{- end -}}

{{- define "svc-02.selectorLabels" -}}
app: svc-02
release: {{ .Release.Name }}
{{- end -}}

{{- define "svc-02.checksums" -}}
checksum/app-cfg: {{ include (print $.Template.BasePath "/configmap-app.yaml") . | sha256sum }}
checksum/nginx-cfg: {{ include (print $.Template.BasePath "/configmap-nginx.yaml") . | sha256sum }}
checksum/envoy-cfg: {{ include (print $.Template.BasePath "/configmap-envoy.yaml") . | sha256sum }}
checksum/logging-cfg: {{ include (print $.Template.BasePath "/configmap-logging.yaml") . | sha256sum }}
checksum/flags-cfg: {{ include (print $.Template.BasePath "/configmap-flags.yaml") . | sha256sum }}
checksum/secrets: {{ include (print $.Template.BasePath "/secret.yaml") . | sha256sum }}
{{- end -}}

{{- define "svc-02.commonVolumes" -}}
- name: nginx-cfg
  configMap:
    name: {{ include "svc-02.fullname" . }}-nginx
- name: envoy-cfg
  configMap:
    name: {{ include "svc-02.fullname" . }}-envoy
- name: logging-cfg
  configMap:
    name: {{ include "svc-02.fullname" . }}-logging
- name: flags-cfg
  configMap:
    name: {{ include "svc-02.fullname" . }}-flags
- name: tls-certs
  secret:
    secretName: {{ include "svc-02.fullname" . }}-tls
- name: tmp-cache
  emptyDir: {}
{{- end -}}

{{- define "svc-02.commonVolumeMounts" -}}
- name: nginx-cfg
  mountPath: /etc/nginx/conf.d
  readOnly: true
- name: envoy-cfg
  mountPath: /etc/envoy
  readOnly: true
- name: logging-cfg
  mountPath: /etc/logging
  readOnly: true
- name: flags-cfg
  mountPath: /etc/flags
  readOnly: true
- name: tls-certs
  mountPath: /etc/tls
  readOnly: true
- name: tmp-cache
  mountPath: /var/cache/app
{{- end -}}
