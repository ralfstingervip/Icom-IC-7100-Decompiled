; ============================================================================
; Function: sub_FFF35ACD
; Address:  0xFFF35ACD - 0xFFF35AED (size=32 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF35AF7 (sub_FFF35AED) [Code_Near_Call]
;   <- 0xFFF3FBE4 (sub_FFF3FBCE) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF3F4D5 (sub_FFF3F4D5) [Code_Near_Call]
;   -> 0xFFF29C03 (sub_FFF29C03) [Code_Near_Call]
; ============================================================================

sub_FFF35ACD:
  ; XREF IN: 0xFFF35AF7(Code_Near_Call), 0xFFF3FBE4(Code_Near_Call)
  FFF35ACD  7EA6              push.l  r6
  FFF35ACF  FB2281C9F9FF      mov.l   #unk_FFF9C981, r2  ; XREF OUT: 0xFFF9C981:unk_FFF9C981
  FFF35AD5  754324            mov.l   #24h, r3 ; '$'
  FFF35AD8  EF16              mov.l   r1, r6
  FFF35ADA  7F8F              smovf
  FFF35ADC  EC61              mov.l   [r6], r1
  FFF35ADE  62A6              add     #0Ah, r6
  FFF35AE0  05F59900          bsr.a   sub_FFF3F4D5  ; XREF OUT: 0xFFF3F4D5:sub_FFF3F4D5
  FFF35AE4  051F41FF          bsr.a   sub_FFF29C03  ; XREF OUT: 0xFFF29C03:sub_FFF29C03
  FFF35AE8  E361              mov.l   r1, [r6]
  FFF35AEA  3F6601            rtsd    #4, r6-r6
