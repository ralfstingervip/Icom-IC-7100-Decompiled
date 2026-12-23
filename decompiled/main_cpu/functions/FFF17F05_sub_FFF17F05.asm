; ============================================================================
; Function: sub_FFF17F05
; Address:  0xFFF17F05 - 0xFFF17F4A (size=69 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF17ED5 (sub_FFF17E1C) [Code_Near_Call]
;   <- 0xFFF1800A (sub_FFF17DE2) [Code_Near_Call]
; ============================================================================

sub_FFF17F05:
  ; XREF IN: 0xFFF17ED5(Code_Near_Call), 0xFFF1800A(Code_Near_Call)
  FFF17F05  6040              sub     #4, sp
  FFF17F07  FB32B5A80000      mov.l   #byte_A8B5, r3  ; XREF OUT: 0x0000A8B5:byte_A8B5
  FFF17F0D  C030              mov.b   [r3], 4+var_4[sp]
  FFF17F0F  F405              btst    #5, [sp].b
  FFF17F11  FCDB52            scgeu.l r5
  FFF17F14  EF54              mov.l   r5, r4
  FFF17F16  F404              btst    #4, [sp].b
  FFF17F18  FCDB52            scgeu.l r5
  FFF17F1B  5754              or      r5, r4
  FFF17F1D  2129              bne.b   loc_FFF17F46  ; XREF OUT: 0xFFF17F46:loc_FFF17F46
  FFF17F1F  FB2258060000      mov.l   #byte_658, r2  ; XREF OUT: 0x00000658:byte_658
  FFF17F25  EC24              mov.l   [r2], r4
  FFF17F27  714501            add     #1, r4, r5
  FFF17F2A  E325              mov.l   r5, [r2]
  FFF17F2C  5845              movu.b  [r4], r5
  FFF17F2E  6115              cmp     #1, r5
  FFF17F30  1D                bne.s   loc_FFF17F35  ; XREF OUT: 0xFFF17F35:loc_FFF17F35
  FFF17F31  F007              bset    #7, [sp].b
  FFF17F33  2E13              bra.b   loc_FFF17F46  ; XREF OUT: 0xFFF17F46:loc_FFF17F46
loc_FFF17F35:
  ; XREF IN: 0xFFF17F30(Code_Near_Jump)
  FFF17F35  6125              cmp     #2, r5
  FFF17F37  1D                bne.s   loc_FFF17F3C  ; XREF OUT: 0xFFF17F3C:loc_FFF17F3C
  FFF17F38  F006              bset    #6, [sp].b
  FFF17F3A  2E0C              bra.b   loc_FFF17F46  ; XREF OUT: 0xFFF17F46:loc_FFF17F46
loc_FFF17F3C:
  ; XREF IN: 0xFFF17F37(Code_Near_Jump)
  FFF17F3C  FB525EA80000      mov.l   #byte_A85E, r5  ; XREF OUT: 0x0000A85E:byte_A85E
  FFF17F42  F059              bclr    #1, [r5].b
  FFF17F44  F054              bset    #4, [r5].b
loc_FFF17F46:
  ; XREF IN: 0xFFF17F1D(Code_Near_Jump), 0xFFF17F33(Code_Near_Jump), 0xFFF17F3A(Code_Near_Jump)
  FFF17F46  C003              mov.b   4+var_4[sp], [r3]
  FFF17F48  6701              rtsd    #1
