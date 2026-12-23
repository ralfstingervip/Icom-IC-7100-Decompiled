; ============================================================================
; Function: sub_FFF1EF3F
; Address:  0xFFF1EF3F - 0xFFF1EFA8 (size=105 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1EED5 (sub_FFF1EEBE) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF3F694 (sub_FFF3F694) [Code_Near_Call]
;   -> 0xFFF05085 (sub_FFF05085) [Code_Near_Call]
;   -> 0xFFF1EC50 (sub_FFF1EC50) [Code_Near_Call]
; ============================================================================

sub_FFF1EF3F:
  ; XREF IN: 0xFFF1EED5(Code_Near_Call)
  FFF1EF3F  7EA6              push.l  r6
  FFF1EF41  05530702          bsr.a   sub_FFF3F694  ; XREF OUT: 0xFFF3F694:sub_FFF3F694
  FFF1EF45  6101              cmp     #0, r1
  FFF1EF47  2159              bne.b   loc_FFF1EFA0  ; XREF OUT: 0xFFF1EFA0:loc_FFF1EFA0
  FFF1EF49  FB5212890000      mov.l   #byte_8912, r5  ; XREF OUT: 0x00008912:byte_8912
  FFF1EF4F  F451              btst    #1, [r5].b
  FFF1EF51  FCDB52            scgeu.l r5
  FFF1EF54  210D              bne.b   loc_FFF1EF61  ; XREF OUT: 0xFFF1EF61:loc_FFF1EF61
  FFF1EF56  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF1EF5C  F55301            btst    #3, 1[r5].b
  FFF1EF5F  2141              bne.b   loc_FFF1EFA0  ; XREF OUT: 0xFFF1EFA0:loc_FFF1EFA0
loc_FFF1EF61:
  ; XREF IN: 0xFFF1EF54(Code_Near_Jump)
  FFF1EF61  FB4237890000      mov.l   #byte_8937, r4  ; XREF OUT: 0x00008937:byte_8937
  FFF1EF67  B0CD              movu.b  3[r4], r5
  FFF1EF69  6601              mov.l   #0, r1
  FFF1EF6B  6105              cmp     #0, r5
  FFF1EF6D  2138              bne.b   loc_FFF1EFA5  ; XREF OUT: 0xFFF1EFA5:loc_FFF1EFA5
  FFF1EF6F  FB4213890000      mov.l   #byte_8913, r4  ; XREF OUT: 0x00008913:byte_8913
  FFF1EF75  5845              movu.b  [r4], r5
  FFF1EF77  FB62B1EFF1FF      mov.l   #sub_FFF1EFB1, r6  ; XREF OUT: 0xFFF1EFB1:sub_FFF1EFB1
  FFF1EF7D  FB12A8EFF1FF      mov.l   #sub_FFF1EFA8, r1  ; XREF OUT: 0xFFF1EFA8:sub_FFF1EFA8
  FFF1EF83  6105              cmp     #0, r5
  FFF1EF85  210E              bne.b   loc_FFF1EF93  ; XREF OUT: 0xFFF1EF93:loc_FFF1EF93
  FFF1EF87  6611              mov.l   #1, r1
  FFF1EF89  05FC60FE          bsr.a   sub_FFF05085  ; XREF OUT: 0xFFF05085:sub_FFF05085
  FFF1EF8D  FB120BEDF1FF      mov.l   #sub_FFF1ED0B, r1  ; XREF OUT: 0xFFF1ED0B:sub_FFF1ED0B
loc_FFF1EF93:
  ; XREF IN: 0xFFF1EF85(Code_Near_Jump)
  FFF1EF93  6604              mov.l   #0, r4
  FFF1EF95  75437D            mov.l   #7Dh, r3 ; '}'
  FFF1EF98  EF62              mov.l   r6, r2
  FFF1EF9A  39B6FC            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
  FFF1EF9D  6611              mov.l   #1, r1
  FFF1EF9F  0E                bra.s   loc_FFF1EFA5  ; XREF OUT: 0xFFF1EFA5:loc_FFF1EFA5
loc_FFF1EFA0:
  ; XREF IN: 0xFFF1EF47(Code_Near_Jump), 0xFFF1EF5F(Code_Near_Jump)
  FFF1EFA0  6621              mov.l   #2, r1
  FFF1EFA2  3F6601            rtsd    #4, r6-r6
loc_FFF1EFA5:
  ; XREF IN: 0xFFF1EF6D(Code_Near_Jump), 0xFFF1EF9F(Code_Near_Jump)
  FFF1EFA5  3F6601            rtsd    #4, r6-r6
