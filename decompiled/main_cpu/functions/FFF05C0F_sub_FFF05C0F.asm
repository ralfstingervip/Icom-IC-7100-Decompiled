; ============================================================================
; Function: sub_FFF05C0F
; Address:  0xFFF05C0F - 0xFFF05CFB (size=236 bytes, chunks=1)
; Callers (8):
;   <- 0xFFF05C01 (sub_FFF05BD0) [Code_Near_Call]
;   <- 0xFFF05C0C (sub_FFF05BD0) [Code_Near_Jump]
;   <- 0xFFF05D8F (sub_FFF05D70) [Code_Near_Call]
;   <- 0xFFF1CE1A (sub_FFF1CD23) [Code_Near_Call]
;   <- 0xFFF1CEC2 (sub_FFF1CD23) [Code_Near_Call]
;   <- 0xFFF28D91 (sub_FFF28C7C) [Code_Near_Call]
;   <- 0xFFF28F12 (sub_FFF28ED0) [Code_Near_Call]
;   <- 0xFFF29073 (sub_FFF28FBC) [Code_Near_Call]
; ============================================================================

sub_FFF05C0F:
  ; XREF IN: 0xFFF05C01(Code_Near_Call), 0xFFF05C5B(Code_Near_Jump), 0xFFF05D8F(Code_Near_Call)
  FFF05C0F  FB52C2890000      mov.l   #byte_89C2, r5  ; XREF OUT: 0x000089C2:byte_89C2
  FFF05C15  F05F              bclr    #7, [r5].b
  FFF05C17  38CA00            bra.w   loc_FFF05CE1  ; XREF OUT: 0xFFF05CE1:loc_FFF05CE1
loc_FFF05C1A:
  ; XREF IN: 0xFFF1CE1A(Code_Near_Call), 0xFFF1CEC2(Code_Near_Call), 0xFFF28D91(Code_Near_Call), 0xFFF28F12(Code_Near_Call), 0xFFF29073(Code_Near_Call)
  FFF05C1A  FB52C2890000      mov.l   #byte_89C2, r5  ; XREF OUT: 0x000089C2:byte_89C2
  FFF05C20  F457              btst    #7, [r5].b
  FFF05C22  2017              beq.b   loc_FFF05C39  ; XREF OUT: 0xFFF05C39:loc_FFF05C39
  FFF05C24  FB4216DA0000      mov.l   #byte_DA16, r4  ; XREF OUT: 0x0000DA16:byte_DA16
  FFF05C2A  5845              movu.b  [r4], r5
  FFF05C2C  FB329C020000      mov.l   #byte_29C, r3  ; XREF OUT: 0x0000029C:byte_29C
  FFF05C32  453504            cmp     4[r3], r5
  FFF05C35  2904              blt.b   loc_FFF05C39  ; XREF OUT: 0xFFF05C39:loc_FFF05C39
  FFF05C37  2E03              bra.b   loc_FFF05C3A  ; XREF OUT: 0xFFF05C3A:loc_FFF05C3A
loc_FFF05C39:
  ; XREF IN: 0xFFF05C22(Code_Near_Jump), 0xFFF05C35(Code_Near_Jump)
  FFF05C39  02                rts
loc_FFF05C3A:
  ; XREF IN: 0xFFF05C0C(Code_Near_Jump), 0xFFF05C37(Code_Near_Jump)
  FFF05C3A  6040              sub     #4, sp
  FFF05C3C  FB5216DA0000      mov.l   #byte_DA16, r5  ; XREF OUT: 0x0000DA16:byte_DA16
  FFF05C42  FB329C020000      mov.l   #byte_29C, r3  ; XREF OUT: 0x0000029C:byte_29C
  FFF05C48  F85400            mov.b   #0, [r5]
  FFF05C4B  EC35              mov.l   [r3], r5
  FFF05C4D  715402            add     #2, r5, r4
  FFF05C50  E334              mov.l   r4, [r3]
  FFF05C52  D050              mov.w   [r5], 4+var_4[sp]
  FFF05C54  5C05              movu.w  4+var_4[sp], r5
  FFF05C56  6105              cmp     #0, r5
  FFF05C58  1D                bne.s   loc_FFF05C5D  ; XREF OUT: 0xFFF05C5D:loc_FFF05C5D
  FFF05C59  6240              add     #4, sp
  FFF05C5B  2EB4              bra.b   sub_FFF05C0F  ; XREF OUT: 0xFFF05C0F:sub_FFF05C0F
loc_FFF05C5D:
  ; XREF IN: 0xFFF05C58(Code_Near_Jump)
  FFF05C5D  B00D              movu.b  4+var_3[sp], r5
  FFF05C5F  6825              shlr    #2, r5
  FFF05C61  8135              mov.b   r5, 4[r3]
  FFF05C63  B1B5              movu.b  6[r3], r5
  FFF05C65  6105              cmp     #0, r5
  FFF05C67  205D              beq.b   loc_FFF05CC4  ; XREF OUT: 0xFFF05CC4:loc_FFF05CC4
  FFF05C69  F407              btst    #7, [sp].b
  FFF05C6B  2050              beq.b   loc_FFF05CBB  ; XREF OUT: 0xFFF05CBB:loc_FFF05CBB
  FFF05C6D  5805              movu.b  4+var_4[sp], r5
  FFF05C6F  6D95              shll    #19h, r5
  FFF05C71  69E5              shlr    #1Eh, r5
  FFF05C73  5B54              movu.b  r5, r4
  FFF05C75  6114              cmp     #1, r4
  FFF05C77  2014              beq.b   loc_FFF05C8B  ; XREF OUT: 0xFFF05C8B:loc_FFF05C8B
  FFF05C79  6124              cmp     #2, r4
  FFF05C7B  2016              beq.b   loc_FFF05C91  ; XREF OUT: 0xFFF05C91:loc_FFF05C91
  FFF05C7D  6134              cmp     #3, r4
  FFF05C7F  2018              beq.b   loc_FFF05C97  ; XREF OUT: 0xFFF05C97:loc_FFF05C97
  FFF05C81  6144              cmp     #4, r4
  FFF05C83  201A              beq.b   loc_FFF05C9D  ; XREF OUT: 0xFFF05C9D:loc_FFF05C9D
  FFF05C85  6154              cmp     #5, r4
  FFF05C87  201B              beq.b   loc_FFF05CA2  ; XREF OUT: 0xFFF05CA2:loc_FFF05CA2
  FFF05C89  2E1E              bra.b   loc_FFF05CA7  ; XREF OUT: 0xFFF05CA7:loc_FFF05CA7
