; ============================================================================
; Function: sub_FFF1F289
; Address:  0xFFF1F289 - 0xFFF1F2A9 (size=32 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF09AAA (sub_FFF09A9C) [Code_Near_Call]
;   <- 0xFFF1F306 (sub_FFF1F2E7) [Code_Near_Call]
; ============================================================================

sub_FFF1F289:
  ; XREF IN: 0xFFF09AAA(Code_Near_Call), 0xFFF1F306(Code_Near_Call)
  FFF1F289  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF1F28F  FB42D6C00000      mov.l   #byte_C0D6, r4  ; XREF OUT: 0x0000C0D6:byte_C0D6
  FFF1F295  F55601            btst    #6, 1[r5].b
  FFF1F298  FCDB52            scgeu.l r5
  FFF1F29B  FE0541            mov.b   r1, [r5, r4]
  FFF1F29E  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF1F2A4  F056              bset    #6, [r5].b
  FFF1F2A6  F054              bset    #4, [r5].b
  FFF1F2A8  02                rts
