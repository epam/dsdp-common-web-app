{{/*
Expand the name of the chart.
*/}}
{{- define "common-web-app.name" -}}
{{- default .Chart.Name .Values.nameOverride | trunc 63 | trimSuffix "-" }}
{{- end }}

{{/*
Create a default fully qualified app name.
We truncate at 63 chars because some Kubernetes name fields are limited to this (by the DNS naming spec).
If release name contains chart name it will be used as a full name.
*/}}
{{- define "common-web-app.fullname" -}}
{{- if .Values.fullnameOverride }}
{{- .Values.fullnameOverride | trunc 63 | trimSuffix "-" }}
{{- else }}
{{- $name := default .Chart.Name .Values.nameOverride }}
{{- if contains $name .Release.Name }}
{{- .Release.Name | trunc 63 | trimSuffix "-" }}
{{- else }}
{{- printf "%s-%s" .Release.Name $name | trunc 63 | trimSuffix "-" }}
{{- end }}
{{- end }}
{{- end }}

{{- define "common-web-app.serviceAccountName" -}}
{{- if .Values.serviceAccount.create }}
{{- default (include "common-web-app.name" .) .Values.serviceAccount.name }}
{{- else }}
{{- default "default" .Values.serviceAccount.name }}
{{- end }}
{{- end }}

{{/*
Create chart name and version as used by the chart label.
*/}}
{{- define "common-web-app.chart" -}}
{{- printf "%s-%s" .Chart.Name .Chart.Version | replace "+" "_" | trunc 63 | trimSuffix "-" }}
{{- end }}

{{- define "common-web-app.hostnameSuffix" -}}
{{- printf "%s.%s" .Release.Namespace .Values.dnsWildcard }}
{{- end }}

{{- define "admin-tools.hostname" -}}
{{- $root := .root }}
{{- printf "%s-%s" "admin-tools" (include "common-web-app.hostnameSuffix" $root ) }}
{{- end }}

{{- define "admin-tools.url" -}}
{{- $root := .root }}
{{- printf "%s%s" "https://" (include "admin-tools.hostname" (dict "root" $root) ) }}
{{- end }}

{{- define "external-service-api.url" -}}
{{- $root := .root }}
{{- printf "%s%s-%s" "https://" "external-service-api" (include "common-web-app.hostnameSuffix" $root ) }}
{{- end }}

{{- define "common-web-app.hostname" -}}
{{- $root := .root }}
{{- $portal := .portal }}
{{- if ($portal.customDns.enabled)}}
{{- tpl $portal.customDns.host $root }}
{{- else if eq $portal.name "admin" }}
{{- include "admin-tools.hostname" (dict "root" $root) }}
{{- else }}
{{- printf "%s-%s" $portal.fullname (include "common-web-app.hostnameSuffix" $root) }}
{{- end }}
{{- end }}

{{- define "common-web-app.url" -}}
{{- $root := .root }}
{{- $portal := .portal }}
{{- printf "%s%s" "https://" (include "common-web-app.hostname" (dict "root" $root "portal" $portal)) }}
{{- end }}

{{- define "common-web-app.logoutPath" -}}
{{- $portal := .portal }}
{{- $root := .root }}
{{- if eq $portal.name "citizen" }}
{{- printf "/logout" }}
{{- else -}}
{{- printf "%s%s" $portal.kong.defaultPathPrefix "/logout" }}
{{- end }}
{{- end }}

{{- define "common-web-app.metaLabels" -}}
app.kubernetes.io/name: {{ template "common-web-app.name" . }}
helm.sh/chart: {{ template "common-web-app.chart" . }}
app.kubernetes.io/instance: "{{ .Release.Name }}"
app.kubernetes.io/managed-by: "{{ .Release.Service }}"
app.kubernetes.io/version: {{ .Chart.AppVersion | quote }}
app.kubernetes.io/component: app
{{- end -}}

{{- define "common-web-app.selectorLabels" -}}
app.kubernetes.io/name: {{ template "common-web-app.fullname" . }}
app.kubernetes.io/component: app
app.kubernetes.io/instance: "{{ .Release.Name }}"
{{- end -}}

{{- define "common-web-app.volumeMounts" -}}
{{- $root := .root }}
{{- $portal := .portal }}
{{- range $configMap := $root.Values.configMaps }}
- name: {{ $configMap.name }}
  mountPath: {{ printf "%s/%s/%s" $root.Values.nginx.webroot (include "common-web-app.portal-folder" (dict "portal" $portal.name)) $configMap.subPath }}
  {{- if $configMap.subPath }}
  subPath: {{ $configMap.subPath }}
  {{- end }}
{{- end }}
{{- range $secret := $root.Values.secrets }}
- name: $secret.name
  mountPath: (printf "%s/%s-%s/%s" $root.Values.nginx.webroot "portal" $portal.name $secret.subPath)
  {{- if $secret.subPath }}
  subPath: {{ $secret.subPath }}
  {{- end }}
{{- end }}
{{- end -}}

