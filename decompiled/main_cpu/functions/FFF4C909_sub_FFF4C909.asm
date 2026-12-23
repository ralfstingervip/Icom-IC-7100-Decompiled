; ============================================================================
; Function: sub_FFF4C909
; Address:  0xFFF4C909 - 0xFFF4C92A (size=33 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF51E1A (sub_FFF51DE2) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF4D196 (sub_FFF4D196) [Code_Near_Call]
;   -> 0xFFF4D1DB (sub_FFF4D1DB) [Code_Near_Call]
;   -> 0xFFF58FDE (sub_FFF58FDE) [Code_Near_Jump]
; ============================================================================

sub_FFF4C909:
  ; XREF IN: 0xFFF51E1A(Code_Near_Call)
  FFF4C909  7EA6              push.l  r6
  FFF4C90B  FB42B83A0000      mov.l   #byte_3AB8, r4  ; XREF OUT: 0x00003AB8:byte_3AB8
  FFF4C911  5D4536            movu.w  6Ch[r4], r5
  FFF4C914  EF16              mov.l   r1, r6
  FFF4C916  5B51              movu.b  r5, r1
  FFF4C918  057E0800          bsr.a   sub_FFF4D196  ; XREF OUT: 0xFFF4D196:sub_FFF4D196
  FFF4C91C  05BF0800          bsr.a   sub_FFF4D1DB  ; XREF OUT: 0xFFF4D1DB:sub_FFF4D1DB
  FFF4C920  EF12              mov.l   r1, r2
  FFF4C922  EF61              mov.l   r6, r1
  FFF4C924  7EB6              pop     r6
  FFF4C926  04B8C600          bra.a   sub_FFF58FDE  ; XREF OUT: 0xFFF58FDE:sub_FFF58FDE
