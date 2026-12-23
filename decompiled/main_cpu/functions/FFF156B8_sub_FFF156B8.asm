; ============================================================================
; Function: sub_FFF156B8
; Address:  0xFFF156B8 - 0xFFF156DF (size=39 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF23F4F (sub_FFF23F4F) [Code_Near_Jump]
; Callees (2):
;   -> 0xFFF3BF6F (sub_FFF3BF6F) [Code_Near_Call]
;   -> 0xFFF3C2D6 (sub_FFF3C2D6) [Code_Near_Call]
; ============================================================================

sub_FFF156B8:
  ; XREF IN: 0xFFF23F4F(Code_Near_Jump)
  FFF156B8  6040              sub     #4, sp
  FFF156BA  FB4240050000      mov.l   #byte_540, r4  ; XREF OUT: 0x00000540:byte_540
  FFF156C0  A84D              mov.l   4[r4], r5
  FFF156C2  EF02              mov.l   sp, r2
  FFF156C4  FB1254050000      mov.l   #byte_554, r1  ; XREF OUT: 0x00000554:byte_554
  FFF156CA  7F15              jsr     r5
  FFF156CC  6111              cmp     #1, r1
  FFF156CE  1E                bne.s   loc_FFF156D4  ; XREF OUT: 0xFFF156D4:loc_FFF156D4
  FFF156CF  05A06802          bsr.a   sub_FFF3BF6F  ; XREF OUT: 0xFFF3BF6F:sub_FFF3BF6F
  FFF156D3  08                bra.s   loc_FFF156DB  ; XREF OUT: 0xFFF156DB:loc_FFF156DB
loc_FFF156D4:
  ; XREF IN: 0xFFF156CE(Code_Near_Jump)
  FFF156D4  6121              cmp     #2, r1
  FFF156D6  1D                bne.s   loc_FFF156DB  ; XREF OUT: 0xFFF156DB:loc_FFF156DB
  FFF156D7  05FF6B02          bsr.a   sub_FFF3C2D6  ; XREF OUT: 0xFFF3C2D6:sub_FFF3C2D6
loc_FFF156DB:
  ; XREF IN: 0xFFF156D3(Code_Near_Jump), 0xFFF156D6(Code_Near_Jump)
  FFF156DB  5801              movu.b  4+var_4[sp], r1
  FFF156DD  6701              rtsd    #1
