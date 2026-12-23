; ============================================================================
; Function: sub_FFF430E1
; Address:  0xFFF430E1 - 0xFFF430F9 (size=24 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF00552 (sub_FFF00552) [Code_Near_Call]
;   -> 0xFFF00BFB (sub_FFF00BFB) [Code_Near_Jump]
; ============================================================================

sub_FFF430E1:
  FFF430E1  7EA6              push.l  r6
  FFF430E3  EF16              mov.l   r1, r6
  FFF430E5  FB5E007008        mov.l   #ICU_IR_BASE, r5  ; XREF OUT: 0x00087000:ICU_IR_BASE
  FFF430EA  F15891            bclr    #0, 91h[r5].b
  FFF430ED  0565D4FB          bsr.a   sub_FFF00552  ; XREF OUT: 0xFFF00552:sub_FFF00552
  FFF430F1  DF61              mov.w   r6, r1
  FFF430F3  7EB6              pop     r6
  FFF430F5  0406DBFB          bra.a   sub_FFF00BFB  ; XREF OUT: 0xFFF00BFB:sub_FFF00BFB