{{- define "common-web-app.volumes" -}}
{{ $portal := .portal }}
{{ $root := .root}}
{{- range $root.Values.configMaps }}
- name: {{ .name }}
  configMap:
  {{- if eq .name "environment-js" }}
    name: {{ printf "%s-%s" .name $portal.name }}
  {{- else }}
    name: {{ .name }}
  {{- end }}
{{- end }}
{{- range $root.Values.secrets }}
- name: {{ .name }}
  secret:
    secretName: {{ .name }}
{{- end }}
{{- end -}}

{{- define "replaceWithChartFullName" -}}
{{- $replaceString := .replaceString }}
{{- $root := .root }}
{{- tpl $replaceString $root | replace "CHART-FULLNAME" (include "common-web-app.fullname" $root) }}
{{- end -}}

{{- define "keycloak.realm" -}}
{{- $portal := .portal }}
{{- $root := .root }}
{{- if eq $portal.name "admin" }}
{{- printf "%s-%s" $root.Release.Namespace $portal.keycloak.realm }}
{{- else -}}
{{- printf "%s-%s" $root.Release.Namespace (default $portal.fullname (default dict $portal.keycloak).realmName) }}
{{- end -}}
{{- end -}}

{{- define "keycloak.portalClientId" -}}
{{- $portal := .portal }}
{{- default $portal.fullname (default dict $portal.keycloak).clientId }}
{{- end -}}

{{- define "keycloak.client" -}}
{{- default (include "common-web-app.fullname" .) .Values.keycloak.clientName }}
{{- end -}}

{{- define "keycloak.url" -}}
{{- printf "%s%s" "https://" .Values.keycloak.host }}
{{- end -}}

{{- define "keycloak.customUrl" -}}
{{- printf "%s%s" "https://" .Values.keycloak.customHost }}
{{- end -}}

{{- define "keycloak.modifiedUrl" }}
{{- $portal := .portal }}
{{- $root := .root }}
{{- if or (eq $portal.name "admin") (not $root.Values.keycloak.customHost)}}
{{- include "keycloak.url" $root }}
{{- else }}
{{- include "keycloak.customUrl" $root }}
{{- end }}
{{- end }}

{{- define "common-web-app.service.name" -}}
{{- $portal := .portal }}
{{- $route := .route }}
{{- $root := .root }}
  {{- if $route.service.name }}
  {{- $route.service.name }}
  {{- else }}
  {{- printf "%s-%s" $portal.fullname $route.name }}
  {{- end }}
{{- end -}}

{{- define "common-web-app.service.port" -}}
{{- $route := .route }}
{{- $root := .root }}
{{- tpl ($route.service.port | toString) $root }}
{{- end -}}

{{- define "common-web-app.service.selector" -}}
{{- $selector := .route.service.selector }}
{{- $root := .root }}
{{- $portal := .portal }}
{{- if eq (typeOf $selector) "string" }}
{{- tpl $selector $root }}
    {{ printf "%s: %s" "portal" $portal.fullname }}
{{- else }}
{{- $selector | toYaml | nindent 4 }}
{{- end }}
{{- end -}}

{{- define "common-web-app.service.pluginName" -}}
{{- $portal := .portal }}
{{- $route := .route }}
{{- $plugin := .plugin }}
{{- $root := .root }}
{{- if $plugin.name }}
{{- tpl $plugin.name $root }}
{{- else }}
{{- printf "%s-%s-%s" $portal.fullname $route.name $plugin.plugin }}
{{- end }}
{{- end -}}

{{- define "common-web-app.route.supportsPostMethod" -}}
{{- $route := .route -}}
{{- $supportsPost := false -}}
{{- if $route.allowedHttpMethods -}}
{{- range $route.allowedHttpMethods -}}
{{- if eq . "POST" -}}
{{- $supportsPost = true -}}
{{- end -}}
{{- end -}}
{{- end -}}
{{- $supportsPost -}}
{{- end -}}

