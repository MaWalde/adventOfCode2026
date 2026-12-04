{{/*
  Read raw input from a chart file.
  Arguments:
    files: Helm Files object
    path:  Input file path
*/}}

{{- define "aoc.input.read" -}}

{{- $path := required "Input file path is required" .path }}
{{- $raw := .files.Get $path }}

{{- if eq $raw "" }}
  {{- fail (printf "Input file '%s' is missing or empty" $path) }}
{{- end }}

{{- $raw -}}

{{- end -}}


{{/*
  Read input as a list of lines.
  Preserves whitespace and empty lines.
  Normalizes Windows line endings.
  Returns: JSON array
*/}}

{{- define "aoc.input.readLines" -}}

{{- $raw := include "aoc.input.read" . }}
{{- $raw = replace "\r\n" "\n" $raw }}
{{- $raw = trimSuffix "\n" $raw }}

{{- splitList "\n" $raw | mustToJson -}}

{{- end -}}