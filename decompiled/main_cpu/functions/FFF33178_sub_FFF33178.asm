; ============================================================================
; Function: sub_FFF33178
; Address:  0xFFF33178 - 0xFFF33195 (size=29 bytes, chunks=1)
; Callers (17):
;   <- 0xFFF2F101 (sub_FFF2E6C3) [Code_Near_Call]
;   <- 0xFFF2F1CD (sub_FFF2E6C3) [Code_Near_Call]
;   <- 0xFFF32E53 (sub_FFF32E1E) [Code_Near_Call]
;   <- 0xFFF33068 (sub_FFF32F4A) [Code_Near_Call]
;   <- 0xFFF33077 (sub_FFF32F4A) [Code_Near_Call]
;   <- 0xFFF33086 (sub_FFF32F4A) [Code_Near_Call]
;   <- 0xFFF33090 (sub_FFF32F4A) [Code_Near_Call]
;   <- 0xFFF330A7 (sub_FFF32F4A) [Code_Near_Call]
;   <- 0xFFF330B6 (sub_FFF32F4A) [Code_Near_Call]
;   <- 0xFFF332E4 (sub_FFF3324E) [Code_Near_Call]
;   <- 0xFFF3375C (sub_FFF33682) [Code_Near_Call]
;   <- 0xFFF3378E (sub_FFF33682) [Code_Near_Call]
;   <- 0xFFF337B9 (sub_FFF33682) [Code_Near_Call]
;   <- 0xFFF337CE (sub_FFF33682) [Code_Near_Call]
;   <- 0xFFF33AEC (sub_FFF33A74) [Code_Near_Call]
;   <- 0xFFF33B02 (sub_FFF33A74) [Code_Near_Call]
;   <- 0xFFF33B28 (sub_FFF33A74) [Code_Near_Call]
; ============================================================================

sub_FFF33178:
  ; XREF IN: 0xFFF2F101(Code_Near_Call), 0xFFF2F1CD(Code_Near_Call), 0xFFF32E53(Code_Near_Call), 0xFFF33068(Code_Near_Call), 0xFFF33077(Code_Near_Call), 0xFFF33086(Code_Near_Call), 0xFFF33090(Code_Near_Call), 0xFFF330A7(Code_Near_Call), ... (+9)
  FFF33178  6604              mov.l   #0, r4
  FFF3317A  5B33              movu.b  r3, r3
  FFF3317C  2E14              bra.b   loc_FFF33190  ; XREF OUT: 0xFFF33190:loc_FFF33190
loc_FFF3317E:
  ; XREF IN: 0xFFF33192(Code_Near_Jump)
  FFF3317E  5825              movu.b  [r2], r5
  FFF33180  755530            cmp     #30h, r5 ; '0'
  FFF33183  1D                bne.s   loc_FFF33188  ; XREF OUT: 0xFFF33188:loc_FFF33188
  FFF33184  F8140F            mov.b   #0Fh, [r1]
  FFF33187  0B                bra.s   loc_FFF3318A  ; XREF OUT: 0xFFF3318A:loc_FFF3318A
loc_FFF33188:
  ; XREF IN: 0xFFF33183(Code_Near_Jump)
  FFF33188  C315              mov.b   r5, [r1]
loc_FFF3318A:
  ; XREF IN: 0xFFF33187(Code_Near_Jump)
  FFF3318A  6211              add     #1, r1
  FFF3318C  6212              add     #1, r2
  FFF3318E  6214              add     #1, r4
loc_FFF33190:
  ; XREF IN: 0xFFF3317C(Code_Near_Jump)
  FFF33190  4734              cmp     r3, r4
  FFF33192  29EC              blt.b   loc_FFF3317E  ; XREF OUT: 0xFFF3317E:loc_FFF3317E
  FFF33194  02                rts
