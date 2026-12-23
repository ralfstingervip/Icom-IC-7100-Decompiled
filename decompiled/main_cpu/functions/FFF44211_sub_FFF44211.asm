; ============================================================================
; Function: sub_FFF44211
; Address:  0xFFF44211 - 0xFFF44226 (size=21 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF28DC9 (sub_FFF28C7C) [Code_Near_Call]
;   <- 0xFFF28F46 (sub_FFF28ED0) [Code_Near_Call]
;   <- 0xFFF290AB (sub_FFF28FBC) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF45E01 (sub_FFF45E01) [Code_Near_Call]
;   -> 0xFFF45E0F (sub_FFF45E0F) [Code_Near_Call]
; ============================================================================

sub_FFF44211:
  ; XREF IN: 0xFFF28DC9(Code_Near_Call), 0xFFF28F46(Code_Near_Call), 0xFFF290AB(Code_Near_Call)
  FFF44211  05F01B00          bsr.a   sub_FFF45E01  ; XREF OUT: 0xFFF45E01:sub_FFF45E01
  FFF44215  6101              cmp     #0, r1
  FFF44217  200E              beq.b   loc_FFF44225  ; XREF OUT: 0xFFF44225:loc_FFF44225
  FFF44219  05F61B00          bsr.a   sub_FFF45E0F  ; XREF OUT: 0xFFF45E0F:sub_FFF45E0F
  FFF4421D  FB5283DB0000      mov.l   #byte_DB83, r5  ; XREF OUT: 0x0000DB83:byte_DB83
  FFF44223  F055              bset    #5, [r5].b
loc_FFF44225:
  ; XREF IN: 0xFFF44217(Code_Near_Jump)
  FFF44225  02                rts
