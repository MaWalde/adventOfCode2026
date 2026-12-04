{{/*
  Count grid-aligned and rotated squares.
  Input: grid and treeRows.
  Output: JSON containing part1 and part2.
*/}}

{{- define "day03.countSquares" -}}

{{- $grid := .grid }}
{{- $treeRows := .treeRows }}
{{- $lastY := sub (len $grid) 1 }}
{{- $part1 := 0 }}
{{- $part2 := 0 }}

{{- range $ay, $aXs := $treeRows }}
  {{- range $ax := $aXs }}

    {{- $stopY := int (min (add $ay $ax 1) $lastY) }}

    {{- range $by := untilStep $ay $stopY 1 }}
      {{- $dy := sub $by $ay }}
      {{- $maxBX := add $ax (sub $lastY $by) }}

      {{- range $bx := index $treeRows $by }}

        {{- if le $bx $ax }}
          {{- continue }}
        {{- end }}

        {{- if gt $bx $maxBX }}
          {{- break }}
        {{- end }}

        {{- $dx := sub $bx $ax }}

        {{- $cornerD := index $grid (add $ay $dx) (sub $ax $dy) }}

        {{- if eq $cornerD "#" }}
          {{- $cornerC := index $grid (add $by $dx) (sub $bx $dy) }}

          {{- if eq $cornerC "#" }}
            {{- $part2 = add $part2 1 }}

            {{- if eq $dy 0 }}
              {{- $part1 = add $part1 1 }}
            {{- end }}
          {{- end }}
        {{- end }}

      {{- end }}
    {{- end }}
  {{- end }}
{{- end }}

{{- dict "part1" $part1 "part2" $part2 | toJson -}}
{{- end }}