; ============================================================================
; Function: sub_FFF10EC0
; Address:  0xFFF10EC0 - 0xFFF10EC9 (size=9 bytes, chunks=1)
; Callers (21):
;   <- 0xFFF0F5B0 (sub_FFF0F487) [Code_Near_Call]
;   <- 0xFFF10999 (sub_FFF107BA) [Code_Near_Call]
;   <- 0xFFF10F2D (sub_FFF10F2B) [Code_Near_Call]
;   <- 0xFFF122F2 (sub_FFF122E3) [Code_Near_Call]
;   <- 0xFFF123C5 (sub_FFF123AE) [Code_Near_Call]
;   <- 0xFFF123EC (sub_FFF123AE) [Code_Near_Call]
;   <- 0xFFF1D939 (sub_FFF1D8CA) [Code_Near_Call]
;   <- 0xFFF1E476 (sub_FFF1E125) [Code_Near_Call]
;   <- 0xFFF21058 (sub_FFF2103B) [Code_Near_Call]
;   <- 0xFFF268CD (sub_FFF268CD) [Code_Near_Call]
;   <- 0xFFF36EE0 (sub_FFF36ED6) [Code_Near_Call]
;   <- 0xFFF3BF24 (sub_FFF3BEEE) [Code_Near_Call]
;   <- 0xFFF46BA9 (sub_FFF46A7B) [Code_Near_Call]
;   <- 0xFFF4B6CB (sub_FFF4B6C2) [Code_Near_Call]
;   <- 0xFFF4C6CE (sub_FFF4C6B3) [Code_Near_Call]
;   <- 0xFFF53254 (sub_FFF53238) [Code_Near_Call]
;   <- 0xFFF65883 (sub_FFF6587F) [Code_Near_Call]
;   <- 0xFFF6A14E (sub_FFF6A105) [Code_Near_Call]
;   <- 0xFFF6A228 (sub_FFF6A226) [Code_Near_Call]
;   <- 0xFFF6A69F (sub_FFF6A2BA) [Code_Near_Call]
;   <- 0xFFF6A74F (sub_FFF6A2BA) [Code_Near_Call]
; ============================================================================

sub_FFF10EC0:
  ; XREF IN: 0xFFF0F5B0(Code_Near_Call), 0xFFF10999(Code_Near_Call), 0xFFF10F2D(Code_Near_Call), 0xFFF122F2(Code_Near_Call), 0xFFF123C5(Code_Near_Call), 0xFFF123EC(Code_Near_Call), 0xFFF1D939(Code_Near_Call), 0xFFF1E476(Code_Near_Call), ... (+13)
  FFF10EC0  FB4210040000      mov.l   #byte_410, r4  ; XREF OUT: 0x00000410:byte_410
  FFF10EC6  5841              movu.b  [r4], r1
  FFF10EC8  02                rts