{{- define "common-web-app.service.plugins" -}}
{{- $plugins := list }}
{{- $portal := .portal }}
{{- $route := .route }}
{{- $root := .root }}
{{- $supportsPost := include "common-web-app.route.supportsPostMethod" (dict "route" $route) | trim -}}
{{- $hasPostRouteRateLimiting := false -}}
{{- range $route.service.plugins }}
  {{- if .name }}
    {{- $tplName := tpl .name $root }}
    {{- if contains "post-rate-limiting" $tplName }}
      {{- $hasPostRouteRateLimiting = true }}
      {{- if $root.Values.kong.plugins.rateLimiting.configs.post.enabled }}
        {{- $plugins = append $plugins (include "common-web-app.service.pluginName" (dict "root" $root "portal" $portal "route" $route "plugin" .)) }}
      {{- end }}
    {{- else if contains "otp-rate-limiting" $tplName }}
      {{- $hasPostRouteRateLimiting = true }}
      {{- if $root.Values.kong.plugins.rateLimiting.configs.otp.enabled }}
        {{- $plugins = append $plugins (include "common-web-app.service.pluginName" (dict "root" $root "portal" $portal "route" $route "plugin" .)) }}
      {{- end }}
    {{- else if contains "application-rate-limiting" $tplName }}
      {{- if and (ne $supportsPost "true") $root.Values.kong.plugins.rateLimiting.configs.application.enabled  }}
        {{- $plugins = append $plugins (include "common-web-app.service.pluginName" (dict "root" $root "portal" $portal "route" $route "plugin" .)) }}
      {{- end }}
    {{- else }}
      {{- if contains "rate-limiting" $tplName }}
        {{- $hasPostRouteRateLimiting = true }}
      {{- end }}
      {{- $plugins = append $plugins (include "common-web-app.service.pluginName" (dict "root" $root "portal" $portal "route" $route "plugin" .)) }}
    {{- end }}
  {{- else }}
    {{- $plugins = append $plugins (include "common-web-app.service.pluginName" (dict "root" $root "portal" $portal "route" $route "plugin" .)) }}
  {{- end }}
{{- end }}
{{- if and (not $hasPostRouteRateLimiting) (eq $supportsPost "true") $root.Values.kong.plugins.rateLimiting.enabled $root.Values.kong.plugins.rateLimiting.configs.post.enabled $portal.kong.rateLimitingPluginPost }}
  {{- $postPlugin := dict "name" $portal.kong.rateLimitingPluginPost }}
  {{- $plugins = append $plugins (include "common-web-app.service.pluginName" (dict "root" $root "portal" $portal "route" $route "plugin" $postPlugin)) }}
{{- end }}
    konghq.com/plugins: {{ $plugins | join "," | quote }}
{{- end -}}

{{- define "common-web-app.nginx.indexSettings" -}}
{{- $portal := .portal }}
{{- $root := .root }}
{{- printf "%s %s/%s%s" "root" $root.Values.nginx.webroot (include "common-web-app.portal-folder" (dict "portal" $portal.name)) ";" }}
{{ printf "%s %s%s" "index" $root.Values.nginx.index ";" }}
{{- end }}

{{- define "common-web-app.nginx.disableCacheSettings" -}}
{{- $portal := .portal }}
{{- $root := .root }}
{{- if $root.Values.nginx.disableCache.files }}
{{- $files := list }}
{{- range $root.Values.nginx.disableCache.files }}
  {{- $files = append $files . }}
{{- end }}
location ~* ({{ $files | join "|"  }})$ {
    {{- (include "common-web-app.nginx.indexSettings" (dict "root" $root "portal" $portal)) | nindent 4 }}
    add_header Cache-control {{ $root.Values.nginx.disableCache.cacheControlHeaderValue | quote }};
}
{{- end }}
{{- end }}

{{- define "kong.cors.allowedOrigins" -}}
{{- $root := .root }}
{{- if $root.Values.global.localDevelopment }}
    - '*'
{{- else }}
{{- range $portal := $root.Values.portals }}
  {{- if eq $portal.name "admin" }}
    - '{{ include "admin-tools.url" (dict "root" $root ) }}'
  {{- end }}
  {{- if or (eq $portal.name "citizen") }}
    - '{{ include "common-web-app.url" (dict "root" $root "portal" $portal) }}'
  {{- end }}
{{- end }}
{{- end }}
{{- end }}

{{- define "kong.csp.connectSrc" -}}
{{- $connectSrc := "'self'" -}}
{{- if $.Values.global.localDevelopment -}}
{{- $connectSrc = "*" -}}
{{- else if $.Values.global.connectSourceList -}}
{{- $connectSrc = (printf "'self' %s" (join " " $.Values.global.connectSourceList)) -}}
{{- end -}}
{{- $connectSrc -}}
{{- end -}}

