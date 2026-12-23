; ============================================================================
; Function: sub_FFF0546D
; Address:  0xFFF0546D - 0xFFF05483 (size=22 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF0562D (sub_FFF05600) [Code_Near_Call]
;   <- 0xFFF1B8A4 (sub_FFF1B771) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF175AE (sub_FFF175AE) [Code_Near_Jump]
; ============================================================================

sub_FFF0546D:
  ; XREF IN: 0xFFF0562D(Code_Near_Call), 0xFFF1B8A4(Code_Near_Call)
  FFF0546D  6605              mov.l   #0, r5
  FFF0546F  73515FB600        add     #0B65Fh, r5, r1
  FFF05474  FB2252890000      mov.l   #byte_8952, r2  ; XREF OUT: 0x00008952:byte_8952
  FFF0547A  4351              sub     r5, r1
  FFF0547C  75436C            mov.l   #6Ch, r3 ; 'l'
  FFF0547F  042F2101          bra.a   sub_FFF175AE  ; XREF OUT: 0xFFF175AE:sub_FFF175AE
