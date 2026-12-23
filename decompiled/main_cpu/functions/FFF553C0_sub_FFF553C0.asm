; ============================================================================
; Function: sub_FFF553C0
; Address:  0xFFF553C0 - 0xFFF553E1 (size=33 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF3BA07 (sub_FFF3BA07) [Code_Near_Jump]
; Callees (1):
;   -> 0xFFF15617 (sub_FFF15617) [Code_Near_Call]
; ============================================================================

sub_FFF553C0:
  ; XREF IN: 0xFFF3BA07(Code_Near_Jump)
  FFF553C0  FB52A753F5FF      mov.l   #sub_FFF553A7, r5  ; XREF OUT: 0xFFF553A7:sub_FFF553A7
  FFF553C6  7EA5              push.l  r5
  FFF553C8  6040              sub     #4, sp
  FFF553CA  F80400            mov.b   #0, 4+var_4[sp]
  FFF553CD  FB32F9F10000      mov.l   #byte_F1F9, r3  ; XREF OUT: 0x0000F1F9:byte_F1F9
  FFF553D3  754410            mov.l   #10h, r4
  FFF553D6  6602              mov.l   #0, r2
  FFF553D8  754115            mov.l   #15h, r1
  FFF553DB  053C02FC          bsr.a   sub_FFF15617  ; XREF OUT: 0xFFF15617:sub_FFF15617
  FFF553DF  6702              rtsd    #2
