; ============================================================================
; Function: sub_FFF11BCD
; Address:  0xFFF11BCD - 0xFFF11C20 (size=83 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF11AD5 (sub_FFF11A7B) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF1B36A (sub_FFF1B36A) [Code_Near_Call]
;   -> 0xFFF4F8B7 (sub_FFF4F8B7) [Code_Near_Jump]
; ============================================================================

sub_FFF11BCD:
  ; XREF IN: 0xFFF11AD5(Code_Near_Call)
  FFF11BCD  7EA6              push.l  r6
  FFF11BCF  FB62632C0000      mov.l   #byte_2C63, r6  ; XREF OUT: 0x00002C63:byte_2C63
  FFF11BD5  EF61              mov.l   r6, r1
  FFF11BD7  66D3              mov.l   #0Dh, r3
  FFF11BD9  754220            mov.l   #20h, r2 ; ' '
  FFF11BDC  7F88              sstr.b
  FFF11BDE  FB12712C0000      mov.l   #byte_2C71, r1  ; XREF OUT: 0x00002C71:byte_2C71
  FFF11BE4  754314            mov.l   #14h, r3
  FFF11BE7  754220            mov.l   #20h, r2 ; ' '
  FFF11BEA  7F88              sstr.b
  FFF11BEC  FB42702C0000      mov.l   #byte_2C70, r4  ; XREF OUT: 0x00002C70:byte_2C70
  FFF11BF2  3CC500            mov.b   #0, 15h[r4]
  FFF11BF5  EF61              mov.l   r6, r1
  FFF11BF7  FB2208EA0000      mov.l   #byte_EA08, r2  ; XREF OUT: 0x0000EA08:byte_EA08
  FFF11BFD  6683              mov.l   #8, r3
  FFF11BFF  7F8F              smovf
  FFF11C01  EF61              mov.l   r6, r1
  FFF11C03  66D2              mov.l   #0Dh, r2
  FFF11C05  05659700          bsr.a   sub_FFF1B36A  ; XREF OUT: 0xFFF1B36A:sub_FFF1B36A
  FFF11C09  FB52362C0000      mov.l   #byte_2C36, r5  ; XREF OUT: 0x00002C36:byte_2C36
  FFF11C0F  F15750            bset    #7, 50h[r5].b
  FFF11C12  FB42702C0000      mov.l   #byte_2C70, r4  ; XREF OUT: 0x00002C70:byte_2C70
  FFF11C18  C341              mov.b   r1, [r4]
  FFF11C1A  7EB6              pop     r6
  FFF11C1C  049BDC03          bra.a   sub_FFF4F8B7  ; XREF OUT: 0xFFF4F8B7:sub_FFF4F8B7
