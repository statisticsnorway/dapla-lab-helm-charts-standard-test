{{/*
Resolve the image for tjeneste.version. The version is the version combination without build timestamp
(e.g. "r4.6.0"), which is mapped to the newest image tag in tjeneste.imageTags. Saved configurations
containing a full tag with build timestamp (e.g. "r4.6.0-2026.12.08T09_34Z") are mapped to the newest image as well.
Unknown versions are used as-is.
*/}}
{{- define "rstudio.image" -}}
{{- $version := .Values.tjeneste.version | toString -}}
{{- $base := regexReplaceAll "-[0-9]{4}\\.[0-9]{2}\\.[0-9]{2}T[0-9]{2}_[0-9]{2}Z$" $version "" -}}
{{- $tag := index (.Values.tjeneste.imageTags | default dict) $base | default $version -}}
{{- printf "europe-north1-docker.pkg.dev/artifact-registry-5n/dapla-lab-docker/onyxia/rstudio:%s" $tag -}}
{{- end -}}
