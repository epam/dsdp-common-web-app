# common-web-app

![Version: 0.1.0](https://img.shields.io/badge/Version-0.1.0-informational?style=flat-square) ![Type: application](https://img.shields.io/badge/Type-application-informational?style=flat-square) ![AppVersion: 0.0.5](https://img.shields.io/badge/AppVersion-0.0.5-informational?style=flat-square)

A Helm chart for Kubernetes

**Homepage:** <https://github.com/epam/dsdp-common-web-app>

## Maintainers

| Name | Email | Url |
| ---- | ------ | --- |
| DEV Team |  |  |

## Source Code

* <https://github.com/epam/dsdp-common-web-app>

## Values

| Key | Type | Default | Description |
|-----|------|---------|-------------|
| "webapp.kubernetes.io/name".router.timeout | string | `"30s"` |  |
| adminPortal.container.livenessProbe | string | `"httpGet:\n  path: /\n  port: {{ $.Values.nginx.port }}\n  httpHeaders:\n    - name: X-B3-Sampled\n      value: \"0\"\nfailureThreshold: 10\ninitialDelaySeconds: 15\nperiodSeconds: 10\nsuccessThreshold: 1\ntimeoutSeconds: 5\n"` |  |
| adminPortal.container.readinessProbe | string | `"httpGet:\n  path: /\n  port: {{ $.Values.nginx.port }}\n  httpHeaders:\n    - name: X-B3-Sampled\n      value: \"0\"\nfailureThreshold: 30\ninitialDelaySeconds: 0\nperiodSeconds: 10\nsuccessThreshold: 1\ntimeoutSeconds: 1\n"` |  |
| adminPortal.container.resources.limits | object | `{}` |  |
| adminPortal.container.resources.requests | object | `{}` |  |
| adminPortal.container.securityContext.runAsUser | int | `101` |  |
| aiChat.citizen | object | `{"mode":"single"}` | "Ask AI" chat widget of the citizen portal (backend: ddm-support-service /api/chat). Rendered into the citizen `environment.js` as `aiChatMode` (a string: the ConfigMap template drops booleans and maps). single: every question is answered on its own (Ian Botan b2b); conversation: the assistant keeps the context and can show the citizen's documents (needs ddm-support-service with aiSupport.jatter.enabled). Absent: single. |
| citizenPortal.container.livenessProbe | string | `"httpGet:\n  path: /\n  port: {{ $.Values.nginx.port }}\n  httpHeaders:\n    - name: X-B3-Sampled\n      value: \"0\"\nfailureThreshold: 10\ninitialDelaySeconds: 15\nperiodSeconds: 10\nsuccessThreshold: 1\ntimeoutSeconds: 5\n"` |  |
| citizenPortal.container.readinessProbe | string | `"httpGet:\n  path: /\n  port: {{ $.Values.nginx.port }}\n  httpHeaders:\n    - name: X-B3-Sampled\n      value: \"0\"\nfailureThreshold: 30\ninitialDelaySeconds: 0\nperiodSeconds: 10\nsuccessThreshold: 1\ntimeoutSeconds: 1\n"` |  |
| citizenPortal.container.resources.limits | object | `{}` |  |
| citizenPortal.container.resources.requests | object | `{}` |  |
| citizenPortal.container.securityContext.runAsUser | int | `101` |  |
| cmsAdmin.url | string | `""` |  |
| configMaps[0].mountPath | string | `"{{ .Values.nginx.webroot }}/environment.js"` |  |
| configMaps[0].name | string | `"environment-js"` |  |
| configMaps[0].subPath | string | `"environment.js"` |  |
| configMaps[1].mountPath | string | `"{{ .Values.nginx.webroot }}/registry-environment.js"` |  |
| configMaps[1].name | string | `"registry-environment-js"` |  |
| configMaps[1].subPath | string | `"registry-environment.js"` |  |
| configMaps[2].mountPath | string | `"{{ .Values.nginx.webroot }}/registry-settings.js"` |  |
| configMaps[2].name | string | `"registry-settings-js"` |  |
| configMaps[2].subPath | string | `"registry-settings.js"` |  |
| configMaps[3].mountPath | string | `"{{ .Values.nginx.webroot }}/notification-blacklist-configuration.js"` |  |
| configMaps[3].name | string | `"notification-blacklist-configuration"` |  |
| configMaps[3].subPath | string | `"notification-blacklist-configuration.js"` |  |
| dashboards.enabled | bool | `false` | Enables the Dashboards section of the officer portal (Redash dashboards rendered by the portal through the dashboards BFF, Kong routes `/officer/dashboards` and `/officer/api/dashboards`). Sets `dashboardsEnabled` in the officer `environment.js`; when `false` or absent the portal shows the legacy Reports page. |
| digitalDocuments.maxFileSize | string | `"30MB"` |  |
| digitalDocuments.maxTotalFileSize | string | `"30MB"` |  |
| dnsPolicy | string | `"ClusterFirst"` |  |
| dnsWildcard | string | `"example.com"` |  |
| environmentJs.digitalDocumentsMaxFileSize | string | `"{{- .Values.digitalDocuments.maxFileSize }}"` |  |
| environmentJs.digitalDocumentsMaxTotalFileSize | string | `"{{- .Values.digitalDocuments.maxTotalFileSize }}"` |  |
| environmentJs.emailBlacklist | list | `[]` |  |
| environmentJs.language | string | `"{{ .Values.global.language }}"` |  |
| environmentJs.region | string | `"{{ .Values.global.region }}"` |  |
| fullnameOverride | string | `"common-web-app"` |  |
| global.cicdTool.name | string | `"tekton"` |  |
| global.connectSourceList | list | `[]` |  |
| global.deploymentMode | string | `nil` |  |
| global.i18nRegulationBundlePath | string | `"configmap:registry-regulation-i18n-bundle"` |  |
| global.imagePullSecrets | list | `[]` |  |
| global.language | string | `"en"` |  |
| global.region | string | `"global"` |  |
| global.supportedLanguages[0] | string | `"en"` |  |
| image.digest | string | `""` |  |
| image.pullPolicy | string | `"Always"` |  |
| image.pullSecrets[0] | string | `"regcred"` |  |
| image.repository | string | `"common-web-app"` |  |
| image.tag | string | `"latest"` |  |
| integrationGatewayPath | string | `"/api/outbound-gateway"` |  |
| istio.ingressGatewayPort | int | `443` |  |
| keycloak.host | string | `"platform-keycloak:8080"` |  |
| kong.plugins.cors.name | string | `"portals-cors-plugin"` |  |
| kong.plugins.rateLimiting.configs.application.enabled | bool | `false` |  |
| kong.plugins.rateLimiting.configs.application.hour | int | `1000` |  |
| kong.plugins.rateLimiting.configs.application.minute | int | `60` |  |
| kong.plugins.rateLimiting.configs.application.second | int | `10` |  |
| kong.plugins.rateLimiting.configs.contact-us-post.enabled | bool | `true` |  |
| kong.plugins.rateLimiting.configs.contact-us-post.minute | int | `100` |  |
| kong.plugins.rateLimiting.configs.employee-lookup.enabled | bool | `true` |  |
| kong.plugins.rateLimiting.configs.employee-lookup.hour | int | `100` |  |
| kong.plugins.rateLimiting.configs.employee-lookup.minute | int | `10` |  |
| kong.plugins.rateLimiting.configs.otp.enabled | bool | `true` |  |
| kong.plugins.rateLimiting.configs.otp.minute | int | `10` |  |
| kong.plugins.rateLimiting.configs.post.enabled | bool | `true` |  |
| kong.plugins.rateLimiting.configs.post.hour | int | `250` |  |
| kong.plugins.rateLimiting.configs.post.minute | int | `30` |  |
| kong.plugins.rateLimiting.enabled | bool | `true` |  |
| kong.plugins.rateLimiting.faultTolerant | bool | `false` |  |
| kong.plugins.rateLimiting.hideClientHeaders | bool | `true` |  |
| kong.plugins.rateLimiting.limitBy | string | `"consumer"` |  |
| kong.plugins.rateLimiting.name | string | `"rate-limiting"` |  |
| kong.plugins.rateLimiting.policy | string | `"local"` |  |
| nginx.configName | string | `"nginx-config"` |  |
| nginx.connections | int | `1024` |  |
| nginx.disableCache.cacheControlHeaderValue | string | `"no-cache, no-store, max-age=0, must-revalidate"` |  |
| nginx.disableCache.files[0] | string | `"index.html"` |  |
| nginx.disableCache.files[1] | string | `"environment.js"` |  |
| nginx.disableCache.files[2] | string | `"manifest.json"` |  |
| nginx.disableCache.files[3] | string | `"/locales/.+\\.json"` |  |
| nginx.index | string | `"/index.html"` |  |
| nginx.port | int | `8080` |  |
| nginx.webroot | string | `"/usr/share/nginx/html"` |  |
| nginx.workers | int | `1` |  |
| nodeSelector | object | `{}` |  |
| podSecurityContext.fsGroup | int | `101` |  |
| portals.admin.allowedIpList | string | `""` |  |
| portals.admin.customDns.enabled | bool | `false` |  |
| portals.admin.environmentJs.cicdUrl | string | `"{{ template \"cicd.url\" (dict \"root\" $) }}"` |  |
| portals.admin.environmentJs.cmsAdminLink | string | `"{{ .Values.cmsAdmin.url }}"` |  |
| portals.admin.environmentJs.kibanaUrl | string | `"https://kibana.{{ .Values.dnsWildcard }}"` |  |
| portals.admin.environmentJs.language | string | `"en"` |  |
| portals.admin.environmentJs.languageServerUrl | string | `"wss://{{- include \"admin-tools.hostname\" (dict \"root\" $) }}/admin/ls"` |  |
| portals.admin.environmentJs.userLoadLogFilter | string | `"/app/kibana#/discover?_g=(refreshInterval:(pause:!t,value:0),time:(from:now-2h,mode:quick,to:now))&_a=(columns:!(kubernetes.pod_name,structured.message),filters:!((\\'$state\\':(store:appState),meta:(alias:!n,disabled:!f,key:kubernetes.container_name,negate:!f,params:(query:publish-users-job,type:phrase),type:phrase,value:publish-users-job),query:(match:(kubernetes.container_name:(query:publish-users-job,type:phrase)))),(\\'$state\\':(store:appState),meta:(alias:!n,disabled:!f,key:structured.logger,negate:!f,params:!(UserPublisherApplication,com.epam.digital.data.platform.user.service.ValidationService,com.epam.digital.data.platform.user.service.SkippingService,com.epam.digital.data.platform.user.service.UserPublishingService),type:phrases,value:\\'UserPublisherApplication,com.epam.digital.data.platform.user.service.ValidationService,com.epam.digital.data.platform.user.service.SkippingService,com.epam.digital.data.platform.user.service.UserPublishingService\\'),query:(bool:(minimum_should_match:1,should:!((match_phrase:(structured.logger:UserPublisherApplication)),(match_phrase:(structured.logger:com.epam.digital.data.platform.user.service.ValidationService)),(match_phrase:(structured.logger:com.epam.digital.data.platform.user.service.SkippingService)),(match_phrase:(structured.logger:com.epam.digital.data.platform.user.service.UserPublishingService))))))),interval:auto,query:(language:lucene,query:\\'\\'),sort:!(\\'@timestamp\\',asc))"` |  |
| portals.admin.environmentJs.vcsUrl | string | `"{{ .Values.vcs.url }}"` |  |
| portals.admin.fullname | string | `"admin-portal"` |  |
| portals.admin.keycloak.realm | string | `"admin"` |  |
| portals.admin.keycloak.roles.userManagementRole | string | `"user-management"` |  |
| portals.admin.kong.defaultPathPrefix | string | `"/admin"` |  |
| portals.admin.kong.defaultPreserveHost | string | `"false"` |  |
| portals.admin.kong.defaultStripPath | string | `"true"` |  |
| portals.admin.kong.ingressClassName | string | `"kong-admin-tools"` |  |
| portals.admin.kong.ingressName | string | `"kong-admin-tools-set-timeouts"` |  |
| portals.admin.kong.noPublicOidcApiPlugin | string | `"admin-portal-nopublic-api-oidc"` |  |
| portals.admin.kong.noPublicOidcPlugin | string | `"admin-portal-nopublic-oidc"` |  |
| portals.admin.kong.prometheusPlugin | string | `"prometheus-kong-admin-tools"` |  |
| portals.admin.kong.proxyServiceName | string | `"kong-admin-tools-kong-admin-tools-proxy"` |  |
| portals.admin.kong.rateLimitingPlugin | string | `"application-rate-limiting"` |  |
| portals.admin.kong.rateLimitingPluginPost | string | `"post-rate-limiting"` |  |
| portals.admin.kong.responseTransformerPlugin | string | `"admin-portal-response-transformer"` |  |
| portals.admin.kong.routes[0].name | string | `"root"` |  |
| portals.admin.kong.routes[0].path | string | `"/"` |  |
| portals.admin.kong.routes[0].pathPrefixDisabled | bool | `true` |  |
| portals.admin.kong.routes[0].service.create | bool | `true` |  |
| portals.admin.kong.routes[0].service.istio.serviceUpstream | string | `"true"` |  |
| portals.admin.kong.routes[0].service.plugins[0].name | string | `"{{ .Values.portals.admin.kong.responseTransformerPlugin }}"` |  |
| portals.admin.kong.routes[0].service.plugins[1].name | string | `"{{ .Values.kong.plugins.cors.name }}"` |  |
| portals.admin.kong.routes[0].service.plugins[2].name | string | `"{{ .Values.portals.admin.kong.prometheusPlugin }}"` |  |
| portals.admin.kong.routes[0].service.port | string | `"{{ .Values.nginx.port }}"` |  |
| portals.admin.kong.routes[0].service.selector | string | `"{{- include \"common-web-app.selectorLabels\" . | nindent 4 }}"` |  |
| portals.admin.kong.routes[0].service.type | string | `"ClusterIP"` |  |
| portals.admin.kong.routes[10].name | string | `"ddm-language-server-xml"` |  |
| portals.admin.kong.routes[10].path | string | `"/ls/xml"` |  |
| portals.admin.kong.routes[10].proxyPath | string | `"/xml"` |  |
| portals.admin.kong.routes[10].service.create | bool | `true` |  |
| portals.admin.kong.routes[10].service.istio.serviceUpstream | string | `"true"` |  |
| portals.admin.kong.routes[10].service.plugins[0].name | string | `"{{ .Values.portals.admin.kong.responseTransformerPlugin }}"` |  |
| portals.admin.kong.routes[10].service.plugins[1].name | string | `"{{ .Values.portals.admin.kong.noPublicOidcPlugin }}"` |  |
| portals.admin.kong.routes[10].service.plugins[2].name | string | `"{{ .Values.portals.admin.kong.rateLimitingPlugin }}"` |  |
| portals.admin.kong.routes[10].service.plugins[3].name | string | `"{{ .Values.portals.admin.kong.prometheusPlugin }}"` |  |
| portals.admin.kong.routes[10].service.port | int | `8080` |  |
| portals.admin.kong.routes[10].service.protocol | string | `"http"` |  |
| portals.admin.kong.routes[10].service.selector."app.kubernetes.io/name" | string | `"registry-regulation-management"` |  |
| portals.admin.kong.routes[10].service.type | string | `"ClusterIP"` |  |
| portals.admin.kong.routes[1].name | string | `"default"` |  |
| portals.admin.kong.routes[1].path | string | `"/"` |  |
| portals.admin.kong.routes[1].service.create | bool | `true` |  |
| portals.admin.kong.routes[1].service.istio.serviceUpstream | string | `"true"` |  |
| portals.admin.kong.routes[1].service.plugins[0].name | string | `"{{ .Values.portals.admin.kong.responseTransformerPlugin }}"` |  |
| portals.admin.kong.routes[1].service.plugins[1].name | string | `"{{ .Values.kong.plugins.cors.name }}"` |  |
| portals.admin.kong.routes[1].service.plugins[2].name | string | `"{{ .Values.portals.admin.kong.prometheusPlugin }}"` |  |
| portals.admin.kong.routes[1].service.port | string | `"{{ .Values.nginx.port }}"` |  |
| portals.admin.kong.routes[1].service.selector | string | `"{{- include \"common-web-app.selectorLabels\" . | nindent 4 }}"` |  |
| portals.admin.kong.routes[1].service.type | string | `"ClusterIP"` |  |
| portals.admin.kong.routes[2].name | string | `"home"` |  |
| portals.admin.kong.routes[2].path | string | `"/home"` |  |
| portals.admin.kong.routes[2].service.create | bool | `true` |  |
| portals.admin.kong.routes[2].service.istio.serviceUpstream | string | `"true"` |  |
| portals.admin.kong.routes[2].service.plugins[0].name | string | `"{{ .Values.portals.admin.kong.responseTransformerPlugin }}"` |  |
| portals.admin.kong.routes[2].service.plugins[1].name | string | `"{{ .Values.kong.plugins.cors.name }}"` |  |
| portals.admin.kong.routes[2].service.plugins[2].name | string | `"{{ .Values.portals.admin.kong.prometheusPlugin }}"` |  |
| portals.admin.kong.routes[2].service.plugins[3].additionalParameters.issuers_allowed[0] | string | `"{{ template \"keycloak.url\" $ }}/auth/realms/{{ template \"keycloak.realm\" (dict \"root\" $ \"portal\" .Values.portals.admin) }}"` |  |
| portals.admin.kong.routes[2].service.plugins[3].additionalParameters.session_opts | string | `"{\"cookie\":{\"samesite\":\"Lax\",\"secure\":true},\"storage\":\"sentinel\", \"sentinel\":{\"sentinel_master_name\":\"mymaster\", \"sentinel_db\":\"sessions\", \"sentinel_host\":\"{{- template \"sentinel.host\" $ -}}\", \"sentinel_port\":\"{{- template \"sentinel.port\" $ -}}\",\"uselocking\":{{ $.Values.sentinel.uselocking | default false }}, \"connect_timeout\":{{ $.Values.sentinel.connectTimeout | default 250 }}}}"` |  |
| portals.admin.kong.routes[2].service.plugins[3].additionalParameters.unauth_action | string | `"redirect"` |  |
| portals.admin.kong.routes[2].service.plugins[3].create | bool | `true` |  |
| portals.admin.kong.routes[2].service.plugins[3].plugin | string | `"oidc"` |  |
| portals.admin.kong.routes[2].service.port | int | `8080` |  |
| portals.admin.kong.routes[2].service.protocol | string | `"http"` |  |
| portals.admin.kong.routes[2].service.selector | string | `"{{- include \"common-web-app.selectorLabels\" . | nindent 4 }}"` |  |
| portals.admin.kong.routes[2].service.type | string | `"ClusterIP"` |  |
| portals.admin.kong.routes[3].name | string | `"userinfo"` |  |
| portals.admin.kong.routes[3].path | string | `"/api/userinfo"` |  |
| portals.admin.kong.routes[3].proxyPath | string | `"/userinfo"` |  |
| portals.admin.kong.routes[3].service.create | bool | `true` |  |
| portals.admin.kong.routes[3].service.externalName | string | `"{{ .Values.keycloak.host }}"` |  |
| portals.admin.kong.routes[3].service.keycloak | bool | `true` |  |
| portals.admin.kong.routes[3].service.plugins[0].name | string | `"{{ .Values.portals.admin.kong.responseTransformerPlugin }}"` |  |
| portals.admin.kong.routes[3].service.plugins[1].name | string | `"{{ .Values.kong.plugins.cors.name }}"` |  |
| portals.admin.kong.routes[3].service.plugins[2].name | string | `"{{ .Values.portals.admin.kong.prometheusPlugin }}"` |  |
| portals.admin.kong.routes[3].service.plugins[3].additionalParameters.access_token_header_name | string | `"Authorization"` |  |
| portals.admin.kong.routes[3].service.plugins[3].additionalParameters.bearer_access_token | string | `"yes"` |  |
| portals.admin.kong.routes[3].service.plugins[3].additionalParameters.issuers_allowed[0] | string | `"{{ template \"keycloak.url\" $ }}/auth/realms/{{ template \"keycloak.realm\" (dict \"root\" $ \"portal\" .Values.portals.admin) }}"` |  |
| portals.admin.kong.routes[3].service.plugins[3].additionalParameters.session_opts | string | `"{\"cookie\":{\"samesite\":\"Lax\",\"secure\":true},\"storage\":\"sentinel\", \"sentinel\":{\"sentinel_master_name\":\"mymaster\", \"sentinel_db\":\"sessions\", \"sentinel_host\":\"{{- template \"sentinel.host\" $ -}}\", \"sentinel_port\":\"{{- template \"sentinel.port\" $ -}}\",\"uselocking\":{{ $.Values.sentinel.uselocking | default false }}, \"connect_timeout\":{{ $.Values.sentinel.connectTimeout | default 250 }}}}"` |  |
| portals.admin.kong.routes[3].service.plugins[3].create | bool | `true` |  |
| portals.admin.kong.routes[3].service.plugins[3].plugin | string | `"oidc"` |  |
| portals.admin.kong.routes[3].service.port | int | `443` |  |
| portals.admin.kong.routes[3].service.protocol | string | `"https"` |  |
| portals.admin.kong.routes[3].service.type | string | `"ExternalName"` |  |
| portals.admin.kong.routes[4].name | string | `"logout"` |  |
| portals.admin.kong.routes[4].path | string | `"/logout"` |  |
| portals.admin.kong.routes[4].service.create | bool | `true` |  |
| portals.admin.kong.routes[4].service.externalName | string | `"{{ .Values.keycloak.host }}"` |  |
| portals.admin.kong.routes[4].service.keycloak | bool | `true` |  |
| portals.admin.kong.routes[4].service.plugins[0].name | string | `"{{ .Values.portals.admin.kong.prometheusPlugin }}"` |  |
| portals.admin.kong.routes[4].service.plugins[1].additionalParameters.issuers_allowed[0] | string | `"{{ template \"keycloak.url\" $ }}/auth/realms/{{ template \"keycloak.realm\" (dict \"root\" $ \"portal\" .Values.portals.admin) }}"` |  |
| portals.admin.kong.routes[4].service.plugins[1].additionalParameters.post_logout_redirect_uri | string | `"{{ include \"common-web-app.url\" (dict \"root\" $ \"portal\" .Values.portals.admin) }}{{ .Values.portals.admin.kong.defaultPathPrefix }}/login"` |  |
| portals.admin.kong.routes[4].service.plugins[1].additionalParameters.session_opts | string | `"{\"cookie\":{\"samesite\":\"Lax\",\"secure\":true},\"storage\":\"sentinel\", \"sentinel\":{\"sentinel_master_name\":\"mymaster\", \"sentinel_db\":\"sessions\", \"sentinel_host\":\"{{- template \"sentinel.host\" $ -}}\", \"sentinel_port\":\"{{- template \"sentinel.port\" $ -}}\",\"uselocking\":{{ $.Values.sentinel.uselocking | default false }}, \"connect_timeout\":{{ $.Values.sentinel.connectTimeout | default 250 }}}}"` |  |
| portals.admin.kong.routes[4].service.plugins[1].create | bool | `true` |  |
| portals.admin.kong.routes[4].service.plugins[1].plugin | string | `"oidc"` |  |
| portals.admin.kong.routes[4].service.port | int | `443` |  |
| portals.admin.kong.routes[4].service.protocol | string | `"https"` |  |
| portals.admin.kong.routes[4].service.type | string | `"ExternalName"` |  |
| portals.admin.kong.routes[5].allowedHttpMethods[0] | string | `"GET"` |  |
| portals.admin.kong.routes[5].name | string | `"registry-rest-api"` |  |
| portals.admin.kong.routes[5].path | string | `"/api/data-factory"` |  |
| portals.admin.kong.routes[5].pathPrefixDisabled | bool | `true` |  |
| portals.admin.kong.routes[5].proxyPath | string | `"{{ .Values.registryRestApi.basePath }}"` |  |
| portals.admin.kong.routes[5].service.create | bool | `true` |  |
| portals.admin.kong.routes[5].service.istio.serviceUpstream | string | `"true"` |  |
| portals.admin.kong.routes[5].service.plugins[0].name | string | `"{{ .Values.portals.admin.kong.responseTransformerPlugin }}"` |  |
| portals.admin.kong.routes[5].service.plugins[1].name | string | `"{{ .Values.portals.admin.kong.noPublicOidcApiPlugin }}"` |  |
| portals.admin.kong.routes[5].service.plugins[2].name | string | `"{{ .Values.portals.admin.kong.rateLimitingPlugin }}"` |  |
| portals.admin.kong.routes[5].service.plugins[3].name | string | `"{{ .Values.kong.plugins.cors.name }}"` |  |
| portals.admin.kong.routes[5].service.plugins[4].name | string | `"{{ .Values.portals.admin.kong.prometheusPlugin }}"` |  |
| portals.admin.kong.routes[5].service.port | int | `8080` |  |
| portals.admin.kong.routes[5].service.selector."app.kubernetes.io/name" | string | `"registry-rest-api"` |  |
| portals.admin.kong.routes[5].service.type | string | `"ClusterIP"` |  |
| portals.admin.kong.routes[6].name | string | `"report-explorer"` |  |
| portals.admin.kong.routes[6].path | string | `"/api/report-explorer"` |  |
| portals.admin.kong.routes[6].proxyPath | string | `"/reports"` |  |
| portals.admin.kong.routes[6].service.create | bool | `true` |  |
| portals.admin.kong.routes[6].service.istio.serviceUpstream | string | `"true"` |  |
| portals.admin.kong.routes[6].service.plugins[0].name | string | `"{{ .Values.portals.admin.kong.responseTransformerPlugin }}"` |  |
| portals.admin.kong.routes[6].service.plugins[1].name | string | `"{{ .Values.portals.admin.kong.noPublicOidcApiPlugin }}"` |  |
| portals.admin.kong.routes[6].service.plugins[2].name | string | `"{{ .Values.portals.admin.kong.rateLimitingPlugin }}"` |  |
| portals.admin.kong.routes[6].service.plugins[3].name | string | `"{{ .Values.kong.plugins.cors.name }}"` |  |
| portals.admin.kong.routes[6].service.plugins[4].name | string | `"{{ .Values.portals.admin.kong.prometheusPlugin }}"` |  |
| portals.admin.kong.routes[6].service.port | int | `8080` |  |
| portals.admin.kong.routes[6].service.selector."app.kubernetes.io/name" | string | `"registry-regulation-management"` |  |
| portals.admin.kong.routes[6].service.type | string | `"ClusterIP"` |  |
| portals.admin.kong.routes[7].name | string | `"registry-regulation-management"` |  |
| portals.admin.kong.routes[7].path | string | `"/api/registry-regulation-management"` |  |
| portals.admin.kong.routes[7].proxyPath | string | `"/"` |  |
| portals.admin.kong.routes[7].service.create | bool | `true` |  |
| portals.admin.kong.routes[7].service.istio.serviceUpstream | string | `"true"` |  |
| portals.admin.kong.routes[7].service.plugins[0].name | string | `"{{ .Values.portals.admin.kong.responseTransformerPlugin }}"` |  |
| portals.admin.kong.routes[7].service.plugins[1].name | string | `"{{ .Values.portals.admin.kong.noPublicOidcApiPlugin }}"` |  |
| portals.admin.kong.routes[7].service.plugins[2].name | string | `"{{ .Values.portals.admin.kong.rateLimitingPlugin }}"` |  |
| portals.admin.kong.routes[7].service.plugins[3].name | string | `"{{ .Values.kong.plugins.cors.name }}"` |  |
| portals.admin.kong.routes[7].service.plugins[4].name | string | `"{{ .Values.portals.admin.kong.prometheusPlugin }}"` |  |
| portals.admin.kong.routes[7].service.port | int | `8080` |  |
| portals.admin.kong.routes[7].service.selector."app.kubernetes.io/name" | string | `"registry-regulation-management"` |  |
| portals.admin.kong.routes[7].service.type | string | `"ClusterIP"` |  |
| portals.admin.kong.routes[8].name | string | `"registry-regulation-management-batch"` |  |
| portals.admin.kong.routes[8].path | string | `"/api/registry-regulation-management/batch-loads/users"` |  |
| portals.admin.kong.routes[8].proxyPath | string | `"/batch-loads/users"` |  |
| portals.admin.kong.routes[8].service.create | bool | `true` |  |
| portals.admin.kong.routes[8].service.istio.serviceUpstream | string | `"true"` |  |
| portals.admin.kong.routes[8].service.plugins[0].name | string | `"{{ .Values.portals.admin.kong.responseTransformerPlugin }}"` |  |
| portals.admin.kong.routes[8].service.plugins[1].name | string | `"{{ .Values.portals.admin.kong.rateLimitingPlugin }}"` |  |
| portals.admin.kong.routes[8].service.plugins[2].name | string | `"{{ .Values.kong.plugins.cors.name }}"` |  |
| portals.admin.kong.routes[8].service.plugins[3].name | string | `"{{ .Values.portals.admin.kong.prometheusPlugin }}"` |  |
| portals.admin.kong.routes[8].service.plugins[4].additionalParameters.issuers_allowed[0] | string | `"{{ template \"keycloak.url\" $ }}/auth/realms/{{ template \"keycloak.realm\" (dict \"root\" $ \"portal\" .Values.portals.admin) }}"` |  |
| portals.admin.kong.routes[8].service.plugins[4].additionalParameters.realm_roles_required[0] | string | `"{{ .Values.portals.admin.keycloak.roles.userManagementRole }}"` |  |
| portals.admin.kong.routes[8].service.plugins[4].additionalParameters.session_opts | string | `"{\"cookie\":{\"samesite\":\"Lax\",\"secure\":true},\"storage\":\"sentinel\", \"sentinel\":{\"sentinel_master_name\":\"mymaster\", \"sentinel_db\":\"sessions\", \"sentinel_host\":\"{{- template \"sentinel.host\" $ -}}\", \"sentinel_port\":\"{{- template \"sentinel.port\" $ -}}\",\"uselocking\":{{ $.Values.sentinel.uselocking | default false }}, \"connect_timeout\":{{ $.Values.sentinel.connectTimeout | default 250 }}}}"` |  |
| portals.admin.kong.routes[8].service.plugins[4].additionalParameters.unauth_action | string | `"redirect"` |  |
| portals.admin.kong.routes[8].service.plugins[4].create | bool | `true` |  |
| portals.admin.kong.routes[8].service.plugins[4].plugin | string | `"oidc"` |  |
| portals.admin.kong.routes[8].service.port | int | `8080` |  |
| portals.admin.kong.routes[8].service.selector."app.kubernetes.io/name" | string | `"registry-regulation-management"` |  |
| portals.admin.kong.routes[8].service.type | string | `"ClusterIP"` |  |
| portals.admin.kong.routes[9].name | string | `"ddm-language-server"` |  |
| portals.admin.kong.routes[9].path | string | `"/ls/groovy"` |  |
| portals.admin.kong.routes[9].proxyPath | string | `"/groovy"` |  |
| portals.admin.kong.routes[9].service.create | bool | `true` |  |
| portals.admin.kong.routes[9].service.istio.serviceUpstream | string | `"true"` |  |
| portals.admin.kong.routes[9].service.plugins[0].name | string | `"{{ .Values.portals.admin.kong.responseTransformerPlugin }}"` |  |
| portals.admin.kong.routes[9].service.plugins[1].name | string | `"{{ .Values.portals.admin.kong.noPublicOidcPlugin }}"` |  |
| portals.admin.kong.routes[9].service.plugins[2].name | string | `"{{ .Values.portals.admin.kong.rateLimitingPlugin }}"` |  |
| portals.admin.kong.routes[9].service.plugins[3].name | string | `"{{ .Values.portals.admin.kong.prometheusPlugin }}"` |  |
| portals.admin.kong.routes[9].service.port | int | `8080` |  |
| portals.admin.kong.routes[9].service.protocol | string | `"http"` |  |
| portals.admin.kong.routes[9].service.selector."app.kubernetes.io/name" | string | `"registry-regulation-management"` |  |
| portals.admin.kong.routes[9].service.type | string | `"ClusterIP"` |  |
| portals.admin.kong.staticOidcPlugin | string | `"admin-portal-static-oidc"` |  |
| portals.admin.name | string | `"admin"` |  |
| portals.admin.nginx.businessProcessModelerElementTemplatesConfigMapName | string | `"business-process-modeler-element-templates"` |  |
| portals.admin.nginx.configName | string | `"admin-portal-nginx-config"` |  |
| portals.admin.nginx.disableAccessLog | bool | `false` |  |
| portals.admin.nginx.logLevel | string | `"error"` |  |
| portals.admin.path | string | `"/admin"` |  |
| portals.citizen.customDns.enabled | bool | `false` |  |
| portals.citizen.environmentJs.aiChatMode | string | `"{{ dig \"aiChat\" \"citizen\" \"mode\" \"single\" .Values.AsMap }}"` |  |
| portals.citizen.environmentJs.mode | string | `"drdp"` |  |
| portals.citizen.fullname | string | `"citizen-portal"` |  |
| portals.citizen.keycloak.clientId | string | `"mygov-biz-portal"` |  |
| portals.citizen.keycloak.realm | string | `"citizen"` |  |
| portals.citizen.keycloak.realmName | string | `"mygov-biz-portal"` |  |
| portals.citizen.kong.defaultPathPrefix | string | `"/"` |  |
| portals.citizen.kong.defaultPreserveHost | string | `"false"` |  |
| portals.citizen.kong.defaultStripPath | string | `"true"` |  |
| portals.citizen.kong.ingressClassName | string | `"kong"` |  |
| portals.citizen.kong.ingressName | string | `"kong-set-timeouts"` |  |
| portals.citizen.kong.noPublicOidcApiPlugin | string | `"citizen-portal-nopublic-api-oidc"` |  |
| portals.citizen.kong.noPublicOidcPlugin | string | `"citizen-portal-nopublic-oidc"` |  |
| portals.citizen.kong.preFunctionPlugin | string | `"pre-function-kong"` |  |
| portals.citizen.kong.prometheusPlugin | string | `"prometheus-kong"` |  |
| portals.citizen.kong.proxyCache.ttl | int | `60` |  |
| portals.citizen.kong.proxyCachePlugin | string | `"proxy-cache-kong"` |  |
| portals.citizen.kong.proxyServiceName | string | `"kong-kong-proxy"` |  |
| portals.citizen.kong.rateLimitingPlugin | string | `"application-rate-limiting"` |  |
| portals.citizen.kong.rateLimitingPluginContactUs | string | `"contact-us-post-rate-limiting"` |  |
| portals.citizen.kong.rateLimitingPluginEmployeeLookup | string | `"employee-lookup-rate-limiting"` |  |
| portals.citizen.kong.rateLimitingPluginOtp | string | `"otp-rate-limiting"` |  |
| portals.citizen.kong.rateLimitingPluginPost | string | `"post-rate-limiting"` |  |
| portals.citizen.kong.responseTransformerPlugin | string | `"citizen-portal-response-transformer"` |  |
| portals.citizen.kong.routes[0].name | string | `"default"` |  |
| portals.citizen.kong.routes[0].path | string | `"/"` |  |
| portals.citizen.kong.routes[0].pathPrefixDisabled | bool | `true` |  |
| portals.citizen.kong.routes[0].service.create | bool | `true` |  |
| portals.citizen.kong.routes[0].service.istio.serviceUpstream | string | `"true"` |  |
| portals.citizen.kong.routes[0].service.plugins[0].name | string | `"{{  index .Values \"portals\" \"citizen\" \"kong\" \"responseTransformerPlugin\" }}"` |  |
| portals.citizen.kong.routes[0].service.plugins[1].name | string | `"{{ .Values.kong.plugins.cors.name }}"` |  |
| portals.citizen.kong.routes[0].service.plugins[2].name | string | `"{{  index .Values \"portals\" \"citizen\" \"kong\" \"prometheusPlugin\" }}"` |  |
| portals.citizen.kong.routes[0].service.port | string | `"{{ .Values.nginx.port }}"` |  |
| portals.citizen.kong.routes[0].service.selector | string | `"{{- include \"common-web-app.selectorLabels\" . | nindent 4 }}"` |  |
| portals.citizen.kong.routes[0].service.type | string | `"ClusterIP"` |  |
| portals.citizen.kong.routes[10].allowedHttpMethods[0] | string | `"POST"` |  |
| portals.citizen.kong.routes[10].name | string | `"delegations-create"` |  |
| portals.citizen.kong.routes[10].path | string | `"/api/user-process-management/delegations"` |  |
| portals.citizen.kong.routes[10].pathPrefixDisabled | bool | `true` |  |
| portals.citizen.kong.routes[10].proxyPath | string | `"/user-process-management/api/delegations"` |  |
| portals.citizen.kong.routes[10].service.create | bool | `true` |  |
| portals.citizen.kong.routes[10].service.istio.serviceUpstream | string | `"true"` |  |
| portals.citizen.kong.routes[10].service.plugins[0].name | string | `"{{  index .Values \"portals\" \"citizen\" \"kong\" \"responseTransformerPlugin\" }}"` |  |
| portals.citizen.kong.routes[10].service.plugins[1].name | string | `"{{  index .Values \"portals\" \"citizen\" \"kong\" \"noPublicOidcApiPlugin\" }}"` |  |
| portals.citizen.kong.routes[10].service.plugins[2].name | string | `"{{  index .Values \"portals\" \"citizen\" \"kong\" \"rateLimitingPluginPost\" }}"` |  |
| portals.citizen.kong.routes[10].service.plugins[3].name | string | `"{{ .Values.kong.plugins.cors.name }}"` |  |
| portals.citizen.kong.routes[10].service.plugins[4].name | string | `"{{  index .Values \"portals\" \"citizen\" \"kong\" \"prometheusPlugin\" }}"` |  |
| portals.citizen.kong.routes[10].service.port | int | `8080` |  |
| portals.citizen.kong.routes[10].service.selector."app.kubernetes.io/name" | string | `"user-process-management"` |  |
| portals.citizen.kong.routes[10].service.type | string | `"ClusterIP"` |  |
| portals.citizen.kong.routes[11].name | string | `"user-process-mng"` |  |
| portals.citizen.kong.routes[11].path | string | `"/api/user-process-management"` |  |
| portals.citizen.kong.routes[11].pathPrefixDisabled | bool | `true` |  |
| portals.citizen.kong.routes[11].proxyPath | string | `"/user-process-management/api"` |  |
| portals.citizen.kong.routes[11].service.create | bool | `true` |  |
| portals.citizen.kong.routes[11].service.istio.serviceUpstream | string | `"true"` |  |
| portals.citizen.kong.routes[11].service.plugins[0].name | string | `"{{  index .Values \"portals\" \"citizen\" \"kong\" \"responseTransformerPlugin\" }}"` |  |
| portals.citizen.kong.routes[11].service.plugins[1].name | string | `"{{  index .Values \"portals\" \"citizen\" \"kong\" \"noPublicOidcApiPlugin\" }}"` |  |
| portals.citizen.kong.routes[11].service.plugins[2].name | string | `"{{  index .Values \"portals\" \"citizen\" \"kong\" \"rateLimitingPlugin\" }}"` |  |
| portals.citizen.kong.routes[11].service.plugins[3].name | string | `"{{ .Values.kong.plugins.cors.name }}"` |  |
| portals.citizen.kong.routes[11].service.plugins[4].name | string | `"{{  index .Values \"portals\" \"citizen\" \"kong\" \"prometheusPlugin\" }}"` |  |
| portals.citizen.kong.routes[11].service.port | int | `8080` |  |
| portals.citizen.kong.routes[11].service.selector."app.kubernetes.io/name" | string | `"user-process-management"` |  |
| portals.citizen.kong.routes[11].service.type | string | `"ClusterIP"` |  |
| portals.citizen.kong.routes[12].name | string | `"uploads"` |  |
| portals.citizen.kong.routes[12].path | string | `"/cms/api/uploads"` |  |
| portals.citizen.kong.routes[12].pathPrefixDisabled | bool | `true` |  |
| portals.citizen.kong.routes[12].proxyPath | string | `"/uploads"` |  |
| portals.citizen.kong.routes[12].service.create | bool | `true` |  |
| portals.citizen.kong.routes[12].service.plugins[0].name | string | `"{{  index .Values \"portals\" \"citizen\" \"kong\" \"rateLimitingPlugin\" }}"` |  |
| portals.citizen.kong.routes[12].service.plugins[1].name | string | `"{{  index .Values \"portals\" \"citizen\" \"kong\" \"prometheusPlugin\" }}"` |  |
| portals.citizen.kong.routes[12].service.port | int | `1337` |  |
| portals.citizen.kong.routes[12].service.selector."app.kubernetes.io/name" | string | `"strapi-cms-global"` |  |
| portals.citizen.kong.routes[12].service.type | string | `"ClusterIP"` |  |
| portals.citizen.kong.routes[13].name | string | `"search-service"` |  |
| portals.citizen.kong.routes[13].path | string | `"/cms/api/api/search"` |  |
| portals.citizen.kong.routes[13].pathPrefixDisabled | bool | `true` |  |
| portals.citizen.kong.routes[13].proxyPath | string | `"/api/search"` |  |
| portals.citizen.kong.routes[13].service.create | bool | `true` |  |
| portals.citizen.kong.routes[13].service.istio.serviceUpstream | string | `"true"` |  |
| portals.citizen.kong.routes[13].service.plugins[0].name | string | `"{{  index .Values \"portals\" \"citizen\" \"kong\" \"prometheusPlugin\" }}"` |  |
| portals.citizen.kong.routes[13].service.port | int | `8080` |  |
| portals.citizen.kong.routes[13].service.selector."app.kubernetes.io/name" | string | `"search-service"` |  |
| portals.citizen.kong.routes[13].service.type | string | `"ClusterIP"` |  |
| portals.citizen.kong.routes[14].allowedHttpMethods[0] | string | `"GET"` |  |
| portals.citizen.kong.routes[14].name | string | `"cms-bff-articles"` |  |
| portals.citizen.kong.routes[14].path | string | `"/cms/api/api/articles"` |  |
| portals.citizen.kong.routes[14].pathPrefixDisabled | bool | `true` |  |
| portals.citizen.kong.routes[14].proxyPath | string | `"/api/articles"` |  |
| portals.citizen.kong.routes[14].service.create | bool | `true` |  |
| portals.citizen.kong.routes[14].service.istio.serviceUpstream | string | `"true"` |  |
| portals.citizen.kong.routes[14].service.plugins[0].name | string | `"{{  index .Values \"portals\" \"citizen\" \"kong\" \"prometheusPlugin\" }}"` |  |
| portals.citizen.kong.routes[14].service.plugins[1].name | string | `"{{  index .Values \"portals\" \"citizen\" \"kong\" \"preFunctionPlugin\" }}"` |  |
| portals.citizen.kong.routes[14].service.plugins[2].name | string | `"{{  index .Values \"portals\" \"citizen\" \"kong\" \"proxyCachePlugin\" }}"` |  |
| portals.citizen.kong.routes[14].service.port | int | `8080` |  |
| portals.citizen.kong.routes[14].service.selector."app.kubernetes.io/name" | string | `"cms-bff-service"` |  |
| portals.citizen.kong.routes[14].service.type | string | `"ClusterIP"` |  |
| portals.citizen.kong.routes[15].allowedHttpMethods[0] | string | `"GET"` |  |
| portals.citizen.kong.routes[15].name | string | `"cms-bff-guides"` |  |
| portals.citizen.kong.routes[15].path | string | `"/cms/api/api/guides"` |  |
| portals.citizen.kong.routes[15].pathPrefixDisabled | bool | `true` |  |
| portals.citizen.kong.routes[15].proxyPath | string | `"/api/guides"` |  |
| portals.citizen.kong.routes[15].service.create | bool | `true` |  |
| portals.citizen.kong.routes[15].service.istio.serviceUpstream | string | `"true"` |  |
| portals.citizen.kong.routes[15].service.plugins[0].name | string | `"{{  index .Values \"portals\" \"citizen\" \"kong\" \"prometheusPlugin\" }}"` |  |
| portals.citizen.kong.routes[15].service.plugins[1].name | string | `"{{  index .Values \"portals\" \"citizen\" \"kong\" \"preFunctionPlugin\" }}"` |  |
| portals.citizen.kong.routes[15].service.plugins[2].name | string | `"{{  index .Values \"portals\" \"citizen\" \"kong\" \"proxyCachePlugin\" }}"` |  |
| portals.citizen.kong.routes[15].service.port | int | `8080` |  |
| portals.citizen.kong.routes[15].service.selector."app.kubernetes.io/name" | string | `"cms-bff-service"` |  |
| portals.citizen.kong.routes[15].service.type | string | `"ClusterIP"` |  |
| portals.citizen.kong.routes[16].allowedHttpMethods[0] | string | `"GET"` |  |
| portals.citizen.kong.routes[16].name | string | `"cms-bff-services"` |  |
| portals.citizen.kong.routes[16].path | string | `"/cms/api/api/services"` |  |
| portals.citizen.kong.routes[16].pathPrefixDisabled | bool | `true` |  |
| portals.citizen.kong.routes[16].proxyPath | string | `"/api/services"` |  |
| portals.citizen.kong.routes[16].service.create | bool | `true` |  |
| portals.citizen.kong.routes[16].service.istio.serviceUpstream | string | `"true"` |  |
| portals.citizen.kong.routes[16].service.plugins[0].name | string | `"{{  index .Values \"portals\" \"citizen\" \"kong\" \"prometheusPlugin\" }}"` |  |
| portals.citizen.kong.routes[16].service.plugins[1].name | string | `"{{  index .Values \"portals\" \"citizen\" \"kong\" \"preFunctionPlugin\" }}"` |  |
| portals.citizen.kong.routes[16].service.plugins[2].name | string | `"{{  index .Values \"portals\" \"citizen\" \"kong\" \"proxyCachePlugin\" }}"` |  |
| portals.citizen.kong.routes[16].service.port | int | `8080` |  |
| portals.citizen.kong.routes[16].service.selector."app.kubernetes.io/name" | string | `"cms-bff-service"` |  |
| portals.citizen.kong.routes[16].service.type | string | `"ClusterIP"` |  |
| portals.citizen.kong.routes[17].allowedHttpMethods[0] | string | `"GET"` |  |
| portals.citizen.kong.routes[17].name | string | `"cms-bff-categories"` |  |
| portals.citizen.kong.routes[17].path | string | `"/cms/api/api/categories"` |  |
| portals.citizen.kong.routes[17].pathPrefixDisabled | bool | `true` |  |
| portals.citizen.kong.routes[17].proxyPath | string | `"/api/categories"` |  |
| portals.citizen.kong.routes[17].service.create | bool | `true` |  |
| portals.citizen.kong.routes[17].service.istio.serviceUpstream | string | `"true"` |  |
| portals.citizen.kong.routes[17].service.plugins[0].name | string | `"{{  index .Values \"portals\" \"citizen\" \"kong\" \"prometheusPlugin\" }}"` |  |
| portals.citizen.kong.routes[17].service.plugins[1].name | string | `"{{  index .Values \"portals\" \"citizen\" \"kong\" \"preFunctionPlugin\" }}"` |  |
| portals.citizen.kong.routes[17].service.plugins[2].name | string | `"{{  index .Values \"portals\" \"citizen\" \"kong\" \"proxyCachePlugin\" }}"` |  |
| portals.citizen.kong.routes[17].service.port | int | `8080` |  |
| portals.citizen.kong.routes[17].service.selector."app.kubernetes.io/name" | string | `"cms-bff-service"` |  |
| portals.citizen.kong.routes[17].service.type | string | `"ClusterIP"` |  |
| portals.citizen.kong.routes[18].allowedHttpMethods[0] | string | `"GET"` |  |
| portals.citizen.kong.routes[18].name | string | `"cms-bff-header"` |  |
| portals.citizen.kong.routes[18].path | string | `"/cms/api/api/header"` |  |
| portals.citizen.kong.routes[18].pathPrefixDisabled | bool | `true` |  |
| portals.citizen.kong.routes[18].proxyPath | string | `"/api/header"` |  |
| portals.citizen.kong.routes[18].service.create | bool | `true` |  |
| portals.citizen.kong.routes[18].service.istio.serviceUpstream | string | `"true"` |  |
| portals.citizen.kong.routes[18].service.plugins[0].name | string | `"{{  index .Values \"portals\" \"citizen\" \"kong\" \"prometheusPlugin\" }}"` |  |
| portals.citizen.kong.routes[18].service.plugins[1].name | string | `"{{  index .Values \"portals\" \"citizen\" \"kong\" \"preFunctionPlugin\" }}"` |  |
| portals.citizen.kong.routes[18].service.plugins[2].name | string | `"{{  index .Values \"portals\" \"citizen\" \"kong\" \"proxyCachePlugin\" }}"` |  |
| portals.citizen.kong.routes[18].service.port | int | `8080` |  |
| portals.citizen.kong.routes[18].service.selector."app.kubernetes.io/name" | string | `"cms-bff-service"` |  |
| portals.citizen.kong.routes[18].service.type | string | `"ClusterIP"` |  |
| portals.citizen.kong.routes[19].allowedHttpMethods[0] | string | `"GET"` |  |
| portals.citizen.kong.routes[19].name | string | `"cms-bff-footer"` |  |
| portals.citizen.kong.routes[19].path | string | `"/cms/api/api/footer"` |  |
| portals.citizen.kong.routes[19].pathPrefixDisabled | bool | `true` |  |
| portals.citizen.kong.routes[19].proxyPath | string | `"/api/footer"` |  |
| portals.citizen.kong.routes[19].service.create | bool | `true` |  |
| portals.citizen.kong.routes[19].service.istio.serviceUpstream | string | `"true"` |  |
| portals.citizen.kong.routes[19].service.plugins[0].name | string | `"{{  index .Values \"portals\" \"citizen\" \"kong\" \"prometheusPlugin\" }}"` |  |
| portals.citizen.kong.routes[19].service.plugins[1].name | string | `"{{  index .Values \"portals\" \"citizen\" \"kong\" \"preFunctionPlugin\" }}"` |  |
| portals.citizen.kong.routes[19].service.plugins[2].name | string | `"{{  index .Values \"portals\" \"citizen\" \"kong\" \"proxyCachePlugin\" }}"` |  |
| portals.citizen.kong.routes[19].service.port | int | `8080` |  |
| portals.citizen.kong.routes[19].service.selector."app.kubernetes.io/name" | string | `"cms-bff-service"` |  |
| portals.citizen.kong.routes[19].service.type | string | `"ClusterIP"` |  |
| portals.citizen.kong.routes[1].name | string | `"process-list"` |  |
| portals.citizen.kong.routes[1].path | string | `"/process-list"` |  |
| portals.citizen.kong.routes[1].pathPrefixDisabled | bool | `true` |  |
| portals.citizen.kong.routes[1].service.create | bool | `true` |  |
| portals.citizen.kong.routes[1].service.istio.serviceUpstream | string | `"true"` |  |
| portals.citizen.kong.routes[1].service.plugins[0].name | string | `"{{  index .Values \"portals\" \"citizen\" \"kong\" \"responseTransformerPlugin\" }}"` |  |
| portals.citizen.kong.routes[1].service.plugins[1].name | string | `"{{ .Values.kong.plugins.cors.name }}"` |  |
| portals.citizen.kong.routes[1].service.plugins[2].name | string | `"{{  index .Values \"portals\" \"citizen\" \"kong\" \"prometheusPlugin\" }}"` |  |
| portals.citizen.kong.routes[1].service.plugins[3].additionalParameters.issuers_allowed[0] | string | `"{{ template \"keycloak.modifiedUrl\" (dict \"root\" $ \"portal\" (index .Values \"portals\" \"citizen\")) }}/auth/realms/{{ template \"keycloak.realm\" (dict \"root\" $ \"portal\" (index .Values \"portals\" \"citizen\")) }}"` |  |
| portals.citizen.kong.routes[1].service.plugins[3].additionalParameters.session_opts | string | `"{\"cookie\":{\"samesite\":\"Lax\",\"secure\":true},\"storage\":\"sentinel\", \"sentinel\":{\"sentinel_master_name\":\"mymaster\", \"sentinel_db\":\"sessions\", \"sentinel_host\":\"{{- template \"sentinel.host\" $ -}}\", \"sentinel_port\":\"{{- template \"sentinel.port\" $ -}}\",\"uselocking\":{{ $.Values.sentinel.uselocking | default false }}, \"connect_timeout\":{{ $.Values.sentinel.connectTimeout | default 250 }}}}"` |  |
| portals.citizen.kong.routes[1].service.plugins[3].additionalParameters.unauth_action | string | `"redirect"` |  |
| portals.citizen.kong.routes[1].service.plugins[3].create | bool | `true` |  |
| portals.citizen.kong.routes[1].service.plugins[3].plugin | string | `"oidc"` |  |
| portals.citizen.kong.routes[1].service.port | int | `8080` |  |
| portals.citizen.kong.routes[1].service.protocol | string | `"http"` |  |
| portals.citizen.kong.routes[1].service.selector | string | `"{{- include \"common-web-app.selectorLabels\" . | nindent 4 }}"` |  |
| portals.citizen.kong.routes[1].service.type | string | `"ClusterIP"` |  |
| portals.citizen.kong.routes[20].allowedHttpMethods[0] | string | `"GET"` |  |
| portals.citizen.kong.routes[20].name | string | `"cms-bff-home"` |  |
| portals.citizen.kong.routes[20].path | string | `"/cms/api/api/home"` |  |
| portals.citizen.kong.routes[20].pathPrefixDisabled | bool | `true` |  |
| portals.citizen.kong.routes[20].proxyPath | string | `"/api/home"` |  |
| portals.citizen.kong.routes[20].service.create | bool | `true` |  |
| portals.citizen.kong.routes[20].service.istio.serviceUpstream | string | `"true"` |  |
| portals.citizen.kong.routes[20].service.plugins[0].name | string | `"{{  index .Values \"portals\" \"citizen\" \"kong\" \"prometheusPlugin\" }}"` |  |
| portals.citizen.kong.routes[20].service.plugins[1].name | string | `"{{  index .Values \"portals\" \"citizen\" \"kong\" \"preFunctionPlugin\" }}"` |  |
| portals.citizen.kong.routes[20].service.plugins[2].name | string | `"{{  index .Values \"portals\" \"citizen\" \"kong\" \"proxyCachePlugin\" }}"` |  |
| portals.citizen.kong.routes[20].service.port | int | `8080` |  |
| portals.citizen.kong.routes[20].service.selector."app.kubernetes.io/name" | string | `"cms-bff-service"` |  |
| portals.citizen.kong.routes[20].service.type | string | `"ClusterIP"` |  |
| portals.citizen.kong.routes[21].allowedHttpMethods[0] | string | `"GET"` |  |
| portals.citizen.kong.routes[21].name | string | `"cms-bff-global-content-setting"` |  |
| portals.citizen.kong.routes[21].path | string | `"/cms/api/api/global-content-setting"` |  |
| portals.citizen.kong.routes[21].pathPrefixDisabled | bool | `true` |  |
| portals.citizen.kong.routes[21].proxyPath | string | `"/api/global-content-setting"` |  |
| portals.citizen.kong.routes[21].service.create | bool | `true` |  |
| portals.citizen.kong.routes[21].service.istio.serviceUpstream | string | `"true"` |  |
| portals.citizen.kong.routes[21].service.plugins[0].name | string | `"{{  index .Values \"portals\" \"citizen\" \"kong\" \"prometheusPlugin\" }}"` |  |
| portals.citizen.kong.routes[21].service.plugins[1].name | string | `"{{  index .Values \"portals\" \"citizen\" \"kong\" \"preFunctionPlugin\" }}"` |  |
| portals.citizen.kong.routes[21].service.plugins[2].name | string | `"{{  index .Values \"portals\" \"citizen\" \"kong\" \"proxyCachePlugin\" }}"` |  |
| portals.citizen.kong.routes[21].service.port | int | `8080` |  |
| portals.citizen.kong.routes[21].service.selector."app.kubernetes.io/name" | string | `"cms-bff-service"` |  |
| portals.citizen.kong.routes[21].service.type | string | `"ClusterIP"` |  |
| portals.citizen.kong.routes[22].allowedHttpMethods[0] | string | `"GET"` |  |
| portals.citizen.kong.routes[22].name | string | `"cms-bff-business-events"` |  |
| portals.citizen.kong.routes[22].path | string | `"/cms/api/api/business-events"` |  |
| portals.citizen.kong.routes[22].pathPrefixDisabled | bool | `true` |  |
| portals.citizen.kong.routes[22].proxyPath | string | `"/api/business-events"` |  |
| portals.citizen.kong.routes[22].service.create | bool | `true` |  |
| portals.citizen.kong.routes[22].service.istio.serviceUpstream | string | `"true"` |  |
| portals.citizen.kong.routes[22].service.plugins[0].name | string | `"{{  index .Values \"portals\" \"citizen\" \"kong\" \"prometheusPlugin\" }}"` |  |
| portals.citizen.kong.routes[22].service.plugins[1].name | string | `"{{  index .Values \"portals\" \"citizen\" \"kong\" \"preFunctionPlugin\" }}"` |  |
| portals.citizen.kong.routes[22].service.plugins[2].name | string | `"{{  index .Values \"portals\" \"citizen\" \"kong\" \"proxyCachePlugin\" }}"` |  |
| portals.citizen.kong.routes[22].service.port | int | `8080` |  |
| portals.citizen.kong.routes[22].service.selector."app.kubernetes.io/name" | string | `"cms-bff-service"` |  |
| portals.citizen.kong.routes[22].service.type | string | `"ClusterIP"` |  |
| portals.citizen.kong.routes[23].allowedHttpMethods[0] | string | `"GET"` |  |
| portals.citizen.kong.routes[23].name | string | `"cms-bff-providers"` |  |
| portals.citizen.kong.routes[23].path | string | `"/cms/api/api/providers"` |  |
| portals.citizen.kong.routes[23].pathPrefixDisabled | bool | `true` |  |
| portals.citizen.kong.routes[23].proxyPath | string | `"/api/providers"` |  |
| portals.citizen.kong.routes[23].service.create | bool | `true` |  |
| portals.citizen.kong.routes[23].service.istio.serviceUpstream | string | `"true"` |  |
| portals.citizen.kong.routes[23].service.plugins[0].name | string | `"{{  index .Values \"portals\" \"citizen\" \"kong\" \"prometheusPlugin\" }}"` |  |
| portals.citizen.kong.routes[23].service.plugins[1].name | string | `"{{  index .Values \"portals\" \"citizen\" \"kong\" \"preFunctionPlugin\" }}"` |  |
| portals.citizen.kong.routes[23].service.plugins[2].name | string | `"{{  index .Values \"portals\" \"citizen\" \"kong\" \"proxyCachePlugin\" }}"` |  |
| portals.citizen.kong.routes[23].service.port | int | `8080` |  |
| portals.citizen.kong.routes[23].service.selector."app.kubernetes.io/name" | string | `"cms-bff-service"` |  |
| portals.citizen.kong.routes[23].service.type | string | `"ClusterIP"` |  |
| portals.citizen.kong.routes[24].allowedHttpMethods[0] | string | `"GET"` |  |
| portals.citizen.kong.routes[24].name | string | `"cms-bff-service-catalog"` |  |
| portals.citizen.kong.routes[24].path | string | `"/cms/api/api/service-catalog"` |  |
| portals.citizen.kong.routes[24].pathPrefixDisabled | bool | `true` |  |
| portals.citizen.kong.routes[24].proxyPath | string | `"/api/service-catalog"` |  |
| portals.citizen.kong.routes[24].service.create | bool | `true` |  |
| portals.citizen.kong.routes[24].service.istio.serviceUpstream | string | `"true"` |  |
| portals.citizen.kong.routes[24].service.plugins[0].name | string | `"{{  index .Values \"portals\" \"citizen\" \"kong\" \"prometheusPlugin\" }}"` |  |
| portals.citizen.kong.routes[24].service.plugins[1].name | string | `"{{  index .Values \"portals\" \"citizen\" \"kong\" \"preFunctionPlugin\" }}"` |  |
| portals.citizen.kong.routes[24].service.plugins[2].name | string | `"{{  index .Values \"portals\" \"citizen\" \"kong\" \"proxyCachePlugin\" }}"` |  |
| portals.citizen.kong.routes[24].service.port | int | `8080` |  |
| portals.citizen.kong.routes[24].service.selector."app.kubernetes.io/name" | string | `"cms-bff-service"` |  |
| portals.citizen.kong.routes[24].service.type | string | `"ClusterIP"` |  |
| portals.citizen.kong.routes[25].allowedHttpMethods[0] | string | `"GET"` |  |
| portals.citizen.kong.routes[25].name | string | `"cms-bff-my-data"` |  |
| portals.citizen.kong.routes[25].path | string | `"/cms/api/api/my-data"` |  |
| portals.citizen.kong.routes[25].pathPrefixDisabled | bool | `true` |  |
| portals.citizen.kong.routes[25].proxyPath | string | `"/api/my-data"` |  |
| portals.citizen.kong.routes[25].service.create | bool | `true` |  |
| portals.citizen.kong.routes[25].service.istio.serviceUpstream | string | `"true"` |  |
| portals.citizen.kong.routes[25].service.plugins[0].name | string | `"{{  index .Values \"portals\" \"citizen\" \"kong\" \"prometheusPlugin\" }}"` |  |
| portals.citizen.kong.routes[25].service.plugins[1].name | string | `"{{  index .Values \"portals\" \"citizen\" \"kong\" \"preFunctionPlugin\" }}"` |  |
| portals.citizen.kong.routes[25].service.plugins[2].name | string | `"{{  index .Values \"portals\" \"citizen\" \"kong\" \"proxyCachePlugin\" }}"` |  |
| portals.citizen.kong.routes[25].service.port | int | `8080` |  |
| portals.citizen.kong.routes[25].service.selector."app.kubernetes.io/name" | string | `"cms-bff-service"` |  |
| portals.citizen.kong.routes[25].service.type | string | `"ClusterIP"` |  |
| portals.citizen.kong.routes[26].allowedHttpMethods[0] | string | `"GET"` |  |
| portals.citizen.kong.routes[26].name | string | `"cms-bff-terms"` |  |
| portals.citizen.kong.routes[26].path | string | `"/cms/api/api/terms"` |  |
| portals.citizen.kong.routes[26].pathPrefixDisabled | bool | `true` |  |
| portals.citizen.kong.routes[26].proxyPath | string | `"/api/terms"` |  |
| portals.citizen.kong.routes[26].service.create | bool | `true` |  |
| portals.citizen.kong.routes[26].service.istio.serviceUpstream | string | `"true"` |  |
| portals.citizen.kong.routes[26].service.plugins[0].name | string | `"{{  index .Values \"portals\" \"citizen\" \"kong\" \"prometheusPlugin\" }}"` |  |
| portals.citizen.kong.routes[26].service.plugins[1].name | string | `"{{  index .Values \"portals\" \"citizen\" \"kong\" \"preFunctionPlugin\" }}"` |  |
| portals.citizen.kong.routes[26].service.plugins[2].name | string | `"{{  index .Values \"portals\" \"citizen\" \"kong\" \"proxyCachePlugin\" }}"` |  |
| portals.citizen.kong.routes[26].service.port | int | `8080` |  |
| portals.citizen.kong.routes[26].service.selector."app.kubernetes.io/name" | string | `"cms-bff-service"` |  |
| portals.citizen.kong.routes[26].service.type | string | `"ClusterIP"` |  |
| portals.citizen.kong.routes[27].allowedHttpMethods[0] | string | `"GET"` |  |
| portals.citizen.kong.routes[27].name | string | `"cms-bff-about"` |  |
| portals.citizen.kong.routes[27].path | string | `"/cms/api/api/about"` |  |
| portals.citizen.kong.routes[27].pathPrefixDisabled | bool | `true` |  |
| portals.citizen.kong.routes[27].proxyPath | string | `"/api/about"` |  |
| portals.citizen.kong.routes[27].service.create | bool | `true` |  |
| portals.citizen.kong.routes[27].service.istio.serviceUpstream | string | `"true"` |  |
| portals.citizen.kong.routes[27].service.plugins[0].name | string | `"{{  index .Values \"portals\" \"citizen\" \"kong\" \"prometheusPlugin\" }}"` |  |
| portals.citizen.kong.routes[27].service.plugins[1].name | string | `"{{  index .Values \"portals\" \"citizen\" \"kong\" \"preFunctionPlugin\" }}"` |  |
| portals.citizen.kong.routes[27].service.plugins[2].name | string | `"{{  index .Values \"portals\" \"citizen\" \"kong\" \"proxyCachePlugin\" }}"` |  |
| portals.citizen.kong.routes[27].service.port | int | `8080` |  |
| portals.citizen.kong.routes[27].service.selector."app.kubernetes.io/name" | string | `"cms-bff-service"` |  |
| portals.citizen.kong.routes[27].service.type | string | `"ClusterIP"` |  |
| portals.citizen.kong.routes[28].allowedHttpMethods[0] | string | `"POST"` |  |
| portals.citizen.kong.routes[28].name | string | `"ss-contact-us-submit"` |  |
| portals.citizen.kong.routes[28].path | string | `"/api/contact-us/submit"` |  |
| portals.citizen.kong.routes[28].pathPrefixDisabled | bool | `true` |  |
| portals.citizen.kong.routes[28].proxyPath | string | `"/contact-us/submit"` |  |
| portals.citizen.kong.routes[28].service.create | bool | `true` |  |
| portals.citizen.kong.routes[28].service.istio.serviceUpstream | string | `"true"` |  |
| portals.citizen.kong.routes[28].service.plugins[0].name | string | `"{{  index .Values \"portals\" \"citizen\" \"kong\" \"prometheusPlugin\" }}"` |  |
| portals.citizen.kong.routes[28].service.plugins[1].name | string | `"{{  index .Values \"portals\" \"citizen\" \"kong\" \"rateLimitingPluginContactUs\" }}"` |  |
| portals.citizen.kong.routes[28].service.plugins[2].additionalParameters.issuers_allowed[0] | string | `"{{ template \"keycloak.modifiedUrl\" (dict \"root\" $ \"portal\" (index .Values \"portals\" \"citizen\")) }}/auth/realms/{{ template \"keycloak.realm\" (dict \"root\" $ \"portal\" (index .Values \"portals\" \"citizen\")) }}"` |  |
| portals.citizen.kong.routes[28].service.plugins[2].additionalParameters.session_opts | string | `"{\"cookie\":{\"samesite\":\"Lax\",\"secure\":true},\"storage\":\"sentinel\", \"sentinel\":{\"sentinel_master_name\":\"mymaster\", \"sentinel_db\":\"sessions\", \"sentinel_host\":\"{{- template \"sentinel.host\" $ -}}\", \"sentinel_port\":\"{{- template \"sentinel.port\" $ -}}\",\"uselocking\":false, \"connect_timeout\":250}}"` |  |
| portals.citizen.kong.routes[28].service.plugins[2].additionalParameters.unauth_action | string | `"pass"` |  |
| portals.citizen.kong.routes[28].service.plugins[2].create | bool | `true` |  |
| portals.citizen.kong.routes[28].service.plugins[2].plugin | string | `"oidc"` |  |
| portals.citizen.kong.routes[28].service.port | int | `8080` |  |
| portals.citizen.kong.routes[28].service.selector."app.kubernetes.io/name" | string | `"ddm-support-service"` |  |
| portals.citizen.kong.routes[28].service.type | string | `"ClusterIP"` |  |
| portals.citizen.kong.routes[29].allowedHttpMethods[0] | string | `"GET"` |  |
| portals.citizen.kong.routes[29].name | string | `"cms-bff-contact-us"` |  |
| portals.citizen.kong.routes[29].path | string | `"/cms/api/api/contact-us"` |  |
| portals.citizen.kong.routes[29].pathPrefixDisabled | bool | `true` |  |
| portals.citizen.kong.routes[29].proxyPath | string | `"/api/contact-us"` |  |
| portals.citizen.kong.routes[29].service.create | bool | `true` |  |
| portals.citizen.kong.routes[29].service.istio.serviceUpstream | string | `"true"` |  |
| portals.citizen.kong.routes[29].service.plugins[0].name | string | `"{{  index .Values \"portals\" \"citizen\" \"kong\" \"prometheusPlugin\" }}"` |  |
| portals.citizen.kong.routes[29].service.plugins[1].name | string | `"{{  index .Values \"portals\" \"citizen\" \"kong\" \"preFunctionPlugin\" }}"` |  |
| portals.citizen.kong.routes[29].service.plugins[2].name | string | `"{{  index .Values \"portals\" \"citizen\" \"kong\" \"proxyCachePlugin\" }}"` |  |
| portals.citizen.kong.routes[29].service.port | int | `8080` |  |
| portals.citizen.kong.routes[29].service.selector."app.kubernetes.io/name" | string | `"cms-bff-service"` |  |
| portals.citizen.kong.routes[29].service.type | string | `"ClusterIP"` |  |
| portals.citizen.kong.routes[2].name | string | `"card-list"` |  |
| portals.citizen.kong.routes[2].path | string | `"/card-list"` |  |
| portals.citizen.kong.routes[2].pathPrefixDisabled | bool | `true` |  |
| portals.citizen.kong.routes[2].service.create | bool | `true` |  |
| portals.citizen.kong.routes[2].service.istio.serviceUpstream | string | `"true"` |  |
| portals.citizen.kong.routes[2].service.plugins[0].name | string | `"{{  index .Values \"portals\" \"citizen\" \"kong\" \"responseTransformerPlugin\" }}"` |  |
| portals.citizen.kong.routes[2].service.plugins[1].name | string | `"{{ .Values.kong.plugins.cors.name }}"` |  |
| portals.citizen.kong.routes[2].service.plugins[2].name | string | `"{{  index .Values \"portals\" \"citizen\" \"kong\" \"prometheusPlugin\" }}"` |  |
| portals.citizen.kong.routes[2].service.plugins[3].additionalParameters.issuers_allowed[0] | string | `"{{ template \"keycloak.modifiedUrl\" (dict \"root\" $ \"portal\" (index .Values \"portals\" \"citizen\")) }}/auth/realms/{{ template \"keycloak.realm\" (dict \"root\" $ \"portal\" (index .Values \"portals\" \"citizen\")) }}"` |  |
| portals.citizen.kong.routes[2].service.plugins[3].additionalParameters.session_opts | string | `"{\"cookie\":{\"samesite\":\"Lax\",\"secure\":true},\"storage\":\"sentinel\", \"sentinel\":{\"sentinel_master_name\":\"mymaster\", \"sentinel_db\":\"sessions\", \"sentinel_host\":\"{{- template \"sentinel.host\" $ -}}\", \"sentinel_port\":\"{{- template \"sentinel.port\" $ -}}\",\"uselocking\":{{ $.Values.sentinel.uselocking | default false }}, \"connect_timeout\":{{ $.Values.sentinel.connectTimeout | default 250 }}}}"` |  |
| portals.citizen.kong.routes[2].service.plugins[3].additionalParameters.unauth_action | string | `"redirect"` |  |
| portals.citizen.kong.routes[2].service.plugins[3].create | bool | `true` |  |
| portals.citizen.kong.routes[2].service.plugins[3].plugin | string | `"oidc"` |  |
| portals.citizen.kong.routes[2].service.port | int | `8080` |  |
| portals.citizen.kong.routes[2].service.protocol | string | `"http"` |  |
| portals.citizen.kong.routes[2].service.selector | string | `"{{- include \"common-web-app.selectorLabels\" . | nindent 4 }}"` |  |
| portals.citizen.kong.routes[2].service.type | string | `"ClusterIP"` |  |
| portals.citizen.kong.routes[30].allowedHttpMethods[0] | string | `"GET"` |  |
| portals.citizen.kong.routes[30].name | string | `"cms-bff-sign-in-modal"` |  |
| portals.citizen.kong.routes[30].path | string | `"/cms/api/api/sign-in-modal"` |  |
| portals.citizen.kong.routes[30].pathPrefixDisabled | bool | `true` |  |
| portals.citizen.kong.routes[30].proxyPath | string | `"/api/sign-in-modal"` |  |
| portals.citizen.kong.routes[30].service.create | bool | `true` |  |
| portals.citizen.kong.routes[30].service.istio.serviceUpstream | string | `"true"` |  |
| portals.citizen.kong.routes[30].service.plugins[0].name | string | `"{{  index .Values \"portals\" \"citizen\" \"kong\" \"prometheusPlugin\" }}"` |  |
| portals.citizen.kong.routes[30].service.plugins[1].name | string | `"{{  index .Values \"portals\" \"citizen\" \"kong\" \"preFunctionPlugin\" }}"` |  |
| portals.citizen.kong.routes[30].service.plugins[2].name | string | `"{{  index .Values \"portals\" \"citizen\" \"kong\" \"proxyCachePlugin\" }}"` |  |
| portals.citizen.kong.routes[30].service.port | int | `8080` |  |
| portals.citizen.kong.routes[30].service.selector."app.kubernetes.io/name" | string | `"cms-bff-service"` |  |
| portals.citizen.kong.routes[30].service.type | string | `"ClusterIP"` |  |
| portals.citizen.kong.routes[31].allowedHttpMethods[0] | string | `"GET"` |  |
| portals.citizen.kong.routes[31].name | string | `"cms-bff-ai-chat"` |  |
| portals.citizen.kong.routes[31].path | string | `"/cms/api/api/ai-chat"` |  |
| portals.citizen.kong.routes[31].pathPrefixDisabled | bool | `true` |  |
| portals.citizen.kong.routes[31].proxyPath | string | `"/api/ai-chat"` |  |
| portals.citizen.kong.routes[31].service.create | bool | `true` |  |
| portals.citizen.kong.routes[31].service.istio.serviceUpstream | string | `"true"` |  |
| portals.citizen.kong.routes[31].service.plugins[0].name | string | `"{{  index .Values \"portals\" \"citizen\" \"kong\" \"prometheusPlugin\" }}"` |  |
| portals.citizen.kong.routes[31].service.plugins[1].name | string | `"{{  index .Values \"portals\" \"citizen\" \"kong\" \"preFunctionPlugin\" }}"` |  |
| portals.citizen.kong.routes[31].service.plugins[2].name | string | `"{{  index .Values \"portals\" \"citizen\" \"kong\" \"proxyCachePlugin\" }}"` |  |
| portals.citizen.kong.routes[31].service.port | int | `8080` |  |
| portals.citizen.kong.routes[31].service.selector."app.kubernetes.io/name" | string | `"cms-bff-service"` |  |
| portals.citizen.kong.routes[31].service.type | string | `"ClusterIP"` |  |
| portals.citizen.kong.routes[32].allowedHttpMethods[0] | string | `"POST"` |  |
| portals.citizen.kong.routes[32].allowedHttpMethods[1] | string | `"DELETE"` |  |
| portals.citizen.kong.routes[32].name | string | `"ss-contact-us-files"` |  |
| portals.citizen.kong.routes[32].path | string | `"/api/contact-us/files"` |  |
| portals.citizen.kong.routes[32].pathPrefixDisabled | bool | `true` |  |
| portals.citizen.kong.routes[32].proxyPath | string | `"/contact-us/files"` |  |
| portals.citizen.kong.routes[32].service.create | bool | `true` |  |
| portals.citizen.kong.routes[32].service.istio.serviceUpstream | string | `"true"` |  |
| portals.citizen.kong.routes[32].service.plugins[0].name | string | `"{{  index .Values \"portals\" \"citizen\" \"kong\" \"responseTransformerPlugin\" }}"` |  |
| portals.citizen.kong.routes[32].service.plugins[1].name | string | `"{{  index .Values \"portals\" \"citizen\" \"kong\" \"noPublicOidcApiPlugin\" }}"` |  |
| portals.citizen.kong.routes[32].service.plugins[2].name | string | `"{{  index .Values \"portals\" \"citizen\" \"kong\" \"rateLimitingPluginPost\" }}"` |  |
| portals.citizen.kong.routes[32].service.plugins[3].name | string | `"{{ .Values.kong.plugins.cors.name }}"` |  |
| portals.citizen.kong.routes[32].service.plugins[4].name | string | `"{{  index .Values \"portals\" \"citizen\" \"kong\" \"prometheusPlugin\" }}"` |  |
| portals.citizen.kong.routes[32].service.port | int | `8080` |  |
| portals.citizen.kong.routes[32].service.selector."app.kubernetes.io/name" | string | `"ddm-support-service"` |  |
| portals.citizen.kong.routes[32].service.type | string | `"ClusterIP"` |  |
| portals.citizen.kong.routes[33].allowedHttpMethods[0] | string | `"GET"` |  |
| portals.citizen.kong.routes[33].allowedHttpMethods[1] | string | `"POST"` |  |
| portals.citizen.kong.routes[33].allowedHttpMethods[2] | string | `"DELETE"` |  |
| portals.citizen.kong.routes[33].name | string | `"ss-ai-chat"` |  |
| portals.citizen.kong.routes[33].path | string | `"/api/chat"` |  |
| portals.citizen.kong.routes[33].pathPrefixDisabled | bool | `true` |  |
| portals.citizen.kong.routes[33].proxyPath | string | `"/api/chat"` |  |
| portals.citizen.kong.routes[33].service.create | bool | `true` |  |
| portals.citizen.kong.routes[33].service.istio.serviceUpstream | string | `"true"` |  |
| portals.citizen.kong.routes[33].service.plugins[0].name | string | `"{{  index .Values \"portals\" \"citizen\" \"kong\" \"responseTransformerPlugin\" }}"` |  |
| portals.citizen.kong.routes[33].service.plugins[1].name | string | `"{{  index .Values \"portals\" \"citizen\" \"kong\" \"noPublicOidcApiPlugin\" }}"` |  |
| portals.citizen.kong.routes[33].service.plugins[2].name | string | `"{{  index .Values \"portals\" \"citizen\" \"kong\" \"rateLimitingPluginPost\" }}"` |  |
| portals.citizen.kong.routes[33].service.plugins[3].name | string | `"{{ .Values.kong.plugins.cors.name }}"` |  |
| portals.citizen.kong.routes[33].service.plugins[4].name | string | `"{{  index .Values \"portals\" \"citizen\" \"kong\" \"prometheusPlugin\" }}"` |  |
| portals.citizen.kong.routes[33].service.port | int | `8080` |  |
| portals.citizen.kong.routes[33].service.selector."app.kubernetes.io/name" | string | `"ddm-support-service"` |  |
| portals.citizen.kong.routes[33].service.type | string | `"ClusterIP"` |  |
| portals.citizen.kong.routes[34].allowedHttpMethods[0] | string | `"GET"` |  |
| portals.citizen.kong.routes[34].name | string | `"digital-bridge-gateway"` |  |
| portals.citizen.kong.routes[34].path | string | `"/api/my-data"` |  |
| portals.citizen.kong.routes[34].pathPrefixDisabled | bool | `true` |  |
| portals.citizen.kong.routes[34].proxyPath | string | `"{{ .Values.integrationGatewayPath }}"` |  |
| portals.citizen.kong.routes[34].service.create | bool | `true` |  |
| portals.citizen.kong.routes[34].service.istio.serviceUpstream | string | `"true"` |  |
| portals.citizen.kong.routes[34].service.plugins[0].name | string | `"{{  index .Values \"portals\" \"citizen\" \"kong\" \"responseTransformerPlugin\" }}"` |  |
| portals.citizen.kong.routes[34].service.plugins[1].name | string | `"{{  index .Values \"portals\" \"citizen\" \"kong\" \"noPublicOidcApiPlugin\" }}"` |  |
| portals.citizen.kong.routes[34].service.plugins[2].name | string | `"{{  index .Values \"portals\" \"citizen\" \"kong\" \"rateLimitingPlugin\" }}"` |  |
| portals.citizen.kong.routes[34].service.plugins[3].name | string | `"{{ .Values.kong.plugins.cors.name }}"` |  |
| portals.citizen.kong.routes[34].service.plugins[4].name | string | `"{{  index .Values \"portals\" \"citizen\" \"kong\" \"prometheusPlugin\" }}"` |  |
| portals.citizen.kong.routes[34].service.port | int | `8080` |  |
| portals.citizen.kong.routes[34].service.selector."app.kubernetes.io/name" | string | `"integration-outbound-gateway"` |  |
| portals.citizen.kong.routes[34].service.type | string | `"ClusterIP"` |  |
| portals.citizen.kong.routes[35].allowedHttpMethods[0] | string | `"GET"` |  |
| portals.citizen.kong.routes[35].name | string | `"registry-rest-api"` |  |
| portals.citizen.kong.routes[35].path | string | `"/api/data-factory"` |  |
| portals.citizen.kong.routes[35].pathPrefixDisabled | bool | `true` |  |
| portals.citizen.kong.routes[35].proxyPath | string | `"{{ .Values.registryRestApi.basePath }}"` |  |
| portals.citizen.kong.routes[35].service.create | bool | `true` |  |
| portals.citizen.kong.routes[35].service.istio.serviceUpstream | string | `"true"` |  |
| portals.citizen.kong.routes[35].service.plugins[0].name | string | `"{{  index .Values \"portals\" \"citizen\" \"kong\" \"responseTransformerPlugin\" }}"` |  |
| portals.citizen.kong.routes[35].service.plugins[1].name | string | `"{{  index .Values \"portals\" \"citizen\" \"kong\" \"noPublicOidcApiPlugin\" }}"` |  |
| portals.citizen.kong.routes[35].service.plugins[2].name | string | `"{{  index .Values \"portals\" \"citizen\" \"kong\" \"rateLimitingPlugin\" }}"` |  |
| portals.citizen.kong.routes[35].service.plugins[3].name | string | `"{{ .Values.kong.plugins.cors.name }}"` |  |
| portals.citizen.kong.routes[35].service.plugins[4].name | string | `"{{  index .Values \"portals\" \"citizen\" \"kong\" \"prometheusPlugin\" }}"` |  |
| portals.citizen.kong.routes[35].service.port | int | `8080` |  |
| portals.citizen.kong.routes[35].service.selector."app.kubernetes.io/name" | string | `"registry-rest-api"` |  |
| portals.citizen.kong.routes[35].service.type | string | `"ClusterIP"` |  |
| portals.citizen.kong.routes[36].allowedHttpMethods[0] | string | `"GET"` |  |
| portals.citizen.kong.routes[36].allowedHttpMethods[1] | string | `"POST"` |  |
| portals.citizen.kong.routes[36].name | string | `"user-settings-service-api"` |  |
| portals.citizen.kong.routes[36].path | string | `"/api/settings"` |  |
| portals.citizen.kong.routes[36].pathPrefixDisabled | bool | `true` |  |
| portals.citizen.kong.routes[36].proxyPath | string | `"/api/settings"` |  |
| portals.citizen.kong.routes[36].service.create | bool | `true` |  |
| portals.citizen.kong.routes[36].service.istio.serviceUpstream | string | `"true"` |  |
| portals.citizen.kong.routes[36].service.plugins[0].name | string | `"{{  index .Values \"portals\" \"citizen\" \"kong\" \"responseTransformerPlugin\" }}"` |  |
| portals.citizen.kong.routes[36].service.plugins[1].name | string | `"{{  index .Values \"portals\" \"citizen\" \"kong\" \"noPublicOidcApiPlugin\" }}"` |  |
| portals.citizen.kong.routes[36].service.plugins[2].name | string | `"{{  index .Values \"portals\" \"citizen\" \"kong\" \"rateLimitingPlugin\" }}"` |  |
| portals.citizen.kong.routes[36].service.plugins[3].name | string | `"{{  index .Values \"portals\" \"citizen\" \"kong\" \"rateLimitingPluginPost\" }}"` |  |
| portals.citizen.kong.routes[36].service.plugins[4].name | string | `"{{ .Values.kong.plugins.cors.name }}"` |  |
| portals.citizen.kong.routes[36].service.plugins[5].name | string | `"{{  index .Values \"portals\" \"citizen\" \"kong\" \"prometheusPlugin\" }}"` |  |
| portals.citizen.kong.routes[36].service.port | int | `8080` |  |
| portals.citizen.kong.routes[36].service.selector."app.kubernetes.io/name" | string | `"user-settings-service-api"` |  |
| portals.citizen.kong.routes[36].service.type | string | `"ClusterIP"` |  |
| portals.citizen.kong.routes[37].allowedHttpMethods[0] | string | `"GET"` |  |
| portals.citizen.kong.routes[37].allowedHttpMethods[1] | string | `"POST"` |  |
| portals.citizen.kong.routes[37].name | string | `"user-settings-service-api-otp-activate"` |  |
| portals.citizen.kong.routes[37].path | string | `"/api/settings/me/channels/email/activate"` |  |
| portals.citizen.kong.routes[37].pathPrefixDisabled | bool | `true` |  |
| portals.citizen.kong.routes[37].proxyPath | string | `"/api/settings/me/channels/email/activate"` |  |
| portals.citizen.kong.routes[37].service.create | bool | `true` |  |
| portals.citizen.kong.routes[37].service.istio.serviceUpstream | string | `"true"` |  |
| portals.citizen.kong.routes[37].service.plugins[0].name | string | `"{{  index .Values \"portals\" \"citizen\" \"kong\" \"responseTransformerPlugin\" }}"` |  |
| portals.citizen.kong.routes[37].service.plugins[1].name | string | `"{{  index .Values \"portals\" \"citizen\" \"kong\" \"noPublicOidcApiPlugin\" }}"` |  |
| portals.citizen.kong.routes[37].service.plugins[2].name | string | `"{{  index .Values \"portals\" \"citizen\" \"kong\" \"rateLimitingPluginOtp\" }}"` |  |
| portals.citizen.kong.routes[37].service.plugins[3].name | string | `"{{ .Values.kong.plugins.cors.name }}"` |  |
| portals.citizen.kong.routes[37].service.plugins[4].name | string | `"{{  index .Values \"portals\" \"citizen\" \"kong\" \"prometheusPlugin\" }}"` |  |
| portals.citizen.kong.routes[37].service.port | int | `8080` |  |
| portals.citizen.kong.routes[37].service.selector."app.kubernetes.io/name" | string | `"user-settings-service-api"` |  |
| portals.citizen.kong.routes[37].service.type | string | `"ClusterIP"` |  |
| portals.citizen.kong.routes[38].allowedHttpMethods[0] | string | `"GET"` |  |
| portals.citizen.kong.routes[38].allowedHttpMethods[1] | string | `"POST"` |  |
| portals.citizen.kong.routes[38].name | string | `"user-settings-service-api-otp-verify"` |  |
| portals.citizen.kong.routes[38].path | string | `"/api/settings/me/channels/email/verify"` |  |
| portals.citizen.kong.routes[38].pathPrefixDisabled | bool | `true` |  |
| portals.citizen.kong.routes[38].proxyPath | string | `"/api/settings/me/channels/email/verify"` |  |
| portals.citizen.kong.routes[38].service.create | bool | `true` |  |
| portals.citizen.kong.routes[38].service.istio.serviceUpstream | string | `"true"` |  |
| portals.citizen.kong.routes[38].service.plugins[0].name | string | `"{{  index .Values \"portals\" \"citizen\" \"kong\" \"responseTransformerPlugin\" }}"` |  |
| portals.citizen.kong.routes[38].service.plugins[1].name | string | `"{{  index .Values \"portals\" \"citizen\" \"kong\" \"noPublicOidcApiPlugin\" }}"` |  |
| portals.citizen.kong.routes[38].service.plugins[2].name | string | `"{{  index .Values \"portals\" \"citizen\" \"kong\" \"rateLimitingPluginOtp\" }}"` |  |
| portals.citizen.kong.routes[38].service.plugins[3].name | string | `"{{ .Values.kong.plugins.cors.name }}"` |  |
| portals.citizen.kong.routes[38].service.plugins[4].name | string | `"{{  index .Values \"portals\" \"citizen\" \"kong\" \"prometheusPlugin\" }}"` |  |
| portals.citizen.kong.routes[38].service.port | int | `8080` |  |
| portals.citizen.kong.routes[38].service.selector."app.kubernetes.io/name" | string | `"user-settings-service-api"` |  |
| portals.citizen.kong.routes[38].service.type | string | `"ClusterIP"` |  |
| portals.citizen.kong.routes[39].allowedHttpMethods[0] | string | `"GET"` |  |
| portals.citizen.kong.routes[39].allowedHttpMethods[1] | string | `"POST"` |  |
| portals.citizen.kong.routes[39].allowedHttpMethods[2] | string | `"DELETE"` |  |
| portals.citizen.kong.routes[39].name | string | `"digital-document-service"` |  |
| portals.citizen.kong.routes[39].path | string | `"/documents/v1alpha"` |  |
| portals.citizen.kong.routes[39].pathPrefixDisabled | bool | `true` |  |
| portals.citizen.kong.routes[39].proxyPath | string | `"/v1alpha/documents"` |  |
| portals.citizen.kong.routes[39].service.create | bool | `true` |  |
| portals.citizen.kong.routes[39].service.istio.serviceUpstream | string | `"true"` |  |
| portals.citizen.kong.routes[39].service.plugins[0].name | string | `"{{  index .Values \"portals\" \"citizen\" \"kong\" \"responseTransformerPlugin\" }}"` |  |
| portals.citizen.kong.routes[39].service.plugins[1].name | string | `"{{  index .Values \"portals\" \"citizen\" \"kong\" \"noPublicOidcPlugin\" }}"` |  |
| portals.citizen.kong.routes[39].service.plugins[2].name | string | `"{{  index .Values \"portals\" \"citizen\" \"kong\" \"rateLimitingPlugin\" }}"` |  |
| portals.citizen.kong.routes[39].service.plugins[3].name | string | `"{{  index .Values \"portals\" \"citizen\" \"kong\" \"rateLimitingPluginPost\" }}"` |  |
| portals.citizen.kong.routes[39].service.plugins[4].name | string | `"{{ .Values.kong.plugins.cors.name }}"` |  |
| portals.citizen.kong.routes[39].service.plugins[5].name | string | `"{{  index .Values \"portals\" \"citizen\" \"kong\" \"prometheusPlugin\" }}"` |  |
| portals.citizen.kong.routes[39].service.port | int | `8080` |  |
| portals.citizen.kong.routes[39].service.selector."app.kubernetes.io/name" | string | `"digital-document-service"` |  |
| portals.citizen.kong.routes[39].service.type | string | `"ClusterIP"` |  |
| portals.citizen.kong.routes[3].name | string | `"notification-list"` |  |
| portals.citizen.kong.routes[3].path | string | `"/notification-list"` |  |
| portals.citizen.kong.routes[3].pathPrefixDisabled | bool | `true` |  |
| portals.citizen.kong.routes[3].service.create | bool | `true` |  |
| portals.citizen.kong.routes[3].service.istio.serviceUpstream | string | `"true"` |  |
| portals.citizen.kong.routes[3].service.plugins[0].name | string | `"{{  index .Values \"portals\" \"citizen\" \"kong\" \"responseTransformerPlugin\" }}"` |  |
| portals.citizen.kong.routes[3].service.plugins[1].name | string | `"{{ .Values.kong.plugins.cors.name }}"` |  |
| portals.citizen.kong.routes[3].service.plugins[2].name | string | `"{{  index .Values \"portals\" \"citizen\" \"kong\" \"prometheusPlugin\" }}"` |  |
| portals.citizen.kong.routes[3].service.plugins[3].additionalParameters.issuers_allowed[0] | string | `"{{ template \"keycloak.modifiedUrl\" (dict \"root\" $ \"portal\" (index .Values \"portals\" \"citizen\")) }}/auth/realms/{{ template \"keycloak.realm\" (dict \"root\" $ \"portal\" (index .Values \"portals\" \"citizen\")) }}"` |  |
| portals.citizen.kong.routes[3].service.plugins[3].additionalParameters.session_opts | string | `"{\"cookie\":{\"samesite\":\"Lax\",\"secure\":true},\"storage\":\"sentinel\", \"sentinel\":{\"sentinel_master_name\":\"mymaster\", \"sentinel_db\":\"sessions\", \"sentinel_host\":\"{{- template \"sentinel.host\" $ -}}\", \"sentinel_port\":\"{{- template \"sentinel.port\" $ -}}\",\"uselocking\":{{ $.Values.sentinel.uselocking | default false }}, \"connect_timeout\":{{ $.Values.sentinel.connectTimeout | default 250 }}}}"` |  |
| portals.citizen.kong.routes[3].service.plugins[3].additionalParameters.unauth_action | string | `"redirect"` |  |
| portals.citizen.kong.routes[3].service.plugins[3].create | bool | `true` |  |
| portals.citizen.kong.routes[3].service.plugins[3].plugin | string | `"oidc"` |  |
| portals.citizen.kong.routes[3].service.port | int | `8080` |  |
| portals.citizen.kong.routes[3].service.protocol | string | `"http"` |  |
| portals.citizen.kong.routes[3].service.selector | string | `"{{- include \"common-web-app.selectorLabels\" . | nindent 4 }}"` |  |
| portals.citizen.kong.routes[3].service.type | string | `"ClusterIP"` |  |
| portals.citizen.kong.routes[40].allowedHttpMethods[0] | string | `"GET"` |  |
| portals.citizen.kong.routes[40].allowedHttpMethods[1] | string | `"POST"` |  |
| portals.citizen.kong.routes[40].allowedHttpMethods[2] | string | `"DELETE"` |  |
| portals.citizen.kong.routes[40].name | string | `"digital-document-service-drdp"` |  |
| portals.citizen.kong.routes[40].path | string | `"/documents"` |  |
| portals.citizen.kong.routes[40].pathPrefixDisabled | bool | `true` |  |
| portals.citizen.kong.routes[40].proxyPath | string | `"/documents"` |  |
| portals.citizen.kong.routes[40].service.create | bool | `true` |  |
| portals.citizen.kong.routes[40].service.istio.serviceUpstream | string | `"true"` |  |
| portals.citizen.kong.routes[40].service.plugins[0].name | string | `"{{  index .Values \"portals\" \"citizen\" \"kong\" \"responseTransformerPlugin\" }}"` |  |
| portals.citizen.kong.routes[40].service.plugins[1].name | string | `"{{  index .Values \"portals\" \"citizen\" \"kong\" \"noPublicOidcPlugin\" }}"` |  |
| portals.citizen.kong.routes[40].service.plugins[2].name | string | `"{{  index .Values \"portals\" \"citizen\" \"kong\" \"rateLimitingPlugin\" }}"` |  |
| portals.citizen.kong.routes[40].service.plugins[3].name | string | `"{{  index .Values \"portals\" \"citizen\" \"kong\" \"rateLimitingPluginPost\" }}"` |  |
| portals.citizen.kong.routes[40].service.plugins[4].name | string | `"{{ .Values.kong.plugins.cors.name }}"` |  |
| portals.citizen.kong.routes[40].service.plugins[5].name | string | `"{{  index .Values \"portals\" \"citizen\" \"kong\" \"prometheusPlugin\" }}"` |  |
| portals.citizen.kong.routes[40].service.port | int | `8080` |  |
| portals.citizen.kong.routes[40].service.selector."app.kubernetes.io/name" | string | `"digital-document-service"` |  |
| portals.citizen.kong.routes[40].service.type | string | `"ClusterIP"` |  |
| portals.citizen.kong.routes[41].allowedHttpMethods[0] | string | `"GET"` |  |
| portals.citizen.kong.routes[41].name | string | `"excerpt-service-api"` |  |
| portals.citizen.kong.routes[41].path | string | `"/api/excerpts"` |  |
| portals.citizen.kong.routes[41].pathPrefixDisabled | bool | `true` |  |
| portals.citizen.kong.routes[41].proxyPath | string | `"/excerpts"` |  |
| portals.citizen.kong.routes[41].service.create | bool | `true` |  |
| portals.citizen.kong.routes[41].service.istio.serviceUpstream | string | `"true"` |  |
| portals.citizen.kong.routes[41].service.plugins[0].name | string | `"{{  index .Values \"portals\" \"citizen\" \"kong\" \"responseTransformerPlugin\" }}"` |  |
| portals.citizen.kong.routes[41].service.plugins[1].name | string | `"{{  index .Values \"portals\" \"citizen\" \"kong\" \"noPublicOidcApiPlugin\" }}"` |  |
| portals.citizen.kong.routes[41].service.plugins[2].name | string | `"{{  index .Values \"portals\" \"citizen\" \"kong\" \"rateLimitingPlugin\" }}"` |  |
| portals.citizen.kong.routes[41].service.plugins[3].name | string | `"{{ .Values.kong.plugins.cors.name }}"` |  |
| portals.citizen.kong.routes[41].service.plugins[4].name | string | `"{{  index .Values \"portals\" \"citizen\" \"kong\" \"prometheusPlugin\" }}"` |  |
| portals.citizen.kong.routes[41].service.port | int | `8080` |  |
| portals.citizen.kong.routes[41].service.selector."app.kubernetes.io/name" | string | `"excerpt-service-api"` |  |
| portals.citizen.kong.routes[41].service.type | string | `"ClusterIP"` |  |
| portals.citizen.kong.routes[42].allowedHttpMethods[0] | string | `"GET"` |  |
| portals.citizen.kong.routes[42].name | string | `"process-history-service-api-history"` |  |
| portals.citizen.kong.routes[42].path | string | `"/api/history"` |  |
| portals.citizen.kong.routes[42].pathPrefixDisabled | bool | `true` |  |
| portals.citizen.kong.routes[42].proxyPath | string | `"/api/history"` |  |
| portals.citizen.kong.routes[42].service.create | bool | `true` |  |
| portals.citizen.kong.routes[42].service.istio.serviceUpstream | string | `"true"` |  |
| portals.citizen.kong.routes[42].service.plugins[0].name | string | `"{{  index .Values \"portals\" \"citizen\" \"kong\" \"responseTransformerPlugin\" }}"` |  |
| portals.citizen.kong.routes[42].service.plugins[1].name | string | `"{{  index .Values \"portals\" \"citizen\" \"kong\" \"noPublicOidcApiPlugin\" }}"` |  |
| portals.citizen.kong.routes[42].service.plugins[2].name | string | `"{{  index .Values \"portals\" \"citizen\" \"kong\" \"rateLimitingPlugin\" }}"` |  |
| portals.citizen.kong.routes[42].service.plugins[3].name | string | `"{{ .Values.kong.plugins.cors.name }}"` |  |
| portals.citizen.kong.routes[42].service.plugins[4].name | string | `"{{  index .Values \"portals\" \"citizen\" \"kong\" \"prometheusPlugin\" }}"` |  |
| portals.citizen.kong.routes[42].service.port | int | `8080` |  |
| portals.citizen.kong.routes[42].service.selector."app.kubernetes.io/name" | string | `"user-process-management"` |  |
| portals.citizen.kong.routes[42].service.type | string | `"ClusterIP"` |  |
| portals.citizen.kong.routes[43].allowedHttpMethods[0] | string | `"GET"` |  |
| portals.citizen.kong.routes[43].name | string | `"process-history-service-api-runtime"` |  |
| portals.citizen.kong.routes[43].path | string | `"/api/runtime"` |  |
| portals.citizen.kong.routes[43].pathPrefixDisabled | bool | `true` |  |
| portals.citizen.kong.routes[43].proxyPath | string | `"/api/runtime"` |  |
| portals.citizen.kong.routes[43].service.create | bool | `true` |  |
| portals.citizen.kong.routes[43].service.istio.serviceUpstream | string | `"true"` |  |
| portals.citizen.kong.routes[43].service.plugins[0].name | string | `"{{  index .Values \"portals\" \"citizen\" \"kong\" \"responseTransformerPlugin\" }}"` |  |
| portals.citizen.kong.routes[43].service.plugins[1].name | string | `"{{  index .Values \"portals\" \"citizen\" \"kong\" \"noPublicOidcApiPlugin\" }}"` |  |
| portals.citizen.kong.routes[43].service.plugins[2].name | string | `"{{  index .Values \"portals\" \"citizen\" \"kong\" \"rateLimitingPlugin\" }}"` |  |
| portals.citizen.kong.routes[43].service.plugins[3].name | string | `"{{ .Values.kong.plugins.cors.name }}"` |  |
| portals.citizen.kong.routes[43].service.plugins[4].name | string | `"{{  index .Values \"portals\" \"citizen\" \"kong\" \"prometheusPlugin\" }}"` |  |
| portals.citizen.kong.routes[43].service.port | int | `8080` |  |
| portals.citizen.kong.routes[43].service.selector."app.kubernetes.io/name" | string | `"user-process-management"` |  |
| portals.citizen.kong.routes[43].service.type | string | `"ClusterIP"` |  |
| portals.citizen.kong.routes[44].name | string | `"platform-gateway"` |  |
| portals.citizen.kong.routes[44].path | string | `"/api/integration"` |  |
| portals.citizen.kong.routes[44].pathPrefixDisabled | bool | `true` |  |
| portals.citizen.kong.routes[44].proxyPath | string | `"/"` |  |
| portals.citizen.kong.routes[44].service.create | bool | `true` |  |
| portals.citizen.kong.routes[44].service.istio.serviceUpstream | string | `"true"` |  |
| portals.citizen.kong.routes[44].service.plugins[0].name | string | `"{{  index .Values \"portals\" \"citizen\" \"kong\" \"responseTransformerPlugin\" }}"` |  |
| portals.citizen.kong.routes[44].service.plugins[1].name | string | `"{{  index .Values \"portals\" \"citizen\" \"kong\" \"noPublicOidcApiPlugin\" }}"` |  |
| portals.citizen.kong.routes[44].service.plugins[2].name | string | `"{{  index .Values \"portals\" \"citizen\" \"kong\" \"rateLimitingPlugin\" }}"` |  |
| portals.citizen.kong.routes[44].service.plugins[3].name | string | `"{{ .Values.kong.plugins.cors.name }}"` |  |
| portals.citizen.kong.routes[44].service.plugins[4].name | string | `"{{  index .Values \"portals\" \"citizen\" \"kong\" \"prometheusPlugin\" }}"` |  |
| portals.citizen.kong.routes[44].service.port | int | `8080` |  |
| portals.citizen.kong.routes[44].service.selector."app.kubernetes.io/name" | string | `"platform-gateway"` |  |
| portals.citizen.kong.routes[44].service.type | string | `"ClusterIP"` |  |
| portals.citizen.kong.routes[45].allowedHttpMethods[0] | string | `"GET"` |  |
| portals.citizen.kong.routes[45].name | string | `"form-schema-provider-forms"` |  |
| portals.citizen.kong.routes[45].path | string | `"/api/forms"` |  |
| portals.citizen.kong.routes[45].pathPrefixDisabled | bool | `true` |  |
| portals.citizen.kong.routes[45].proxyPath | string | `"/api/forms"` |  |
| portals.citizen.kong.routes[45].service.create | bool | `true` |  |
| portals.citizen.kong.routes[45].service.istio.serviceUpstream | string | `"true"` |  |
| portals.citizen.kong.routes[45].service.plugins[0].name | string | `"{{  index .Values \"portals\" \"citizen\" \"kong\" \"responseTransformerPlugin\" }}"` |  |
| portals.citizen.kong.routes[45].service.plugins[1].name | string | `"{{  index .Values \"portals\" \"citizen\" \"kong\" \"noPublicOidcApiPlugin\" }}"` |  |
| portals.citizen.kong.routes[45].service.plugins[2].name | string | `"{{  index .Values \"portals\" \"citizen\" \"kong\" \"rateLimitingPlugin\" }}"` |  |
| portals.citizen.kong.routes[45].service.plugins[3].name | string | `"{{ .Values.kong.plugins.cors.name }}"` |  |
| portals.citizen.kong.routes[45].service.plugins[4].name | string | `"{{  index .Values \"portals\" \"citizen\" \"kong\" \"prometheusPlugin\" }}"` |  |
| portals.citizen.kong.routes[45].service.port | int | `8080` |  |
| portals.citizen.kong.routes[45].service.selector."app.kubernetes.io/name" | string | `"form-schema-provider"` |  |
| portals.citizen.kong.routes[45].service.type | string | `"ClusterIP"` |  |
| portals.citizen.kong.routes[46].allowedHttpMethods[0] | string | `"GET"` |  |
| portals.citizen.kong.routes[46].name | string | `"form-schema-provider-cards"` |  |
| portals.citizen.kong.routes[46].path | string | `"/api/cards"` |  |
| portals.citizen.kong.routes[46].pathPrefixDisabled | bool | `true` |  |
| portals.citizen.kong.routes[46].proxyPath | string | `"/api/cards"` |  |
| portals.citizen.kong.routes[46].service.create | bool | `true` |  |
| portals.citizen.kong.routes[46].service.istio.serviceUpstream | string | `"true"` |  |
| portals.citizen.kong.routes[46].service.plugins[0].name | string | `"{{  index .Values \"portals\" \"citizen\" \"kong\" \"responseTransformerPlugin\" }}"` |  |
| portals.citizen.kong.routes[46].service.plugins[1].name | string | `"{{  index .Values \"portals\" \"citizen\" \"kong\" \"noPublicOidcApiPlugin\" }}"` |  |
| portals.citizen.kong.routes[46].service.plugins[2].name | string | `"{{  index .Values \"portals\" \"citizen\" \"kong\" \"rateLimitingPlugin\" }}"` |  |
| portals.citizen.kong.routes[46].service.plugins[3].name | string | `"{{ .Values.kong.plugins.cors.name }}"` |  |
| portals.citizen.kong.routes[46].service.plugins[4].name | string | `"{{  index .Values \"portals\" \"citizen\" \"kong\" \"prometheusPlugin\" }}"` |  |
| portals.citizen.kong.routes[46].service.port | int | `8080` |  |
| portals.citizen.kong.routes[46].service.selector."app.kubernetes.io/name" | string | `"form-schema-provider"` |  |
| portals.citizen.kong.routes[46].service.type | string | `"ClusterIP"` |  |
| portals.citizen.kong.routes[47].allowedHttpMethods[0] | string | `"GET"` |  |
| portals.citizen.kong.routes[47].allowedHttpMethods[1] | string | `"POST"` |  |
| portals.citizen.kong.routes[47].name | string | `"ddm-notification-service"` |  |
| portals.citizen.kong.routes[47].path | string | `"/api/notifications/inbox"` |  |
| portals.citizen.kong.routes[47].pathPrefixDisabled | bool | `true` |  |
| portals.citizen.kong.routes[47].proxyPath | string | `"/api/notifications/inbox"` |  |
| portals.citizen.kong.routes[47].service.create | bool | `true` |  |
| portals.citizen.kong.routes[47].service.istio.serviceUpstream | string | `"true"` |  |
| portals.citizen.kong.routes[47].service.plugins[0].name | string | `"{{  index .Values \"portals\" \"citizen\" \"kong\" \"responseTransformerPlugin\" }}"` |  |
| portals.citizen.kong.routes[47].service.plugins[1].name | string | `"{{  index .Values \"portals\" \"citizen\" \"kong\" \"noPublicOidcApiPlugin\" }}"` |  |
| portals.citizen.kong.routes[47].service.plugins[2].name | string | `"{{  index .Values \"portals\" \"citizen\" \"kong\" \"rateLimitingPlugin\" }}"` |  |
| portals.citizen.kong.routes[47].service.plugins[3].name | string | `"{{  index .Values \"portals\" \"citizen\" \"kong\" \"rateLimitingPluginPost\" }}"` |  |
| portals.citizen.kong.routes[47].service.plugins[4].name | string | `"{{ .Values.kong.plugins.cors.name }}"` |  |
| portals.citizen.kong.routes[47].service.plugins[5].name | string | `"{{  index .Values \"portals\" \"citizen\" \"kong\" \"prometheusPlugin\" }}"` |  |
| portals.citizen.kong.routes[47].service.port | int | `8080` |  |
| portals.citizen.kong.routes[47].service.selector."app.kubernetes.io/name" | string | `"ddm-notification-service"` |  |
| portals.citizen.kong.routes[47].service.type | string | `"ClusterIP"` |  |
| portals.citizen.kong.routes[48].name | string | `"payment"` |  |
| portals.citizen.kong.routes[48].path | string | `"/api/payments"` |  |
| portals.citizen.kong.routes[48].pathPrefixDisabled | bool | `true` |  |
| portals.citizen.kong.routes[48].proxyPath | string | `"/api/payments"` |  |
| portals.citizen.kong.routes[48].service.create | bool | `true` |  |
| portals.citizen.kong.routes[48].service.istio.serviceUpstream | string | `"true"` |  |
| portals.citizen.kong.routes[48].service.plugins[0].name | string | `"{{  index .Values \"portals\" \"citizen\" \"kong\" \"responseTransformerPlugin\" }}"` |  |
| portals.citizen.kong.routes[48].service.plugins[1].name | string | `"{{  index .Values \"portals\" \"citizen\" \"kong\" \"noPublicOidcApiPlugin\" }}"` |  |
| portals.citizen.kong.routes[48].service.plugins[2].name | string | `"{{  index .Values \"portals\" \"citizen\" \"kong\" \"rateLimitingPlugin\" }}"` |  |
| portals.citizen.kong.routes[48].service.plugins[3].name | string | `"{{ .Values.kong.plugins.cors.name }}"` |  |
| portals.citizen.kong.routes[48].service.plugins[4].name | string | `"{{  index .Values \"portals\" \"citizen\" \"kong\" \"prometheusPlugin\" }}"` |  |
| portals.citizen.kong.routes[48].service.port | int | `8080` |  |
| portals.citizen.kong.routes[48].service.selector."app.kubernetes.io/name" | string | `"payment-service"` |  |
| portals.citizen.kong.routes[48].service.type | string | `"ClusterIP"` |  |
| portals.citizen.kong.routes[4].name | string | `"process-instance-list"` |  |
| portals.citizen.kong.routes[4].path | string | `"/process-instance-list"` |  |
| portals.citizen.kong.routes[4].pathPrefixDisabled | bool | `true` |  |
| portals.citizen.kong.routes[4].service.create | bool | `true` |  |
| portals.citizen.kong.routes[4].service.istio.serviceUpstream | string | `"true"` |  |
| portals.citizen.kong.routes[4].service.plugins[0].name | string | `"{{  index .Values \"portals\" \"citizen\" \"kong\" \"responseTransformerPlugin\" }}"` |  |
| portals.citizen.kong.routes[4].service.plugins[1].name | string | `"{{ .Values.kong.plugins.cors.name }}"` |  |
| portals.citizen.kong.routes[4].service.plugins[2].name | string | `"{{  index .Values \"portals\" \"citizen\" \"kong\" \"prometheusPlugin\" }}"` |  |
| portals.citizen.kong.routes[4].service.plugins[3].additionalParameters.issuers_allowed[0] | string | `"{{ template \"keycloak.modifiedUrl\" (dict \"root\" $ \"portal\" (index .Values \"portals\" \"citizen\")) }}/auth/realms/{{ template \"keycloak.realm\" (dict \"root\" $ \"portal\" (index .Values \"portals\" \"citizen\")) }}"` |  |
| portals.citizen.kong.routes[4].service.plugins[3].additionalParameters.session_opts | string | `"{\"cookie\":{\"samesite\":\"Lax\",\"secure\":true},\"storage\":\"sentinel\", \"sentinel\":{\"sentinel_master_name\":\"mymaster\", \"sentinel_db\":\"sessions\", \"sentinel_host\":\"{{- template \"sentinel.host\" $ -}}\", \"sentinel_port\":\"{{- template \"sentinel.port\" $ -}}\",\"uselocking\":{{ $.Values.sentinel.uselocking | default false }}, \"connect_timeout\":{{ $.Values.sentinel.connectTimeout | default 250 }}}}"` |  |
| portals.citizen.kong.routes[4].service.plugins[3].additionalParameters.unauth_action | string | `"redirect"` |  |
| portals.citizen.kong.routes[4].service.plugins[3].create | bool | `true` |  |
| portals.citizen.kong.routes[4].service.plugins[3].plugin | string | `"oidc"` |  |
| portals.citizen.kong.routes[4].service.port | int | `8080` |  |
| portals.citizen.kong.routes[4].service.protocol | string | `"http"` |  |
| portals.citizen.kong.routes[4].service.selector | string | `"{{- include \"common-web-app.selectorLabels\" . | nindent 4 }}"` |  |
| portals.citizen.kong.routes[4].service.type | string | `"ClusterIP"` |  |
| portals.citizen.kong.routes[5].name | string | `"profile"` |  |
| portals.citizen.kong.routes[5].path | string | `"/profile"` |  |
| portals.citizen.kong.routes[5].pathPrefixDisabled | bool | `true` |  |
| portals.citizen.kong.routes[5].service.create | bool | `true` |  |
| portals.citizen.kong.routes[5].service.istio.serviceUpstream | string | `"true"` |  |
| portals.citizen.kong.routes[5].service.plugins[0].name | string | `"{{  index .Values \"portals\" \"citizen\" \"kong\" \"responseTransformerPlugin\" }}"` |  |
| portals.citizen.kong.routes[5].service.plugins[1].name | string | `"{{ .Values.kong.plugins.cors.name }}"` |  |
| portals.citizen.kong.routes[5].service.plugins[2].name | string | `"{{  index .Values \"portals\" \"citizen\" \"kong\" \"prometheusPlugin\" }}"` |  |
| portals.citizen.kong.routes[5].service.plugins[3].additionalParameters.issuers_allowed[0] | string | `"{{ template \"keycloak.modifiedUrl\" (dict \"root\" $ \"portal\" (index .Values \"portals\" \"citizen\")) }}/auth/realms/{{ template \"keycloak.realm\" (dict \"root\" $ \"portal\" (index .Values \"portals\" \"citizen\")) }}"` |  |
| portals.citizen.kong.routes[5].service.plugins[3].additionalParameters.session_opts | string | `"{\"cookie\":{\"samesite\":\"Lax\",\"secure\":true},\"storage\":\"sentinel\", \"sentinel\":{\"sentinel_master_name\":\"mymaster\", \"sentinel_db\":\"sessions\", \"sentinel_host\":\"{{- template \"sentinel.host\" $ -}}\", \"sentinel_port\":\"{{- template \"sentinel.port\" $ -}}\",\"uselocking\":{{ $.Values.sentinel.uselocking | default false }}, \"connect_timeout\":{{ $.Values.sentinel.connectTimeout | default 250 }}}}"` |  |
| portals.citizen.kong.routes[5].service.plugins[3].additionalParameters.unauth_action | string | `"redirect"` |  |
| portals.citizen.kong.routes[5].service.plugins[3].create | bool | `true` |  |
| portals.citizen.kong.routes[5].service.plugins[3].plugin | string | `"oidc"` |  |
| portals.citizen.kong.routes[5].service.port | int | `8080` |  |
| portals.citizen.kong.routes[5].service.protocol | string | `"http"` |  |
| portals.citizen.kong.routes[5].service.selector | string | `"{{- include \"common-web-app.selectorLabels\" . | nindent 4 }}"` |  |
| portals.citizen.kong.routes[5].service.type | string | `"ClusterIP"` |  |
| portals.citizen.kong.routes[6].name | string | `"userinfo"` |  |
| portals.citizen.kong.routes[6].path | string | `"/api/userinfo"` |  |
| portals.citizen.kong.routes[6].pathPrefixDisabled | bool | `true` |  |
| portals.citizen.kong.routes[6].proxyPath | string | `"/userinfo"` |  |
| portals.citizen.kong.routes[6].service.create | bool | `true` |  |
| portals.citizen.kong.routes[6].service.externalName | string | `"{{ .Values.keycloak.host }}"` |  |
| portals.citizen.kong.routes[6].service.keycloak | bool | `true` |  |
| portals.citizen.kong.routes[6].service.plugins[0].name | string | `"{{  index .Values \"portals\" \"citizen\" \"kong\" \"responseTransformerPlugin\" }}"` |  |
| portals.citizen.kong.routes[6].service.plugins[1].name | string | `"{{ .Values.kong.plugins.cors.name }}"` |  |
| portals.citizen.kong.routes[6].service.plugins[2].name | string | `"{{  index .Values \"portals\" \"citizen\" \"kong\" \"prometheusPlugin\" }}"` |  |
| portals.citizen.kong.routes[6].service.plugins[3].additionalParameters.access_token_header_name | string | `"Authorization"` |  |
| portals.citizen.kong.routes[6].service.plugins[3].additionalParameters.bearer_access_token | string | `"yes"` |  |
| portals.citizen.kong.routes[6].service.plugins[3].additionalParameters.issuers_allowed[0] | string | `"{{ template \"keycloak.modifiedUrl\" (dict \"root\" $ \"portal\" (index .Values \"portals\" \"citizen\")) }}/auth/realms/{{ template \"keycloak.realm\" (dict \"root\" $ \"portal\" (index .Values \"portals\" \"citizen\")) }}"` |  |
| portals.citizen.kong.routes[6].service.plugins[3].additionalParameters.session_opts | string | `"{\"cookie\":{\"samesite\":\"Lax\",\"secure\":true},\"storage\":\"sentinel\", \"sentinel\":{\"sentinel_master_name\":\"mymaster\", \"sentinel_db\":\"sessions\", \"sentinel_host\":\"{{- template \"sentinel.host\" $ -}}\", \"sentinel_port\":\"{{- template \"sentinel.port\" $ -}}\",\"uselocking\":{{ $.Values.sentinel.uselocking | default false }}, \"connect_timeout\":{{ $.Values.sentinel.connectTimeout | default 250 }}}}"` |  |
| portals.citizen.kong.routes[6].service.plugins[3].create | bool | `true` |  |
| portals.citizen.kong.routes[6].service.plugins[3].plugin | string | `"oidc"` |  |
| portals.citizen.kong.routes[6].service.port | int | `443` |  |
| portals.citizen.kong.routes[6].service.protocol | string | `"https"` |  |
| portals.citizen.kong.routes[6].service.type | string | `"ExternalName"` |  |
| portals.citizen.kong.routes[7].name | string | `"logout"` |  |
| portals.citizen.kong.routes[7].path | string | `"/logout"` |  |
| portals.citizen.kong.routes[7].pathPrefixDisabled | bool | `true` |  |
| portals.citizen.kong.routes[7].service.create | bool | `true` |  |
| portals.citizen.kong.routes[7].service.externalName | string | `"{{ .Values.keycloak.host }}"` |  |
| portals.citizen.kong.routes[7].service.keycloak | bool | `true` |  |
| portals.citizen.kong.routes[7].service.plugins[0].name | string | `"{{  index .Values \"portals\" \"citizen\" \"kong\" \"prometheusPlugin\" }}"` |  |
| portals.citizen.kong.routes[7].service.plugins[1].additionalParameters.issuers_allowed[0] | string | `"{{ template \"keycloak.modifiedUrl\" (dict \"root\" $ \"portal\" (index .Values \"portals\" \"citizen\")) }}/auth/realms/{{ template \"keycloak.realm\" (dict \"root\" $ \"portal\" (index .Values \"portals\" \"citizen\")) }}"` |  |
| portals.citizen.kong.routes[7].service.plugins[1].additionalParameters.post_logout_redirect_uri | string | `"{{ include \"common-web-app.url\" (dict \"root\" $ \"portal\" .Values.portals.citizen) }}/"` |  |
| portals.citizen.kong.routes[7].service.plugins[1].additionalParameters.session_opts | string | `"{\"cookie\":{\"samesite\":\"Lax\",\"secure\":true},\"storage\":\"sentinel\", \"sentinel\":{\"sentinel_master_name\":\"mymaster\", \"sentinel_db\":\"sessions\", \"sentinel_host\":\"{{- template \"sentinel.host\" $ -}}\", \"sentinel_port\":\"{{- template \"sentinel.port\" $ -}}\",\"uselocking\":{{ $.Values.sentinel.uselocking | default false }}, \"connect_timeout\":{{ $.Values.sentinel.connectTimeout | default 250 }}}}"` |  |
| portals.citizen.kong.routes[7].service.plugins[1].create | bool | `true` |  |
| portals.citizen.kong.routes[7].service.plugins[1].plugin | string | `"oidc"` |  |
| portals.citizen.kong.routes[7].service.port | int | `443` |  |
| portals.citizen.kong.routes[7].service.protocol | string | `"https"` |  |
| portals.citizen.kong.routes[7].service.type | string | `"ExternalName"` |  |
| portals.citizen.kong.routes[8].name | string | `"user-task-mng"` |  |
| portals.citizen.kong.routes[8].path | string | `"/api/user-task-management"` |  |
| portals.citizen.kong.routes[8].pathPrefixDisabled | bool | `true` |  |
| portals.citizen.kong.routes[8].proxyPath | string | `"/user-task-management/api"` |  |
| portals.citizen.kong.routes[8].service.create | bool | `true` |  |
| portals.citizen.kong.routes[8].service.istio.serviceUpstream | string | `"true"` |  |
| portals.citizen.kong.routes[8].service.plugins[0].name | string | `"{{  index .Values \"portals\" \"citizen\" \"kong\" \"responseTransformerPlugin\" }}"` |  |
| portals.citizen.kong.routes[8].service.plugins[1].name | string | `"{{  index .Values \"portals\" \"citizen\" \"kong\" \"noPublicOidcApiPlugin\" }}"` |  |
| portals.citizen.kong.routes[8].service.plugins[2].name | string | `"{{  index .Values \"portals\" \"citizen\" \"kong\" \"rateLimitingPlugin\" }}"` |  |
| portals.citizen.kong.routes[8].service.plugins[3].name | string | `"{{ .Values.kong.plugins.cors.name }}"` |  |
| portals.citizen.kong.routes[8].service.plugins[4].name | string | `"{{  index .Values \"portals\" \"citizen\" \"kong\" \"prometheusPlugin\" }}"` |  |
| portals.citizen.kong.routes[8].service.port | int | `8080` |  |
| portals.citizen.kong.routes[8].service.selector."app.kubernetes.io/name" | string | `"user-process-management"` |  |
| portals.citizen.kong.routes[8].service.type | string | `"ClusterIP"` |  |
| portals.citizen.kong.routes[9].allowedHttpMethods[0] | string | `"POST"` |  |
| portals.citizen.kong.routes[9].name | string | `"delegations-employee-lookup"` |  |
| portals.citizen.kong.routes[9].path | string | `"/api/user-process-management/delegations/employee-lookup"` |  |
| portals.citizen.kong.routes[9].pathPrefixDisabled | bool | `true` |  |
| portals.citizen.kong.routes[9].proxyPath | string | `"/user-process-management/api/delegations/employee-lookup"` |  |
| portals.citizen.kong.routes[9].service.create | bool | `true` |  |
| portals.citizen.kong.routes[9].service.istio.serviceUpstream | string | `"true"` |  |
| portals.citizen.kong.routes[9].service.plugins[0].name | string | `"{{  index .Values \"portals\" \"citizen\" \"kong\" \"responseTransformerPlugin\" }}"` |  |
| portals.citizen.kong.routes[9].service.plugins[1].name | string | `"{{  index .Values \"portals\" \"citizen\" \"kong\" \"noPublicOidcApiPlugin\" }}"` |  |
| portals.citizen.kong.routes[9].service.plugins[2].name | string | `"{{  index .Values \"portals\" \"citizen\" \"kong\" \"rateLimitingPluginEmployeeLookup\" }}"` |  |
| portals.citizen.kong.routes[9].service.plugins[3].name | string | `"{{ .Values.kong.plugins.cors.name }}"` |  |
| portals.citizen.kong.routes[9].service.plugins[4].name | string | `"{{  index .Values \"portals\" \"citizen\" \"kong\" \"prometheusPlugin\" }}"` |  |
| portals.citizen.kong.routes[9].service.port | int | `8080` |  |
| portals.citizen.kong.routes[9].service.selector."app.kubernetes.io/name" | string | `"user-process-management"` |  |
| portals.citizen.kong.routes[9].service.type | string | `"ClusterIP"` |  |
| portals.citizen.name | string | `"citizen"` |  |
| portals.citizen.nginx.configName | string | `"citizen-portal-nginx-config"` |  |
| portals.citizen.nginx.disableAccessLog | bool | `false` |  |
| portals.citizen.nginx.logLevel | string | `"error"` |  |
| portals.citizen.path | string | `"/"` |  |
| portals.officer.customDns.enabled | bool | `false` |  |
| portals.officer.environmentJs.dashboardsEnabled | string | `"{{ dig \"dashboards\" \"enabled\" false .Values.AsMap }}"` |  |
| portals.officer.environmentJs.redashUrl | string | `"{{ .Values.redash.url }}"` |  |
| portals.officer.fullname | string | `"officer-portal"` |  |
| portals.officer.keycloak.realm | string | `"officer"` |  |
| portals.officer.kong.defaultPathPrefix | string | `"/officer"` |  |
| portals.officer.kong.defaultPreserveHost | string | `"false"` |  |
| portals.officer.kong.defaultStripPath | string | `"true"` |  |
| portals.officer.kong.ingressClassName | string | `"kong"` |  |
| portals.officer.kong.ingressName | string | `"kong-set-timeouts"` |  |
| portals.officer.kong.noPublicOidcApiPlugin | string | `"officer-portal-nopublic-api-oidc"` |  |
| portals.officer.kong.noPublicOidcPlugin | string | `"officer-portal-nopublic-oidc"` |  |
| portals.officer.kong.proxyServiceName | string | `"kong-kong-proxy"` |  |
| portals.officer.kong.rateLimitingPluginByHeader | string | `"officer-portal-rate-limiting-by-header"` |  |
| portals.officer.kong.rateLimitingPluginByIp | string | `"officer-portal-rate-limiting-by-ip"` |  |
| portals.officer.kong.responseTransformerPlugin | string | `"officer-portal-response-transformer"` |  |
| portals.officer.kong.routes[0].name | string | `"root"` |  |
| portals.officer.kong.routes[0].path | string | `"/"` |  |
| portals.officer.kong.routes[0].pathPrefixDisabled | bool | `true` |  |
| portals.officer.kong.routes[0].service.create | bool | `true` |  |
| portals.officer.kong.routes[0].service.istio.serviceUpstream | string | `"true"` |  |
| portals.officer.kong.routes[0].service.plugins[0].name | string | `"{{ .Values.portals.officer.kong.responseTransformerPlugin }}"` |  |
| portals.officer.kong.routes[0].service.plugins[1].name | string | `"{{ .Values.kong.plugins.cors.name }}"` |  |
| portals.officer.kong.routes[0].service.port | string | `"{{ .Values.nginx.port }}"` |  |
| portals.officer.kong.routes[0].service.selector | string | `"{{- include \"common-web-app.selectorLabels\" . | nindent 4 }}"` |  |
| portals.officer.kong.routes[0].service.type | string | `"ClusterIP"` |  |
| portals.officer.kong.routes[10].name | string | `"profile"` |  |
| portals.officer.kong.routes[10].path | string | `"/profile"` |  |
| portals.officer.kong.routes[10].service.create | bool | `true` |  |
| portals.officer.kong.routes[10].service.istio.serviceUpstream | string | `"true"` |  |
| portals.officer.kong.routes[10].service.plugins[0].name | string | `"{{ .Values.portals.officer.kong.responseTransformerPlugin }}"` |  |
| portals.officer.kong.routes[10].service.plugins[1].name | string | `"{{ .Values.kong.plugins.cors.name }}"` |  |
| portals.officer.kong.routes[10].service.plugins[2].additionalParameters.enable_authorization | bool | `false` |  |
| portals.officer.kong.routes[10].service.plugins[2].additionalParameters.issuers_allowed[0] | string | `"{{ template \"keycloak.modifiedUrl\" (dict \"root\" $ \"portal\" .Values.portals.officer) }}/auth/realms/{{ template \"keycloak.realm\" (dict \"root\" $ \"portal\" .Values.portals.officer) }}"` |  |
| portals.officer.kong.routes[10].service.plugins[2].additionalParameters.realm_roles_required[0] | string | `"{{ .Values.portals.officer.keycloak.realm }}"` |  |
| portals.officer.kong.routes[10].service.plugins[2].additionalParameters.session_opts | string | `"{\"cookie\":{\"samesite\":\"Lax\",\"secure\":true},\"storage\":\"sentinel\", \"sentinel\":{\"sentinel_master_name\":\"mymaster\", \"sentinel_db\":\"sessions\", \"sentinel_host\":\"{{- template \"sentinel.host\" $ -}}\", \"sentinel_port\":\"{{- template \"sentinel.port\" $ -}}\",\"uselocking\":false, \"connect_timeout\":250}}"` |  |
| portals.officer.kong.routes[10].service.plugins[2].additionalParameters.unauth_action | string | `"redirect"` |  |
| portals.officer.kong.routes[10].service.plugins[2].create | bool | `true` |  |
| portals.officer.kong.routes[10].service.plugins[2].plugin | string | `"oidc"` |  |
| portals.officer.kong.routes[10].service.port | int | `8080` |  |
| portals.officer.kong.routes[10].service.protocol | string | `"http"` |  |
| portals.officer.kong.routes[10].service.selector | string | `"{{- include \"common-web-app.selectorLabels\" . | nindent 4 }}"` |  |
| portals.officer.kong.routes[10].service.type | string | `"ClusterIP"` |  |
| portals.officer.kong.routes[11].name | string | `"userinfo"` |  |
| portals.officer.kong.routes[11].path | string | `"/api/userinfo"` |  |
| portals.officer.kong.routes[11].proxyPath | string | `"/userinfo"` |  |
| portals.officer.kong.routes[11].service.create | bool | `true` |  |
| portals.officer.kong.routes[11].service.externalName | string | `"{{ .Values.keycloak.host }}"` |  |
| portals.officer.kong.routes[11].service.keycloak | bool | `true` |  |
| portals.officer.kong.routes[11].service.plugins[0].name | string | `"{{ .Values.portals.officer.kong.responseTransformerPlugin }}"` |  |
| portals.officer.kong.routes[11].service.plugins[1].name | string | `"{{ .Values.kong.plugins.cors.name }}"` |  |
| portals.officer.kong.routes[11].service.plugins[2].additionalParameters.access_token_header_name | string | `"Authorization"` |  |
| portals.officer.kong.routes[11].service.plugins[2].additionalParameters.bearer_access_token | string | `"yes"` |  |
| portals.officer.kong.routes[11].service.plugins[2].additionalParameters.enable_authorization | bool | `false` |  |
| portals.officer.kong.routes[11].service.plugins[2].additionalParameters.issuers_allowed[0] | string | `"{{ template \"keycloak.modifiedUrl\" (dict \"root\" $ \"portal\" .Values.portals.officer) }}/auth/realms/{{ template \"keycloak.realm\" (dict \"root\" $ \"portal\" .Values.portals.officer) }}"` |  |
| portals.officer.kong.routes[11].service.plugins[2].additionalParameters.session_opts | string | `"{\"cookie\":{\"samesite\":\"Lax\",\"secure\":true},\"storage\":\"sentinel\", \"sentinel\":{\"sentinel_master_name\":\"mymaster\", \"sentinel_db\":\"sessions\", \"sentinel_host\":\"{{- template \"sentinel.host\" $ -}}\", \"sentinel_port\":\"{{- template \"sentinel.port\" $ -}}\",\"uselocking\":false, \"connect_timeout\":250}}"` |  |
| portals.officer.kong.routes[11].service.plugins[2].create | bool | `true` |  |
| portals.officer.kong.routes[11].service.plugins[2].plugin | string | `"oidc"` |  |
| portals.officer.kong.routes[11].service.port | int | `443` |  |
| portals.officer.kong.routes[11].service.protocol | string | `"https"` |  |
| portals.officer.kong.routes[11].service.type | string | `"ExternalName"` |  |
| portals.officer.kong.routes[12].name | string | `"logout"` |  |
| portals.officer.kong.routes[12].path | string | `"/logout"` |  |
| portals.officer.kong.routes[12].service.create | bool | `true` |  |
| portals.officer.kong.routes[12].service.externalName | string | `"{{ .Values.keycloak.host }}"` |  |
| portals.officer.kong.routes[12].service.keycloak | bool | `true` |  |
| portals.officer.kong.routes[12].service.plugins[0].name | string | `"{{ .Values.portals.officer.kong.responseTransformerPlugin }}"` |  |
| portals.officer.kong.routes[12].service.plugins[1].name | string | `"{{ .Values.kong.plugins.cors.name }}"` |  |
| portals.officer.kong.routes[12].service.plugins[2].additionalParameters.issuers_allowed[0] | string | `"{{ template \"keycloak.modifiedUrl\" (dict \"root\" $ \"portal\" .Values.portals.officer) }}/auth/realms/{{ template \"keycloak.realm\" (dict \"root\" $ \"portal\" .Values.portals.officer) }}"` |  |
| portals.officer.kong.routes[12].service.plugins[2].additionalParameters.post_logout_redirect_uri | string | `"{{ include \"common-web-app.url\" (dict \"root\" $ \"portal\" .Values.portals.officer) }}{{ .Values.portals.officer.kong.defaultPathPrefix }}/login"` |  |
| portals.officer.kong.routes[12].service.plugins[2].additionalParameters.session_opts | string | `"{\"cookie\":{\"samesite\":\"Lax\",\"secure\":true},\"storage\":\"sentinel\", \"sentinel\":{\"sentinel_master_name\":\"mymaster\", \"sentinel_db\":\"sessions\", \"sentinel_host\":\"{{- template \"sentinel.host\" $ -}}\", \"sentinel_port\":\"{{- template \"sentinel.port\" $ -}}\",\"uselocking\":false, \"connect_timeout\":250}}"` |  |
| portals.officer.kong.routes[12].service.plugins[2].create | bool | `true` |  |
| portals.officer.kong.routes[12].service.plugins[2].plugin | string | `"oidc"` |  |
| portals.officer.kong.routes[12].service.port | int | `443` |  |
| portals.officer.kong.routes[12].service.protocol | string | `"https"` |  |
| portals.officer.kong.routes[12].service.type | string | `"ExternalName"` |  |
| portals.officer.kong.routes[13].name | string | `"user-task-mng"` |  |
| portals.officer.kong.routes[13].path | string | `"/api/user-task-management"` |  |
| portals.officer.kong.routes[13].proxyPath | string | `"/user-task-management/api"` |  |
| portals.officer.kong.routes[13].service.create | bool | `true` |  |
| portals.officer.kong.routes[13].service.istio.serviceUpstream | string | `"true"` |  |
| portals.officer.kong.routes[13].service.plugins[0].name | string | `"{{ .Values.portals.officer.kong.responseTransformerPlugin }}"` |  |
| portals.officer.kong.routes[13].service.plugins[1].name | string | `"{{ .Values.portals.officer.kong.noPublicOidcApiPlugin }}"` |  |
| portals.officer.kong.routes[13].service.plugins[2].name | string | `"{{ .Values.portals.officer.kong.rateLimitingPluginByHeader }}"` |  |
| portals.officer.kong.routes[13].service.plugins[3].name | string | `"{{ .Values.portals.officer.kong.rateLimitingPluginByIp }}"` |  |
| portals.officer.kong.routes[13].service.plugins[4].name | string | `"{{ .Values.kong.plugins.cors.name }}"` |  |
| portals.officer.kong.routes[13].service.port | int | `8080` |  |
| portals.officer.kong.routes[13].service.selector."app.kubernetes.io/name" | string | `"user-process-management"` |  |
| portals.officer.kong.routes[13].service.type | string | `"ClusterIP"` |  |
| portals.officer.kong.routes[14].name | string | `"user-process-mng"` |  |
| portals.officer.kong.routes[14].path | string | `"/api/user-process-management"` |  |
| portals.officer.kong.routes[14].proxyPath | string | `"/user-process-management/api"` |  |
| portals.officer.kong.routes[14].service.create | bool | `true` |  |
| portals.officer.kong.routes[14].service.istio.serviceUpstream | string | `"true"` |  |
| portals.officer.kong.routes[14].service.plugins[0].name | string | `"{{ .Values.portals.officer.kong.responseTransformerPlugin }}"` |  |
| portals.officer.kong.routes[14].service.plugins[1].name | string | `"{{ .Values.portals.officer.kong.noPublicOidcApiPlugin }}"` |  |
| portals.officer.kong.routes[14].service.plugins[2].name | string | `"{{ .Values.portals.officer.kong.rateLimitingPluginByHeader }}"` |  |
| portals.officer.kong.routes[14].service.plugins[3].name | string | `"{{ .Values.portals.officer.kong.rateLimitingPluginByIp }}"` |  |
| portals.officer.kong.routes[14].service.plugins[4].name | string | `"{{ .Values.kong.plugins.cors.name }}"` |  |
| portals.officer.kong.routes[14].service.port | int | `8080` |  |
| portals.officer.kong.routes[14].service.selector."app.kubernetes.io/name" | string | `"user-process-management"` |  |
| portals.officer.kong.routes[14].service.type | string | `"ClusterIP"` |  |
| portals.officer.kong.routes[15].allowedHttpMethods[0] | string | `"GET"` |  |
| portals.officer.kong.routes[15].name | string | `"registry-rest-api"` |  |
| portals.officer.kong.routes[15].path | string | `"/api/data-factory"` |  |
| portals.officer.kong.routes[15].pathPrefixDisabled | bool | `true` |  |
| portals.officer.kong.routes[15].proxyPath | string | `"{{ .Values.registryRestApi.basePath }}"` |  |
| portals.officer.kong.routes[15].service.create | bool | `true` |  |
| portals.officer.kong.routes[15].service.istio.serviceUpstream | string | `"true"` |  |
| portals.officer.kong.routes[15].service.plugins[0].name | string | `"{{ .Values.portals.officer.kong.responseTransformerPlugin }}"` |  |
| portals.officer.kong.routes[15].service.plugins[1].name | string | `"{{ .Values.portals.officer.kong.noPublicOidcApiPlugin }}"` |  |
| portals.officer.kong.routes[15].service.plugins[2].name | string | `"{{ .Values.portals.officer.kong.rateLimitingPluginByHeader }}"` |  |
| portals.officer.kong.routes[15].service.plugins[3].name | string | `"{{ .Values.portals.officer.kong.rateLimitingPluginByIp }}"` |  |
| portals.officer.kong.routes[15].service.plugins[4].name | string | `"{{ .Values.kong.plugins.cors.name }}"` |  |
| portals.officer.kong.routes[15].service.port | int | `8080` |  |
| portals.officer.kong.routes[15].service.selector."app.kubernetes.io/name" | string | `"registry-rest-api"` |  |
| portals.officer.kong.routes[15].service.type | string | `"ClusterIP"` |  |
| portals.officer.kong.routes[16].allowedHttpMethods[0] | string | `"GET"` |  |
| portals.officer.kong.routes[16].name | string | `"legacy-registry-rest-api"` |  |
| portals.officer.kong.routes[16].path | string | `"/api/data-factory"` |  |
| portals.officer.kong.routes[16].proxyPath | string | `"{{ .Values.registryRestApi.basePath }}"` |  |
| portals.officer.kong.routes[16].service.create | bool | `true` |  |
| portals.officer.kong.routes[16].service.istio.serviceUpstream | string | `"true"` |  |
| portals.officer.kong.routes[16].service.plugins[0].name | string | `"{{ .Values.portals.officer.kong.responseTransformerPlugin }}"` |  |
| portals.officer.kong.routes[16].service.plugins[1].name | string | `"{{ .Values.portals.officer.kong.noPublicOidcApiPlugin }}"` |  |
| portals.officer.kong.routes[16].service.plugins[2].name | string | `"{{ .Values.portals.officer.kong.rateLimitingPluginByHeader }}"` |  |
| portals.officer.kong.routes[16].service.plugins[3].name | string | `"{{ .Values.portals.officer.kong.rateLimitingPluginByIp }}"` |  |
| portals.officer.kong.routes[16].service.plugins[4].name | string | `"{{ .Values.kong.plugins.cors.name }}"` |  |
| portals.officer.kong.routes[16].service.port | int | `8080` |  |
| portals.officer.kong.routes[16].service.selector."app.kubernetes.io/name" | string | `"registry-rest-api"` |  |
| portals.officer.kong.routes[16].service.type | string | `"ClusterIP"` |  |
| portals.officer.kong.routes[17].allowedHttpMethods[0] | string | `"GET"` |  |
| portals.officer.kong.routes[17].allowedHttpMethods[1] | string | `"POST"` |  |
| portals.officer.kong.routes[17].name | string | `"user-settings-service-api"` |  |
| portals.officer.kong.routes[17].path | string | `"/api/settings"` |  |
| portals.officer.kong.routes[17].pathPrefixDisabled | bool | `true` |  |
| portals.officer.kong.routes[17].proxyPath | string | `"/api/settings"` |  |
| portals.officer.kong.routes[17].service.create | bool | `true` |  |
| portals.officer.kong.routes[17].service.istio.serviceUpstream | string | `"true"` |  |
| portals.officer.kong.routes[17].service.plugins[0].name | string | `"{{ .Values.portals.officer.kong.responseTransformerPlugin }}"` |  |
| portals.officer.kong.routes[17].service.plugins[1].name | string | `"{{ .Values.portals.officer.kong.noPublicOidcApiPlugin }}"` |  |
| portals.officer.kong.routes[17].service.plugins[2].name | string | `"{{ .Values.portals.officer.kong.rateLimitingPluginByHeader }}"` |  |
| portals.officer.kong.routes[17].service.plugins[3].name | string | `"{{ .Values.portals.officer.kong.rateLimitingPluginByIp }}"` |  |
| portals.officer.kong.routes[17].service.plugins[4].name | string | `"{{ .Values.kong.plugins.cors.name }}"` |  |
| portals.officer.kong.routes[17].service.port | int | `8080` |  |
| portals.officer.kong.routes[17].service.selector."app.kubernetes.io/name" | string | `"user-settings-service-api"` |  |
| portals.officer.kong.routes[17].service.type | string | `"ClusterIP"` |  |
| portals.officer.kong.routes[18].allowedHttpMethods[0] | string | `"GET"` |  |
| portals.officer.kong.routes[18].allowedHttpMethods[1] | string | `"POST"` |  |
| portals.officer.kong.routes[18].allowedHttpMethods[2] | string | `"DELETE"` |  |
| portals.officer.kong.routes[18].name | string | `"digital-document-service"` |  |
| portals.officer.kong.routes[18].path | string | `"/documents"` |  |
| portals.officer.kong.routes[18].pathPrefixDisabled | bool | `true` |  |
| portals.officer.kong.routes[18].proxyPath | string | `"/documents"` |  |
| portals.officer.kong.routes[18].service.create | bool | `true` |  |
| portals.officer.kong.routes[18].service.istio.serviceUpstream | string | `"true"` |  |
| portals.officer.kong.routes[18].service.plugins[0].name | string | `"{{ .Values.portals.officer.kong.responseTransformerPlugin }}"` |  |
| portals.officer.kong.routes[18].service.plugins[1].name | string | `"{{ .Values.portals.officer.kong.noPublicOidcPlugin }}"` |  |
| portals.officer.kong.routes[18].service.plugins[2].name | string | `"{{ .Values.portals.officer.kong.rateLimitingPluginByHeader }}"` |  |
| portals.officer.kong.routes[18].service.plugins[3].name | string | `"{{ .Values.portals.officer.kong.rateLimitingPluginByIp }}"` |  |
| portals.officer.kong.routes[18].service.plugins[4].name | string | `"{{ .Values.kong.plugins.cors.name }}"` |  |
| portals.officer.kong.routes[18].service.port | int | `8080` |  |
| portals.officer.kong.routes[18].service.selector."app.kubernetes.io/name" | string | `"digital-document-service"` |  |
| portals.officer.kong.routes[18].service.type | string | `"ClusterIP"` |  |
| portals.officer.kong.routes[19].allowedHttpMethods[0] | string | `"GET"` |  |
| portals.officer.kong.routes[19].allowedHttpMethods[1] | string | `"POST"` |  |
| portals.officer.kong.routes[19].name | string | `"digital-document-service-internal-api"` |  |
| portals.officer.kong.routes[19].path | string | `"/internal-api/documents"` |  |
| portals.officer.kong.routes[19].pathPrefixDisabled | bool | `true` |  |
| portals.officer.kong.routes[19].proxyPath | string | `"/internal-api/documents"` |  |
| portals.officer.kong.routes[19].service.create | bool | `true` |  |
| portals.officer.kong.routes[19].service.istio.serviceUpstream | string | `"true"` |  |
| portals.officer.kong.routes[19].service.plugins[0].name | string | `"{{ .Values.portals.officer.kong.noPublicOidcPlugin }}"` |  |
| portals.officer.kong.routes[19].service.plugins[1].name | string | `"{{ .Values.portals.officer.kong.rateLimitingPluginByHeader }}"` |  |
| portals.officer.kong.routes[19].service.plugins[2].name | string | `"{{ .Values.portals.officer.kong.rateLimitingPluginByIp }}"` |  |
| portals.officer.kong.routes[19].service.port | int | `8080` |  |
| portals.officer.kong.routes[19].service.selector."app.kubernetes.io/name" | string | `"digital-document-service"` |  |
| portals.officer.kong.routes[19].service.type | string | `"ClusterIP"` |  |
| portals.officer.kong.routes[1].name | string | `"default"` |  |
| portals.officer.kong.routes[1].path | string | `"/"` |  |
| portals.officer.kong.routes[1].service.create | bool | `true` |  |
| portals.officer.kong.routes[1].service.istio.serviceUpstream | string | `"true"` |  |
| portals.officer.kong.routes[1].service.plugins[0].name | string | `"{{ .Values.portals.officer.kong.responseTransformerPlugin }}"` |  |
| portals.officer.kong.routes[1].service.plugins[1].name | string | `"{{ .Values.kong.plugins.cors.name }}"` |  |
| portals.officer.kong.routes[1].service.port | string | `"{{ .Values.nginx.port }}"` |  |
| portals.officer.kong.routes[1].service.selector | string | `"{{- include \"common-web-app.selectorLabels\" . | nindent 4 }}"` |  |
| portals.officer.kong.routes[1].service.type | string | `"ClusterIP"` |  |
| portals.officer.kong.routes[20].allowedHttpMethods[0] | string | `"GET"` |  |
| portals.officer.kong.routes[20].name | string | `"process-history-service-api-history"` |  |
| portals.officer.kong.routes[20].path | string | `"/api/history"` |  |
| portals.officer.kong.routes[20].pathPrefixDisabled | bool | `true` |  |
| portals.officer.kong.routes[20].proxyPath | string | `"/api/history"` |  |
| portals.officer.kong.routes[20].service.create | bool | `true` |  |
| portals.officer.kong.routes[20].service.istio.serviceUpstream | string | `"true"` |  |
| portals.officer.kong.routes[20].service.plugins[0].name | string | `"{{ .Values.portals.officer.kong.responseTransformerPlugin }}"` |  |
| portals.officer.kong.routes[20].service.plugins[1].name | string | `"{{ .Values.portals.officer.kong.noPublicOidcApiPlugin }}"` |  |
| portals.officer.kong.routes[20].service.plugins[2].name | string | `"{{ .Values.portals.officer.kong.rateLimitingPluginByHeader }}"` |  |
| portals.officer.kong.routes[20].service.plugins[3].name | string | `"{{ .Values.portals.officer.kong.rateLimitingPluginByIp }}"` |  |
| portals.officer.kong.routes[20].service.plugins[4].name | string | `"{{ .Values.kong.plugins.cors.name }}"` |  |
| portals.officer.kong.routes[20].service.port | int | `8080` |  |
| portals.officer.kong.routes[20].service.selector."app.kubernetes.io/name" | string | `"user-process-management"` |  |
| portals.officer.kong.routes[20].service.type | string | `"ClusterIP"` |  |
| portals.officer.kong.routes[21].allowedHttpMethods[0] | string | `"GET"` |  |
| portals.officer.kong.routes[21].name | string | `"process-history-service-api-runtime"` |  |
| portals.officer.kong.routes[21].path | string | `"/api/runtime"` |  |
| portals.officer.kong.routes[21].pathPrefixDisabled | bool | `true` |  |
| portals.officer.kong.routes[21].proxyPath | string | `"/api/runtime"` |  |
| portals.officer.kong.routes[21].service.create | bool | `true` |  |
| portals.officer.kong.routes[21].service.istio.serviceUpstream | string | `"true"` |  |
| portals.officer.kong.routes[21].service.plugins[0].name | string | `"{{ .Values.portals.officer.kong.responseTransformerPlugin }}"` |  |
| portals.officer.kong.routes[21].service.plugins[1].name | string | `"{{ .Values.portals.officer.kong.noPublicOidcApiPlugin }}"` |  |
| portals.officer.kong.routes[21].service.plugins[2].name | string | `"{{ .Values.portals.officer.kong.rateLimitingPluginByHeader }}"` |  |
| portals.officer.kong.routes[21].service.plugins[3].name | string | `"{{ .Values.portals.officer.kong.rateLimitingPluginByIp }}"` |  |
| portals.officer.kong.routes[21].service.plugins[4].name | string | `"{{ .Values.kong.plugins.cors.name }}"` |  |
| portals.officer.kong.routes[21].service.port | int | `8080` |  |
| portals.officer.kong.routes[21].service.selector."app.kubernetes.io/name" | string | `"user-process-management"` |  |
| portals.officer.kong.routes[21].service.type | string | `"ClusterIP"` |  |
| portals.officer.kong.routes[22].name | string | `"platform-gateway"` |  |
| portals.officer.kong.routes[22].path | string | `"/api/integration"` |  |
| portals.officer.kong.routes[22].pathPrefixDisabled | bool | `true` |  |
| portals.officer.kong.routes[22].proxyPath | string | `"/"` |  |
| portals.officer.kong.routes[22].service.create | bool | `true` |  |
| portals.officer.kong.routes[22].service.istio.serviceUpstream | string | `"true"` |  |
| portals.officer.kong.routes[22].service.plugins[0].name | string | `"{{ .Values.portals.officer.kong.responseTransformerPlugin }}"` |  |
| portals.officer.kong.routes[22].service.plugins[1].name | string | `"{{ .Values.portals.officer.kong.noPublicOidcApiPlugin }}"` |  |
| portals.officer.kong.routes[22].service.plugins[2].name | string | `"{{ .Values.portals.officer.kong.rateLimitingPluginByHeader }}"` |  |
| portals.officer.kong.routes[22].service.plugins[3].name | string | `"{{ .Values.portals.officer.kong.rateLimitingPluginByIp }}"` |  |
| portals.officer.kong.routes[22].service.plugins[4].name | string | `"{{ .Values.kong.plugins.cors.name }}"` |  |
| portals.officer.kong.routes[22].service.port | int | `8080` |  |
| portals.officer.kong.routes[22].service.selector."app.kubernetes.io/name" | string | `"platform-gateway"` |  |
| portals.officer.kong.routes[22].service.type | string | `"ClusterIP"` |  |
| portals.officer.kong.routes[23].allowedHttpMethods[0] | string | `"GET"` |  |
| portals.officer.kong.routes[23].name | string | `"excerpt-service-api"` |  |
| portals.officer.kong.routes[23].path | string | `"/api/excerpts"` |  |
| portals.officer.kong.routes[23].pathPrefixDisabled | bool | `true` |  |
| portals.officer.kong.routes[23].proxyPath | string | `"/excerpts"` |  |
| portals.officer.kong.routes[23].service.create | bool | `true` |  |
| portals.officer.kong.routes[23].service.istio.serviceUpstream | string | `"true"` |  |
| portals.officer.kong.routes[23].service.plugins[0].name | string | `"{{ .Values.portals.officer.kong.responseTransformerPlugin }}"` |  |
| portals.officer.kong.routes[23].service.plugins[1].name | string | `"{{ .Values.portals.officer.kong.noPublicOidcApiPlugin }}"` |  |
| portals.officer.kong.routes[23].service.plugins[2].name | string | `"{{ .Values.portals.officer.kong.rateLimitingPluginByHeader }}"` |  |
| portals.officer.kong.routes[23].service.plugins[3].name | string | `"{{ .Values.portals.officer.kong.rateLimitingPluginByIp }}"` |  |
| portals.officer.kong.routes[23].service.plugins[4].name | string | `"{{ .Values.kong.plugins.cors.name }}"` |  |
| portals.officer.kong.routes[23].service.port | int | `8080` |  |
| portals.officer.kong.routes[23].service.selector."app.kubernetes.io/name" | string | `"excerpt-service-api"` |  |
| portals.officer.kong.routes[23].service.type | string | `"ClusterIP"` |  |
| portals.officer.kong.routes[24].allowedHttpMethods[0] | string | `"GET"` |  |
| portals.officer.kong.routes[24].allowedHttpMethods[1] | string | `"POST"` |  |
| portals.officer.kong.routes[24].allowedHttpMethods[2] | string | `"PUT"` |  |
| portals.officer.kong.routes[24].allowedHttpMethods[3] | string | `"DELETE"` |  |
| portals.officer.kong.routes[24].name | string | `"geo-server"` |  |
| portals.officer.kong.routes[24].path | string | `"/officer/gis"` |  |
| portals.officer.kong.routes[24].pathPrefixDisabled | bool | `true` |  |
| portals.officer.kong.routes[24].proxyPath | string | `"/geoserver/ows"` |  |
| portals.officer.kong.routes[24].service.create | bool | `true` |  |
| portals.officer.kong.routes[24].service.istio.serviceUpstream | string | `"true"` |  |
| portals.officer.kong.routes[24].service.plugins[0].name | string | `"{{ .Values.portals.officer.kong.responseTransformerPlugin }}"` |  |
| portals.officer.kong.routes[24].service.plugins[1].name | string | `"{{ .Values.portals.officer.kong.noPublicOidcPlugin }}"` |  |
| portals.officer.kong.routes[24].service.plugins[2].name | string | `"{{ .Values.kong.plugins.cors.name }}"` |  |
| portals.officer.kong.routes[24].service.port | int | `8080` |  |
| portals.officer.kong.routes[24].service.selector."app.kubernetes.io/instance" | string | `"geo-server"` |  |
| portals.officer.kong.routes[24].service.selector."app.kubernetes.io/name" | string | `"geo-server"` |  |
| portals.officer.kong.routes[24].service.type | string | `"ClusterIP"` |  |
| portals.officer.kong.routes[25].allowedHttpMethods[0] | string | `"GET"` |  |
| portals.officer.kong.routes[25].name | string | `"form-schema-provider-forms"` |  |
| portals.officer.kong.routes[25].path | string | `"/api/forms"` |  |
| portals.officer.kong.routes[25].proxyPath | string | `"/api/forms"` |  |
| portals.officer.kong.routes[25].service.create | bool | `true` |  |
| portals.officer.kong.routes[25].service.istio.serviceUpstream | string | `"true"` |  |
| portals.officer.kong.routes[25].service.plugins[0].name | string | `"{{ .Values.portals.officer.kong.responseTransformerPlugin }}"` |  |
| portals.officer.kong.routes[25].service.plugins[1].name | string | `"{{ .Values.portals.officer.kong.noPublicOidcApiPlugin }}"` |  |
| portals.officer.kong.routes[25].service.plugins[2].name | string | `"{{ .Values.portals.officer.kong.rateLimitingPluginByHeader }}"` |  |
| portals.officer.kong.routes[25].service.plugins[3].name | string | `"{{ .Values.portals.officer.kong.rateLimitingPluginByIp }}"` |  |
| portals.officer.kong.routes[25].service.plugins[4].name | string | `"{{ .Values.kong.plugins.cors.name }}"` |  |
| portals.officer.kong.routes[25].service.port | int | `8080` |  |
| portals.officer.kong.routes[25].service.selector."app.kubernetes.io/name" | string | `"form-schema-provider"` |  |
| portals.officer.kong.routes[25].service.type | string | `"ClusterIP"` |  |
| portals.officer.kong.routes[26].allowedHttpMethods[0] | string | `"GET"` |  |
| portals.officer.kong.routes[26].name | string | `"form-schema-provider-cards"` |  |
| portals.officer.kong.routes[26].path | string | `"/api/cards"` |  |
| portals.officer.kong.routes[26].proxyPath | string | `"/api/cards"` |  |
| portals.officer.kong.routes[26].service.create | bool | `true` |  |
| portals.officer.kong.routes[26].service.istio.serviceUpstream | string | `"true"` |  |
| portals.officer.kong.routes[26].service.plugins[0].name | string | `"{{ .Values.portals.officer.kong.responseTransformerPlugin }}"` |  |
| portals.officer.kong.routes[26].service.plugins[1].name | string | `"{{ .Values.portals.officer.kong.noPublicOidcApiPlugin }}"` |  |
| portals.officer.kong.routes[26].service.plugins[2].name | string | `"{{ .Values.portals.officer.kong.rateLimitingPluginByHeader }}"` |  |
| portals.officer.kong.routes[26].service.plugins[3].name | string | `"{{ .Values.portals.officer.kong.rateLimitingPluginByIp }}"` |  |
| portals.officer.kong.routes[26].service.plugins[4].name | string | `"{{ .Values.kong.plugins.cors.name }}"` |  |
| portals.officer.kong.routes[26].service.port | int | `8080` |  |
| portals.officer.kong.routes[26].service.selector."app.kubernetes.io/name" | string | `"form-schema-provider"` |  |
| portals.officer.kong.routes[26].service.type | string | `"ClusterIP"` |  |
| portals.officer.kong.routes[27].allowedHttpMethods[0] | string | `"GET"` |  |
| portals.officer.kong.routes[27].allowedHttpMethods[1] | string | `"POST"` |  |
| portals.officer.kong.routes[27].name | string | `"ddm-notification-service"` |  |
| portals.officer.kong.routes[27].path | string | `"/api/notifications/inbox"` |  |
| portals.officer.kong.routes[27].pathPrefixDisabled | bool | `true` |  |
| portals.officer.kong.routes[27].proxyPath | string | `"/api/notifications/inbox"` |  |
| portals.officer.kong.routes[27].service.create | bool | `true` |  |
| portals.officer.kong.routes[27].service.istio.serviceUpstream | string | `"true"` |  |
| portals.officer.kong.routes[27].service.plugins[0].name | string | `"{{ .Values.portals.officer.kong.responseTransformerPlugin }}"` |  |
| portals.officer.kong.routes[27].service.plugins[1].name | string | `"{{ .Values.portals.officer.kong.noPublicOidcApiPlugin }}"` |  |
| portals.officer.kong.routes[27].service.plugins[2].name | string | `"{{ .Values.portals.officer.kong.rateLimitingPluginByHeader }}"` |  |
| portals.officer.kong.routes[27].service.plugins[3].name | string | `"{{ .Values.portals.officer.kong.rateLimitingPluginByIp }}"` |  |
| portals.officer.kong.routes[27].service.plugins[4].name | string | `"{{ .Values.kong.plugins.cors.name }}"` |  |
| portals.officer.kong.routes[27].service.port | int | `8080` |  |
| portals.officer.kong.routes[27].service.selector."app.kubernetes.io/name" | string | `"ddm-notification-service"` |  |
| portals.officer.kong.routes[27].service.type | string | `"ClusterIP"` |  |
| portals.officer.kong.routes[2].name | string | `"home"` |  |
| portals.officer.kong.routes[2].path | string | `"/home"` |  |
| portals.officer.kong.routes[2].service.create | bool | `true` |  |
| portals.officer.kong.routes[2].service.istio.serviceUpstream | string | `"true"` |  |
| portals.officer.kong.routes[2].service.plugins[0].name | string | `"{{ .Values.portals.officer.kong.responseTransformerPlugin }}"` |  |
| portals.officer.kong.routes[2].service.plugins[1].name | string | `"{{ .Values.kong.plugins.cors.name }}"` |  |
| portals.officer.kong.routes[2].service.plugins[2].additionalParameters.enable_authorization | bool | `false` |  |
| portals.officer.kong.routes[2].service.plugins[2].additionalParameters.issuers_allowed[0] | string | `"{{ template \"keycloak.modifiedUrl\" (dict \"root\" $ \"portal\" .Values.portals.officer) }}/auth/realms/{{ template \"keycloak.realm\" (dict \"root\" $ \"portal\" .Values.portals.officer) }}"` |  |
| portals.officer.kong.routes[2].service.plugins[2].additionalParameters.realm_roles_required[0] | string | `"{{ .Values.portals.officer.keycloak.realm }}"` |  |
| portals.officer.kong.routes[2].service.plugins[2].additionalParameters.session_opts | string | `"{\"cookie\":{\"samesite\":\"Lax\",\"secure\":true},\"storage\":\"sentinel\", \"sentinel\":{\"sentinel_master_name\":\"mymaster\", \"sentinel_db\":\"sessions\", \"sentinel_host\":\"{{- template \"sentinel.host\" $ -}}\", \"sentinel_port\":\"{{- template \"sentinel.port\" $ -}}\",\"uselocking\":false, \"connect_timeout\":250}}"` |  |
| portals.officer.kong.routes[2].service.plugins[2].additionalParameters.unauth_action | string | `"redirect"` |  |
| portals.officer.kong.routes[2].service.plugins[2].create | bool | `true` |  |
| portals.officer.kong.routes[2].service.plugins[2].plugin | string | `"oidc"` |  |
| portals.officer.kong.routes[2].service.port | int | `8080` |  |
| portals.officer.kong.routes[2].service.protocol | string | `"http"` |  |
| portals.officer.kong.routes[2].service.selector | string | `"{{- include \"common-web-app.selectorLabels\" . | nindent 4 }}"` |  |
| portals.officer.kong.routes[2].service.type | string | `"ClusterIP"` |  |
| portals.officer.kong.routes[3].name | string | `"notification-list"` |  |
| portals.officer.kong.routes[3].path | string | `"/notification-list"` |  |
| portals.officer.kong.routes[3].service.create | bool | `true` |  |
| portals.officer.kong.routes[3].service.istio.serviceUpstream | string | `"true"` |  |
| portals.officer.kong.routes[3].service.plugins[0].name | string | `"{{ .Values.portals.officer.kong.responseTransformerPlugin }}"` |  |
| portals.officer.kong.routes[3].service.plugins[1].name | string | `"{{ .Values.kong.plugins.cors.name }}"` |  |
| portals.officer.kong.routes[3].service.plugins[2].additionalParameters.enable_authorization | bool | `false` |  |
| portals.officer.kong.routes[3].service.plugins[2].additionalParameters.issuers_allowed[0] | string | `"{{ template \"keycloak.modifiedUrl\" (dict \"root\" $ \"portal\" .Values.portals.officer) }}/auth/realms/{{ template \"keycloak.realm\" (dict \"root\" $ \"portal\" .Values.portals.officer) }}"` |  |
| portals.officer.kong.routes[3].service.plugins[2].additionalParameters.realm_roles_required[0] | string | `"{{ .Values.portals.officer.keycloak.realm }}"` |  |
| portals.officer.kong.routes[3].service.plugins[2].additionalParameters.session_opts | string | `"{\"cookie\":{\"samesite\":\"Lax\",\"secure\":true},\"storage\":\"sentinel\", \"sentinel\":{\"sentinel_master_name\":\"mymaster\", \"sentinel_db\":\"sessions\", \"sentinel_host\":\"{{- template \"sentinel.host\" $ -}}\", \"sentinel_port\":\"{{- template \"sentinel.port\" $ -}}\",\"uselocking\":false, \"connect_timeout\":250}}"` |  |
| portals.officer.kong.routes[3].service.plugins[2].additionalParameters.unauth_action | string | `"redirect"` |  |
| portals.officer.kong.routes[3].service.plugins[2].create | bool | `true` |  |
| portals.officer.kong.routes[3].service.plugins[2].plugin | string | `"oidc"` |  |
| portals.officer.kong.routes[3].service.port | int | `8080` |  |
| portals.officer.kong.routes[3].service.protocol | string | `"http"` |  |
| portals.officer.kong.routes[3].service.selector | string | `"{{- include \"common-web-app.selectorLabels\" . | nindent 4 }}"` |  |
| portals.officer.kong.routes[3].service.type | string | `"ClusterIP"` |  |
| portals.officer.kong.routes[4].name | string | `"process-list"` |  |
| portals.officer.kong.routes[4].path | string | `"/process-list"` |  |
| portals.officer.kong.routes[4].service.create | bool | `true` |  |
| portals.officer.kong.routes[4].service.istio.serviceUpstream | string | `"true"` |  |
| portals.officer.kong.routes[4].service.plugins[0].name | string | `"{{ .Values.portals.officer.kong.responseTransformerPlugin }}"` |  |
| portals.officer.kong.routes[4].service.plugins[1].name | string | `"{{ .Values.kong.plugins.cors.name }}"` |  |
| portals.officer.kong.routes[4].service.plugins[2].additionalParameters.enable_authorization | bool | `false` |  |
| portals.officer.kong.routes[4].service.plugins[2].additionalParameters.issuers_allowed[0] | string | `"{{ template \"keycloak.modifiedUrl\" (dict \"root\" $ \"portal\" .Values.portals.officer) }}/auth/realms/{{ template \"keycloak.realm\" (dict \"root\" $ \"portal\" .Values.portals.officer) }}"` |  |
| portals.officer.kong.routes[4].service.plugins[2].additionalParameters.realm_roles_required[0] | string | `"{{ .Values.portals.officer.keycloak.realm }}"` |  |
| portals.officer.kong.routes[4].service.plugins[2].additionalParameters.session_opts | string | `"{\"cookie\":{\"samesite\":\"Lax\",\"secure\":true},\"storage\":\"sentinel\", \"sentinel\":{\"sentinel_master_name\":\"mymaster\", \"sentinel_db\":\"sessions\", \"sentinel_host\":\"{{- template \"sentinel.host\" $ -}}\", \"sentinel_port\":\"{{- template \"sentinel.port\" $ -}}\",\"uselocking\":false, \"connect_timeout\":250}}"` |  |
| portals.officer.kong.routes[4].service.plugins[2].additionalParameters.unauth_action | string | `"redirect"` |  |
| portals.officer.kong.routes[4].service.plugins[2].create | bool | `true` |  |
| portals.officer.kong.routes[4].service.plugins[2].plugin | string | `"oidc"` |  |
| portals.officer.kong.routes[4].service.port | int | `8080` |  |
| portals.officer.kong.routes[4].service.protocol | string | `"http"` |  |
| portals.officer.kong.routes[4].service.selector | string | `"{{- include \"common-web-app.selectorLabels\" . | nindent 4 }}"` |  |
| portals.officer.kong.routes[4].service.type | string | `"ClusterIP"` |  |
| portals.officer.kong.routes[5].name | string | `"process-instance-list"` |  |
| portals.officer.kong.routes[5].path | string | `"/process-instance-list"` |  |
| portals.officer.kong.routes[5].service.create | bool | `true` |  |
| portals.officer.kong.routes[5].service.istio.serviceUpstream | string | `"true"` |  |
| portals.officer.kong.routes[5].service.plugins[0].name | string | `"{{ .Values.portals.officer.kong.responseTransformerPlugin }}"` |  |
| portals.officer.kong.routes[5].service.plugins[1].name | string | `"{{ .Values.kong.plugins.cors.name }}"` |  |
| portals.officer.kong.routes[5].service.plugins[2].additionalParameters.enable_authorization | bool | `false` |  |
| portals.officer.kong.routes[5].service.plugins[2].additionalParameters.issuers_allowed[0] | string | `"{{ template \"keycloak.modifiedUrl\" (dict \"root\" $ \"portal\" .Values.portals.officer) }}/auth/realms/{{ template \"keycloak.realm\" (dict \"root\" $ \"portal\" .Values.portals.officer) }}"` |  |
| portals.officer.kong.routes[5].service.plugins[2].additionalParameters.realm_roles_required[0] | string | `"{{ .Values.portals.officer.keycloak.realm }}"` |  |
| portals.officer.kong.routes[5].service.plugins[2].additionalParameters.session_opts | string | `"{\"cookie\":{\"samesite\":\"Lax\",\"secure\":true},\"storage\":\"sentinel\", \"sentinel\":{\"sentinel_master_name\":\"mymaster\", \"sentinel_db\":\"sessions\", \"sentinel_host\":\"{{- template \"sentinel.host\" $ -}}\", \"sentinel_port\":\"{{- template \"sentinel.port\" $ -}}\",\"uselocking\":false, \"connect_timeout\":250}}"` |  |
| portals.officer.kong.routes[5].service.plugins[2].additionalParameters.unauth_action | string | `"redirect"` |  |
| portals.officer.kong.routes[5].service.plugins[2].create | bool | `true` |  |
| portals.officer.kong.routes[5].service.plugins[2].plugin | string | `"oidc"` |  |
| portals.officer.kong.routes[5].service.port | int | `8080` |  |
| portals.officer.kong.routes[5].service.protocol | string | `"http"` |  |
| portals.officer.kong.routes[5].service.selector | string | `"{{- include \"common-web-app.selectorLabels\" . | nindent 4 }}"` |  |
| portals.officer.kong.routes[5].service.type | string | `"ClusterIP"` |  |
| portals.officer.kong.routes[6].name | string | `"user-tasks-list"` |  |
| portals.officer.kong.routes[6].path | string | `"/user-tasks-list"` |  |
| portals.officer.kong.routes[6].service.create | bool | `true` |  |
| portals.officer.kong.routes[6].service.istio.serviceUpstream | string | `"true"` |  |
| portals.officer.kong.routes[6].service.plugins[0].name | string | `"{{ .Values.portals.officer.kong.responseTransformerPlugin }}"` |  |
| portals.officer.kong.routes[6].service.plugins[1].name | string | `"{{ .Values.kong.plugins.cors.name }}"` |  |
| portals.officer.kong.routes[6].service.plugins[2].additionalParameters.enable_authorization | bool | `false` |  |
| portals.officer.kong.routes[6].service.plugins[2].additionalParameters.issuers_allowed[0] | string | `"{{ template \"keycloak.modifiedUrl\" (dict \"root\" $ \"portal\" .Values.portals.officer) }}/auth/realms/{{ template \"keycloak.realm\" (dict \"root\" $ \"portal\" .Values.portals.officer) }}"` |  |
| portals.officer.kong.routes[6].service.plugins[2].additionalParameters.realm_roles_required[0] | string | `"{{ .Values.portals.officer.keycloak.realm }}"` |  |
| portals.officer.kong.routes[6].service.plugins[2].additionalParameters.session_opts | string | `"{\"cookie\":{\"samesite\":\"Lax\",\"secure\":true},\"storage\":\"sentinel\", \"sentinel\":{\"sentinel_master_name\":\"mymaster\", \"sentinel_db\":\"sessions\", \"sentinel_host\":\"{{- template \"sentinel.host\" $ -}}\", \"sentinel_port\":\"{{- template \"sentinel.port\" $ -}}\",\"uselocking\":false, \"connect_timeout\":250}}"` |  |
| portals.officer.kong.routes[6].service.plugins[2].additionalParameters.unauth_action | string | `"redirect"` |  |
| portals.officer.kong.routes[6].service.plugins[2].create | bool | `true` |  |
| portals.officer.kong.routes[6].service.plugins[2].plugin | string | `"oidc"` |  |
| portals.officer.kong.routes[6].service.port | int | `8080` |  |
| portals.officer.kong.routes[6].service.protocol | string | `"http"` |  |
| portals.officer.kong.routes[6].service.selector | string | `"{{- include \"common-web-app.selectorLabels\" . | nindent 4 }}"` |  |
| portals.officer.kong.routes[6].service.type | string | `"ClusterIP"` |  |
| portals.officer.kong.routes[7].name | string | `"reports-list"` |  |
| portals.officer.kong.routes[7].path | string | `"/reports-list"` |  |
| portals.officer.kong.routes[7].service.create | bool | `true` |  |
| portals.officer.kong.routes[7].service.istio.serviceUpstream | string | `"true"` |  |
| portals.officer.kong.routes[7].service.plugins[0].name | string | `"{{ .Values.portals.officer.kong.responseTransformerPlugin }}"` |  |
| portals.officer.kong.routes[7].service.plugins[1].name | string | `"{{ .Values.kong.plugins.cors.name }}"` |  |
| portals.officer.kong.routes[7].service.plugins[2].additionalParameters.enable_authorization | bool | `false` |  |
| portals.officer.kong.routes[7].service.plugins[2].additionalParameters.issuers_allowed[0] | string | `"{{ template \"keycloak.modifiedUrl\" (dict \"root\" $ \"portal\" .Values.portals.officer) }}/auth/realms/{{ template \"keycloak.realm\" (dict \"root\" $ \"portal\" .Values.portals.officer) }}"` |  |
| portals.officer.kong.routes[7].service.plugins[2].additionalParameters.realm_roles_required[0] | string | `"{{ .Values.portals.officer.keycloak.realm }}"` |  |
| portals.officer.kong.routes[7].service.plugins[2].additionalParameters.session_opts | string | `"{\"cookie\":{\"samesite\":\"Lax\",\"secure\":true},\"storage\":\"sentinel\", \"sentinel\":{\"sentinel_master_name\":\"mymaster\", \"sentinel_db\":\"sessions\", \"sentinel_host\":\"{{- template \"sentinel.host\" $ -}}\", \"sentinel_port\":\"{{- template \"sentinel.port\" $ -}}\",\"uselocking\":false, \"connect_timeout\":250}}"` |  |
| portals.officer.kong.routes[7].service.plugins[2].additionalParameters.unauth_action | string | `"redirect"` |  |
| portals.officer.kong.routes[7].service.plugins[2].create | bool | `true` |  |
| portals.officer.kong.routes[7].service.plugins[2].plugin | string | `"oidc"` |  |
| portals.officer.kong.routes[7].service.port | int | `8080` |  |
| portals.officer.kong.routes[7].service.protocol | string | `"http"` |  |
| portals.officer.kong.routes[7].service.selector | string | `"{{- include \"common-web-app.selectorLabels\" . | nindent 4 }}"` |  |
| portals.officer.kong.routes[7].service.type | string | `"ClusterIP"` |  |
| portals.officer.kong.routes[8].name | string | `"dashboards"` |  |
| portals.officer.kong.routes[8].path | string | `"/dashboards"` |  |
| portals.officer.kong.routes[8].service.create | bool | `true` |  |
| portals.officer.kong.routes[8].service.istio.serviceUpstream | string | `"true"` |  |
| portals.officer.kong.routes[8].service.plugins[0].name | string | `"{{ .Values.portals.officer.kong.responseTransformerPlugin }}"` |  |
| portals.officer.kong.routes[8].service.plugins[1].name | string | `"{{ .Values.kong.plugins.cors.name }}"` |  |
| portals.officer.kong.routes[8].service.plugins[2].additionalParameters.enable_authorization | bool | `false` |  |
| portals.officer.kong.routes[8].service.plugins[2].additionalParameters.issuers_allowed[0] | string | `"{{ template \"keycloak.modifiedUrl\" (dict \"root\" $ \"portal\" .Values.portals.officer) }}/auth/realms/{{ template \"keycloak.realm\" (dict \"root\" $ \"portal\" .Values.portals.officer) }}"` |  |
| portals.officer.kong.routes[8].service.plugins[2].additionalParameters.realm_roles_required[0] | string | `"{{ .Values.portals.officer.keycloak.realm }}"` |  |
| portals.officer.kong.routes[8].service.plugins[2].additionalParameters.session_opts | string | `"{\"cookie\":{\"samesite\":\"Lax\",\"secure\":true},\"storage\":\"sentinel\", \"sentinel\":{\"sentinel_master_name\":\"mymaster\", \"sentinel_db\":\"sessions\", \"sentinel_host\":\"{{- template \"sentinel.host\" $ -}}\", \"sentinel_port\":\"{{- template \"sentinel.port\" $ -}}\",\"uselocking\":false, \"connect_timeout\":250}}"` |  |
| portals.officer.kong.routes[8].service.plugins[2].additionalParameters.unauth_action | string | `"redirect"` |  |
| portals.officer.kong.routes[8].service.plugins[2].create | bool | `true` |  |
| portals.officer.kong.routes[8].service.plugins[2].plugin | string | `"oidc"` |  |
| portals.officer.kong.routes[8].service.port | int | `8080` |  |
| portals.officer.kong.routes[8].service.protocol | string | `"http"` |  |
| portals.officer.kong.routes[8].service.selector | string | `"{{- include \"common-web-app.selectorLabels\" . | nindent 4 }}"` |  |
| portals.officer.kong.routes[8].service.type | string | `"ClusterIP"` |  |
| portals.officer.kong.routes[9].name | string | `"dashboards-api"` |  |
| portals.officer.kong.routes[9].path | string | `"/api/dashboards"` |  |
| portals.officer.kong.routes[9].proxyPath | string | `"/dashboards"` |  |
| portals.officer.kong.routes[9].service.create | bool | `true` |  |
| portals.officer.kong.routes[9].service.istio.serviceUpstream | string | `"true"` |  |
| portals.officer.kong.routes[9].service.plugins[0].name | string | `"{{ .Values.portals.officer.kong.responseTransformerPlugin }}"` |  |
| portals.officer.kong.routes[9].service.plugins[1].name | string | `"{{ .Values.portals.officer.kong.noPublicOidcApiPlugin }}"` |  |
| portals.officer.kong.routes[9].service.plugins[2].name | string | `"{{ .Values.portals.officer.kong.rateLimitingPluginByHeader }}"` |  |
| portals.officer.kong.routes[9].service.plugins[3].name | string | `"{{ .Values.portals.officer.kong.rateLimitingPluginByIp }}"` |  |
| portals.officer.kong.routes[9].service.plugins[4].name | string | `"{{ .Values.kong.plugins.cors.name }}"` |  |
| portals.officer.kong.routes[9].service.port | int | `8080` |  |
| portals.officer.kong.routes[9].service.selector."platform.epam.com/dashboards-api" | string | `"true"` |  |
| portals.officer.kong.routes[9].service.type | string | `"ClusterIP"` |  |
| portals.officer.kong.staticOidcPlugin | string | `"officer-portal-static-oidc"` |  |
| portals.officer.name | string | `"officer"` |  |
| portals.officer.nginx.configName | string | `"officer-portal-nginx-config"` |  |
| portals.officer.nginx.disableAccessLog | bool | `false` |  |
| portals.officer.nginx.logLevel | string | `"error"` |  |
| portals.officer.path | string | `"/officer"` |  |
| redash.url | string | `""` |  |
| registryRestApi.basePath | string | `"/"` |  |
| replicas | int | `1` |  |
| schedulerName | string | `"default-scheduler"` |  |
| secrets | list | `[]` |  |
| sentinel.host | string | `"sentinel"` |  |
| sentinel.port | int | `26379` |  |
| serviceAccount.create | bool | `true` |  |
| tekton-dashboard.dashboard.enabled | bool | `true` |  |
| terminationGracePeriodSeconds | int | `30` |  |
| vcs.url | string | `""` |  |