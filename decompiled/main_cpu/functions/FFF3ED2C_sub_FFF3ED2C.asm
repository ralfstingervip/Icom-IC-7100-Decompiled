; ============================================================================
; Function: sub_FFF3ED2C
; Address:  0xFFF3ED2C - 0xFFF3EDC7 (size=155 bytes, chunks=1)
; Callers (11):
;   <- 0xFFF1BD1B (sub_FFF1B9B1) [Code_Near_Call]
;   <- 0xFFF21B46 (sub_FFF21A70) [Code_Near_Call]
;   <- 0xFFF3E680 (sub_FFF3E674) [Code_Near_Call]
;   <- 0xFFF3EBB3 (sub_FFF3EB9F) [Code_Near_Call]
;   <- 0xFFF3EC10 (sub_FFF3EBF0) [Code_Near_Call]
;   <- 0xFFF3EC80 (sub_FFF3EC46) [Code_Near_Call]
;   <- 0xFFF3EDF0 (sub_FFF3EDC7) [Code_Near_Call]
;   <- 0xFFF3EE52 (sub_FFF3EDF6) [Code_Near_Call]
;   <- 0xFFF3EF1E (sub_FFF3EF15) [Code_Near_Call]
;   <- 0xFFF3F894 (sub_FFF3F790) [Code_Near_Call]
;   <- 0xFFF41C50 (sub_FFF4184B) [Code_Near_Call]
; ============================================================================

sub_FFF3ED2C:
  ; XREF IN: 0xFFF1BD1B(Code_Near_Call), 0xFFF21B46(Code_Near_Call), 0xFFF3E680(Code_Near_Call), 0xFFF3EBB3(Code_Near_Call), 0xFFF3EC10(Code_Near_Call), 0xFFF3EC80(Code_Near_Call), 0xFFF3EDF0(Code_Near_Call), 0xFFF3EE52(Code_Near_Call), ... (+3)
  FFF3ED2C  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF3ED32  F457              btst    #7, [r5].b
  FFF3ED34  3B9200            bne.w   loc_FFF3EDC6  ; XREF OUT: 0xFFF3EDC6:loc_FFF3EDC6
  FFF3ED37  FB42FBD90000      mov.l   #byte_D9FB, r4  ; XREF OUT: 0x0000D9FB:byte_D9FB
  FFF3ED3D  5845              movu.b  [r4], r5
  FFF3ED3F  6105              cmp     #0, r5
  FFF3ED41  3B8500            bne.w   loc_FFF3EDC6  ; XREF OUT: 0xFFF3EDC6:loc_FFF3EDC6
  FFF3ED44  FB32C1D50000      mov.l   #byte_D5C1, r3  ; XREF OUT: 0x0000D5C1:byte_D5C1
  FFF3ED4A  B135              movu.b  4[r3], r5
  FFF3ED4C  FB4207D40000      mov.l   #byte_D407, r4  ; XREF OUT: 0x0000D407:byte_D407
  FFF3ED52  64F5              and     #0Fh, r5
  FFF3ED54  6165              cmp     #6, r5
  FFF3ED56  282B              bge.b   loc_FFF3ED81  ; XREF OUT: 0xFFF3ED81:loc_FFF3ED81
  FFF3ED58  F445              btst    #5, [r4].b
  FFF3ED5A  206C              beq.b   loc_FFF3EDC6  ; XREF OUT: 0xFFF3EDC6:loc_FFF3EDC6
  FFF3ED5C  F04D              bclr    #5, [r4].b
  FFF3ED5E  5841              movu.b  [r4], r1
  FFF3ED60  FDDB12            shll    #1Bh, r1, r2
  FFF3ED63  FD9E23            shlr    #1Eh, r2, r3
  FFF3ED66  FD8615            shlr    #6, r1, r5
  FFF3ED69  5B33              movu.b  r3, r3
  FFF3ED6B  5B55              movu.b  r5, r5
  FFF3ED6D  4753              cmp     r5, r3
  FFF3ED6F  2057              beq.b   loc_FFF3EDC6  ; XREF OUT: 0xFFF3EDC6:loc_FFF3EDC6
  FFF3ED71  FD9E25            shlr    #1Eh, r2, r5
  FFF3ED74  6435              and     #3, r5
  FFF3ED76  75213F            and     #3Fh, r1 ; '?'
  FFF3ED79  6C65              shll    #6, r5
  FFF3ED7B  5751              or      r5, r1
  FFF3ED7D  C341              mov.b   r1, [r4]
  FFF3ED7F  2E3F              bra.b   loc_FFF3EDBE  ; XREF OUT: 0xFFF3EDBE:loc_FFF3EDBE
loc_FFF3ED81:
  ; XREF IN: 0xFFF3ED56(Code_Near_Jump)
  FFF3ED81  F445              btst    #5, [r4].b
  FFF3ED83  2143              bne.b   loc_FFF3EDC6  ; XREF OUT: 0xFFF3EDC6:loc_FFF3EDC6
  FFF3ED85  F045              bset    #5, [r4].b
  FFF3ED87  5842              movu.b  [r4], r2
  FFF3ED89  FDDD21            shll    #1Dh, r2, r1
  FFF3ED8C  FD9E13            shlr    #1Eh, r1, r3
  FFF3ED8F  FD8625            shlr    #6, r2, r5
  FFF3ED92  5B33              movu.b  r3, r3
  FFF3ED94  5B55              movu.b  r5, r5
  FFF3ED96  4753              cmp     r5, r3
  FFF3ED98  2018              beq.b   loc_FFF3EDB0  ; XREF OUT: 0xFFF3EDB0:loc_FFF3EDB0
  FFF3ED9A  FD9E15            shlr    #1Eh, r1, r5
  FFF3ED9D  6435              and     #3, r5
  FFF3ED9F  75223F            and     #3Fh, r2 ; '?'
  FFF3EDA2  6C65              shll    #6, r5
  FFF3EDA4  5752              or      r5, r2
  FFF3EDA6  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF3EDAC  C342              mov.b   r2, [r4]
  FFF3EDAE  F054              bset    #4, [r5].b
loc_FFF3EDB0:
  ; XREF IN: 0xFFF3ED98(Code_Near_Jump)
  FFF3EDB0  FD78C2C000        tst     #0C0h, r2
  FFF3EDB5  2111              bne.b   loc_FFF3EDC6  ; XREF OUT: 0xFFF3EDC6:loc_FFF3EDC6
  FFF3EDB7  75223F            and     #3Fh, r2 ; '?'
  FFF3EDBA  7862              bset    #6, r2
  FFF3EDBC  C342              mov.b   r2, [r4]
loc_FFF3EDBE:
  ; XREF IN: 0xFFF3ED7F(Code_Near_Jump)
  FFF3EDBE  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF3EDC4  F054              bset    #4, [r5].b
loc_FFF3EDC6:
  ; XREF IN: 0xFFF3ED34(Code_Near_Jump), 0xFFF3ED41(Code_Near_Jump), 0xFFF3ED5A(Code_Near_Jump), 0xFFF3ED6F(Code_Near_Jump), 0xFFF3ED83(Code_Near_Jump), 0xFFF3EDB5(Code_Near_Jump)
  FFF3EDC6  02                rts