loc_FFF05C8B:
  ; XREF IN: 0xFFF05C77(Code_Near_Jump)
  FFF05C8B  FB5AE803          mov.l   #3E8h, r5
  FFF05C8F  2E1C              bra.b   loc_FFF05CAB  ; XREF OUT: 0xFFF05CAB:loc_FFF05CAB
loc_FFF05C91:
  ; XREF IN: 0xFFF05C7B(Code_Near_Jump)
  FFF05C91  FB5AE006          mov.l   #6E0h, r5
  FFF05C95  2E16              bra.b   loc_FFF05CAB  ; XREF OUT: 0xFFF05CAB:loc_FFF05CAB
loc_FFF05C97:
  ; XREF IN: 0xFFF05C7F(Code_Near_Jump)
  FFF05C97  FB5A2D08          mov.l   #82Dh, r5
  FFF05C9B  2E10              bra.b   loc_FFF05CAB  ; XREF OUT: 0xFFF05CAB:loc_FFF05CAB
loc_FFF05C9D:
  ; XREF IN: 0xFFF05C83(Code_Near_Jump)
  FFF05C9D  FB5AC409          mov.l   #9C4h, r5
  FFF05CA1  0A                bra.s   loc_FFF05CAB  ; XREF OUT: 0xFFF05CAB:loc_FFF05CAB
loc_FFF05CA2:
  ; XREF IN: 0xFFF05C87(Code_Near_Jump)
  FFF05CA2  FB5A6C07          mov.l   #76Ch, r5
  FFF05CA6  0D                bra.s   loc_FFF05CAB  ; XREF OUT: 0xFFF05CAB:loc_FFF05CAB
loc_FFF05CA7:
  ; XREF IN: 0xFFF05C89(Code_Near_Jump)
  FFF05CA7  FB5AF401          mov.l   #1F4h, r5
loc_FFF05CAB:
  ; XREF IN: 0xFFF05C8F(Code_Near_Jump), 0xFFF05C95(Code_Near_Jump), 0xFFF05C9B(Code_Near_Jump), 0xFFF05CA1(Code_Near_Jump), 0xFFF05CA6(Code_Near_Jump)
  FFF05CAB  FD74850A          div     #0Ah, r5
  FFF05CAF  FB42BF890000      mov.l   #byte_89BF, r4  ; XREF OUT: 0x000089BF:byte_89BF
  FFF05CB5  C345              mov.b   r5, [r4]
  FFF05CB7  6240              add     #4, sp
  FFF05CB9  2E0E              bra.b   loc_FFF05CC7  ; XREF OUT: 0xFFF05CC7:loc_FFF05CC7
loc_FFF05CBB:
  ; XREF IN: 0xFFF05C6B(Code_Near_Jump)
  FFF05CBB  B13D              movu.b  5[r3], r5
  FFF05CBD  6105              cmp     #0, r5
  FFF05CBF  15                beq.s   loc_FFF05CC4  ; XREF OUT: 0xFFF05CC4:loc_FFF05CC4
  FFF05CC0  6240              add     #4, sp
  FFF05CC2  2E1F              bra.b   loc_FFF05CE1  ; XREF OUT: 0xFFF05CE1:loc_FFF05CE1
loc_FFF05CC4:
  ; XREF IN: 0xFFF05C67(Code_Near_Jump), 0xFFF05CBF(Code_Near_Jump)
  FFF05CC4  6240              add     #4, sp
  FFF05CC6  02                rts
loc_FFF05CC7:
  ; XREF IN: 0xFFF05CB9(Code_Near_Jump)
  FFF05CC7  FB52C2890000      mov.l   #byte_89C2, r5  ; XREF OUT: 0x000089C2:byte_89C2
  FFF05CCD  FB429C020000      mov.l   #byte_29C, r4  ; XREF OUT: 0x0000029C:byte_29C
  FFF05CD3  F055              bset    #5, [r5].b
  FFF05CD5  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF05CDB  3C4501            mov.b   #1, 5[r4]
  FFF05CDE  F056              bset    #6, [r5].b
  FFF05CE0  02                rts
loc_FFF05CE1:
  ; XREF IN: 0xFFF05C17(Code_Near_Jump), 0xFFF05CC2(Code_Near_Jump)
  FFF05CE1  FB52C2890000      mov.l   #byte_89C2, r5  ; XREF OUT: 0x000089C2:byte_89C2
  FFF05CE7  FB429C020000      mov.l   #byte_29C, r4  ; XREF OUT: 0x0000029C:byte_29C
  FFF05CED  F05D              bclr    #5, [r5].b
  FFF05CEF  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF05CF5  3C4500            mov.b   #0, 5[r4]
  FFF05CF8  F056              bset    #6, [r5].b
  FFF05CFA  02                rts
