{
  deployment: {
    // Transforms each element using the function f.
    mapEnv(f): { deployment+: { env: std.map(f, super.env) } },
    // Annotations for the Gitea deployment to be created
    withAnnotations(annotations): { deployment+: { annotations: annotations } },
    // Annotations for the Gitea deployment to be created
    //
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { deployment+: { annotations+: annotations } },
    // Additional environment variables to pass to containers
    withEnv(env): { deployment+: { env: if std.isArray(v=env) then env else [env] } },
    // Additional environment variables to pass to containers
    //
    // **Note:** This function appends passed data to existing values
    withEnvMixin(env): { deployment+: { env+: if std.isArray(v=env) then env else [env] } },
    // Labels for the deployment
    withLabels(labels): { deployment+: { labels: labels } },
    // Labels for the deployment
    //
    // **Note:** This function merges passed data with existing values
    withLabelsMixin(labels): { deployment+: { labels+: labels } },
    // How long to wait until forcefully kill the pod
    //
    // Default: `60`
    withTerminationGracePeriodSeconds(terminationGracePeriodSeconds): { deployment+: { terminationGracePeriodSeconds: terminationGracePeriodSeconds } },
  },
  gatewayAPI: {
    core: {
      backendTLSPolicy: {
        // Transforms each element using the function f.
        mapTargetRefs(f): { gatewayAPI+: { core+: { backendTLSPolicy+: { targetRefs: std.map(f, super.targetRefs) } } } },
        // Annotations applied to the BackendTLSPolicy
        withAnnotations(annotations): { gatewayAPI+: { core+: { backendTLSPolicy+: { annotations: annotations } } } },
        // Annotations applied to the BackendTLSPolicy
        //
        // **Note:** This function merges passed data with existing values
        withAnnotationsMixin(annotations): { gatewayAPI+: { core+: { backendTLSPolicy+: { annotations+: annotations } } } },
        // Render a BackendTLSPolicy resource for encrypted backend traffic
        //
        // Default: `false`
        withEnabled(enabled): { gatewayAPI+: { core+: { backendTLSPolicy+: { enabled: enabled } } } },
        // Additional labels applied to the BackendTLSPolicy
        withLabels(labels): { gatewayAPI+: { core+: { backendTLSPolicy+: { labels: labels } } } },
        // Additional labels applied to the BackendTLSPolicy
        //
        // **Note:** This function merges passed data with existing values
        withLabelsMixin(labels): { gatewayAPI+: { core+: { backendTLSPolicy+: { labels+: labels } } } },
        // Target references for the BackendTLSPolicy. Defaults to the HTTP service.
        withTargetRefs(targetRefs): { gatewayAPI+: { core+: { backendTLSPolicy+: { targetRefs: if std.isArray(v=targetRefs) then targetRefs else [targetRefs] } } } },
        // Target references for the BackendTLSPolicy. Defaults to the HTTP service.
        //
        // **Note:** This function appends passed data to existing values
        withTargetRefsMixin(targetRefs): { gatewayAPI+: { core+: { backendTLSPolicy+: { targetRefs+: if std.isArray(v=targetRefs) then targetRefs else [targetRefs] } } } },
        // Validation configuration (required when enabled). See `docs/gateway-api.md`.
        withValidation(validation): { gatewayAPI+: { core+: { backendTLSPolicy+: { validation: validation } } } },
        // Validation configuration (required when enabled). See `docs/gateway-api.md`.
        //
        // **Note:** This function merges passed data with existing values
        withValidationMixin(validation): { gatewayAPI+: { core+: { backendTLSPolicy+: { validation+: validation } } } },
      },
      httpRoute: {
        // Transforms each element using the function f.
        mapHostnames(f): { gatewayAPI+: { core+: { httpRoute+: { hostnames: std.map(f, super.hostnames) } } } },
        // Transforms each element using the function f.
        mapParentRefs(f): { gatewayAPI+: { core+: { httpRoute+: { parentRefs: std.map(f, super.parentRefs) } } } },
        // Transforms each element using the function f.
        mapRules(f): { gatewayAPI+: { core+: { httpRoute+: { rules: std.map(f, super.rules) } } } },
        // Annotations applied to the HTTPRoute
        withAnnotations(annotations): { gatewayAPI+: { core+: { httpRoute+: { annotations: annotations } } } },
        // Annotations applied to the HTTPRoute
        //
        // **Note:** This function merges passed data with existing values
        withAnnotationsMixin(annotations): { gatewayAPI+: { core+: { httpRoute+: { annotations+: annotations } } } },
        // Render an HTTPRoute resource
        //
        // Default: `false`
        withEnabled(enabled): { gatewayAPI+: { core+: { httpRoute+: { enabled: enabled } } } },
        // List of hostnames for the HTTPRoute.
        withHostnames(hostnames): { gatewayAPI+: { core+: { httpRoute+: { hostnames: if std.isArray(v=hostnames) then hostnames else [hostnames] } } } },
        // List of hostnames for the HTTPRoute.
        //
        // **Note:** This function appends passed data to existing values
        withHostnamesMixin(hostnames): { gatewayAPI+: { core+: { httpRoute+: { hostnames+: if std.isArray(v=hostnames) then hostnames else [hostnames] } } } },
        // Additional labels applied to the HTTPRoute
        withLabels(labels): { gatewayAPI+: { core+: { httpRoute+: { labels: labels } } } },
        // Additional labels applied to the HTTPRoute
        //
        // **Note:** This function merges passed data with existing values
        withLabelsMixin(labels): { gatewayAPI+: { core+: { httpRoute+: { labels+: labels } } } },
        // Parent gateway references (required when enabled).
        withParentRefs(parentRefs): { gatewayAPI+: { core+: { httpRoute+: { parentRefs: if std.isArray(v=parentRefs) then parentRefs else [parentRefs] } } } },
        // Parent gateway references (required when enabled).
        //
        // **Note:** This function appends passed data to existing values
        withParentRefsMixin(parentRefs): { gatewayAPI+: { core+: { httpRoute+: { parentRefs+: if std.isArray(v=parentRefs) then parentRefs else [parentRefs] } } } },
        // Custom routing rules. Defaults to a PathPrefix `/` rule targeting the HTTP service.
        withRules(rules): { gatewayAPI+: { core+: { httpRoute+: { rules: if std.isArray(v=rules) then rules else [rules] } } } },
        // Custom routing rules. Defaults to a PathPrefix `/` rule targeting the HTTP service.
        //
        // **Note:** This function appends passed data to existing values
        withRulesMixin(rules): { gatewayAPI+: { core+: { httpRoute+: { rules+: if std.isArray(v=rules) then rules else [rules] } } } },
        // When true, treat the upstream Gateway as terminating TLS so `ROOT_URL` uses `https`.
        //
        // Default: `false`
        withTls(tls): { gatewayAPI+: { core+: { httpRoute+: { tls: tls } } } },
      },
      tcpRoute: {
        // Transforms each element using the function f.
        mapParentRefs(f): { gatewayAPI+: { core+: { tcpRoute+: { parentRefs: std.map(f, super.parentRefs) } } } },
        // Transforms each element using the function f.
        mapRules(f): { gatewayAPI+: { core+: { tcpRoute+: { rules: std.map(f, super.rules) } } } },
        // Annotations applied to the TCPRoute
        withAnnotations(annotations): { gatewayAPI+: { core+: { tcpRoute+: { annotations: annotations } } } },
        // Annotations applied to the TCPRoute
        //
        // **Note:** This function merges passed data with existing values
        withAnnotationsMixin(annotations): { gatewayAPI+: { core+: { tcpRoute+: { annotations+: annotations } } } },
        // Render a TCPRoute resource (typically for SSH)
        //
        // Default: `false`
        withEnabled(enabled): { gatewayAPI+: { core+: { tcpRoute+: { enabled: enabled } } } },
        // Additional labels applied to the TCPRoute
        withLabels(labels): { gatewayAPI+: { core+: { tcpRoute+: { labels: labels } } } },
        // Additional labels applied to the TCPRoute
        //
        // **Note:** This function merges passed data with existing values
        withLabelsMixin(labels): { gatewayAPI+: { core+: { tcpRoute+: { labels+: labels } } } },
        // Parent gateway references (required when enabled).
        withParentRefs(parentRefs): { gatewayAPI+: { core+: { tcpRoute+: { parentRefs: if std.isArray(v=parentRefs) then parentRefs else [parentRefs] } } } },
        // Parent gateway references (required when enabled).
        //
        // **Note:** This function appends passed data to existing values
        withParentRefsMixin(parentRefs): { gatewayAPI+: { core+: { tcpRoute+: { parentRefs+: if std.isArray(v=parentRefs) then parentRefs else [parentRefs] } } } },
        // Custom routing rules. Defaults to a rule targeting the SSH service.
        withRules(rules): { gatewayAPI+: { core+: { tcpRoute+: { rules: if std.isArray(v=rules) then rules else [rules] } } } },
        // Custom routing rules. Defaults to a rule targeting the SSH service.
        //
        // **Note:** This function appends passed data to existing values
        withRulesMixin(rules): { gatewayAPI+: { core+: { tcpRoute+: { rules+: if std.isArray(v=rules) then rules else [rules] } } } },
      },
      withBackendTLSPolicy(backendTLSPolicy): { gatewayAPI+: { core+: { backendTLSPolicy: backendTLSPolicy } } },
      // **Note:** This function merges passed data with existing values
      withBackendTLSPolicyMixin(backendTLSPolicy): { gatewayAPI+: { core+: { backendTLSPolicy+: backendTLSPolicy } } },
      withHttpRoute(httpRoute): { gatewayAPI+: { core+: { httpRoute: httpRoute } } },
      // **Note:** This function merges passed data with existing values
      withHttpRouteMixin(httpRoute): { gatewayAPI+: { core+: { httpRoute+: httpRoute } } },
      withTcpRoute(tcpRoute): { gatewayAPI+: { core+: { tcpRoute: tcpRoute } } },
      // **Note:** This function merges passed data with existing values
      withTcpRouteMixin(tcpRoute): { gatewayAPI+: { core+: { tcpRoute+: tcpRoute } } },
    },
    nginx: {
      clientSettingsPolicies: {
        // Annotations applied to the ClientSettingsPolicy
        withAnnotations(annotations): { gatewayAPI+: { nginx+: { clientSettingsPolicies+: { annotations: annotations } } } },
        // Annotations applied to the ClientSettingsPolicy
        //
        // **Note:** This function merges passed data with existing values
        withAnnotationsMixin(annotations): { gatewayAPI+: { nginx+: { clientSettingsPolicies+: { annotations+: annotations } } } },
        // Client body settings (required when enabled), e.g. `maxSize`. See `docs/gateway-api.md`.
        withBody(body): { gatewayAPI+: { nginx+: { clientSettingsPolicies+: { body: body } } } },
        // Client body settings (required when enabled), e.g. `maxSize`. See `docs/gateway-api.md`.
        //
        // **Note:** This function merges passed data with existing values
        withBodyMixin(body): { gatewayAPI+: { nginx+: { clientSettingsPolicies+: { body+: body } } } },
        // Render a ClientSettingsPolicy (NGINX Gateway Fabric) to raise the client request body limit
        //
        // Default: `false`
        withEnabled(enabled): { gatewayAPI+: { nginx+: { clientSettingsPolicies+: { enabled: enabled } } } },
        // Additional labels applied to the ClientSettingsPolicy
        withLabels(labels): { gatewayAPI+: { nginx+: { clientSettingsPolicies+: { labels: labels } } } },
        // Additional labels applied to the ClientSettingsPolicy
        //
        // **Note:** This function merges passed data with existing values
        withLabelsMixin(labels): { gatewayAPI+: { nginx+: { clientSettingsPolicies+: { labels+: labels } } } },
        // Target reference for the ClientSettingsPolicy. Defaults to the chart's HTTPRoute.
        withTargetRef(targetRef): { gatewayAPI+: { nginx+: { clientSettingsPolicies+: { targetRef: targetRef } } } },
        // Target reference for the ClientSettingsPolicy. Defaults to the chart's HTTPRoute.
        //
        // **Note:** This function merges passed data with existing values
        withTargetRefMixin(targetRef): { gatewayAPI+: { nginx+: { clientSettingsPolicies+: { targetRef+: targetRef } } } },
      },
      withClientSettingsPolicies(clientSettingsPolicies): { gatewayAPI+: { nginx+: { clientSettingsPolicies: clientSettingsPolicies } } },
      // **Note:** This function merges passed data with existing values
      withClientSettingsPoliciesMixin(clientSettingsPolicies): { gatewayAPI+: { nginx+: { clientSettingsPolicies+: clientSettingsPolicies } } },
    },
    withCore(core): { gatewayAPI+: { core: core } },
    // **Note:** This function merges passed data with existing values
    withCoreMixin(core): { gatewayAPI+: { core+: core } },
    // Enable deployment of Gateway API resources
    //
    // Default: `false`
    withEnabled(enabled): { gatewayAPI+: { enabled: enabled } },
    withNginx(nginx): { gatewayAPI+: { nginx: nginx } },
    // **Note:** This function merges passed data with existing values
    withNginxMixin(nginx): { gatewayAPI+: { nginx+: nginx } },
  },
  gitea: {
    admin: {
      // Email for the Gitea admin user
      //
      // Default: `"gitea@local.domain"`
      withEmail(email): { gitea+: { admin+: { email: email } } },
      // Use an existing secret to store admin user credentials
      withExistingSecret(existingSecret): { gitea+: { admin+: { existingSecret: existingSecret } } },
      // Password for the Gitea admin user
      //
      // Default: `"r8sA8CPHD9!bt6d"`
      withPassword(password): { gitea+: { admin+: { password: password } } },
      // Mode for how to set/update the admin user password. Options are: initialOnlyNoReset, initialOnlyRequireReset, and keepUpdated
      //
      // Default: `"keepUpdated"`
      withPasswordMode(passwordMode): { gitea+: { admin+: { passwordMode: passwordMode } } },
      // Username for the Gitea admin user
      //
      // Default: `"gitea_admin"`
      withUsername(username): { gitea+: { admin+: { username: username } } },
    },
    config: {
      server: {
        // SSH port for rootless Gitea image
        //
        // Default: `2222`
        withSshLISTENPORT(sshLISTENPORT): { gitea+: { config+: { server+: { SSH_LISTEN_PORT: sshLISTENPORT } } } },
        // SSH port for rootlful Gitea image
        //
        // Default: `22`
        withSshPORT(sshPORT): { gitea+: { config+: { server+: { SSH_PORT: sshPORT } } } },
      },
      withServer(server): { gitea+: { config+: { server: server } } },
      // **Note:** This function merges passed data with existing values
      withServerMixin(server): { gitea+: { config+: { server+: server } } },
    },
    livenessProbe: {
      tcpSocket: {
        // Port to probe for liveness
        //
        // Default: `"http"`
        withPort(port): { gitea+: { livenessProbe+: { tcpSocket+: { port: port } } } },
      },
      // Enable liveness probe
      //
      // Default: `true`
      withEnabled(enabled): { gitea+: { livenessProbe+: { enabled: enabled } } },
      // Failure threshold for liveness probe
      //
      // Default: `10`
      withFailureThreshold(failureThreshold): { gitea+: { livenessProbe+: { failureThreshold: failureThreshold } } },
      // Initial delay before liveness probe is initiated
      //
      // Default: `200`
      withInitialDelaySeconds(initialDelaySeconds): { gitea+: { livenessProbe+: { initialDelaySeconds: initialDelaySeconds } } },
      // Period for liveness probe
      //
      // Default: `10`
      withPeriodSeconds(periodSeconds): { gitea+: { livenessProbe+: { periodSeconds: periodSeconds } } },
      // Success threshold for liveness probe
      //
      // Default: `1`
      withSuccessThreshold(successThreshold): { gitea+: { livenessProbe+: { successThreshold: successThreshold } } },
      withTcpSocket(tcpSocket): { gitea+: { livenessProbe+: { tcpSocket: tcpSocket } } },
      // **Note:** This function merges passed data with existing values
      withTcpSocketMixin(tcpSocket): { gitea+: { livenessProbe+: { tcpSocket+: tcpSocket } } },
      // Timeout for liveness probe
      //
      // Default: `1`
      withTimeoutSeconds(timeoutSeconds): { gitea+: { livenessProbe+: { timeoutSeconds: timeoutSeconds } } },
    },
    // Transforms each element using the function f.
    mapAdditionalConfigFromEnvs(f): { gitea+: { additionalConfigFromEnvs: std.map(f, super.additionalConfigFromEnvs) } },
    // Transforms each element using the function f.
    mapAdditionalConfigSources(f): { gitea+: { additionalConfigSources: std.map(f, super.additionalConfigSources) } },
    // Transforms each element using the function f.
    mapLdap(f): { gitea+: { ldap: std.map(f, super.ldap) } },
    // Transforms each element using the function f.
    mapOauth(f): { gitea+: { oauth: std.map(f, super.oauth) } },
    metrics: {
      serviceMonitor: {
        // Transforms each element using the function f.
        mapRelabelings(f): { gitea+: { metrics+: { serviceMonitor+: { relabelings: std.map(f, super.relabelings) } } } },
        // Enable Gitea metrics service monitor. Requires, that `gitea.metrics.enabled` is also set to true, to enable metrics generally.
        //
        // Default: `false`
        withEnabled(enabled): { gitea+: { metrics+: { serviceMonitor+: { enabled: enabled } } } },
        // Interval at which metrics should be scraped. If not specified Prometheus' global scrape interval is used.
        //
        // Default: `""`
        withInterval(interval): { gitea+: { metrics+: { serviceMonitor+: { interval: interval } } } },
        // RelabelConfigs to apply to samples before scraping.
        withRelabelings(relabelings): { gitea+: { metrics+: { serviceMonitor+: { relabelings: if std.isArray(v=relabelings) then relabelings else [relabelings] } } } },
        // RelabelConfigs to apply to samples before scraping.
        //
        // **Note:** This function appends passed data to existing values
        withRelabelingsMixin(relabelings): { gitea+: { metrics+: { serviceMonitor+: { relabelings+: if std.isArray(v=relabelings) then relabelings else [relabelings] } } } },
        // HTTP scheme to use for scraping. For example `http` or `https`. Default is http.
        //
        // Default: `""`
        withScheme(scheme): { gitea+: { metrics+: { serviceMonitor+: { scheme: scheme } } } },
        // Timeout after which the scrape is ended. If not specified, global Prometheus scrape timeout is used.
        //
        // Default: `""`
        withScrapeTimeout(scrapeTimeout): { gitea+: { metrics+: { serviceMonitor+: { scrapeTimeout: scrapeTimeout } } } },
        // TLS configuration to use when scraping the metric endpoint by Prometheus.
        withTlsConfig(tlsConfig): { gitea+: { metrics+: { serviceMonitor+: { tlsConfig: tlsConfig } } } },
        // TLS configuration to use when scraping the metric endpoint by Prometheus.
        //
        // **Note:** This function merges passed data with existing values
        withTlsConfigMixin(tlsConfig): { gitea+: { metrics+: { serviceMonitor+: { tlsConfig+: tlsConfig } } } },
      },
      // Enable Gitea metrics
      //
      // Default: `false`
      withEnabled(enabled): { gitea+: { metrics+: { enabled: enabled } } },
      withServiceMonitor(serviceMonitor): { gitea+: { metrics+: { serviceMonitor: serviceMonitor } } },
      // **Note:** This function merges passed data with existing values
      withServiceMonitorMixin(serviceMonitor): { gitea+: { metrics+: { serviceMonitor+: serviceMonitor } } },
      // used for `bearer` token authentication on metrics endpoint. If not specified or empty metrics endpoint is public.
      withToken(token): { gitea+: { metrics+: { token: token } } },
    },
    readinessProbe: {
      tcpSocket: {
        // Port to probe for readiness
        //
        // Default: `"http"`
        withPort(port): { gitea+: { readinessProbe+: { tcpSocket+: { port: port } } } },
      },
      // Enable readiness probe
      //
      // Default: `true`
      withEnabled(enabled): { gitea+: { readinessProbe+: { enabled: enabled } } },
      // Failure threshold for readiness probe
      //
      // Default: `3`
      withFailureThreshold(failureThreshold): { gitea+: { readinessProbe+: { failureThreshold: failureThreshold } } },
      // Initial delay before readiness probe is initiated
      //
      // Default: `5`
      withInitialDelaySeconds(initialDelaySeconds): { gitea+: { readinessProbe+: { initialDelaySeconds: initialDelaySeconds } } },
      // Period for readiness probe
      //
      // Default: `10`
      withPeriodSeconds(periodSeconds): { gitea+: { readinessProbe+: { periodSeconds: periodSeconds } } },
      // Success threshold for readiness probe
      //
      // Default: `1`
      withSuccessThreshold(successThreshold): { gitea+: { readinessProbe+: { successThreshold: successThreshold } } },
      withTcpSocket(tcpSocket): { gitea+: { readinessProbe+: { tcpSocket: tcpSocket } } },
      // **Note:** This function merges passed data with existing values
      withTcpSocketMixin(tcpSocket): { gitea+: { readinessProbe+: { tcpSocket+: tcpSocket } } },
      // Timeout for readiness probe
      //
      // Default: `1`
      withTimeoutSeconds(timeoutSeconds): { gitea+: { readinessProbe+: { timeoutSeconds: timeoutSeconds } } },
    },
    ssh: {
      // Configure OpenSSH's log level. Only available for root-based Gitea image.
      //
      // Default: `"INFO"`
      withLogLevel(logLevel): { gitea+: { ssh+: { logLevel: logLevel } } },
    },
    startupProbe: {
      tcpSocket: {
        // Port to probe for startup
        //
        // Default: `"http"`
        withPort(port): { gitea+: { startupProbe+: { tcpSocket+: { port: port } } } },
      },
      // Enable startup probe
      //
      // Default: `false`
      withEnabled(enabled): { gitea+: { startupProbe+: { enabled: enabled } } },
      // Failure threshold for startup probe
      //
      // Default: `10`
      withFailureThreshold(failureThreshold): { gitea+: { startupProbe+: { failureThreshold: failureThreshold } } },
      // Initial delay before startup probe is initiated
      //
      // Default: `60`
      withInitialDelaySeconds(initialDelaySeconds): { gitea+: { startupProbe+: { initialDelaySeconds: initialDelaySeconds } } },
      // Period for startup probe
      //
      // Default: `10`
      withPeriodSeconds(periodSeconds): { gitea+: { startupProbe+: { periodSeconds: periodSeconds } } },
      // Success threshold for startup probe
      //
      // Default: `1`
      withSuccessThreshold(successThreshold): { gitea+: { startupProbe+: { successThreshold: successThreshold } } },
      withTcpSocket(tcpSocket): { gitea+: { startupProbe+: { tcpSocket: tcpSocket } } },
      // **Note:** This function merges passed data with existing values
      withTcpSocketMixin(tcpSocket): { gitea+: { startupProbe+: { tcpSocket+: tcpSocket } } },
      // Timeout for startup probe
      //
      // Default: `1`
      withTimeoutSeconds(timeoutSeconds): { gitea+: { startupProbe+: { timeoutSeconds: timeoutSeconds } } },
    },
    // Additional configuration sources from environment variables
    withAdditionalConfigFromEnvs(additionalConfigFromEnvs): { gitea+: { additionalConfigFromEnvs: if std.isArray(v=additionalConfigFromEnvs) then additionalConfigFromEnvs else [additionalConfigFromEnvs] } },
    // Additional configuration sources from environment variables
    //
    // **Note:** This function appends passed data to existing values
    withAdditionalConfigFromEnvsMixin(additionalConfigFromEnvs): { gitea+: { additionalConfigFromEnvs+: if std.isArray(v=additionalConfigFromEnvs) then additionalConfigFromEnvs else [additionalConfigFromEnvs] } },
    // Additional configuration from secret or configmap
    withAdditionalConfigSources(additionalConfigSources): { gitea+: { additionalConfigSources: if std.isArray(v=additionalConfigSources) then additionalConfigSources else [additionalConfigSources] } },
    // Additional configuration from secret or configmap
    //
    // **Note:** This function appends passed data to existing values
    withAdditionalConfigSourcesMixin(additionalConfigSources): { gitea+: { additionalConfigSources+: if std.isArray(v=additionalConfigSources) then additionalConfigSources else [additionalConfigSources] } },
    withAdmin(admin): { gitea+: { admin: admin } },
    // **Note:** This function merges passed data with existing values
    withAdminMixin(admin): { gitea+: { admin+: admin } },
    withConfig(config): { gitea+: { config: config } },
    // **Note:** This function merges passed data with existing values
    withConfigMixin(config): { gitea+: { config+: config } },
    // Source environment variables from a file during init container startup. This is especially useful for reading environment variable files generated by the Vault agent-injector.
    withExtraEnvSourceFile(extraEnvSourceFile): { gitea+: { extraEnvSourceFile: extraEnvSourceFile } },
    // LDAP configuration
    withLdap(ldap): { gitea+: { ldap: if std.isArray(v=ldap) then ldap else [ldap] } },
    // LDAP configuration
    //
    // **Note:** This function appends passed data to existing values
    withLdapMixin(ldap): { gitea+: { ldap+: if std.isArray(v=ldap) then ldap else [ldap] } },
    withLivenessProbe(livenessProbe): { gitea+: { livenessProbe: livenessProbe } },
    // **Note:** This function merges passed data with existing values
    withLivenessProbeMixin(livenessProbe): { gitea+: { livenessProbe+: livenessProbe } },
    withMetrics(metrics): { gitea+: { metrics: metrics } },
    // **Note:** This function merges passed data with existing values
    withMetricsMixin(metrics): { gitea+: { metrics+: metrics } },
    // OAuth configuration
    withOauth(oauth): { gitea+: { oauth: if std.isArray(v=oauth) then oauth else [oauth] } },
    // OAuth configuration
    //
    // **Note:** This function appends passed data to existing values
    withOauthMixin(oauth): { gitea+: { oauth+: if std.isArray(v=oauth) then oauth else [oauth] } },
    // Annotations for the Gitea pod
    withPodAnnotations(podAnnotations): { gitea+: { podAnnotations: podAnnotations } },
    // Annotations for the Gitea pod
    //
    // **Note:** This function merges passed data with existing values
    withPodAnnotationsMixin(podAnnotations): { gitea+: { podAnnotations+: podAnnotations } },
    withReadinessProbe(readinessProbe): { gitea+: { readinessProbe: readinessProbe } },
    // **Note:** This function merges passed data with existing values
    withReadinessProbeMixin(readinessProbe): { gitea+: { readinessProbe+: readinessProbe } },
    withSsh(ssh): { gitea+: { ssh: ssh } },
    // **Note:** This function merges passed data with existing values
    withSshMixin(ssh): { gitea+: { ssh+: ssh } },
    withStartupProbe(startupProbe): { gitea+: { startupProbe: startupProbe } },
    // **Note:** This function merges passed data with existing values
    withStartupProbeMixin(startupProbe): { gitea+: { startupProbe+: startupProbe } },
  },
  global: {
    // Transforms each element using the function f.
    mapHostAliases(f): { global+: { hostAliases: std.map(f, super.hostAliases) } },
    // Transforms each element using the function f.
    mapImagePullSecrets(f): { global+: { imagePullSecrets: std.map(f, super.imagePullSecrets) } },
    // global hostAliases which will be added to the pod's hosts files
    withHostAliases(hostAliases): { global+: { hostAliases: if std.isArray(v=hostAliases) then hostAliases else [hostAliases] } },
    // global hostAliases which will be added to the pod's hosts files
    //
    // **Note:** This function appends passed data to existing values
    withHostAliasesMixin(hostAliases): { global+: { hostAliases+: if std.isArray(v=hostAliases) then hostAliases else [hostAliases] } },
    // global image pull secrets override; can be extended by `imagePullSecrets`
    withImagePullSecrets(imagePullSecrets): { global+: { imagePullSecrets: if std.isArray(v=imagePullSecrets) then imagePullSecrets else [imagePullSecrets] } },
    // global image pull secrets override; can be extended by `imagePullSecrets`
    //
    // **Note:** This function appends passed data to existing values
    withImagePullSecretsMixin(imagePullSecrets): { global+: { imagePullSecrets+: if std.isArray(v=imagePullSecrets) then imagePullSecrets else [imagePullSecrets] } },
    // global image registry override
    //
    // Default: `""`
    withImageRegistry(imageRegistry): { global+: { imageRegistry: imageRegistry } },
    // global storage class override
    //
    // Default: `""`
    withStorageClass(storageClass): { global+: { storageClass: storageClass } },
  },
  image: {
    // Image digest. Allows to pin the given image tag. Useful for having control over mutable tags like `latest`
    //
    // Default: `""`
    withDigest(digest): { image+: { digest: digest } },
    // Completely overrides the image registry, path/image, tag and digest. **Adjust `image.rootless` accordingly and review [Rootless defaults](#rootless-defaults).**
    //
    // Default: `""`
    withFullOverride(fullOverride): { image+: { fullOverride: fullOverride } },
    // Image pull policy
    //
    // Default: `"IfNotPresent"`
    withPullPolicy(pullPolicy): { image+: { pullPolicy: pullPolicy } },
    // image registry, e.g. gcr.io,docker.io
    //
    // Default: `"docker.gitea.com"`
    withRegistry(registry): { image+: { registry: registry } },
    // Image to start for this pod
    //
    // Default: `"gitea"`
    withRepository(repository): { image+: { repository: repository } },
    // Wether or not to pull the rootless version of Gitea, only works on Gitea 1.14.x or higher
    //
    // Default: `true`
    withRootless(rootless): { image+: { rootless: rootless } },
    // Visit: [Image tag](https://hub.docker.com/r/gitea/gitea/tags?page=1&ordering=last_updated). Defaults to `appVersion` within Chart.yaml.
    //
    // Default: `""`
    withTag(tag): { image+: { tag: tag } },
  },
  ingress: {
    // Helpers to construct a single item of `hosts`.
    hosts: {
      // Transforms each element using the function f.
      mapPaths(f): { paths: std.map(f, super.paths) },
      // Helpers to construct a single item of `paths`.
      paths: {
        // Default: `"/"`
        withPath(path): { path: path },
      },
      // Default: `"git.example.com"`
      withHost(host): { host: host },
      withPaths(paths): { paths: if std.isArray(v=paths) then paths else [paths] },
      // **Note:** This function appends passed data to existing values
      withPathsMixin(paths): { paths+: if std.isArray(v=paths) then paths else [paths] },
    },
    // Transforms each element using the function f.
    mapHosts(f): { ingress+: { hosts: std.map(f, super.hosts) } },
    // Transforms each element using the function f.
    mapTls(f): { ingress+: { tls: std.map(f, super.tls) } },
    // Ingress annotations
    withAnnotations(annotations): { ingress+: { annotations: annotations } },
    // Ingress annotations
    //
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { ingress+: { annotations+: annotations } },
    // DEPRECATED: Ingress class name.
    //
    // Default: `""`
    withClassName(className): { ingress+: { className: className } },
    // Enable ingress
    //
    // Default: `false`
    withEnabled(enabled): { ingress+: { enabled: enabled } },
    withHosts(hosts): { ingress+: { hosts: if std.isArray(v=hosts) then hosts else [hosts] } },
    // **Note:** This function appends passed data to existing values
    withHostsMixin(hosts): { ingress+: { hosts+: if std.isArray(v=hosts) then hosts else [hosts] } },
    // Ingress Path Type
    //
    // Default: `"Prefix"`
    withPathType(pathType): { ingress+: { pathType: pathType } },
    // Ingress tls settings
    withTls(tls): { ingress+: { tls: if std.isArray(v=tls) then tls else [tls] } },
    // Ingress tls settings
    //
    // **Note:** This function appends passed data to existing values
    withTlsMixin(tls): { ingress+: { tls+: if std.isArray(v=tls) then tls else [tls] } },
  },
  initContainers: {
    resources: {
      requests: {
        // initContainers.requests.cpu Kubernetes cpu resource limits for init containers
        //
        // Default: `"100m"`
        withCpu(cpu): { initContainers+: { resources+: { requests+: { cpu: cpu } } } },
        // initContainers.requests.memory Kubernetes memory resource limits for init containers
        //
        // Default: `"128Mi"`
        withMemory(memory): { initContainers+: { resources+: { requests+: { memory: memory } } } },
      },
      // initContainers.limits Kubernetes resource limits for init containers
      withLimits(limits): { initContainers+: { resources+: { limits: limits } } },
      // initContainers.limits Kubernetes resource limits for init containers
      //
      // **Note:** This function merges passed data with existing values
      withLimitsMixin(limits): { initContainers+: { resources+: { limits+: limits } } },
      withRequests(requests): { initContainers+: { resources+: { requests: requests } } },
      // **Note:** This function merges passed data with existing values
      withRequestsMixin(requests): { initContainers+: { resources+: { requests+: requests } } },
    },
    withResources(resources): { initContainers+: { resources: resources } },
    // **Note:** This function merges passed data with existing values
    withResourcesMixin(resources): { initContainers+: { resources+: resources } },
  },
  // Transforms each element using the function f.
  mapExtraContainerVolumeMounts(f): { extraContainerVolumeMounts: std.map(f, super.extraContainerVolumeMounts) },
  // Transforms each element using the function f.
  mapExtraContainers(f): { extraContainers: std.map(f, super.extraContainers) },
  // Transforms each element using the function f.
  mapExtraDeploy(f): { extraDeploy: std.map(f, super.extraDeploy) },
  // Transforms each element using the function f.
  mapExtraInitVolumeMounts(f): { extraInitVolumeMounts: std.map(f, super.extraInitVolumeMounts) },
  // Transforms each element using the function f.
  mapExtraVolumeMounts(f): { extraVolumeMounts: std.map(f, super.extraVolumeMounts) },
  // Transforms each element using the function f.
  mapExtraVolumes(f): { extraVolumes: std.map(f, super.extraVolumes) },
  // Transforms each element using the function f.
  mapImagePullSecrets(f): { imagePullSecrets: std.map(f, super.imagePullSecrets) },
  // Transforms each element using the function f.
  mapPostExtraInitContainers(f): { postExtraInitContainers: std.map(f, super.postExtraInitContainers) },
  // Transforms each element using the function f.
  mapPreExtraInitContainers(f): { preExtraInitContainers: std.map(f, super.preExtraInitContainers) },
  // Transforms each element using the function f.
  mapTolerations(f): { tolerations: std.map(f, super.tolerations) },
  // Transforms each element using the function f.
  mapTopologySpreadConstraints(f): { topologySpreadConstraints: std.map(f, super.topologySpreadConstraints) },
  openshift: {
    // Enable OpenShift compatibility defaults for chart-managed pods. Defaults to auto-detect based on the SecurityContextConstraints API.
    withEnabled(enabled): { openshift+: { enabled: enabled } },
    // Override the PodSpec hostUsers field for chart-managed pods. When unset, the field is omitted so the platform default is used.
    withHostUsers(hostUsers): { openshift+: { hostUsers: hostUsers } },
  },
  persistence: {
    annotations: {
      // Resource policy for the persistence volume claim
      //
      // Default: `"keep"`
      withHelmShResourcePolicy(helmShResourcePolicy): { persistence+: { annotations+: { 'helm.sh/resource-policy': helmShResourcePolicy } } },
    },
    // Transforms each element using the function f.
    mapAccessModes(f): { persistence+: { accessModes: std.map(f, super.accessModes) } },
    // AccessMode for persistence
    withAccessModes(accessModes): { persistence+: { accessModes: if std.isArray(v=accessModes) then accessModes else [accessModes] } },
    // AccessMode for persistence
    //
    // **Note:** This function appends passed data to existing values
    withAccessModesMixin(accessModes): { persistence+: { accessModes+: if std.isArray(v=accessModes) then accessModes else [accessModes] } },
    withAnnotations(annotations): { persistence+: { annotations: annotations } },
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { persistence+: { annotations+: annotations } },
    // Use an existing claim to store repository information
    //
    // Default: `"gitea-shared-storage"`
    withClaimName(claimName): { persistence+: { claimName: claimName } },
    // Whether to create the persistentVolumeClaim for shared storage
    //
    // Default: `true`
    withCreate(create): { persistence+: { create: create } },
    // Enable persistent storage
    //
    // Default: `true`
    withEnabled(enabled): { persistence+: { enabled: enabled } },
    // Labels for the persistence volume claim to be created
    withLabels(labels): { persistence+: { labels: labels } },
    // Labels for the persistence volume claim to be created
    //
    // **Note:** This function merges passed data with existing values
    withLabelsMixin(labels): { persistence+: { labels+: labels } },
    // Whether the persistentVolumeClaim should be mounted (even if not created)
    //
    // Default: `true`
    withMount(mount): { persistence+: { mount: mount } },
    // Size for persistence to store repo information
    //
    // Default: `"10Gi"`
    withSize(size): { persistence+: { size: size } },
    // Name of the storage class to use
    withStorageClass(storageClass): { persistence+: { storageClass: storageClass } },
    // Subdirectory of the volume to mount at
    withSubPath(subPath): { persistence+: { subPath: subPath } },
    // Name of persistent volume in PVC
    //
    // Default: `""`
    withVolumeName(volumeName): { persistence+: { volumeName: volumeName } },
  },
  postgresql: {
    global: {
      postgresql: {
        auth: {
          // Name for a custom database to create (overrides `auth.database`)
          //
          // Default: `"gitea"`
          withDatabase(database): { postgresql+: { global+: { postgresql+: { auth+: { database: database } } } } },
          // Password for the `gitea` user (overrides `auth.password`)
          //
          // Default: `"gitea"`
          withPassword(password): { postgresql+: { global+: { postgresql+: { auth+: { password: password } } } } },
          // Name for a custom user to create (overrides `auth.username`)
          //
          // Default: `"gitea"`
          withUsername(username): { postgresql+: { global+: { postgresql+: { auth+: { username: username } } } } },
        },
        service: {
          ports: {
            // PostgreSQL service port (overrides `service.ports.postgresql`)
            //
            // Default: `5432`
            withPostgresql(postgresql): { postgresql+: { global+: { postgresql+: { service+: { ports+: { postgresql: postgresql } } } } } },
          },
          withPorts(ports): { postgresql+: { global+: { postgresql+: { service+: { ports: ports } } } } },
          // **Note:** This function merges passed data with existing values
          withPortsMixin(ports): { postgresql+: { global+: { postgresql+: { service+: { ports+: ports } } } } },
        },
        withAuth(auth): { postgresql+: { global+: { postgresql+: { auth: auth } } } },
        // **Note:** This function merges passed data with existing values
        withAuthMixin(auth): { postgresql+: { global+: { postgresql+: { auth+: auth } } } },
        withService(service): { postgresql+: { global+: { postgresql+: { service: service } } } },
        // **Note:** This function merges passed data with existing values
        withServiceMixin(service): { postgresql+: { global+: { postgresql+: { service+: service } } } },
      },
      withPostgresql(postgresql): { postgresql+: { global+: { postgresql: postgresql } } },
      // **Note:** This function merges passed data with existing values
      withPostgresqlMixin(postgresql): { postgresql+: { global+: { postgresql+: postgresql } } },
    },
    image: {
      // Image repository, eg. `bitnamilegacy/postgresql`.
      //
      // Default: `"bitnamilegacy/postgresql"`
      withRepository(repository): { postgresql+: { image+: { repository: repository } } },
    },
    metrics: {
      image: {
        // Image repository, eg. `bitnamilegacy/postgres-exporter`.
        //
        // Default: `"bitnamilegacy/postgres-exporter"`
        withRepository(repository): { postgresql+: { metrics+: { image+: { repository: repository } } } },
      },
      withImage(image): { postgresql+: { metrics+: { image: image } } },
      // **Note:** This function merges passed data with existing values
      withImageMixin(image): { postgresql+: { metrics+: { image+: image } } },
    },
    primary: {
      persistence: {
        // Enable persistence.
        //
        // Default: `true`
        withEnabled(enabled): { postgresql+: { primary+: { persistence+: { enabled: enabled } } } },
        // PVC Storage Request for PostgreSQL volume.
        //
        // Default: `"10Gi"`
        withSize(size): { postgresql+: { primary+: { persistence+: { size: size } } } },
        // Persistent Volume storage class.
        //
        // Default: `""`
        withStorageClass(storageClass): { postgresql+: { primary+: { persistence+: { storageClass: storageClass } } } },
      },
      withPersistence(persistence): { postgresql+: { primary+: { persistence: persistence } } },
      // **Note:** This function merges passed data with existing values
      withPersistenceMixin(persistence): { postgresql+: { primary+: { persistence+: persistence } } },
    },
    readReplicas: {
      persistence: {
        // Enable PostgreSQL read only data persistence using PVC.
        //
        // Default: `true`
        withEnabled(enabled): { postgresql+: { readReplicas+: { persistence+: { enabled: enabled } } } },
        // PVC Storage Request for PostgreSQL volume.
        //
        // Default: `""`
        withSize(size): { postgresql+: { readReplicas+: { persistence+: { size: size } } } },
        // Persistent Volume storage class.
        //
        // Default: `""`
        withStorageClass(storageClass): { postgresql+: { readReplicas+: { persistence+: { storageClass: storageClass } } } },
      },
      withPersistence(persistence): { postgresql+: { readReplicas+: { persistence: persistence } } },
      // **Note:** This function merges passed data with existing values
      withPersistenceMixin(persistence): { postgresql+: { readReplicas+: { persistence+: persistence } } },
    },
    volumePermissions: {
      image: {
        // Image repository, eg. `bitnamilegacy/os-shell`.
        //
        // Default: `"bitnamilegacy/os-shell"`
        withRepository(repository): { postgresql+: { volumePermissions+: { image+: { repository: repository } } } },
      },
      withImage(image): { postgresql+: { volumePermissions+: { image: image } } },
      // **Note:** This function merges passed data with existing values
      withImageMixin(image): { postgresql+: { volumePermissions+: { image+: image } } },
    },
    // Enable PostgreSQL
    //
    // Default: `false`
    withEnabled(enabled): { postgresql+: { enabled: enabled } },
    withGlobal(global): { postgresql+: { global: global } },
    // **Note:** This function merges passed data with existing values
    withGlobalMixin(global): { postgresql+: { global+: global } },
    withImage(image): { postgresql+: { image: image } },
    // **Note:** This function merges passed data with existing values
    withImageMixin(image): { postgresql+: { image+: image } },
    withMetrics(metrics): { postgresql+: { metrics: metrics } },
    // **Note:** This function merges passed data with existing values
    withMetricsMixin(metrics): { postgresql+: { metrics+: metrics } },
    withPrimary(primary): { postgresql+: { primary: primary } },
    // **Note:** This function merges passed data with existing values
    withPrimaryMixin(primary): { postgresql+: { primary+: primary } },
    withReadReplicas(readReplicas): { postgresql+: { readReplicas: readReplicas } },
    // **Note:** This function merges passed data with existing values
    withReadReplicasMixin(readReplicas): { postgresql+: { readReplicas+: readReplicas } },
    withVolumePermissions(volumePermissions): { postgresql+: { volumePermissions: volumePermissions } },
    // **Note:** This function merges passed data with existing values
    withVolumePermissionsMixin(volumePermissions): { postgresql+: { volumePermissions+: volumePermissions } },
  },
  postgresqlHa: {
    global: {
      postgresql: {
        // Name for a custom database to create (overrides `auth.database`)
        //
        // Default: `"gitea"`
        withDatabase(database): { 'postgresql-ha'+: { global+: { postgresql+: { database: database } } } },
        // Name for a custom password to create (overrides `auth.password`)
        //
        // Default: `"gitea"`
        withPassword(password): { 'postgresql-ha'+: { global+: { postgresql+: { password: password } } } },
        // Name for a custom user to create (overrides `auth.username`)
        //
        // Default: `"gitea"`
        withUsername(username): { 'postgresql-ha'+: { global+: { postgresql+: { username: username } } } },
      },
      withPostgresql(postgresql): { 'postgresql-ha'+: { global+: { postgresql: postgresql } } },
      // **Note:** This function merges passed data with existing values
      withPostgresqlMixin(postgresql): { 'postgresql-ha'+: { global+: { postgresql+: postgresql } } },
    },
    metrics: {
      image: {
        // Image repository, eg. `bitnamilegacy/postgres-exporter`.
        //
        // Default: `"bitnamilegacy/postgres-exporter"`
        withRepository(repository): { 'postgresql-ha'+: { metrics+: { image+: { repository: repository } } } },
      },
      withImage(image): { 'postgresql-ha'+: { metrics+: { image: image } } },
      // **Note:** This function merges passed data with existing values
      withImageMixin(image): { 'postgresql-ha'+: { metrics+: { image+: image } } },
    },
    persistence: {
      // Enable persistence.
      //
      // Default: `true`
      withEnabled(enabled): { 'postgresql-ha'+: { persistence+: { enabled: enabled } } },
      // PVC Storage Request for PostgreSQL HA volume
      //
      // Default: `"10Gi"`
      withSize(size): { 'postgresql-ha'+: { persistence+: { size: size } } },
      // Persistent Volume Storage Class.
      //
      // Default: `""`
      withStorageClass(storageClass): { 'postgresql-ha'+: { persistence+: { storageClass: storageClass } } },
    },
    pgpool: {
      image: {
        // Image repository, eg. `bitnamilegacy/pgpool`.
        //
        // Default: `"bitnamilegacy/pgpool"`
        withRepository(repository): { 'postgresql-ha'+: { pgpool+: { image+: { repository: repository } } } },
      },
      // pgpool adminPassword
      //
      // Default: `"changeme3"`
      withAdminPassword(adminPassword): { 'postgresql-ha'+: { pgpool+: { adminPassword: adminPassword } } },
      withImage(image): { 'postgresql-ha'+: { pgpool+: { image: image } } },
      // **Note:** This function merges passed data with existing values
      withImageMixin(image): { 'postgresql-ha'+: { pgpool+: { image+: image } } },
      // pgpool srCheckPassword
      //
      // Default: `"changeme4"`
      withSrCheckPassword(srCheckPassword): { 'postgresql-ha'+: { pgpool+: { srCheckPassword: srCheckPassword } } },
    },
    postgresql: {
      image: {
        // Image repository, eg. `bitnamilegacy/postgresql-repmgr`.
        //
        // Default: `"bitnamilegacy/postgresql-repmgr"`
        withRepository(repository): { 'postgresql-ha'+: { postgresql+: { image+: { repository: repository } } } },
      },
      withImage(image): { 'postgresql-ha'+: { postgresql+: { image: image } } },
      // **Note:** This function merges passed data with existing values
      withImageMixin(image): { 'postgresql-ha'+: { postgresql+: { image+: image } } },
      // Password for the `gitea` user (overrides `auth.password`)
      //
      // Default: `"changeme4"`
      withPassword(password): { 'postgresql-ha'+: { postgresql+: { password: password } } },
      // postgres Password
      //
      // Default: `"changeme1"`
      withPostgresPassword(postgresPassword): { 'postgresql-ha'+: { postgresql+: { postgresPassword: postgresPassword } } },
      // Repmgr Password
      //
      // Default: `"changeme2"`
      withRepmgrPassword(repmgrPassword): { 'postgresql-ha'+: { postgresql+: { repmgrPassword: repmgrPassword } } },
    },
    service: {
      ports: {
        // PostgreSQL service port (overrides `service.ports.postgresql`)
        //
        // Default: `5432`
        withPostgresql(postgresql): { 'postgresql-ha'+: { service+: { ports+: { postgresql: postgresql } } } },
      },
      withPorts(ports): { 'postgresql-ha'+: { service+: { ports: ports } } },
      // **Note:** This function merges passed data with existing values
      withPortsMixin(ports): { 'postgresql-ha'+: { service+: { ports+: ports } } },
    },
    volumePermissions: {
      image: {
        // Image repository, eg. `bitnamilegacy/os-shell`.
        //
        // Default: `"bitnamilegacy/os-shell"`
        withRepository(repository): { 'postgresql-ha'+: { volumePermissions+: { image+: { repository: repository } } } },
      },
      withImage(image): { 'postgresql-ha'+: { volumePermissions+: { image: image } } },
      // **Note:** This function merges passed data with existing values
      withImageMixin(image): { 'postgresql-ha'+: { volumePermissions+: { image+: image } } },
    },
    // Enable PostgreSQL HA
    //
    // Default: `true`
    withEnabled(enabled): { 'postgresql-ha'+: { enabled: enabled } },
    withGlobal(global): { 'postgresql-ha'+: { global: global } },
    // **Note:** This function merges passed data with existing values
    withGlobalMixin(global): { 'postgresql-ha'+: { global+: global } },
    withMetrics(metrics): { 'postgresql-ha'+: { metrics: metrics } },
    // **Note:** This function merges passed data with existing values
    withMetricsMixin(metrics): { 'postgresql-ha'+: { metrics+: metrics } },
    withPersistence(persistence): { 'postgresql-ha'+: { persistence: persistence } },
    // **Note:** This function merges passed data with existing values
    withPersistenceMixin(persistence): { 'postgresql-ha'+: { persistence+: persistence } },
    withPgpool(pgpool): { 'postgresql-ha'+: { pgpool: pgpool } },
    // **Note:** This function merges passed data with existing values
    withPgpoolMixin(pgpool): { 'postgresql-ha'+: { pgpool+: pgpool } },
    withPostgresql(postgresql): { 'postgresql-ha'+: { postgresql: postgresql } },
    // **Note:** This function merges passed data with existing values
    withPostgresqlMixin(postgresql): { 'postgresql-ha'+: { postgresql+: postgresql } },
    withService(service): { 'postgresql-ha'+: { service: service } },
    // **Note:** This function merges passed data with existing values
    withServiceMixin(service): { 'postgresql-ha'+: { service+: service } },
    withVolumePermissions(volumePermissions): { 'postgresql-ha'+: { volumePermissions: volumePermissions } },
    // **Note:** This function merges passed data with existing values
    withVolumePermissionsMixin(volumePermissions): { 'postgresql-ha'+: { volumePermissions+: volumePermissions } },
  },
  route: {
    tls: {
      // Route TLS CA certificate
      withCaCertificate(caCertificate): { route+: { tls+: { caCertificate: caCertificate } } },
      // Route TLS certificate
      withCertificate(certificate): { route+: { tls+: { certificate: certificate } } },
      // Route destination CA certificate
      withDestinationCACertificate(destinationCACertificate): { route+: { tls+: { destinationCACertificate: destinationCACertificate } } },
      // Route insecure edge termination policy
      withInsecureEdgeTerminationPolicy(insecureEdgeTerminationPolicy): { route+: { tls+: { insecureEdgeTerminationPolicy: insecureEdgeTerminationPolicy } } },
      // Route TLS key
      withKey(key): { route+: { tls+: { key: key } } },
      // Route TLS termination type
      withTermination(termination): { route+: { tls+: { termination: termination } } },
    },
    // Route annotations
    withAnnotations(annotations): { route+: { annotations: annotations } },
    // Route annotations
    //
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { route+: { annotations+: annotations } },
    // Enable OpenShift Route
    //
    // Default: `false`
    withEnabled(enabled): { route+: { enabled: enabled } },
    // Route host. When unset, OpenShift may generate one and Gitea URL defaults fall back to ingress/service values.
    //
    // Default: `""`
    withHost(host): { route+: { host: host } },
    // Route path
    //
    // Default: `""`
    withPath(path): { route+: { path: path } },
    withTls(tls): { route+: { tls: tls } },
    // **Note:** This function merges passed data with existing values
    withTlsMixin(tls): { route+: { tls+: tls } },
    // Route wildcard policy
    //
    // Default: `"None"`
    withWildcardPolicy(wildcardPolicy): { route+: { wildcardPolicy: wildcardPolicy } },
  },
  service: {
    http: {
      // Transforms each element using the function f.
      mapLoadBalancerSourceRanges(f): { service+: { http+: { loadBalancerSourceRanges: std.map(f, super.loadBalancerSourceRanges) } } },
      // HTTP service annotations
      withAnnotations(annotations): { service+: { http+: { annotations: annotations } } },
      // HTTP service annotations
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { service+: { http+: { annotations+: annotations } } },
      // ClusterIP setting for http autosetup for deployment is None
      //
      // Default: `"None"`
      withClusterIP(clusterIP): { service+: { http+: { clusterIP: clusterIP } } },
      // External IPs for service
      withExternalIPs(externalIPs): { service+: { http+: { externalIPs: externalIPs } } },
      // If `service.http.type` is `NodePort` or `LoadBalancer`, set this to `Local` to enable source IP preservation
      withExternalTrafficPolicy(externalTrafficPolicy): { service+: { http+: { externalTrafficPolicy: externalTrafficPolicy } } },
      // HTTP service dual-stack familiy selection,for dual-stack parameters see official kubernetes [dual-stack concept documentation](https://kubernetes.io/docs/concepts/services-networking/dual-stack/).
      withIpFamilies(ipFamilies): { service+: { http+: { ipFamilies: ipFamilies } } },
      // HTTP service dual-stack policy
      withIpFamilyPolicy(ipFamilyPolicy): { service+: { http+: { ipFamilyPolicy: ipFamilyPolicy } } },
      // HTTP service additional labels
      withLabels(labels): { service+: { http+: { labels: labels } } },
      // HTTP service additional labels
      //
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { service+: { http+: { labels+: labels } } },
      // Loadbalancer class
      withLoadBalancerClass(loadBalancerClass): { service+: { http+: { loadBalancerClass: loadBalancerClass } } },
      // LoadBalancer IP setting
      withLoadBalancerIP(loadBalancerIP): { service+: { http+: { loadBalancerIP: loadBalancerIP } } },
      // Source range filter for http loadbalancer
      withLoadBalancerSourceRanges(loadBalancerSourceRanges): { service+: { http+: { loadBalancerSourceRanges: if std.isArray(v=loadBalancerSourceRanges) then loadBalancerSourceRanges else [loadBalancerSourceRanges] } } },
      // Source range filter for http loadbalancer
      //
      // **Note:** This function appends passed data to existing values
      withLoadBalancerSourceRangesMixin(loadBalancerSourceRanges): { service+: { http+: { loadBalancerSourceRanges+: if std.isArray(v=loadBalancerSourceRanges) then loadBalancerSourceRanges else [loadBalancerSourceRanges] } } },
      // NodePort for http service
      withNodePort(nodePort): { service+: { http+: { nodePort: nodePort } } },
      // Port number for web traffic
      //
      // Default: `3000`
      withPort(port): { service+: { http+: { port: port } } },
      // Kubernetes service type for web traffic
      //
      // Default: `"ClusterIP"`
      withType(type): { service+: { http+: { type: type } } },
    },
    ssh: {
      // Transforms each element using the function f.
      mapLoadBalancerSourceRanges(f): { service+: { ssh+: { loadBalancerSourceRanges: std.map(f, super.loadBalancerSourceRanges) } } },
      // SSH service annotations
      withAnnotations(annotations): { service+: { ssh+: { annotations: annotations } } },
      // SSH service annotations
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { service+: { ssh+: { annotations+: annotations } } },
      // ClusterIP setting for ssh autosetup for deployment is None
      //
      // Default: `"None"`
      withClusterIP(clusterIP): { service+: { ssh+: { clusterIP: clusterIP } } },
      // External IPs for service
      withExternalIPs(externalIPs): { service+: { ssh+: { externalIPs: externalIPs } } },
      // If `service.ssh.type` is `NodePort` or `LoadBalancer`, set this to `Local` to enable source IP preservation
      withExternalTrafficPolicy(externalTrafficPolicy): { service+: { ssh+: { externalTrafficPolicy: externalTrafficPolicy } } },
      // HostPort for ssh service
      withHostPort(hostPort): { service+: { ssh+: { hostPort: hostPort } } },
      // SSH service dual-stack familiy selection,for dual-stack parameters see official kubernetes [dual-stack concept documentation](https://kubernetes.io/docs/concepts/services-networking/dual-stack/).
      withIpFamilies(ipFamilies): { service+: { ssh+: { ipFamilies: ipFamilies } } },
      // SSH service dual-stack policy
      withIpFamilyPolicy(ipFamilyPolicy): { service+: { ssh+: { ipFamilyPolicy: ipFamilyPolicy } } },
      // SSH service additional labels
      withLabels(labels): { service+: { ssh+: { labels: labels } } },
      // SSH service additional labels
      //
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { service+: { ssh+: { labels+: labels } } },
      // Loadbalancer class
      withLoadBalancerClass(loadBalancerClass): { service+: { ssh+: { loadBalancerClass: loadBalancerClass } } },
      // LoadBalancer IP setting
      withLoadBalancerIP(loadBalancerIP): { service+: { ssh+: { loadBalancerIP: loadBalancerIP } } },
      // Source range filter for ssh loadbalancer
      withLoadBalancerSourceRanges(loadBalancerSourceRanges): { service+: { ssh+: { loadBalancerSourceRanges: if std.isArray(v=loadBalancerSourceRanges) then loadBalancerSourceRanges else [loadBalancerSourceRanges] } } },
      // Source range filter for ssh loadbalancer
      //
      // **Note:** This function appends passed data to existing values
      withLoadBalancerSourceRangesMixin(loadBalancerSourceRanges): { service+: { ssh+: { loadBalancerSourceRanges+: if std.isArray(v=loadBalancerSourceRanges) then loadBalancerSourceRanges else [loadBalancerSourceRanges] } } },
      // NodePort for ssh service
      withNodePort(nodePort): { service+: { ssh+: { nodePort: nodePort } } },
      // Port number for ssh traffic
      //
      // Default: `22`
      withPort(port): { service+: { ssh+: { port: port } } },
      // Kubernetes service type for ssh traffic
      //
      // Default: `"ClusterIP"`
      withType(type): { service+: { ssh+: { type: type } } },
    },
    withHttp(http): { service+: { http: http } },
    // **Note:** This function merges passed data with existing values
    withHttpMixin(http): { service+: { http+: http } },
    withSsh(ssh): { service+: { ssh: ssh } },
    // **Note:** This function merges passed data with existing values
    withSshMixin(ssh): { service+: { ssh+: ssh } },
  },
  serviceAccount: {
    // Transforms each element using the function f.
    mapImagePullSecrets(f): { serviceAccount+: { imagePullSecrets: std.map(f, super.imagePullSecrets) } },
    // Custom annotations for the ServiceAccount
    withAnnotations(annotations): { serviceAccount+: { annotations: annotations } },
    // Custom annotations for the ServiceAccount
    //
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { serviceAccount+: { annotations+: annotations } },
    // Enable/disable auto mounting of the service account token
    //
    // Default: `false`
    withAutomountServiceAccountToken(automountServiceAccountToken): { serviceAccount+: { automountServiceAccountToken: automountServiceAccountToken } },
    // Enable the creation of a ServiceAccount
    //
    // Default: `false`
    withCreate(create): { serviceAccount+: { create: create } },
    // Image pull secrets, available to the ServiceAccount
    withImagePullSecrets(imagePullSecrets): { serviceAccount+: { imagePullSecrets: if std.isArray(v=imagePullSecrets) then imagePullSecrets else [imagePullSecrets] } },
    // Image pull secrets, available to the ServiceAccount
    //
    // **Note:** This function appends passed data to existing values
    withImagePullSecretsMixin(imagePullSecrets): { serviceAccount+: { imagePullSecrets+: if std.isArray(v=imagePullSecrets) then imagePullSecrets else [imagePullSecrets] } },
    // Custom labels for the ServiceAccount
    withLabels(labels): { serviceAccount+: { labels: labels } },
    // Custom labels for the ServiceAccount
    //
    // **Note:** This function merges passed data with existing values
    withLabelsMixin(labels): { serviceAccount+: { labels+: labels } },
    // Name of the created ServiceAccount, defaults to release name. Can also link to an externally provided ServiceAccount that should be used.
    //
    // Default: `""`
    withName(name): { serviceAccount+: { name: name } },
  },
  signing: {
    // Enable commit/action signing
    //
    // Default: `false`
    withEnabled(enabled): { signing+: { enabled: enabled } },
    // Use an existing secret to store the value of `signing.privateKey`
    //
    // Default: `""`
    withExistingSecret(existingSecret): { signing+: { existingSecret: existingSecret } },
    // GPG home directory
    //
    // Default: `"/data/git/.gnupg"`
    withGpgHome(gpgHome): { signing+: { gpgHome: gpgHome } },
    // Inline private gpg key for signed internal Git activity
    //
    // Default: `""`
    withPrivateKey(privateKey): { signing+: { privateKey: privateKey } },
  },
  strategy: {
    rollingUpdate: {
      // maxSurge
      //
      // Default: `"100%"`
      withMaxSurge(maxSurge): { strategy+: { rollingUpdate+: { maxSurge: maxSurge } } },
      // maxUnavailable
      //
      // Default: `0`
      withMaxUnavailable(maxUnavailable): { strategy+: { rollingUpdate+: { maxUnavailable: maxUnavailable } } },
    },
    withRollingUpdate(rollingUpdate): { strategy+: { rollingUpdate: rollingUpdate } },
    // **Note:** This function merges passed data with existing values
    withRollingUpdateMixin(rollingUpdate): { strategy+: { rollingUpdate+: rollingUpdate } },
    // strategy type
    //
    // Default: `"RollingUpdate"`
    withType(type): { strategy+: { type: type } },
  },
  test: {
    image: {
      // Image name for the wget container used in the test-connection Pod.
      //
      // Default: `"busybox"`
      withName(name): { test+: { image+: { name: name } } },
      // Image tag for the wget container used in the test-connection Pod.
      //
      // Default: `"latest"`
      withTag(tag): { test+: { image+: { tag: tag } } },
    },
    // Set it to false to disable test-connection Pod.
    //
    // Default: `true`
    withEnabled(enabled): { test+: { enabled: enabled } },
    withImage(image): { test+: { image: image } },
    // **Note:** This function merges passed data with existing values
    withImageMixin(image): { test+: { image+: image } },
  },
  valkey: {
    global: {
      valkey: {
        // Required password
        //
        // Default: `"changeme"`
        withPassword(password): { valkey+: { global+: { valkey+: { password: password } } } },
      },
      withValkey(valkey): { valkey+: { global+: { valkey: valkey } } },
      // **Note:** This function merges passed data with existing values
      withValkeyMixin(valkey): { valkey+: { global+: { valkey+: valkey } } },
    },
    image: {
      // Image repository, eg. `bitnamilegacy/valkey`.
      //
      // Default: `"bitnamilegacy/valkey"`
      withRepository(repository): { valkey+: { image+: { repository: repository } } },
    },
    kubectl: {
      image: {
        // Image repository, eg. `bitnamilegacy/kubectl`.
        //
        // Default: `"bitnamilegacy/kubectl"`
        withRepository(repository): { valkey+: { kubectl+: { image+: { repository: repository } } } },
      },
      withImage(image): { valkey+: { kubectl+: { image: image } } },
      // **Note:** This function merges passed data with existing values
      withImageMixin(image): { valkey+: { kubectl+: { image+: image } } },
    },
    master: {
      service: {
        ports: {
          // Port of Valkey service
          //
          // Default: `6379`
          withValkey(valkey): { valkey+: { master+: { service+: { ports+: { valkey: valkey } } } } },
        },
        withPorts(ports): { valkey+: { master+: { service+: { ports: ports } } } },
        // **Note:** This function merges passed data with existing values
        withPortsMixin(ports): { valkey+: { master+: { service+: { ports+: ports } } } },
      },
      // Number of Valkey master instances to deploy
      //
      // Default: `1`
      withCount(count): { valkey+: { master+: { count: count } } },
      withService(service): { valkey+: { master+: { service: service } } },
      // **Note:** This function merges passed data with existing values
      withServiceMixin(service): { valkey+: { master+: { service+: service } } },
    },
    metrics: {
      image: {
        // Image repository, eg. `bitnamilegacy/redis-exporter`.
        //
        // Default: `"bitnamilegacy/redis-exporter"`
        withRepository(repository): { valkey+: { metrics+: { image+: { repository: repository } } } },
      },
      withImage(image): { valkey+: { metrics+: { image: image } } },
      // **Note:** This function merges passed data with existing values
      withImageMixin(image): { valkey+: { metrics+: { image+: image } } },
    },
    primary: {
      persistence: {
        // Enable persistence on Valkey replicas nodes using Persistent Volume Claims.
        //
        // Default: `true`
        withEnabled(enabled): { valkey+: { primary+: { persistence+: { enabled: enabled } } } },
        // Persistent Volume size.
        //
        // Default: `"8Gi"`
        withSize(size): { valkey+: { primary+: { persistence+: { size: size } } } },
        // Persistent Volume storage class.
        //
        // Default: `""`
        withStorageClass(storageClass): { valkey+: { primary+: { persistence+: { storageClass: storageClass } } } },
      },
      withPersistence(persistence): { valkey+: { primary+: { persistence: persistence } } },
      // **Note:** This function merges passed data with existing values
      withPersistenceMixin(persistence): { valkey+: { primary+: { persistence+: persistence } } },
    },
    replica: {
      persistence: {
        // Enable persistence on Valkey replicas nodes using Persistent Volume Claims.
        //
        // Default: `true`
        withEnabled(enabled): { valkey+: { replica+: { persistence+: { enabled: enabled } } } },
        // Persistent Volume size.
        //
        // Default: `"8Gi"`
        withSize(size): { valkey+: { replica+: { persistence+: { size: size } } } },
        // Persistent Volume storage class.
        //
        // Default: `""`
        withStorageClass(storageClass): { valkey+: { replica+: { persistence+: { storageClass: storageClass } } } },
      },
      withPersistence(persistence): { valkey+: { replica+: { persistence: persistence } } },
      // **Note:** This function merges passed data with existing values
      withPersistenceMixin(persistence): { valkey+: { replica+: { persistence+: persistence } } },
    },
    sentinel: {
      image: {
        // Image repository, eg. `bitnamilegacy/sentinel`.
        //
        // Default: `"bitnamilegacy/valkey-sentinel"`
        withRepository(repository): { valkey+: { sentinel+: { image+: { repository: repository } } } },
      },
      withImage(image): { valkey+: { sentinel+: { image: image } } },
      // **Note:** This function merges passed data with existing values
      withImageMixin(image): { valkey+: { sentinel+: { image+: image } } },
    },
    volumePermissions: {
      image: {
        // Image repository, eg. `bitnamilegacy/os-shell`.
        //
        // Default: `"bitnamilegacy/os-shell"`
        withRepository(repository): { valkey+: { volumePermissions+: { image+: { repository: repository } } } },
      },
      withImage(image): { valkey+: { volumePermissions+: { image: image } } },
      // **Note:** This function merges passed data with existing values
      withImageMixin(image): { valkey+: { volumePermissions+: { image+: image } } },
    },
    // Whether to use standalone or replication
    //
    // Default: `"standalone"`
    withArchitecture(architecture): { valkey+: { architecture: architecture } },
    // Enable valkey standalone or replicated
    //
    // Default: `false`
    withEnabled(enabled): { valkey+: { enabled: enabled } },
    withGlobal(global): { valkey+: { global: global } },
    // **Note:** This function merges passed data with existing values
    withGlobalMixin(global): { valkey+: { global+: global } },
    withImage(image): { valkey+: { image: image } },
    // **Note:** This function merges passed data with existing values
    withImageMixin(image): { valkey+: { image+: image } },
    withKubectl(kubectl): { valkey+: { kubectl: kubectl } },
    // **Note:** This function merges passed data with existing values
    withKubectlMixin(kubectl): { valkey+: { kubectl+: kubectl } },
    withMaster(master): { valkey+: { master: master } },
    // **Note:** This function merges passed data with existing values
    withMasterMixin(master): { valkey+: { master+: master } },
    withMetrics(metrics): { valkey+: { metrics: metrics } },
    // **Note:** This function merges passed data with existing values
    withMetricsMixin(metrics): { valkey+: { metrics+: metrics } },
    withPrimary(primary): { valkey+: { primary: primary } },
    // **Note:** This function merges passed data with existing values
    withPrimaryMixin(primary): { valkey+: { primary+: primary } },
    withReplica(replica): { valkey+: { replica: replica } },
    // **Note:** This function merges passed data with existing values
    withReplicaMixin(replica): { valkey+: { replica+: replica } },
    withSentinel(sentinel): { valkey+: { sentinel: sentinel } },
    // **Note:** This function merges passed data with existing values
    withSentinelMixin(sentinel): { valkey+: { sentinel+: sentinel } },
    withVolumePermissions(volumePermissions): { valkey+: { volumePermissions: volumePermissions } },
    // **Note:** This function merges passed data with existing values
    withVolumePermissionsMixin(volumePermissions): { valkey+: { volumePermissions+: volumePermissions } },
  },
  valkeyCluster: {
    cluster: {
      // Number of valkey cluster master nodes
      //
      // Default: `3`
      withNodes(nodes): { 'valkey-cluster'+: { cluster+: { nodes: nodes } } },
      // Number of valkey cluster master node replicas
      //
      // Default: `0`
      withReplicas(replicas): { 'valkey-cluster'+: { cluster+: { replicas: replicas } } },
    },
    image: {
      // Image repository, eg. `bitnamilegacy/valkey-cluster`.
      //
      // Default: `"bitnamilegacy/valkey-cluster"`
      withRepository(repository): { 'valkey-cluster'+: { image+: { repository: repository } } },
    },
    metrics: {
      image: {
        // Image repository, eg. `bitnamilegacy/redis-exporter`.
        //
        // Default: `"bitnamilegacy/redis-exporter"`
        withRepository(repository): { 'valkey-cluster'+: { metrics+: { image+: { repository: repository } } } },
      },
      withImage(image): { 'valkey-cluster'+: { metrics+: { image: image } } },
      // **Note:** This function merges passed data with existing values
      withImageMixin(image): { 'valkey-cluster'+: { metrics+: { image+: image } } },
    },
    persistence: {
      // Enable persistence on Valkey replicas nodes using Persistent Volume Claims.
      //
      // Default: `true`
      withEnabled(enabled): { 'valkey-cluster'+: { persistence+: { enabled: enabled } } },
      // Persistent Volume size.
      //
      // Default: `"8Gi"`
      withSize(size): { 'valkey-cluster'+: { persistence+: { size: size } } },
      // Persistent Volume storage class.
      //
      // Default: `""`
      withStorageClass(storageClass): { 'valkey-cluster'+: { persistence+: { storageClass: storageClass } } },
    },
    service: {
      ports: {
        // Port of Valkey service
        //
        // Default: `6379`
        withValkey(valkey): { 'valkey-cluster'+: { service+: { ports+: { valkey: valkey } } } },
      },
      withPorts(ports): { 'valkey-cluster'+: { service+: { ports: ports } } },
      // **Note:** This function merges passed data with existing values
      withPortsMixin(ports): { 'valkey-cluster'+: { service+: { ports+: ports } } },
    },
    sysctlImage: {
      // Image repository, eg. `bitnamilegacy/os-shell`.
      //
      // Default: `"bitnamilegacy/os-shell"`
      withRepository(repository): { 'valkey-cluster'+: { sysctlImage+: { repository: repository } } },
    },
    volumePermissions: {
      image: {
        // Image repository, eg. `bitnamilegacy/os-shell`.
        //
        // Default: `"bitnamilegacy/os-shell"`
        withRepository(repository): { 'valkey-cluster'+: { volumePermissions+: { image+: { repository: repository } } } },
      },
      withImage(image): { 'valkey-cluster'+: { volumePermissions+: { image: image } } },
      // **Note:** This function merges passed data with existing values
      withImageMixin(image): { 'valkey-cluster'+: { volumePermissions+: { image+: image } } },
    },
    withCluster(cluster): { 'valkey-cluster'+: { cluster: cluster } },
    // **Note:** This function merges passed data with existing values
    withClusterMixin(cluster): { 'valkey-cluster'+: { cluster+: cluster } },
    // Enable valkey cluster
    //
    // Default: `true`
    withEnabled(enabled): { 'valkey-cluster'+: { enabled: enabled } },
    withImage(image): { 'valkey-cluster'+: { image: image } },
    // **Note:** This function merges passed data with existing values
    withImageMixin(image): { 'valkey-cluster'+: { image+: image } },
    withMetrics(metrics): { 'valkey-cluster'+: { metrics: metrics } },
    // **Note:** This function merges passed data with existing values
    withMetricsMixin(metrics): { 'valkey-cluster'+: { metrics+: metrics } },
    withPersistence(persistence): { 'valkey-cluster'+: { persistence: persistence } },
    // **Note:** This function merges passed data with existing values
    withPersistenceMixin(persistence): { 'valkey-cluster'+: { persistence+: persistence } },
    withService(service): { 'valkey-cluster'+: { service: service } },
    // **Note:** This function merges passed data with existing values
    withServiceMixin(service): { 'valkey-cluster'+: { service+: service } },
    withSysctlImage(sysctlImage): { 'valkey-cluster'+: { sysctlImage: sysctlImage } },
    // **Note:** This function merges passed data with existing values
    withSysctlImageMixin(sysctlImage): { 'valkey-cluster'+: { sysctlImage+: sysctlImage } },
    // Whether to use password authentication.
    //
    // Default: `false`
    withUsePassword(usePassword): { 'valkey-cluster'+: { usePassword: usePassword } },
    // Whether to mount passwords as files instead of environment variables.
    //
    // Default: `false`
    withUsePasswordFiles(usePasswordFiles): { 'valkey-cluster'+: { usePasswordFiles: usePasswordFiles } },
    withVolumePermissions(volumePermissions): { 'valkey-cluster'+: { volumePermissions: volumePermissions } },
    // **Note:** This function merges passed data with existing values
    withVolumePermissionsMixin(volumePermissions): { 'valkey-cluster'+: { volumePermissions+: volumePermissions } },
  },
  // Affinity for the deployment
  withAffinity(affinity): { affinity: affinity },
  // Affinity for the deployment
  //
  // **Note:** This function merges passed data with existing values
  withAffinityMixin(affinity): { affinity+: affinity },
  // Set it to false to skip this basic validation check.
  //
  // Default: `true`
  withCheckDeprecation(checkDeprecation): { checkDeprecation: checkDeprecation },
  // cluster domain
  //
  // Default: `"cluster.local"`
  withClusterDomain(clusterDomain): { clusterDomain: clusterDomain },
  // Security context
  withContainerSecurityContext(containerSecurityContext): { containerSecurityContext: containerSecurityContext },
  // Security context
  //
  // **Note:** This function merges passed data with existing values
  withContainerSecurityContextMixin(containerSecurityContext): { containerSecurityContext+: containerSecurityContext },
  withDeployment(deployment): { deployment: deployment },
  // **Note:** This function merges passed data with existing values
  withDeploymentMixin(deployment): { deployment+: deployment },
  // dnsConfig for the deployment
  withDnsConfig(dnsConfig): { dnsConfig: dnsConfig },
  // dnsConfig for the deployment
  //
  // **Note:** This function merges passed data with existing values
  withDnsConfigMixin(dnsConfig): { dnsConfig+: dnsConfig },
  // Mounts that are only mapped into the Gitea runtime/main container, to e.g. override custom templates.
  withExtraContainerVolumeMounts(extraContainerVolumeMounts): { extraContainerVolumeMounts: if std.isArray(v=extraContainerVolumeMounts) then extraContainerVolumeMounts else [extraContainerVolumeMounts] },
  // Mounts that are only mapped into the Gitea runtime/main container, to e.g. override custom templates.
  //
  // **Note:** This function appends passed data to existing values
  withExtraContainerVolumeMountsMixin(extraContainerVolumeMounts): { extraContainerVolumeMounts+: if std.isArray(v=extraContainerVolumeMounts) then extraContainerVolumeMounts else [extraContainerVolumeMounts] },
  // Additional sidecar containers to run in the pod
  withExtraContainers(extraContainers): { extraContainers: if std.isArray(v=extraContainers) then extraContainers else [extraContainers] },
  // Additional sidecar containers to run in the pod
  //
  // **Note:** This function appends passed data to existing values
  withExtraContainersMixin(extraContainers): { extraContainers+: if std.isArray(v=extraContainers) then extraContainers else [extraContainers] },
  // Array of extra objects to deploy with the release
  withExtraDeploy(extraDeploy): { extraDeploy: if std.isArray(v=extraDeploy) then extraDeploy else [extraDeploy] },
  // Array of extra objects to deploy with the release
  //
  // **Note:** This function appends passed data to existing values
  withExtraDeployMixin(extraDeploy): { extraDeploy+: if std.isArray(v=extraDeploy) then extraDeploy else [extraDeploy] },
  // Mounts that are only mapped into the init-containers. Can be used for additional preconfiguration.
  withExtraInitVolumeMounts(extraInitVolumeMounts): { extraInitVolumeMounts: if std.isArray(v=extraInitVolumeMounts) then extraInitVolumeMounts else [extraInitVolumeMounts] },
  // Mounts that are only mapped into the init-containers. Can be used for additional preconfiguration.
  //
  // **Note:** This function appends passed data to existing values
  withExtraInitVolumeMountsMixin(extraInitVolumeMounts): { extraInitVolumeMounts+: if std.isArray(v=extraInitVolumeMounts) then extraInitVolumeMounts else [extraInitVolumeMounts] },
  // **DEPRECATED** Additional volume mounts for init containers and the Gitea main container
  withExtraVolumeMounts(extraVolumeMounts): { extraVolumeMounts: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] },
  // **DEPRECATED** Additional volume mounts for init containers and the Gitea main container
  //
  // **Note:** This function appends passed data to existing values
  withExtraVolumeMountsMixin(extraVolumeMounts): { extraVolumeMounts+: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] },
  // Additional volumes to mount to the Gitea deployment
  withExtraVolumes(extraVolumes): { extraVolumes: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] },
  // Additional volumes to mount to the Gitea deployment
  //
  // **Note:** This function appends passed data to existing values
  withExtraVolumesMixin(extraVolumes): { extraVolumes+: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] },
  withGatewayAPI(gatewayAPI): { gatewayAPI: gatewayAPI },
  // **Note:** This function merges passed data with existing values
  withGatewayAPIMixin(gatewayAPI): { gatewayAPI+: gatewayAPI },
  withGitea(gitea): { gitea: gitea },
  // **Note:** This function merges passed data with existing values
  withGiteaMixin(gitea): { gitea+: gitea },
  withGlobal(global): { global: global },
  // **Note:** This function merges passed data with existing values
  withGlobalMixin(global): { global+: global },
  withImage(image): { image: image },
  // **Note:** This function merges passed data with existing values
  withImageMixin(image): { image+: image },
  // Secret to use for pulling the image
  withImagePullSecrets(imagePullSecrets): { imagePullSecrets: if std.isArray(v=imagePullSecrets) then imagePullSecrets else [imagePullSecrets] },
  // Secret to use for pulling the image
  //
  // **Note:** This function appends passed data to existing values
  withImagePullSecretsMixin(imagePullSecrets): { imagePullSecrets+: if std.isArray(v=imagePullSecrets) then imagePullSecrets else [imagePullSecrets] },
  withIngress(ingress): { ingress: ingress },
  // **Note:** This function merges passed data with existing values
  withIngressMixin(ingress): { ingress+: ingress },
  withInitContainers(initContainers): { initContainers: initContainers },
  // **Note:** This function merges passed data with existing values
  withInitContainersMixin(initContainers): { initContainers+: initContainers },
  // Path to mount the scripts consumed from the Secrets
  //
  // Default: `"/usr/sbinx"`
  withInitContainersScriptsVolumeMountPath(initContainersScriptsVolumeMountPath): { initContainersScriptsVolumeMountPath: initContainersScriptsVolumeMountPath },
  // Bash shell script copied verbatim to the start of the init-container.
  //
  // Default: `""`
  withInitPreScript(initPreScript): { initPreScript: initPreScript },
  // An explicit namespace to deploy gitea into. Defaults to the release namespace if not specified
  //
  // Default: `""`
  withNamespace(namespace): { namespace: namespace },
  // NodeSelector for the deployment
  withNodeSelector(nodeSelector): { nodeSelector: nodeSelector },
  // NodeSelector for the deployment
  //
  // **Note:** This function merges passed data with existing values
  withNodeSelectorMixin(nodeSelector): { nodeSelector+: nodeSelector },
  withOpenshift(openshift): { openshift: openshift },
  // **Note:** This function merges passed data with existing values
  withOpenshiftMixin(openshift): { openshift+: openshift },
  withPersistence(persistence): { persistence: persistence },
  // **Note:** This function merges passed data with existing values
  withPersistenceMixin(persistence): { persistence+: persistence },
  // Pod disruption budget
  withPodDisruptionBudget(podDisruptionBudget): { podDisruptionBudget: podDisruptionBudget },
  // Pod disruption budget
  //
  // **Note:** This function merges passed data with existing values
  withPodDisruptionBudgetMixin(podDisruptionBudget): { podDisruptionBudget+: podDisruptionBudget },
  // Pod security context. On non-OpenShift clusters the chart defaults `fsGroup` to `1000` when this map is empty.
  withPodSecurityContext(podSecurityContext): { podSecurityContext: podSecurityContext },
  // Pod security context. On non-OpenShift clusters the chart defaults `fsGroup` to `1000` when this map is empty.
  //
  // **Note:** This function merges passed data with existing values
  withPodSecurityContextMixin(podSecurityContext): { podSecurityContext+: podSecurityContext },
  // Additional init containers to run in the pod after gitea runs it owns init containers.
  withPostExtraInitContainers(postExtraInitContainers): { postExtraInitContainers: if std.isArray(v=postExtraInitContainers) then postExtraInitContainers else [postExtraInitContainers] },
  // Additional init containers to run in the pod after gitea runs it owns init containers.
  //
  // **Note:** This function appends passed data to existing values
  withPostExtraInitContainersMixin(postExtraInitContainers): { postExtraInitContainers+: if std.isArray(v=postExtraInitContainers) then postExtraInitContainers else [postExtraInitContainers] },
  withPostgresql(postgresql): { postgresql: postgresql },
  withPostgresqlHa(postgresqlHa): { 'postgresql-ha': postgresqlHa },
  // **Note:** This function merges passed data with existing values
  withPostgresqlHaMixin(postgresqlHa): { 'postgresql-ha'+: postgresqlHa },
  // **Note:** This function merges passed data with existing values
  withPostgresqlMixin(postgresql): { postgresql+: postgresql },
  // Additional init containers to run in the pod before gitea runs it owns init containers.
  withPreExtraInitContainers(preExtraInitContainers): { preExtraInitContainers: if std.isArray(v=preExtraInitContainers) then preExtraInitContainers else [preExtraInitContainers] },
  // Additional init containers to run in the pod before gitea runs it owns init containers.
  //
  // **Note:** This function appends passed data to existing values
  withPreExtraInitContainersMixin(preExtraInitContainers): { preExtraInitContainers+: if std.isArray(v=preExtraInitContainers) then preExtraInitContainers else [preExtraInitContainers] },
  // priorityClassName for the deployment
  //
  // Default: `""`
  withPriorityClassName(priorityClassName): { priorityClassName: priorityClassName },
  // number of replicas for the deployment
  //
  // Default: `1`
  withReplicaCount(replicaCount): { replicaCount: replicaCount },
  // Kubernetes resources
  withResources(resources): { resources: resources },
  // Kubernetes resources
  //
  // **Note:** This function merges passed data with existing values
  withResourcesMixin(resources): { resources+: resources },
  withRoute(route): { route: route },
  // **Note:** This function merges passed data with existing values
  withRouteMixin(route): { route+: route },
  // Use an alternate scheduler, e.g. "stork"
  //
  // Default: `""`
  withSchedulerName(schedulerName): { schedulerName: schedulerName },
  // Run init and Gitea containers as a specific securityContext
  withSecurityContext(securityContext): { securityContext: securityContext },
  // Run init and Gitea containers as a specific securityContext
  //
  // **Note:** This function merges passed data with existing values
  withSecurityContextMixin(securityContext): { securityContext+: securityContext },
  withService(service): { service: service },
  withServiceAccount(serviceAccount): { serviceAccount: serviceAccount },
  // **Note:** This function merges passed data with existing values
  withServiceAccountMixin(serviceAccount): { serviceAccount+: serviceAccount },
  // **Note:** This function merges passed data with existing values
  withServiceMixin(service): { service+: service },
  withSigning(signing): { signing: signing },
  // **Note:** This function merges passed data with existing values
  withSigningMixin(signing): { signing+: signing },
  withStrategy(strategy): { strategy: strategy },
  // **Note:** This function merges passed data with existing values
  withStrategyMixin(strategy): { strategy+: strategy },
  withTest(test): { test: test },
  // **Note:** This function merges passed data with existing values
  withTestMixin(test): { test+: test },
  // Tolerations for the deployment
  withTolerations(tolerations): { tolerations: if std.isArray(v=tolerations) then tolerations else [tolerations] },
  // Tolerations for the deployment
  //
  // **Note:** This function appends passed data to existing values
  withTolerationsMixin(tolerations): { tolerations+: if std.isArray(v=tolerations) then tolerations else [tolerations] },
  // TopologySpreadConstraints for the deployment
  withTopologySpreadConstraints(topologySpreadConstraints): { topologySpreadConstraints: if std.isArray(v=topologySpreadConstraints) then topologySpreadConstraints else [topologySpreadConstraints] },
  // TopologySpreadConstraints for the deployment
  //
  // **Note:** This function appends passed data to existing values
  withTopologySpreadConstraintsMixin(topologySpreadConstraints): { topologySpreadConstraints+: if std.isArray(v=topologySpreadConstraints) then topologySpreadConstraints else [topologySpreadConstraints] },
  withValkey(valkey): { valkey: valkey },
  withValkeyCluster(valkeyCluster): { 'valkey-cluster': valkeyCluster },
  // **Note:** This function merges passed data with existing values
  withValkeyClusterMixin(valkeyCluster): { 'valkey-cluster'+: valkeyCluster },
  // **Note:** This function merges passed data with existing values
  withValkeyMixin(valkey): { valkey+: valkey },
}
