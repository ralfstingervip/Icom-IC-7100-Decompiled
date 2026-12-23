; ============================================================================
; Function: sub_FFF1AB13
; Address:  0xFFF1AB13 - 0xFFF1AB9A (size=135 bytes, chunks=1)
; Callers (7):
;   <- 0xFFF1937F (sub_FFF19352) [Code_Near_Call]
;   <- 0xFFF19462 (sub_FFF193E0) [Code_Near_Call]
;   <- 0xFFF3522C (sub_FFF351D8) [Code_Near_Call]
;   <- 0xFFF357D6 (sub_FFF357BA) [Code_Near_Call]
;   <- 0xFFF3623C (sub_FFF35D6D) [Code_Near_Call]
;   <- 0xFFF36264 (sub_FFF35D6D) [Code_Near_Call]
;   <- 0xFFF4321C (sub_FFF4320A) [Code_Near_Call]
; ============================================================================

sub_FFF1AB13:
  ; XREF IN: 0xFFF1937F(Code_Near_Call), 0xFFF19462(Code_Near_Call), 0xFFF3522C(Code_Near_Call), 0xFFF357D6(Code_Near_Call), 0xFFF3623C(Code_Near_Call), 0xFFF36264(Code_Near_Call), 0xFFF4321C(Code_Near_Call)
  FFF1AB13  6E67              pushm   r6-r7
  FFF1AB15  EF46              mov.l   r4, r6
  FFF1AB17  EF2F              mov.l   r2, r15
  FFF1AB19  5F17              movu.w  r1, r7
loc_FFF1AB1B:
  ; XREF IN: 0xFFF1AB26(Code_Near_Jump)
  FFF1AB1B  06C4F7            cmp     [r15].uw, r7
  FFF1AB1E  290A              blt.b   loc_FFF1AB28  ; XREF OUT: 0xFFF1AB28:loc_FFF1AB28
  FFF1AB20  622F              add     #2, r15
  FFF1AB22  6223              add     #2, r3
  FFF1AB24  6014              sub     #1, r4
  FFF1AB26  21F5              bne.b   loc_FFF1AB1B  ; XREF OUT: 0xFFF1AB1B:loc_FFF1AB1B
loc_FFF1AB28:
  ; XREF IN: 0xFFF1AB1E(Code_Near_Jump)
  FFF1AB28  6104              cmp     #0, r4
  FFF1AB2A  1D                bne.s   loc_FFF1AB2F  ; XREF OUT: 0xFFF1AB2F:loc_FFF1AB2F
  FFF1AB2B  602F              sub     #2, r15
  FFF1AB2D  6023              sub     #2, r3
loc_FFF1AB2F:
  ; XREF IN: 0xFFF1AB2A(Code_Near_Jump)
  FFF1AB2F  6104              cmp     #0, r4
  FFF1AB31  1E                bne.s   loc_FFF1AB37  ; XREF OUT: 0xFFF1AB37:loc_FFF1AB37
  FFF1AB32  A905              mov.l   arg_4[sp], r5
  FFF1AB34  6105              cmp     #0, r5
  FFF1AB36  19                bne.s   loc_FFF1AB3F  ; XREF OUT: 0xFFF1AB3F:loc_FFF1AB3F
loc_FFF1AB37:
  ; XREF IN: 0xFFF1AB31(Code_Near_Jump)
  FFF1AB37  4764              cmp     r6, r4
  FFF1AB39  1A                bne.s   loc_FFF1AB43  ; XREF OUT: 0xFFF1AB43:loc_FFF1AB43
  FFF1AB3A  A88D              mov.l   arg_0[sp], r5
  FFF1AB3C  6105              cmp     #0, r5
  FFF1AB3E  15                beq.s   loc_FFF1AB43  ; XREF OUT: 0xFFF1AB43:loc_FFF1AB43
loc_FFF1AB3F:
  ; XREF IN: 0xFFF1AB36(Code_Near_Jump)
  FFF1AB3F  5C34              movu.w  [r3], r4
  FFF1AB41  2E54              bra.b   loc_FFF1AB95  ; XREF OUT: 0xFFF1AB95:loc_FFF1AB95
loc_FFF1AB43:
  ; XREF IN: 0xFFF1AB39(Code_Near_Jump), 0xFFF1AB3E(Code_Near_Jump)
  FFF1AB43  4764              cmp     r6, r4
  FFF1AB45  1D                bne.s   loc_FFF1AB4A  ; XREF OUT: 0xFFF1AB4A:loc_FFF1AB4A
  FFF1AB46  622F              add     #2, r15
  FFF1AB48  6223              add     #2, r3
loc_FFF1AB4A:
  ; XREF IN: 0xFFF1AB45(Code_Near_Jump)
  FFF1AB4A  71F5FE            add     #-2, r15, r5
  FFF1AB4D  5C52              movu.w  [r5], r2
  FFF1AB4F  5CF1              movu.w  [r15], r1
  FFF1AB51  7134FE            add     #-2, r3, r4
  FFF1AB54  4321              sub     r2, r1
  FFF1AB56  5F11              movu.w  r1, r1
  FFF1AB58  5C4F              movu.w  [r4], r15
  FFF1AB5A  5C34              movu.w  [r3], r4
  FFF1AB5C  FC0715            neg     r1, r5
  FFF1AB5F  43F4              sub     r15, r4
  FFF1AB61  FC0746            neg     r4, r6
  FFF1AB64  0D                bra.s   loc_FFF1AB69  ; XREF OUT: 0xFFF1AB69:loc_FFF1AB69
loc_FFF1AB65:
  ; XREF IN: 0xFFF1AB6B(Code_Near_Jump)
  FFF1AB65  4B52              add     r5, r2
  FFF1AB67  4B6F              add     r6, r15
loc_FFF1AB69:
  ; XREF IN: 0xFFF1AB64(Code_Near_Jump)
  FFF1AB69  4772              cmp     r7, r2
  FFF1AB6B  2AFA              bgt.b   loc_FFF1AB65  ; XREF OUT: 0xFFF1AB65:loc_FFF1AB65
  FFF1AB6D  4327              sub     r2, r7
  FFF1AB6F  5F73              movu.w  r7, r3
  FFF1AB71  6104              cmp     #0, r4
  FFF1AB73  290E              blt.b   loc_FFF1AB81  ; XREF OUT: 0xFFF1AB81:loc_FFF1AB81
  FFF1AB75  5F45              movu.w  r4, r5
  FFF1AB77  4F35              mul     r3, r5
  FFF1AB79  FC2715            divu    r1, r5
  FFF1AB7C  FF245F            add     r5, r15, r4
  FFF1AB7F  2E0C              bra.b   loc_FFF1AB8B  ; XREF OUT: 0xFFF1AB8B:loc_FFF1AB8B
loc_FFF1AB81:
  ; XREF IN: 0xFFF1AB73(Code_Near_Jump)
  FFF1AB81  5F65              movu.w  r6, r5
  FFF1AB83  4F35              mul     r3, r5
  FFF1AB85  FC2715            divu    r1, r5
  FFF1AB88  FF045F            sub     r5, r15, r4
loc_FFF1AB8B:
  ; XREF IN: 0xFFF1AB7F(Code_Near_Jump)
  FFF1AB8B  FD744400          max     #0, r4
  FFF1AB8F  FD7C54FFFF00      min     #0FFFFh, r4
loc_FFF1AB95:
  ; XREF IN: 0xFFF1AB41(Code_Near_Jump)
  FFF1AB95  5F41              movu.w  r4, r1
  FFF1AB97  3F6702            rtsd    #8, r6-r7
