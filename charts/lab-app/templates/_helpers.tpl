{{- define "lab-app.image" -}}
{{- if .Values.image.digest -}}
{{ .Values.image.repository }}@{{ .Values.image.digest }}
{{- else -}}
{{ required "image.digest or image.tag is required" .Values.image.tag | printf "%s:%s" .Values.image.repository }}
{{- end -}}
{{- end -}}
{{- define "lab-app.labels" -}}
app.kubernetes.io/name: lab-app
app.kubernetes.io/instance: {{ .Release.Name }}
app.kubernetes.io/version: {{ .Values.image.tag | quote }}
{{- end -}}
