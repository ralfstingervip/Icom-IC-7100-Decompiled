; ============================================================================
; Function: sub_FFF145AE
; Address:  0xFFF145AE - 0xFFF145D5 (size=39 bytes, chunks=1)
; Callers (9):
;   <- 0xFFF15695 (sub_FFF1565A) [Code_Near_Jump]
;   <- 0xFFF16735 (sub_FFF1671C) [Code_Near_Jump]
;   <- 0xFFF167CF (sub_FFF167A1) [Code_Near_Call]
;   <- 0xFFF23D3A (sub_FFF23CCC) [Code_Near_Call]
;   <- 0xFFF240F4 (sub_FFF240BF) [Code_Near_Call]
;   <- 0xFFF241CC (sub_FFF241B6) [Code_Near_Call]
;   <- 0xFFF241E1 (sub_FFF241DB) [Code_Near_Call]
;   <- 0xFFF241FB (sub_FFF241F5) [Code_Near_Call]
;   <- 0xFFF24215 (sub_FFF2420F) [Code_Near_Call]
; ============================================================================

sub_FFF145AE:
  ; XREF IN: 0xFFF15695(Code_Near_Jump), 0xFFF16735(Code_Near_Jump), 0xFFF167CF(Code_Near_Call), 0xFFF23D3A(Code_Near_Call), 0xFFF240F4(Code_Near_Call), 0xFFF241CC(Code_Near_Call), 0xFFF241E1(Code_Near_Call), 0xFFF241FB(Code_Near_Call), ... (+1)
  FFF145AE  FB52F9AE0000      mov.l   #byte_AEF9, r5  ; XREF OUT: 0x0000AEF9:byte_AEF9
  FFF145B4  F05F              bclr    #7, [r5].b
  FFF145B6  5B11              movu.b  r1, r1
  FFF145B8  FB421CA80000      mov.l   #byte_A81C, r4  ; XREF OUT: 0x0000A81C:byte_A81C
  FFF145BE  FB5243DA0000      mov.l   #byte_DA43, r5  ; XREF OUT: 0x0000DA43:byte_DA43
  FFF145C4  6111              cmp     #1, r1
  FFF145C6  FCD041            scne.b  [r4]
  FFF145C9  3C5300            mov.b   #0, 3[r5]
  FFF145CC  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF145D2  F054              bset    #4, [r5].b
  FFF145D4  02                rts
