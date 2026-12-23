; ============================================================================
; Function: sub_FFF0FD73
; Address:  0xFFF0FD73 - 0xFFF0FDA2 (size=47 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF0F5AA (sub_FFF0F487) [Code_Near_Call]
; Callees (5):
;   -> 0xFFF10DB6 (sub_FFF10DB6) [Code_Near_Call]
;   -> 0xFFF10DB9 (sub_FFF10DB9) [Code_Near_Call]
;   -> 0xFFF10DEE (sub_FFF10DEE) [Code_Near_Call]
;   -> 0xFFF36FF1 (sub_FFF36FF1) [Code_Near_Call]
;   -> 0xFFF0F3E5 (sub_FFF0F3E5) [Code_Near_Call]
; ============================================================================

sub_FFF0FD73:
  ; XREF IN: 0xFFF0F5AA(Code_Near_Call)
  FFF0FD73  66E1              mov.l   #0Eh, r1
  FFF0FD75  394110            bsr.w   sub_FFF10DB6  ; XREF OUT: 0xFFF10DB6:sub_FFF10DB6
  FFF0FD78  394110            bsr.w   sub_FFF10DB9  ; XREF OUT: 0xFFF10DB9:sub_FFF10DB9
  FFF0FD7B  397310            bsr.w   sub_FFF10DEE  ; XREF OUT: 0xFFF10DEE:sub_FFF10DEE
  FFF0FD7E  6101              cmp     #0, r1
  FFF0FD80  2021              beq.b   loc_FFF0FDA1  ; XREF OUT: 0xFFF0FDA1:loc_FFF0FDA1
  FFF0FD82  FB525D8D0000      mov.l   #byte_8D5D, r5  ; XREF OUT: 0x00008D5D:byte_8D5D
  FFF0FD88  F457              btst    #7, [r5].b
  FFF0FD8A  FCDB12            scgeu.l r1
  FFF0FD8D  6612              mov.l   #1, r2
  FFF0FD8F  05627202          bsr.a   sub_FFF36FF1  ; XREF OUT: 0xFFF36FF1:sub_FFF36FF1
  FFF0FD93  6101              cmp     #0, r1
  FFF0FD95  1C                bne.s   loc_FFF0FD99  ; XREF OUT: 0xFFF0FD99:loc_FFF0FD99
  FFF0FD96  394FF6            bsr.w   sub_FFF0F3E5  ; XREF OUT: 0xFFF0F3E5:sub_FFF0F3E5
loc_FFF0FD99:
  ; XREF IN: 0xFFF0FD95(Code_Near_Jump)
  FFF0FD99  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF0FD9F  F054              bset    #4, [r5].b
loc_FFF0FDA1:
  ; XREF IN: 0xFFF0FD80(Code_Near_Jump)
  FFF0FDA1  02                rts
