{{- define "selfcare-rewardreferral.name" -}}
{{- default .Chart.Name .Values.nameOverride | trunc 63 | trimSuffix "-" -}}
{{- end -}}

{{- define "selfcare-rewardreferral.fullname" -}}
{{- if .Values.fullnameOverride -}}
{{- .Values.fullnameOverride | trunc 63 | trimSuffix "-" -}}
{{- else -}}
{{- printf "%s-%s" .Release.Name (include "selfcare-rewardreferral.name" .) | trunc 63 | trimSuffix "-" -}}
{{- end -}}
{{- end -}}

{{- define "selfcare-rewardreferral.labels" -}}
helm.sh/chart: {{ printf "%s-%s" .Chart.Name .Chart.Version | replace "+" "_" }}
app.kubernetes.io/name: {{ include "selfcare-rewardreferral.name" . }}
app.kubernetes.io/instance: {{ .Release.Name }}
app.kubernetes.io/version: {{ .Chart.AppVersion | quote }}
app.kubernetes.io/managed-by: {{ .Release.Service }}
{{- end -}}

{{/* Preserve the live Deployment's immutable selector during adoption. */}}
{{- define "selfcare-rewardreferral.selectorLabels" -}}
app: {{ include "selfcare-rewardreferral.fullname" . }}
{{- end -}}

{{- define "selfcare-rewardreferral.serviceAccountName" -}}
{{- if .Values.serviceAccount.create -}}
{{- required "serviceAccount.name must be set" .Values.serviceAccount.name -}}
{{- else -}}
{{- default "default" .Values.serviceAccount.name -}}
{{- end -}}
{{- end -}}
