; ============================================================================
; Function: sub_FFF53CC9
; Address:  0xFFF53CC9 - 0xFFF53CE1 (size=24 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF5363E (sub_FFF5363A) [Code_Near_Call]
;   <- 0xFFF5365C (sub_FFF53658) [Code_Near_Call]
;   <- 0xFFF53678 (sub_FFF53676) [Code_Near_Call]
;   <- 0xFFF53778 (sub_FFF53762) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF7B5FB (sub_FFF7B5FB) [Code_Near_Call]
; Strings referenced (1):
;   0xFFF9EF0C: '        '
; ============================================================================

sub_FFF53CC9:
  ; XREF IN: 0xFFF5363E(Code_Near_Call), 0xFFF5365C(Code_Near_Call), 0xFFF53678(Code_Near_Call), 0xFFF53778(Code_Near_Call)
  FFF53CC9  FB220CEFF9FF      mov.l   #asc_FFF9EF0C, r2; "        "  ; XREF OUT: 0xFFF9EF0C:asc_FFF9EF0C
  FFF53CCF  FB12C6F10000      mov.l   #byte_F1C6, r1  ; XREF OUT: 0x0000F1C6:byte_F1C6
  FFF53CD5  6683              mov.l   #8, r3
  FFF53CD7  05247902          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF53CDB  6101              cmp     #0, r1
  FFF53CDD  FCDB10            sceq.l  r1
  FFF53CE0  02                rts
