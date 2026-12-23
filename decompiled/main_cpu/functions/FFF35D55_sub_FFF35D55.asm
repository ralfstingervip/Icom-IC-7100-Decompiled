; ============================================================================
; Function: sub_FFF35D55
; Address:  0xFFF35D55 - 0xFFF35D6D (size=24 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF00552 (sub_FFF00552) [Code_Near_Call]
;   -> 0xFFF00BFB (sub_FFF00BFB) [Code_Near_Jump]
; ============================================================================

sub_FFF35D55:
  ; XREF IN: 0xFFF017B6(Data_Offset)
  FFF35D55  7EA6              push.l  r6
  FFF35D57  EF16              mov.l   r1, r6
  FFF35D59  FB5E007008        mov.l   #ICU_IR_BASE, r5  ; XREF OUT: 0x00087000:ICU_IR_BASE
  FFF35D5E  F15891            bclr    #0, 91h[r5].b
  FFF35D61  05F1A7FC          bsr.a   sub_FFF00552  ; XREF OUT: 0xFFF00552:sub_FFF00552
  FFF35D65  DF61              mov.w   r6, r1
  FFF35D67  7EB6              pop     r6
  FFF35D69  0492AEFC          bra.a   sub_FFF00BFB  ; XREF OUT: 0xFFF00BFB:sub_FFF00BFB
