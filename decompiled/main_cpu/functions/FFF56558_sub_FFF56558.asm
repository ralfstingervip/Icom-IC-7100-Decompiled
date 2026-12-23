; ============================================================================
; Function: sub_FFF56558
; Address:  0xFFF56558 - 0xFFF56576 (size=30 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF5BFB2 (sub_FFF5BFA4) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF35CF7 (sub_FFF35CF7) [Code_Near_Call]
;   -> 0xFFF35D14 (sub_FFF35D14) [Code_Near_Jump]
; ============================================================================

sub_FFF56558:
  ; XREF IN: 0xFFF5BFB2(Code_Near_Call)
  FFF56558  6E68              pushm   r6-r8
  FFF5655A  EF18              mov.l   r1, r8
  FFF5655C  EF26              mov.l   r2, r6
  FFF5655E  EF37              mov.l   r3, r7
  FFF56560  0597F7FD          bsr.a   sub_FFF35CF7  ; XREF OUT: 0xFFF35CF7:sub_FFF35CF7
  FFF56564  FB4289D10000      mov.l   #byte_D189, r4  ; XREF OUT: 0x0000D189:byte_D189
  FFF5656A  C348              mov.b   r8, [r4]
  FFF5656C  804E              mov.b   r6, 1[r4]
  FFF5656E  80C7              mov.b   r7, 2[r4]
  FFF56570  6F68              popm    r6-r8
  FFF56572  04A2F7FD          bra.a   sub_FFF35D14  ; XREF OUT: 0xFFF35D14:sub_FFF35D14
