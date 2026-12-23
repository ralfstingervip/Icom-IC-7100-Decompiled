; ============================================================================
; Function: sub_FFF133E1
; Address:  0xFFF133E1 - 0xFFF13422 (size=75 bytes, chunks=2)
; Callers (2):
;   <- 0xFFF13426 (sub_FFF13422) [Code_Near_Call]
;   <- 0xFFF138C5 (sub_FFF138AF) [Code_Near_Jump]
; Callees (1):
;   -> 0xFFF13837 (sub_FFF13837) [Code_Near_Call]
; ============================================================================

; --- Chunk 0xFFF133E1..0xFFF13422 ---
sub_FFF133E1:
  ; XREF IN: 0xFFF13426(Code_Near_Call), 0xFFF138C5(Code_Near_Jump)
  FFF133E1  FB5274040000      mov.l   #byte_474, r5  ; XREF OUT: 0x00000474:byte_474
  FFF133E7  FB32D0040000      mov.l   #byte_4D0, r3  ; XREF OUT: 0x000004D0:byte_4D0
  FFF133ED  EC51              mov.l   [r5], r1
  FFF133EF  EC34              mov.l   [r3], r4
  FFF133F1  4741              cmp     r4, r1
  FFF133F3  202E              beq.b   loc_FFF13421  ; XREF OUT: 0xFFF13421:loc_FFF13421
  FFF133F5  EF15              mov.l   r1, r5
  FFF133F7  FC3745            xor     r4, r5
  FFF133FA  FD70C50000C000    tst     #0C00000h, r5
  FFF13401  12                beq.s   loc_FFF1340B  ; XREF OUT: 0xFFF1340B:loc_FFF1340B
  FFF13402  FB428E8D0000      mov.l   #byte_8D8E, r4  ; XREF OUT: 0x00008D8E:byte_8D8E
  FFF13408  F84402            mov.b   #2, [r4]
loc_FFF1340B:
  ; XREF IN: 0xFFF13401(Code_Near_Jump)
  FFF1340B  E331              mov.l   r1, [r3]
  FFF1340D  392A04            bsr.w   sub_FFF13837  ; XREF OUT: 0xFFF13837:sub_FFF13837
  FFF13410  FB52D0040000      mov.l   #byte_4D0, r5  ; XREF OUT: 0x000004D0:byte_4D0
  FFF13416  F55102            btst    #1, 2[r5].b
  FFF13419  10                beq.s   loc_FFF13421  ; XREF OUT: 0xFFF13421:loc_FFF13421
  FFF1341A  F15902            bclr    #1, 2[r5].b
  FFF1341D  04606200          bra.a   loc_FFF1967D  ; XREF OUT: 0xFFF1967D:loc_FFF1967D
loc_FFF13421:
  ; XREF IN: 0xFFF133F3(Code_Near_Jump), 0xFFF13419(Code_Near_Jump)
  FFF13421  02                rts
; --- Chunk 0xFFF1967D..0xFFF19687 ---
loc_FFF1967D:
  ; XREF IN: 0xFFF1341D(Code_Near_Jump)
  FFF1967D  FB42B6D50000      mov.l   #byte_D5B6, r4  ; XREF OUT: 0x0000D5B6:byte_D5B6
  FFF19683  F84400            mov.b   #0, [r4]
  FFF19686  02                rts
