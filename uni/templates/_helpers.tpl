{{/*
Return the base chart name
*/}}
{{- define "spicedb-bundle.name" -}}
{{ .Chart.Name }}
{{- end }}


{{/*
Return the full name for the release
*/}}
{{- define "spicedb-bundle.fullname" -}}
{{ printf "%s" (include "spicedb-bundle.name" .) }}
{{- end }}


{{/*
==========================
==   SpiceDB helpers    ==
==========================
*/}}

{{/*
Short name for SpiceDB
*/}}
{{- define "spicedb.name" -}}
spicedb
{{- end }}

{{/*
Full name for SpiceDB
*/}}
{{- define "spicedb.fullname" -}}
{{ include "spicedb-bundle.name" . }}-spicedb
{{- end }}

{{/*
Labels for SpiceDB
*/}}
{{- define "spicedb.labels" -}}
app.kubernetes.io/name: {{ include "spicedb.name" . }}
app.kubernetes.io/instance: {{ .Release.Name }}
app.kubernetes.io/part-of: {{ include "spicedb-bundle.name" . }}
{{- end }}

{{/*
Selector labels for SpiceDB
*/}}
{{- define "spicedb.selectorLabels" -}}
app: {{ include "spicedb.name" . }}
{{- end }}


{{/*
==========================
==   UI helpers         ==
==========================
*/}}

{{/*
Short name for SpiceDB UI
*/}}
{{- define "spicedb-ui.name" -}}
spicedb-ui
{{- end }}

{{/*
Full name for SpiceDB UI
*/}}
{{- define "spicedb-ui.fullname" -}}
{{ include "spicedb-bundle.name" . }}-ui
{{- end }}

{{/*
Labels for SpiceDB UI
*/}}
{{- define "spicedb-ui.labels" -}}
app.kubernetes.io/name: {{ include "spicedb-ui.name" . }}
app.kubernetes.io/instance: {{ .Release.Name }}
app.kubernetes.io/part-of: {{ include "spicedb-bundle.name" . }}
{{- end }}

{{/*
Selector labels for SpiceDB UI
*/}}
{{- define "spicedb-ui.selectorLabels" -}}
app: {{ include "spicedb-ui.name" . }}
{{- end }}
