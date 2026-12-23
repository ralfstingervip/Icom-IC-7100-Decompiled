; ============================================================================
; Function: sub_FFF308DF
; Address:  0xFFF308DF - 0xFFF30939 (size=90 bytes, chunks=1)
; Callees (6):
;   -> 0xFFF2E6B7 (sub_FFF2E6B7) [Code_Near_Call]
;   -> 0xFFF30BDD (sub_FFF30BDD) [Code_Near_Call]
;   -> 0xFFF31101 (sub_FFF31101) [Code_Near_Call]
;   -> 0xFFF312EB (sub_FFF312EB) [Code_Near_Call]
;   -> 0xFFF30996 (sub_FFF30996) [Code_Near_Call]
;   -> 0xFFF2501F (sub_FFF2501F) [Code_Near_Jump]
; ============================================================================

sub_FFF308DF:
  ; XREF IN: 0xFFF81A44(Data_Offset)
  FFF308DF  7EA6              push.l  r6
  FFF308E1  FB32CFC00000      mov.l   #byte_C0CF, r3  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF308E7  B93D              movu.w  0Ah[r3], r5
  FFF308E9  FB6217B20000      mov.l   #byte_B217, r6  ; XREF OUT: 0x0000B217:byte_B217
  FFF308EF  7152DB            add     #-25h, r5, r2
  FFF308F2  EF61              mov.l   r6, r1
  FFF308F4  5F22              movu.w  r2, r2
  FFF308F6  39C1DD            bsr.w   sub_FFF2E6B7  ; XREF OUT: 0xFFF2E6B7:sub_FFF2E6B7
  FFF308F9  FB32CFC00000      mov.l   #byte_C0CF, r3  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF308FF  59342E            movu.b  2Eh[r3], r4
  FFF30902  3C6304            mov.b   #4, 3[r6]
  FFF30905  714501            add     #1, r4, r5
  FFF30908  80E5              mov.b   r5, 2[r6]
  FFF3090A  F9642401          mov.b   #1, 24h[r6]
  FFF3090E  6114              cmp     #1, r4
  FFF30910  200C              beq.b   loc_FFF3091C  ; XREF OUT: 0xFFF3091C:loc_FFF3091C
  FFF30912  6124              cmp     #2, r4
  FFF30914  200D              beq.b   loc_FFF30921  ; XREF OUT: 0xFFF30921:loc_FFF30921
  FFF30916  6134              cmp     #3, r4
  FFF30918  200F              beq.b   loc_FFF30927  ; XREF OUT: 0xFFF30927:loc_FFF30927
  FFF3091A  2E11              bra.b   loc_FFF3092B  ; XREF OUT: 0xFFF3092B:loc_FFF3092B
loc_FFF3091C:
  ; XREF IN: 0xFFF30910(Code_Near_Jump)
  FFF3091C  39C102            bsr.w   sub_FFF30BDD  ; XREF OUT: 0xFFF30BDD:sub_FFF30BDD
  FFF3091F  2E0F              bra.b   loc_FFF3092E  ; XREF OUT: 0xFFF3092E:loc_FFF3092E
loc_FFF30921:
  ; XREF IN: 0xFFF30914(Code_Near_Jump)
  FFF30921  6601              mov.l   #0, r1
  FFF30923  39DE07            bsr.w   sub_FFF31101  ; XREF OUT: 0xFFF31101:sub_FFF31101
  FFF30926  08                bra.s   loc_FFF3092E  ; XREF OUT: 0xFFF3092E:loc_FFF3092E
loc_FFF30927:
  ; XREF IN: 0xFFF30918(Code_Near_Jump)
  FFF30927  39C409            bsr.w   sub_FFF312EB  ; XREF OUT: 0xFFF312EB:sub_FFF312EB
  FFF3092A  0C                bra.s   loc_FFF3092E  ; XREF OUT: 0xFFF3092E:loc_FFF3092E
loc_FFF3092B:
  ; XREF IN: 0xFFF3091A(Code_Near_Jump)
  FFF3092B  396B00            bsr.w   sub_FFF30996  ; XREF OUT: 0xFFF30996:sub_FFF30996
loc_FFF3092E:
  ; XREF IN: 0xFFF3091F(Code_Near_Jump), 0xFFF30926(Code_Near_Jump), 0xFFF3092A(Code_Near_Jump)
  FFF3092E  716258            add     #58h, r6, r2 ; 'X'
  FFF30931  6601              mov.l   #0, r1
  FFF30933  7EB6              pop     r6
  FFF30935  04EA46FF          bra.a   sub_FFF2501F  ; XREF OUT: 0xFFF2501F:sub_FFF2501F
