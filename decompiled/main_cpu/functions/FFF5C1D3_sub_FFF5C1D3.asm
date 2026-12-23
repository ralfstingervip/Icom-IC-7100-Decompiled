; ============================================================================
; Function: sub_FFF5C1D3
; Address:  0xFFF5C1D3 - 0xFFF5C212 (size=63 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF5B671 (sub_FFF5B651) [Code_Near_Call]
; Callees (5):
;   -> 0xFFF56523 (sub_FFF56523) [Code_Near_Call]
;   -> 0xFFF54D93 (sub_FFF54D93) [Code_Near_Call]
;   -> 0xFFF54D69 (sub_FFF54D69) [Code_Near_Call]
;   -> 0xFFF5BFA4 (sub_FFF5BFA4) [Code_Near_Call]
;   -> 0xFFF54D1B (sub_FFF54D1B) [Code_Near_Call]
; ============================================================================

sub_FFF5C1D3:
  ; XREF IN: 0xFFF5B671(Code_Near_Call)
  FFF5C1D3  7EA6              push.l  r6
  FFF5C1D5  60C0              sub     #0Ch, sp
  FFF5C1D7  EF16              mov.l   r1, r6
  FFF5C1D9  EF03              mov.l   sp, r3
  FFF5C1DB  710204            add     #0Ch+var_8, sp, r2
  FFF5C1DE  710108            add     #0Ch+var_4, sp, r1
  FFF5C1E1  0542A3FF          bsr.a   sub_FFF56523  ; XREF OUT: 0xFFF56523:sub_FFF56523
  FFF5C1E5  B205              movu.b  0Ch+var_4[sp], r5
  FFF5C1E7  6135              cmp     #3, r5
  FFF5C1E9  2126              bne.b   loc_FFF5C20F  ; XREF OUT: 0xFFF5C20F:loc_FFF5C20F
  FFF5C1EB  5B65              movu.b  r6, r5
  FFF5C1ED  450504            cmp     0Ch+var_8[sp], r5
  FFF5C1F0  2112              bne.b   loc_FFF5C202  ; XREF OUT: 0xFFF5C202:loc_FFF5C202
  FFF5C1F2  6605              mov.l   #0, r5
  FFF5C1F4  8205              mov.b   r5, 0Ch+var_4[sp]
  FFF5C1F6  8105              mov.b   r5, 0Ch+var_8[sp]
  FFF5C1F8  C305              mov.b   r5, 0Ch+var_C[sp]
  FFF5C1FA  05998BFF          bsr.a   sub_FFF54D93  ; XREF OUT: 0xFFF54D93:sub_FFF54D93
  FFF5C1FE  056B8BFF          bsr.a   sub_FFF54D69  ; XREF OUT: 0xFFF54D69:sub_FFF54D69
loc_FFF5C202:
  ; XREF IN: 0xFFF5C1F0(Code_Near_Jump)
  FFF5C202  B201              movu.b  0Ch+var_4[sp], r1
  FFF5C204  B102              movu.b  0Ch+var_8[sp], r2
  FFF5C206  5803              movu.b  0Ch+var_C[sp], r3
  FFF5C208  399CFD            bsr.w   sub_FFF5BFA4  ; XREF OUT: 0xFFF5BFA4:sub_FFF5BFA4
  FFF5C20B  05108BFF          bsr.a   sub_FFF54D1B  ; XREF OUT: 0xFFF54D1B:sub_FFF54D1B
loc_FFF5C20F:
  ; XREF IN: 0xFFF5C1E9(Code_Near_Jump)
  FFF5C20F  3F6604            rtsd    #10h, r6-r6
