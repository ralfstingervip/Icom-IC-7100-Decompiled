; ============================================================================
; Function: sub_FFF01136
; Address:  0xFFF01136 - 0xFFF01152 (size=28 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF008BF (sub_FFF008A2) [Code_Near_Call]
; ============================================================================

sub_FFF01136:
  ; XREF IN: 0xFFF008BF(Code_Near_Call)
  FFF01136  FB42C8350100      mov.l   #byte_135C8, r4  ; XREF OUT: 0x000135C8:byte_135C8
  FFF0113C  5B11              movu.b  r1, r1
  FFF0113E  4B14              add     r1, r4
  FFF01140  5845              movu.b  [r4], r5
  FFF01142  6603              mov.l   #0, r3
  FFF01144  6105              cmp     #0, r5
  FFF01146  2509              bleu.b  loc_FFF0114F  ; XREF OUT: 0xFFF0114F:loc_FFF0114F
  FFF01148  6015              sub     #1, r5
  FFF0114A  C345              mov.b   r5, [r4]
  FFF0114C  FB36FF            mov.l   #-1, r3
loc_FFF0114F:
  ; XREF IN: 0xFFF01146(Code_Near_Jump)
  FFF0114F  EF31              mov.l   r3, r1
  FFF01151  02                rts
