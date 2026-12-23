; ============================================================================
; Function: sub_FFF310B5
; Address:  0xFFF310B5 - 0xFFF31101 (size=76 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF312E5 (sub_FFF31101) [Code_Near_Call]
;   <- 0xFFF31569 (sub_FFF312EB) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF5CBFC (sub_FFF5CBFC) [Code_Near_Call]
;   -> 0xFFF3104F (sub_FFF3104F) [Code_Near_Call]
; ============================================================================

sub_FFF310B5:
  ; XREF IN: 0xFFF312E5(Code_Near_Call), 0xFFF31569(Code_Near_Call)
  FFF310B5  7EA6              push.l  r6
  FFF310B7  7100E4            add     #-1Ch, sp, sp
  FFF310BA  FB5238C30000      mov.l   #byte_C338, r5  ; XREF OUT: 0x0000C338:byte_C338
  FFF310C0  DC55              mov.w   [r5], r5
  FFF310C2  EF34              mov.l   r3, r4
  FFF310C4  EF23              mov.l   r2, r3
  FFF310C6  EF16              mov.l   r1, r6
  FFF310C8  6355              mul     #5, r5
  FFF310CA  6040              sub     #4, sp
  FFF310CC  D305              mov.w   r5, 20h+var_20[sp]
  FFF310CE  710204            add     #20h+var_1C, sp, r2
  FFF310D1  710108            add     #20h+var_18, sp, r1
  FFF310D4  0528BB02          bsr.a   sub_FFF5CBFC  ; XREF OUT: 0xFFF5CBFC:sub_FFF5CBFC
  FFF310D8  6240              add     #4, sp
  FFF310DA  EF04              mov.l   sp, r4
  FFF310DC  710304            add     #1Ch+var_18, sp, r3
  FFF310DF  710208            add     #1Ch+var_14, sp, r2
  FFF310E2  710110            add     #1Ch+var_C, sp, r1
  FFF310E5  396AFF            bsr.w   sub_FFF3104F  ; XREF OUT: 0xFFF3104F:sub_FFF3104F
  FFF310E8  EF61              mov.l   r6, r1
  FFF310EA  710210            add     #1Ch+var_C, sp, r2
  FFF310ED  66A3              mov.l   #0Ah, r3
  FFF310EF  7F8F              smovf
  FFF310F1  3C6A20            mov.b   #20h, 0Ah[r6] ; ' '
  FFF310F4  71610B            add     #0Bh, r6, r1
  FFF310F7  710208            add     #1Ch+var_14, sp, r2
  FFF310FA  6683              mov.l   #8, r3
  FFF310FC  7F8F              smovf
  FFF310FE  3F6608            rtsd    #20h, r6-r6
