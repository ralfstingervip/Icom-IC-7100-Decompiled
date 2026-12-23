; ============================================================================
; Function: sub_FFF6B9D2
; Address:  0xFFF6B9D2 - 0xFFF6BA60 (size=142 bytes, chunks=1)
; Callers (8):
;   <- 0xFFF67084 (sub_FFF66F6B) [Code_Near_Call]
;   <- 0xFFF68636 (sub_FFF685EB) [Code_Near_Call]
;   <- 0xFFF6952D (sub_FFF69424) [Code_Near_Call]
;   <- 0xFFF6972F (sub_FFF69424) [Code_Near_Call]
;   <- 0xFFF69E18 (sub_FFF69D19) [Code_Near_Call]
;   <- 0xFFF6B676 (sub_FFF6B639) [Code_Near_Call]
;   <- 0xFFF6BB8A (sub_FFF3B1A8) [Code_Near_Call]
;   <- 0xFFF6BC98 (sub_FFF6BC85) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF5D17C (sub_FFF5D17C) [Code_Near_Call]
; ============================================================================

sub_FFF6B9D2:
  ; XREF IN: 0xFFF67084(Code_Near_Call), 0xFFF68636(Code_Near_Call), 0xFFF6952D(Code_Near_Call), 0xFFF6972F(Code_Near_Call), 0xFFF69E18(Code_Near_Call), 0xFFF6B676(Code_Near_Call), 0xFFF6BB8A(Code_Near_Call), 0xFFF6BC98(Code_Near_Call)
  FFF6B9D2  6E67              pushm   r6-r7
  FFF6B9D4  EF27              mov.l   r2, r7
  FFF6B9D6  EF16              mov.l   r1, r6
  FFF6B9D8  6101              cmp     #0, r1
  FFF6B9DA  202D              beq.b   loc_FFF6BA07  ; XREF OUT: 0xFFF6BA07:loc_FFF6BA07
  FFF6B9DC  FB12CC220000      mov.l   #byte_22CC, r1  ; XREF OUT: 0x000022CC:byte_22CC
  FFF6B9E2  754315            mov.l   #15h, r3
  FFF6B9E5  6602              mov.l   #0, r2
  FFF6B9E7  7F88              sstr.b
  FFF6B9E9  754314            mov.l   #14h, r3
  FFF6B9EC  FBF2CC220000      mov.l   #byte_22CC, r15  ; XREF OUT: 0x000022CC:byte_22CC
  FFF6B9F2  EF64              mov.l   r6, r4
loc_FFF6B9F4:
  ; XREF IN: 0xFFF6BA05(Code_Near_Jump)
  FFF6B9F4  5845              movu.b  [r4], r5
  FFF6B9F6  6105              cmp     #0, r5
  FFF6B9F8  200F              beq.b   loc_FFF6BA07  ; XREF OUT: 0xFFF6BA07:loc_FFF6BA07
  FFF6B9FA  75555C            cmp     #5Ch, r5 ; '\'
  FFF6B9FD  12                beq.s   loc_FFF6BA07  ; XREF OUT: 0xFFF6BA07:loc_FFF6BA07
  FFF6B9FE  FD20F5            mov.b   r5, [r15+]
  FFF6BA01  6214              add     #1, r4
  FFF6BA03  6013              sub     #1, r3
  FFF6BA05  21EF              bne.b   loc_FFF6B9F4  ; XREF OUT: 0xFFF6B9F4:loc_FFF6B9F4
loc_FFF6BA07:
  ; XREF IN: 0xFFF6B9DA(Code_Near_Jump), 0xFFF6B9F8(Code_Near_Jump), 0xFFF6B9FD(Code_Near_Jump)
  FFF6BA07  6107              cmp     #0, r7
  FFF6BA09  2054              beq.b   loc_FFF6BA5D  ; XREF OUT: 0xFFF6BA5D:loc_FFF6BA5D
  FFF6BA0B  EF71              mov.l   r7, r1
  FFF6BA0D  6602              mov.l   #0, r2
  FFF6BA0F  FB36FF            mov.l   #-1, r3
  FFF6BA12  7F80              suntil.b
  FFF6BA14  FB46FE            mov.l   #-2, r4
  FFF6BA17  4334              sub     r3, r4
  FFF6BA19  FB22B9F2F9FF      mov.l   #aWav_0, r2; "WAV"  ; XREF OUT: 0xFFF9F2B9:aWav_0
  FFF6BA1F  EF71              mov.l   r7, r1
  FFF6BA21  5B43              movu.b  r4, r3
  FFF6BA23  055917FF          bsr.a   sub_FFF5D17C  ; XREF OUT: 0xFFF5D17C:sub_FFF5D17C
  FFF6BA27  711600            add     #0, r1, r6
  FFF6BA2A  1C                bne.s   loc_FFF6BA2E  ; XREF OUT: 0xFFF6BA2E:loc_FFF6BA2E
  FFF6BA2B  754614            mov.l   #14h, r6
loc_FFF6BA2E:
  ; XREF IN: 0xFFF6BA2A(Code_Near_Jump)
  FFF6BA2E  FB12E1220000      mov.l   #byte_22E1, r1  ; XREF OUT: 0x000022E1:byte_22E1
  FFF6BA34  754315            mov.l   #15h, r3
  FFF6BA37  6602              mov.l   #0, r2
  FFF6BA39  7F88              sstr.b
  FFF6BA3B  6603              mov.l   #0, r3
  FFF6BA3D  FBF2E1220000      mov.l   #byte_22E1, r15  ; XREF OUT: 0x000022E1:byte_22E1
  FFF6BA43  EF74              mov.l   r7, r4
  FFF6BA45  2E14              bra.b   loc_FFF6BA59  ; XREF OUT: 0xFFF6BA59:loc_FFF6BA59
loc_FFF6BA47:
  ; XREF IN: 0xFFF6BA5B(Code_Near_Jump)
  FFF6BA47  5845              movu.b  [r4], r5
  FFF6BA49  6105              cmp     #0, r5
  FFF6BA4B  2012              beq.b   loc_FFF6BA5D  ; XREF OUT: 0xFFF6BA5D:loc_FFF6BA5D
  FFF6BA4D  75555C            cmp     #5Ch, r5 ; '\'
  FFF6BA50  200D              beq.b   loc_FFF6BA5D  ; XREF OUT: 0xFFF6BA5D:loc_FFF6BA5D
  FFF6BA52  FD20F5            mov.b   r5, [r15+]
  FFF6BA55  6213              add     #1, r3
  FFF6BA57  6214              add     #1, r4
loc_FFF6BA59:
  ; XREF IN: 0xFFF6BA45(Code_Near_Jump)
  FFF6BA59  4763              cmp     r6, r3
  FFF6BA5B  29EC              blt.b   loc_FFF6BA47  ; XREF OUT: 0xFFF6BA47:loc_FFF6BA47
loc_FFF6BA5D:
  ; XREF IN: 0xFFF6BA09(Code_Near_Jump), 0xFFF6BA4B(Code_Near_Jump), 0xFFF6BA50(Code_Near_Jump)
  FFF6BA5D  3F6702            rtsd    #8, r6-r7
