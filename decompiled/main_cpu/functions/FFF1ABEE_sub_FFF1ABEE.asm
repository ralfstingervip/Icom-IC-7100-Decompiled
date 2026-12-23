; ============================================================================
; Function: sub_FFF1ABEE
; Address:  0xFFF1ABEE - 0xFFF1ABFD (size=15 bytes, chunks=1)
; Callers (9):
;   <- 0xFFF07539 (sub_FFF0752D) [Code_Near_Call]
;   <- 0xFFF076E6 (sub_FFF076D6) [Code_Near_Call]
;   <- 0xFFF078B7 (sub_FFF07847) [Code_Near_Call]
;   <- 0xFFF08091 (sub_FFF08046) [Code_Near_Call]
;   <- 0xFFF08E59 (sub_FFF08DD6) [Code_Near_Call]
;   <- 0xFFF08EC0 (sub_FFF08DD6) [Code_Near_Call]
;   <- 0xFFF0A122 (sub_FFF0A0F0) [Code_Near_Call]
;   <- 0xFFF0A135 (sub_FFF0A0F0) [Code_Near_Call]
;   <- 0xFFF0A55D (sub_FFF0A529) [Code_Near_Call]
; ============================================================================

sub_FFF1ABEE:
  ; XREF IN: 0xFFF07539(Code_Near_Call), 0xFFF076E6(Code_Near_Call), 0xFFF078B7(Code_Near_Call), 0xFFF08091(Code_Near_Call), 0xFFF08E59(Code_Near_Call), 0xFFF08EC0(Code_Near_Call), 0xFFF0A122(Code_Near_Call), 0xFFF0A135(Code_Near_Call), ... (+1)
  FFF1ABEE  0A                bra.s   loc_FFF1ABF8  ; XREF OUT: 0xFFF1ABF8:loc_FFF1ABF8
loc_FFF1ABEF:
  ; XREF IN: 0xFFF1ABFA(Code_Near_Jump)
  FFF1ABEF  FD3825            movu.b  [r2+], r5
  FFF1ABF2  6013              sub     #1, r3
  FFF1ABF4  C315              mov.b   r5, [r1]
  FFF1ABF6  6011              sub     #1, r1
loc_FFF1ABF8:
  ; XREF IN: 0xFFF1ABEE(Code_Near_Jump)
  FFF1ABF8  6103              cmp     #0, r3
  FFF1ABFA  21F5              bne.b   loc_FFF1ABEF  ; XREF OUT: 0xFFF1ABEF:loc_FFF1ABEF
  FFF1ABFC  02                rts
