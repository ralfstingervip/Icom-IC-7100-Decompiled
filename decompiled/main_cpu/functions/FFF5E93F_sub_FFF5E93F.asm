; ============================================================================
; Function: sub_FFF5E93F
; Address:  0xFFF5E93F - 0xFFF5E95A (size=27 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF5F75F (sub_FFF5F6C0) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF5CDFA (sub_FFF5CDFA) [Code_Near_Call]
;   -> 0xFFF5E2BC (sub_FFF5E2BC) [Code_Near_Call]
;   -> 0xFFF5E772 (sub_FFF5E772) [Code_Near_Call]
; ============================================================================

sub_FFF5E93F:
  ; XREF IN: 0xFFF5F75F(Code_Near_Call)
  FFF5E93F  7100C8            add     #-38h, sp, sp
  FFF5E942  EF01              mov.l   sp, r1
  FFF5E944  39B6E4            bsr.w   sub_FFF5CDFA  ; XREF OUT: 0xFFF5CDFA:sub_FFF5CDFA
  FFF5E947  EF02              mov.l   sp, r2
  FFF5E949  FB123B160100      mov.l   #byte_1163B, r1  ; XREF OUT: 0x0001163B:byte_1163B
  FFF5E94F  396DF9            bsr.w   sub_FFF5E2BC  ; XREF OUT: 0xFFF5E2BC:sub_FFF5E2BC
  FFF5E952  6101              cmp     #0, r1
  FFF5E954  1C                bne.s   loc_FFF5E958  ; XREF OUT: 0xFFF5E958:loc_FFF5E958
  FFF5E955  391DFE            bsr.w   sub_FFF5E772  ; XREF OUT: 0xFFF5E772:sub_FFF5E772
loc_FFF5E958:
  ; XREF IN: 0xFFF5E954(Code_Near_Jump)
  FFF5E958  670E              rtsd    #0Eh
