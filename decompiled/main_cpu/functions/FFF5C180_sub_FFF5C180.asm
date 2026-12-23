; ============================================================================
; Function: sub_FFF5C180
; Address:  0xFFF5C180 - 0xFFF5C1D3 (size=83 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF5B644 (sub_FFF5B624) [Code_Near_Call]
; Callees (5):
;   -> 0xFFF56523 (sub_FFF56523) [Code_Near_Call]
;   -> 0xFFF54D93 (sub_FFF54D93) [Code_Near_Call]
;   -> 0xFFF54D69 (sub_FFF54D69) [Code_Near_Call]
;   -> 0xFFF5BFA4 (sub_FFF5BFA4) [Code_Near_Call]
;   -> 0xFFF54D1B (sub_FFF54D1B) [Code_Near_Call]
; ============================================================================

sub_FFF5C180:
  ; XREF IN: 0xFFF5B644(Code_Near_Call)
  FFF5C180  6E67              pushm   r6-r7
  FFF5C182  60C0              sub     #0Ch, sp
  FFF5C184  EF16              mov.l   r1, r6
  FFF5C186  EF27              mov.l   r2, r7
  FFF5C188  EF03              mov.l   sp, r3
  FFF5C18A  710204            add     #0Ch+var_8, sp, r2
  FFF5C18D  710108            add     #0Ch+var_4, sp, r1
  FFF5C190  0593A3FF          bsr.a   sub_FFF56523  ; XREF OUT: 0xFFF56523:sub_FFF56523
  FFF5C194  B205              movu.b  0Ch+var_4[sp], r5
  FFF5C196  6135              cmp     #3, r5
  FFF5C198  2138              bne.b   loc_FFF5C1D0  ; XREF OUT: 0xFFF5C1D0:loc_FFF5C1D0
  FFF5C19A  5B65              movu.b  r6, r5
  FFF5C19C  450504            cmp     0Ch+var_8[sp], r5
  FFF5C19F  2124              bne.b   loc_FFF5C1C3  ; XREF OUT: 0xFFF5C1C3:loc_FFF5C1C3
  FFF5C1A1  5803              movu.b  0Ch+var_C[sp], r3
  FFF5C1A3  5B75              movu.b  r7, r5
  FFF5C1A5  4753              cmp     r5, r3
  FFF5C1A7  200C              beq.b   loc_FFF5C1B3  ; XREF OUT: 0xFFF5C1B3:loc_FFF5C1B3
  FFF5C1A9  4735              cmp     r3, r5
  FFF5C1AB  2818              bge.b   loc_FFF5C1C3  ; XREF OUT: 0xFFF5C1C3:loc_FFF5C1C3
  FFF5C1AD  6013              sub     #1, r3
  FFF5C1AF  C303              mov.b   r3, 0Ch+var_C[sp]
  FFF5C1B1  2E12              bra.b   loc_FFF5C1C3  ; XREF OUT: 0xFFF5C1C3:loc_FFF5C1C3
loc_FFF5C1B3:
  ; XREF IN: 0xFFF5C1A7(Code_Near_Jump)
  FFF5C1B3  6605              mov.l   #0, r5
  FFF5C1B5  8205              mov.b   r5, 0Ch+var_4[sp]
  FFF5C1B7  8105              mov.b   r5, 0Ch+var_8[sp]
  FFF5C1B9  C305              mov.b   r5, 0Ch+var_C[sp]
  FFF5C1BB  05D88BFF          bsr.a   sub_FFF54D93  ; XREF OUT: 0xFFF54D93:sub_FFF54D93
  FFF5C1BF  05AA8BFF          bsr.a   sub_FFF54D69  ; XREF OUT: 0xFFF54D69:sub_FFF54D69
loc_FFF5C1C3:
  ; XREF IN: 0xFFF5C19F(Code_Near_Jump), 0xFFF5C1AB(Code_Near_Jump), 0xFFF5C1B1(Code_Near_Jump)
  FFF5C1C3  B201              movu.b  0Ch+var_4[sp], r1
  FFF5C1C5  B102              movu.b  0Ch+var_8[sp], r2
  FFF5C1C7  5803              movu.b  0Ch+var_C[sp], r3
  FFF5C1C9  39DBFD            bsr.w   sub_FFF5BFA4  ; XREF OUT: 0xFFF5BFA4:sub_FFF5BFA4
  FFF5C1CC  054F8BFF          bsr.a   sub_FFF54D1B  ; XREF OUT: 0xFFF54D1B:sub_FFF54D1B
loc_FFF5C1D0:
  ; XREF IN: 0xFFF5C198(Code_Near_Jump)
  FFF5C1D0  3F6705            rtsd    #14h, r6-r7
