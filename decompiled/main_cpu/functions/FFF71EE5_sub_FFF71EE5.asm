; ============================================================================
; Function: sub_FFF71EE5
; Address:  0xFFF71EE5 - 0xFFF71F09 (size=36 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF73150 (sub_FFF730B0) [Code_Near_Call]
;   <- 0xFFF73312 (sub_FFF730B0) [Code_Near_Call]
;   <- 0xFFF7339D (sub_FFF730B0) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF71E82 (sub_FFF71E82) [Code_Near_Call]
; ============================================================================

sub_FFF71EE5:
  ; XREF IN: 0xFFF73150(Code_Near_Call), 0xFFF73312(Code_Near_Call), 0xFFF7339D(Code_Near_Call)
  FFF71EE5  6E68              pushm   r6-r8
  FFF71EE7  EF37              mov.l   r3, r7
  FFF71EE9  EF26              mov.l   r2, r6
  FFF71EEB  EF18              mov.l   r1, r8
  FFF71EED  2E11              bra.b   loc_FFF71EFE  ; XREF OUT: 0xFFF71EFE:loc_FFF71EFE
loc_FFF71EEF:
  ; XREF IN: 0xFFF71F04(Code_Near_Jump)
  FFF71EEF  EF81              mov.l   r8, r1
  FFF71EF1  EF62              mov.l   r6, r2
  FFF71EF3  EF73              mov.l   r7, r3
  FFF71EF5  398DFF            bsr.w   sub_FFF71E82  ; XREF OUT: 0xFFF71E82:sub_FFF71E82
  FFF71EF8  6101              cmp     #0, r1
  FFF71EFA  210C              bne.b   loc_FFF71F06  ; XREF OUT: 0xFFF71F06:loc_FFF71F06
  FFF71EFC  6266              add     #6, r6
loc_FFF71EFE:
  ; XREF IN: 0xFFF71EED(Code_Near_Jump)
  FFF71EFE  DC65              mov.w   [r6], r5
  FFF71F00  6601              mov.l   #0, r1
  FFF71F02  6105              cmp     #0, r5
  FFF71F04  28EB              bge.b   loc_FFF71EEF  ; XREF OUT: 0xFFF71EEF:loc_FFF71EEF
loc_FFF71F06:
  ; XREF IN: 0xFFF71EFA(Code_Near_Jump)
  FFF71F06  3F6803            rtsd    #0Ch, r6-r8
