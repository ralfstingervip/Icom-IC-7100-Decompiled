; ============================================================================
; Function: sub_FFF5A646
; Address:  0xFFF5A646 - 0xFFF5A6CE (size=136 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF5A81A (sub_FFF5A6CE) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF5A60F (sub_FFF5A60F) [Code_Near_Call]
; Strings referenced (1):
;   0xFFF9CDE1: '        '
; ============================================================================

sub_FFF5A646:
  ; XREF IN: 0xFFF5A81A(Code_Near_Call)
  FFF5A646  6E68              pushm   r6-r8
  FFF5A648  EF26              mov.l   r2, r6
  FFF5A64A  A902              mov.l   arg_0[sp], r2
  FFF5A64C  EF37              mov.l   r3, r7
  FFF5A64E  6683              mov.l   #8, r3
  FFF5A650  EF48              mov.l   r4, r8
  FFF5A652  7F8F              smovf
  FFF5A654  A98D              mov.l   arg_C[sp], r5
  FFF5A656  6115              cmp     #1, r5
  FFF5A658  2119              bne.b   loc_FFF5A671  ; XREF OUT: 0xFFF5A671:loc_FFF5A671
  FFF5A65A  A90A              mov.l   arg_4[sp], r2
  FFF5A65C  6683              mov.l   #8, r3
  FFF5A65E  EF61              mov.l   r6, r1
  FFF5A660  7F8F              smovf
  FFF5A662  FB22E1CDF9FF      mov.l   #asc_FFF9CDE1, r2; "        "  ; XREF OUT: 0xFFF9CDE1:asc_FFF9CDE1
  FFF5A668  6683              mov.l   #8, r3
  FFF5A66A  EF71              mov.l   r7, r1
  FFF5A66C  7F8F              smovf
  FFF5A66E  3F6803            rtsd    #0Ch, r6-r8
loc_FFF5A671:
  ; XREF IN: 0xFFF5A658(Code_Near_Jump)
  FFF5A671  6125              cmp     #2, r5
  FFF5A673  203E              beq.b   loc_FFF5A6B1  ; XREF OUT: 0xFFF5A6B1:loc_FFF5A6B1
  FFF5A675  6135              cmp     #3, r5
  FFF5A677  2054              beq.b   loc_FFF5A6CB  ; XREF OUT: 0xFFF5A6CB:loc_FFF5A6CB
  FFF5A679  6145              cmp     #4, r5
  FFF5A67B  2010              beq.b   loc_FFF5A68B  ; XREF OUT: 0xFFF5A68B:loc_FFF5A68B
  FFF5A67D  6155              cmp     #5, r5
  FFF5A67F  201B              beq.b   loc_FFF5A69A  ; XREF OUT: 0xFFF5A69A:loc_FFF5A69A
  FFF5A681  6683              mov.l   #8, r3
  FFF5A683  EF61              mov.l   r6, r1
  FFF5A685  6165              cmp     #6, r5
  FFF5A687  2026              beq.b   loc_FFF5A6AD  ; XREF OUT: 0xFFF5A6AD:loc_FFF5A6AD
  FFF5A689  2E33              bra.b   loc_FFF5A6BC  ; XREF OUT: 0xFFF5A6BC:loc_FFF5A6BC
loc_FFF5A68B:
  ; XREF IN: 0xFFF5A67B(Code_Near_Jump)
  FFF5A68B  FB22E1CDF9FF      mov.l   #asc_FFF9CDE1, r2; "        "  ; XREF OUT: 0xFFF9CDE1:asc_FFF9CDE1
  FFF5A691  6683              mov.l   #8, r3
  FFF5A693  EF71              mov.l   r7, r1
  FFF5A695  7F8F              smovf
  FFF5A697  3F6803            rtsd    #0Ch, r6-r8
loc_FFF5A69A:
  ; XREF IN: 0xFFF5A67F(Code_Near_Jump)
  FFF5A69A  A90A              mov.l   arg_4[sp], r2
  FFF5A69C  6683              mov.l   #8, r3
  FFF5A69E  EF61              mov.l   r6, r1
  FFF5A6A0  7F8F              smovf
  FFF5A6A2  6683              mov.l   #8, r3
  FFF5A6A4  A982              mov.l   arg_8[sp], r2
  FFF5A6A6  EF71              mov.l   r7, r1
  FFF5A6A8  7F8F              smovf
  FFF5A6AA  3F6803            rtsd    #0Ch, r6-r8
loc_FFF5A6AD:
  ; XREF IN: 0xFFF5A687(Code_Near_Jump)
  FFF5A6AD  A982              mov.l   arg_8[sp], r2
  FFF5A6AF  7F8F              smovf
loc_FFF5A6B1:
  ; XREF IN: 0xFFF5A673(Code_Near_Jump)
  FFF5A6B1  EF61              mov.l   r6, r1
  FFF5A6B3  EF72              mov.l   r7, r2
  FFF5A6B5  5F83              movu.w  r8, r3
  FFF5A6B7  3958FF            bsr.w   sub_FFF5A60F  ; XREF OUT: 0xFFF5A60F:sub_FFF5A60F
  FFF5A6BA  2E11              bra.b   loc_FFF5A6CB  ; XREF OUT: 0xFFF5A6CB:loc_FFF5A6CB
loc_FFF5A6BC:
  ; XREF IN: 0xFFF5A689(Code_Near_Jump)
  FFF5A6BC  A982              mov.l   arg_8[sp], r2
  FFF5A6BE  7F8F              smovf
  FFF5A6C0  6683              mov.l   #8, r3
  FFF5A6C2  A90A              mov.l   arg_4[sp], r2
  FFF5A6C4  EF71              mov.l   r7, r1
  FFF5A6C6  7F8F              smovf
  FFF5A6C8  3F6803            rtsd    #0Ch, r6-r8
loc_FFF5A6CB:
  ; XREF IN: 0xFFF5A677(Code_Near_Jump), 0xFFF5A6BA(Code_Near_Jump)
  FFF5A6CB  3F6803            rtsd    #0Ch, r6-r8
