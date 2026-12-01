{{/*
Build a frequency dictionary from a list of IDs.
Returns a JSON object.
*/}}
{{- define "aoc.day01.countIDs" -}}

  {{- $counts := dict -}}

  {{- range . -}}
    {{- $id := trim . -}}

    {{- if $id -}}
      {{- if not (regexMatch "^[0-9]+$" $id) -}}
        {{- fail (printf "Invalid ID: %q" $id) -}}
      {{- end -}}

      {{- $count := get $counts $id | default 0 -}}
      {{- $_ := set $counts $id (add1 $count) -}}
    {{- end -}}
  {{- end -}}

  {{- mustToJson $counts -}}

{{- end -}}


{{/*
Select the most or least frequent IDs.
Parameters: counts, mode, limit.
Returns selected IDs and their product as JSON.
*/}}
{{- define "aoc.day01.selectIDs" -}}

  {{- $counts := .counts -}}
  {{- $mode := .mode -}}
  {{- $limit := int .limit -}}

  {{- if not (or (eq $mode "max") (eq $mode "min")) -}}
    {{- fail (printf "Invalid mode: %q" $mode) -}}
  {{- end -}}

  {{- if or (lt $limit 1) (gt $limit (len $counts)) -}}
    {{- fail (printf "Cannot select %d IDs from %d unique IDs" $limit (len $counts)) -}}
  {{- end -}}

  {{- $ids := list -}}
  {{- $product := 1 -}}
  {{- $keys := keys $counts -}}

  {{- range until $limit -}}

    {{- $bestID := "" -}}
    {{- $bestCount := 0 -}}

    {{- range $id := $keys -}}
      {{- if not (has $id $ids) -}}

        {{- $count := int (get $counts $id) -}}

        {{- if or
          (eq $bestID "")
          (and (eq $mode "max") (gt $count $bestCount))
          (and (eq $mode "min") (lt $count $bestCount))
          (and (eq $count $bestCount) (lt $id $bestID))
        -}}

          {{- $bestID = $id -}}
          {{- $bestCount = $count -}}

        {{- end -}}
      {{- end -}}
    {{- end -}}

    {{- $ids = append $ids $bestID -}}
    {{- $product = mul $product (atoi $bestID) -}}

  {{- end -}}

  {{- dict "ids" $ids "product" (toString $product) | mustToJson -}}

{{- end -}}