{{- define "kongPlugin.additionalParameters" -}}
{{- $plugin := .plugin }}
{{- $route := .route }}
{{- $root := .root }}
{{- range $key,$value := $plugin.additionalParameters  }}
  {{- $tp := typeOf $value }}
  {{- if eq $tp "bool" }}
    {{ $key | nindent 2 }}: {{ $value }}
  {{- end }}
  {{- if eq $tp "string" }}
    {{- if and (eq $key "session_opts") ($root.Values.global.localDevelopment) }}
      {{ $value := $value | replace "Lax" "None" }}
      {{ $key | nindent 2 }}: {{ tpl $value $root | quote }}
    {{- else }}
      {{ $key | nindent 2 }}: {{ tpl $value $root | quote }}
    {{- end }}
  {{- end }}
{{- if eq $tp "[]interface {}" }}
  {{- $valuesElements := list }}
  {{- range $value }}
    {{- $valuesElements = append $valuesElements ( tpl . $root | quote ) }}
  {{- end }}
  {{ $key }}: [{{  $valuesElements | join ", " }}]
{{- end }}
{{- end }}
{{- end }}

{{- define "common-web-app.whiteListIP" -}}
{{- $portal := .portal }}
{{- $root := .root }}
{{- if $root.Values.global }}
{{- if $root.Values.global.whiteListIP }}
{{- if eq $portal "admin" }}
{{- $root.Values.global.whiteListIP.adminRoutes }}
{{- end }}
{{- if eq $portal "officer" }}
{{- $root.Values.global.whiteListIP.officerPortal }}
{{- end }}
{{- if eq $portal "citizen" }}
{{- $root.Values.global.whiteListIP.citizenPortal }}
{{- end }}
{{- end }}
{{- end }}
{{- end -}}

{{- define "sentinel.host" -}}
{{- if .Values.sentinel.host }}
{{- .Values.sentinel.host }}
{{- else -}}
rfs-redis-sentinel.{{ .Release.Namespace }}.svc
{{- end }}
{{- end }}

{{- define "sentinel.port" -}}
{{- if .Values.sentinel.port }}
{{- .Values.sentinel.port }}
{{- else -}}
26379
{{- end }}
{{- end }}

{{- define "common-web-app.edpComponent.annotations" -}}
{{- $rootValues := .rootValues -}}
{{- $portal := .portal -}}
{{- $displayVisible := "" -}}
{{- if or (not $rootValues.global.excludePortals) (not (has $portal.name $rootValues.global.excludePortals)) -}}
{{- $displayVisible = "true" -}}
{{- else -}}
{{- $displayVisible = "false" -}}
{{- end -}}
control-plane-console/description: {{  $portal.edpComponent.annotations.description }}
control-plane-console/display-name: {{  $portal.edpComponent.annotations.displayName }}
control-plane-console/display-order: {{  $portal.edpComponent.annotations.displayOrder | quote }}
control-plane-console/operational-zone: {{  $portal.edpComponent.annotations.operationalZone }}
control-plane-console/display-visible: {{ $displayVisible | quote }}
{{- end -}}

{{- define "openshift-console.hostname" -}}
{{- $root := .root }}
{{- printf "%s.%s" "console-openshift-console" $root.Values.global.dnsWildcard }}
{{- end }}

{{- define "jenkins.url" -}}
{{- $root := .root }}
{{- printf "%s%s/%s" "https://" (include "admin-tools.hostname" (dict "root" $root) ) "cicd" }}
{{- end }}

{{- define "tekton.dashboard.url" -}}
{{- $root := .root }}
{{- printf "%s%s/%s/%s/%s/%s/%s" "https://" (include "admin-tools.hostname" (dict "root" $root) ) "tekton" "#" "namespaces" $root.Release.Namespace "pipelineruns?labelSelector=tekton.dev%2Fpipeline%3Dregistry-regulations-build" }}
{{- end }}


{{- define "cicd.url" -}}
{{- $root := .root }}
{{- if eq $root.Values.global.cicdTool.name "jenkins" }}
{{- include "jenkins.url" (dict "root" $root) }}
{{- else if and (eq $root.Values.global.cicdTool.name "tekton") ( index $root.Values "tekton-dashboard" "dashboard" "enabled" ) -}}
{{- include "tekton.dashboard.url" (dict "root" $root) }}
{{- end }}
{{- end -}}

{{- define "imageRegistry" -}}
{{- if $.Values.global.imageRegistry -}}
{{- printf "%s/" $.Values.global.imageRegistry -}}
{{- else -}}
{{- end -}}
{{- end }}


{{- define "common-web-app.portal-folder" }}
{{- $portal := .portal }}
{{- printf "%s-%s" "portal" $portal }}
{{- end }}
