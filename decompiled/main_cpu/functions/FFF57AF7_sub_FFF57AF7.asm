; ============================================================================
; Function: sub_FFF57AF7
; Address:  0xFFF57AF7 - 0xFFF57B0A (size=19 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF119EE (sub_FFF110E6) [Code_Near_Call]
;   <- 0xFFF11AA4 (sub_FFF11A7B) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF7B5FB (sub_FFF7B5FB) [Code_Near_Call]
; Strings referenced (1):
;   0xFFF9CD60: '                    '
; ============================================================================

sub_FFF57AF7:
  ; XREF IN: 0xFFF119EE(Code_Near_Call), 0xFFF11AA4(Code_Near_Call)
  FFF57AF7  FB2260CDF9FF      mov.l   #asc_FFF9CD60, r2; "                    "  ; XREF OUT: 0xFFF9CD60:asc_FFF9CD60
  FFF57AFD  754314            mov.l   #14h, r3
  FFF57B00  05FB3A02          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF57B04  6101              cmp     #0, r1
  FFF57B06  FCDB10            sceq.l  r1
  FFF57B09  02                rts
