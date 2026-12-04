{{/*
  Parse and validate input.
  Input: lines and output dictionary.
  Populates: grid, treeRows, treeCount, height, width.
*/}}

{{- define "day03.parseForest" -}}

{{- $grid := list }}
{{- $treeRows := list }}
{{- $treeCount := 0 }}
{{- $width := 0 }}

{{- range $lineIndex, $rawLine := .lines }}
  {{- $line := trim $rawLine }}

  {{- if not $line }}
    {{- continue }}
  {{- end }}

  {{- $row := splitList "" $line }}

  {{- if eq $width 0 }}
    {{- $width = len $row }}
  {{- end }}

  {{- if ne (len $row) $width }}
    {{- fail (printf "Invalid row width at line %d" (add $lineIndex 1)) }}
  {{- end }}

  {{- $treeXs := list }}

  {{- range $x, $cell := $row }}
    {{- if eq $cell "#" }}
      {{- $treeXs = append $treeXs $x }}
    {{- else if ne $cell "." }}
      {{- fail (printf "Invalid character at line %d, column %d" (add $lineIndex 1) (add $x 1)) }}
    {{- end }}
  {{- end }}

  {{- $grid = append $grid $row }}
  {{- $treeRows = append $treeRows $treeXs }}
  {{- $treeCount = add $treeCount (len $treeXs) }}

{{- end }}

{{- if not $grid }}
  {{- fail "Input file is empty" }}
{{- end }}

{{- $_ := set .out "grid" $grid }}
{{- $_ := set .out "treeRows" $treeRows }}
{{- $_ := set .out "treeCount" $treeCount }}
{{- $_ := set .out "height" (len $grid) }}
{{- $_ := set .out "width" $width }}

{{- end -}}