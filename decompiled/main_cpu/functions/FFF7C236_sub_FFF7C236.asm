; ============================================================================
; Function: sub_FFF7C236
; Address:  0xFFF7C236 - 0xFFF7C2BD (size=135 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF7C3A4 (sub_FFF7C385) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF7CAF8 (sub_FFF7CAE4) [Code_Near_Call]
;   -> 0xFFF7C385 (sub_FFF7C385) [Code_Near_Call]
;   -> 0xFFF7C8D9 (sub_FFF7C8D9) [Code_Near_Call]
; ============================================================================

sub_FFF7C236:
  ; XREF IN: 0xFFF7C3A4(Code_Near_Call)
  FFF7C236  6080              sub     #8, sp
  FFF7C238  FDC114            shll    #1, r1, r4
  FFF7C23B  FD9545            shlr    #15h, r4, r5
  FFF7C23E  EF23              mov.l   r2, r3
  FFF7C240  725502FC          add     #-3FEh, r5, r5
  FFF7C244  6101              cmp     #0, r1
  FFF7C246  280C              bge.b   loc_FFF7C252  ; XREF OUT: 0xFFF7C252:loc_FFF7C252
  FFF7C248  6104              cmp     #0, r4
  FFF7C24A  2122              bne.b   loc_FFF7C26C  ; XREF OUT: 0xFFF7C26C:loc_FFF7C26C
  FFF7C24C  6103              cmp     #0, r3
  FFF7C24E  211E              bne.b   loc_FFF7C26C  ; XREF OUT: 0xFFF7C26C:loc_FFF7C26C
  FFF7C250  2E2D              bra.b   loc_FFF7C27D  ; XREF OUT: 0xFFF7C27D:loc_FFF7C27D
loc_FFF7C252:
  ; XREF IN: 0xFFF7C246(Code_Near_Jump)
  FFF7C252  76050104          cmp     #401h, r5
  FFF7C256  2131              bne.b   loc_FFF7C287  ; XREF OUT: 0xFFF7C287:loc_FFF7C287
  FFF7C258  FDCC15            shll    #0Ch, r1, r5
  FFF7C25B  2111              bne.b   loc_FFF7C26C  ; XREF OUT: 0xFFF7C26C:loc_FFF7C26C
  FFF7C25D  6103              cmp     #0, r3
  FFF7C25F  210D              bne.b   loc_FFF7C26C  ; XREF OUT: 0xFFF7C26C:loc_FFF7C26C
  FFF7C261  FB420C2C0000      mov.l   #byte_2C0C, r4  ; XREF OUT: 0x00002C0C:byte_2C0C
  FFF7C267  F84622            mov.l   #22h, [r4] ; '"'
  FFF7C26A  2E13              bra.b   loc_FFF7C27D  ; XREF OUT: 0xFFF7C27D:loc_FFF7C27D
loc_FFF7C26C:
  ; XREF IN: 0xFFF7C24A(Code_Near_Jump), 0xFFF7C24E(Code_Near_Jump), 0xFFF7C25B(Code_Near_Jump), 0xFFF7C25F(Code_Near_Jump)
  FFF7C26C  FB420C2C0000      mov.l   #byte_2C0C, r4  ; XREF OUT: 0x00002C0C:byte_2C0C
  FFF7C272  F84621            mov.l   #21h, [r4] ; '!'
  FFF7C275  FB120000F87F      mov.l   #7FF80000h, r1
  FFF7C27B  6603              mov.l   #0, r3
loc_FFF7C27D:
  ; XREF IN: 0xFFF7C250(Code_Near_Jump), 0xFFF7C26A(Code_Near_Jump)
  FFF7C27D  6605              mov.l   #0, r5
  FFF7C27F  6501              or      #0, r1
  FFF7C281  EF12              mov.l   r1, r2
  FFF7C283  5735              or      r3, r5
  FFF7C285  2E34              bra.b   loc_FFF7C2B9  ; XREF OUT: 0xFFF7C2B9:loc_FFF7C2B9
loc_FFF7C287:
  ; XREF IN: 0xFFF7C256(Code_Near_Jump)
  FFF7C287  760502FC          cmp     #-3FEh, r5
  FFF7C28B  212E              bne.b   loc_FFF7C2B9  ; XREF OUT: 0xFFF7C2B9:loc_FFF7C2B9
  FFF7C28D  6101              cmp     #0, r1
  FFF7C28F  1A                bne.s   loc_FFF7C299  ; XREF OUT: 0xFFF7C299:loc_FFF7C299
  FFF7C290  6103              cmp     #0, r3
  FFF7C292  1F                bne.s   loc_FFF7C299  ; XREF OUT: 0xFFF7C299:loc_FFF7C299
  FFF7C293  6602              mov.l   #0, r2
  FFF7C295  EF25              mov.l   r2, r5
  FFF7C297  2E22              bra.b   loc_FFF7C2B9  ; XREF OUT: 0xFFF7C2B9:loc_FFF7C2B9
loc_FFF7C299:
  ; XREF IN: 0xFFF7C28F(Code_Near_Jump), 0xFFF7C292(Code_Near_Jump)
  FFF7C299  6605              mov.l   #0, r5
  FFF7C29B  6501              or      #0, r1
  FFF7C29D  EF12              mov.l   r1, r2
  FFF7C29F  FF5153            or      r5, r3, r1
  FFF7C2A2  05560800          bsr.a   loc_FFF7CAF8  ; XREF OUT: 0xFFF7CAF8:loc_FFF7CAF8
  FFF7C2A6  39DF00            bsr.w   sub_FFF7C385  ; XREF OUT: 0xFFF7C385:sub_FFF7C385
  FFF7C2A9  FB3AE7FD          mov.l   #-219h, r3
  FFF7C2AD  052C0600          bsr.a   sub_FFF7C8D9  ; XREF OUT: 0xFFF7C8D9:sub_FFF7C8D9
  FFF7C2B1  EF15              mov.l   r1, r5
  FFF7C2B3  E302              mov.l   r2, 8+var_8[sp]
  FFF7C2B5  A009              mov.l   r1, 8+var_4[sp]
  FFF7C2B7  EC02              mov.l   8+var_8[sp], r2
loc_FFF7C2B9:
  ; XREF IN: 0xFFF7C285(Code_Near_Jump), 0xFFF7C28B(Code_Near_Jump), 0xFFF7C297(Code_Near_Jump)
  FFF7C2B9  EF51              mov.l   r5, r1
  FFF7C2BB  6702              rtsd    #2
