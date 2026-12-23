; ============================================================================
; Function: sub_FFF384F4
; Address:  0xFFF384F4 - 0xFFF38507 (size=19 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF373DE (sub_FFF373DE) [Code_Near_Call]
;   -> 0xFFF10F6D (sub_FFF10F6D) [Code_Near_Jump]
; ============================================================================

sub_FFF384F4:
  ; XREF IN: 0xFFF3850B(Data_Offset)
  FFF384F4  39EAEE            bsr.w   sub_FFF373DE  ; XREF OUT: 0xFFF373DE:sub_FFF373DE
  FFF384F7  6603              mov.l   #0, r3
  FFF384F9  FB22E484F3FF      mov.l   #sub_FFF384E4, r2  ; XREF OUT: 0xFFF384E4:sub_FFF384E4
  FFF384FF  EF34              mov.l   r3, r4
  FFF38501  6611              mov.l   #1, r1
  FFF38503  046A8AFD          bra.a   sub_FFF10F6D  ; XREF OUT: 0xFFF10F6D:sub_FFF10F6D
