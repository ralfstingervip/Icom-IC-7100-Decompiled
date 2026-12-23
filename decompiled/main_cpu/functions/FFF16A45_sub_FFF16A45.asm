; ============================================================================
; Function: sub_FFF16A45
; Address:  0xFFF16A45 - 0xFFF16AB2 (size=109 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF16998 (sub_FFF16962) [Code_Near_Call]
;   <- 0xFFF16B80 (sub_FFF16B6C) [Code_Near_Call]
;   <- 0xFFF16C16 (sub_FFF16B6C) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF1705B (sub_FFF1705B) [Code_Near_Call]
; ============================================================================

sub_FFF16A45:
  ; XREF IN: 0xFFF16998(Code_Near_Call), 0xFFF16B80(Code_Near_Call), 0xFFF16C16(Code_Near_Call)
  FFF16A45  7EA6              push.l  r6
  FFF16A47  FB2248060000      mov.l   #byte_648, r2  ; XREF OUT: 0x00000648:byte_648
  FFF16A4D  B1A5              movu.b  6[r2], r5
  FFF16A4F  EC26              mov.l   [r2], r6
  FFF16A51  6105              cmp     #0, r5
  FFF16A53  205C              beq.b   loc_FFF16AAF  ; XREF OUT: 0xFFF16AAF:loc_FFF16AAF
  FFF16A55  B22D              movu.b  9[r2], r5
  FFF16A57  6125              cmp     #2, r5
  FFF16A59  2411              bgtu.b  loc_FFF16A6A  ; XREF OUT: 0xFFF16A6A:loc_FFF16A6A
  FFF16A5B  B12D              movu.b  5[r2], r5
  FFF16A5D  6125              cmp     #2, r5
  FFF16A5F  2407              bgtu.b  loc_FFF16A66  ; XREF OUT: 0xFFF16A66:loc_FFF16A66
  FFF16A61  6621              mov.l   #2, r1
  FFF16A63  39F805            bsr.w   sub_FFF1705B  ; XREF OUT: 0xFFF1705B:sub_FFF1705B
loc_FFF16A66:
  ; XREF IN: 0xFFF16A5F(Code_Near_Jump)
  FFF16A66  6623              mov.l   #2, r3
  FFF16A68  2E29              bra.b   loc_FFF16A91  ; XREF OUT: 0xFFF16A91:loc_FFF16A91
loc_FFF16A6A:
  ; XREF IN: 0xFFF16A59(Code_Near_Jump)
  FFF16A6A  6135              cmp     #3, r5
  FFF16A6C  2111              bne.b   loc_FFF16A7D  ; XREF OUT: 0xFFF16A7D:loc_FFF16A7D
  FFF16A6E  B12D              movu.b  5[r2], r5
  FFF16A70  6135              cmp     #3, r5
  FFF16A72  2407              bgtu.b  loc_FFF16A79  ; XREF OUT: 0xFFF16A79:loc_FFF16A79
  FFF16A74  6621              mov.l   #2, r1
  FFF16A76  39E505            bsr.w   sub_FFF1705B  ; XREF OUT: 0xFFF1705B:sub_FFF1705B
loc_FFF16A79:
  ; XREF IN: 0xFFF16A72(Code_Near_Jump)
  FFF16A79  6633              mov.l   #3, r3
  FFF16A7B  2E16              bra.b   loc_FFF16A91  ; XREF OUT: 0xFFF16A91:loc_FFF16A91
loc_FFF16A7D:
  ; XREF IN: 0xFFF16A6C(Code_Near_Jump)
  FFF16A7D  6155              cmp     #5, r5
  FFF16A7F  2110              bne.b   loc_FFF16A8F  ; XREF OUT: 0xFFF16A8F:loc_FFF16A8F
  FFF16A81  B12D              movu.b  5[r2], r5
  FFF16A83  6115              cmp     #1, r5
  FFF16A85  2407              bgtu.b  loc_FFF16A8C  ; XREF OUT: 0xFFF16A8C:loc_FFF16A8C
  FFF16A87  6621              mov.l   #2, r1
  FFF16A89  39D205            bsr.w   sub_FFF1705B  ; XREF OUT: 0xFFF1705B:sub_FFF1705B
loc_FFF16A8C:
  ; XREF IN: 0xFFF16A85(Code_Near_Jump)
  FFF16A8C  6613              mov.l   #1, r3
  FFF16A8E  0B                bra.s   loc_FFF16A91  ; XREF OUT: 0xFFF16A91:loc_FFF16A91
loc_FFF16A8F:
  ; XREF IN: 0xFFF16A7F(Code_Near_Jump)
  FFF16A8F  6603              mov.l   #0, r3
loc_FFF16A91:
  ; XREF IN: 0xFFF16A68(Code_Near_Jump), 0xFFF16A7B(Code_Near_Jump), 0xFFF16A8E(Code_Near_Jump), 0xFFF16AAD(Code_Near_Jump)
  FFF16A91  5B33              movu.b  r3, r3
  FFF16A93  FB2248060000      mov.l   #byte_648, r2  ; XREF OUT: 0x00000648:byte_648
  FFF16A99  452304            cmp     4[r2], r3
  FFF16A9C  2813              bge.b   loc_FFF16AAF  ; XREF OUT: 0xFFF16AAF:loc_FFF16AAF
  FFF16A9E  FEC365            movu.b  [r3, r6], r5
  FFF16AA1  755520            cmp     #20h, r5 ; ' '
  FFF16AA4  1F                bne.s   loc_FFF16AAB  ; XREF OUT: 0xFFF16AAB:loc_FFF16AAB
  FFF16AA5  FF2536            add     r3, r6, r5
  FFF16AA8  F85400            mov.b   #0, [r5]
loc_FFF16AAB:
  ; XREF IN: 0xFFF16AA4(Code_Near_Jump)
  FFF16AAB  6213              add     #1, r3
  FFF16AAD  2EE4              bra.b   loc_FFF16A91  ; XREF OUT: 0xFFF16A91:loc_FFF16A91
loc_FFF16AAF:
  ; XREF IN: 0xFFF16A53(Code_Near_Jump), 0xFFF16A9C(Code_Near_Jump)
  FFF16AAF  3F6601            rtsd    #4, r6-r6
