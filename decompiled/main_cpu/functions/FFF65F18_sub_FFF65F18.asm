; ============================================================================
; Function: sub_FFF65F18
; Address:  0xFFF65F18 - 0xFFF65F59 (size=65 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF66D5A (sub_FFF66CAF) [Code_Near_Call]
; Callees (5):
;   -> 0xFFF4A573 (sub_FFF4A573) [Code_Near_Call]
;   -> 0xFFF4A586 (sub_FFF4A586) [Code_Near_Call]
;   -> 0xFFF4A58D (sub_FFF4A58D) [Code_Near_Call]
;   -> 0xFFF4A594 (sub_FFF4A594) [Code_Near_Call]
;   -> 0xFFF4A57C (sub_FFF4A57C) [Code_Near_Call]
; ============================================================================

sub_FFF65F18:
  ; XREF IN: 0xFFF66D5A(Code_Near_Call)
  FFF65F18  7EA6              push.l  r6
  FFF65F1A  5815              movu.b  [r1], r5
  FFF65F1C  EF16              mov.l   r1, r6
  FFF65F1E  6105              cmp     #0, r5
  FFF65F20  2136              bne.b   loc_FFF65F56  ; XREF OUT: 0xFFF65F56:loc_FFF65F56
  FFF65F22  B0E5              movu.b  2[r6], r5
  FFF65F24  6185              cmp     #8, r5
  FFF65F26  2130              bne.b   loc_FFF65F56  ; XREF OUT: 0xFFF65F56:loc_FFF65F56
  FFF65F28  FB42EAD50000      mov.l   #byte_D5EA, r4  ; XREF OUT: 0x0000D5EA:byte_D5EA
  FFF65F2E  B245              movu.b  8[r4], r5
  FFF65F30  64F5              and     #0Fh, r5
  FFF65F32  6185              cmp     #8, r5
  FFF65F34  2122              bne.b   loc_FFF65F56  ; XREF OUT: 0xFFF65F56:loc_FFF65F56
  FFF65F36  053D46FE          bsr.a   sub_FFF4A573  ; XREF OUT: 0xFFF4A573:sub_FFF4A573
  FFF65F3A  6101              cmp     #0, r1
  FFF65F3C  201A              beq.b   loc_FFF65F56  ; XREF OUT: 0xFFF65F56:loc_FFF65F56
  FFF65F3E  054846FE          bsr.a   sub_FFF4A586  ; XREF OUT: 0xFFF4A586:sub_FFF4A586
  FFF65F42  E41609            mov.l   [r1], 24h[r6]
  FFF65F45  054846FE          bsr.a   sub_FFF4A58D  ; XREF OUT: 0xFFF4A58D:sub_FFF4A58D
  FFF65F49  E4160A            mov.l   [r1], 28h[r6]
  FFF65F4C  054846FE          bsr.a   sub_FFF4A594  ; XREF OUT: 0xFFF4A594:sub_FFF4A594
  FFF65F50  A2E9              mov.l   r1, 2Ch[r6]
  FFF65F52  052A46FE          bsr.a   sub_FFF4A57C  ; XREF OUT: 0xFFF4A57C:sub_FFF4A57C
loc_FFF65F56:
  ; XREF IN: 0xFFF65F20(Code_Near_Jump), 0xFFF65F26(Code_Near_Jump), 0xFFF65F34(Code_Near_Jump), 0xFFF65F3C(Code_Near_Jump)
  FFF65F56  3F6601            rtsd    #4, r6-r6
