; ============================================================================
; Function: sub_FFF1C774
; Address:  0xFFF1C774 - 0xFFF1C924 (size=432 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF1BBE4 (sub_FFF1B9B1) [Code_Near_Call]
;   <- 0xFFF1C728 (sub_FFF1C721) [Code_Near_Call]
;   <- 0xFFF1C740 (sub_FFF1C739) [Code_Near_Call]
; Callees (41):
;   -> 0xFFF2A5A1 (sub_FFF2A5A1) [Code_Near_Call]
;   -> 0xFFF05499 (sub_FFF05499) [Code_Near_Call]
;   -> 0xFFF05483 (sub_FFF05483) [Code_Near_Call]
;   -> 0xFFF506A8 (sub_FFF506A8) [Code_Near_Call]
;   -> 0xFFF535BD (sub_FFF535BD) [Code_Near_Call]
;   -> 0xFFF0D778 (sub_FFF0D778) [Code_Near_Call]
;   -> 0xFFF5C62F (sub_FFF5C62F) [Code_Near_Call]
;   -> 0xFFF4DBF6 (sub_FFF4DBF6) [Code_Near_Call]
;   -> 0xFFF544F5 (sub_FFF544F5) [Code_Near_Call]
;   -> 0xFFF0698B (sub_FFF0698B) [Code_Near_Call]
;   -> 0xFFF3E2CF (sub_FFF3E2CF) [Code_Near_Call]
;   -> 0xFFF0D705 (sub_FFF0D705) [Code_Near_Call]
;   -> 0xFFF17A50 (sub_FFF17A50) [Code_Near_Call]
;   -> 0xFFF29536 (sub_FFF29536) [Code_Near_Call]
;   -> 0xFFF3CE13 (sub_FFF3CE13) [Code_Near_Call]
;   -> 0xFFF3CE6C (sub_FFF3CE6C) [Code_Near_Call]
;   -> 0xFFF2B412 (sub_FFF2B412) [Code_Near_Call]
;   -> 0xFFF2B438 (sub_FFF2B438) [Code_Near_Call]
;   -> 0xFFF35B28 (sub_FFF35B28) [Code_Near_Call]
;   -> 0xFFF35AED (sub_FFF35AED) [Code_Near_Call]
;   -> 0xFFF17A7D (sub_FFF17A7D) [Code_Near_Call]
;   -> 0xFFF13F29 (sub_FFF13F29) [Code_Near_Call]
;   -> 0xFFF13F48 (sub_FFF13F48) [Code_Near_Call]
;   -> 0xFFF0E6FF (sub_FFF0E6FF) [Code_Near_Call]
;   -> 0xFFF3E959 (sub_FFF3E959) [Code_Near_Call]
;   -> 0xFFF3E9C7 (sub_FFF3E9C7) [Code_Near_Call]
;   -> 0xFFF43573 (sub_FFF43573) [Code_Near_Call]
;   -> 0xFFF204C8 (sub_FFF204C8) [Code_Near_Call]
;   -> 0xFFF1A530 (sub_FFF1A530) [Code_Near_Call]
;   -> 0xFFF1A551 (sub_FFF1A551) [Code_Near_Call]
;   -> 0xFFF0FB37 (sub_FFF0FB37) [Code_Near_Call]
;   -> 0xFFF04B4A (sub_FFF04B4A) [Code_Near_Call]
;   -> 0xFFF3661F (sub_FFF3661F) [Code_Near_Call]
;   -> 0xFFF04C5B (sub_FFF04C5B) [Code_Near_Call]
;   -> 0xFFF3AC26 (sub_FFF3AC26) [Code_Near_Call]
;   -> 0xFFF39F0D (sub_FFF39F0D) [Code_Near_Call]
;   -> 0xFFF367D2 (sub_FFF367D2) [Code_Near_Call]
;   -> 0xFFF422E4 (sub_FFF422E4) [Code_Near_Call]
;   -> 0xFFF4DC43 (sub_FFF4DC43) [Code_Near_Call]
;   -> 0xFFF5450A (sub_FFF5450A) [Code_Near_Call]
;   -> 0xFFF56FD5 (sub_FFF56FD5) [Code_Near_Call]
; ============================================================================

sub_FFF1C774:
  ; XREF IN: 0xFFF1BBE4(Code_Near_Call), 0xFFF1C728(Code_Near_Call), 0xFFF1C740(Code_Near_Call)
  FFF1C774  6E68              pushm   r6-r8
  FFF1C776  5B26              movu.b  r2, r6
  FFF1C778  5B11              movu.b  r1, r1
  FFF1C77A  EF67              mov.l   r6, r7
  FFF1C77C  6101              cmp     #0, r1
  FFF1C77E  203A              beq.b   loc_FFF1C7B8  ; XREF OUT: 0xFFF1C7B8:loc_FFF1C7B8
  FFF1C780  6107              cmp     #0, r7
  FFF1C782  211E              bne.b   loc_FFF1C7A0  ; XREF OUT: 0xFFF1C7A0:loc_FFF1C7A0
  FFF1C784  051DDE00          bsr.a   sub_FFF2A5A1  ; XREF OUT: 0xFFF2A5A1:sub_FFF2A5A1
  FFF1C788  05118DFE          bsr.a   sub_FFF05499  ; XREF OUT: 0xFFF05499:sub_FFF05499
  FFF1C78C  05F78CFE          bsr.a   sub_FFF05483  ; XREF OUT: 0xFFF05483:sub_FFF05483
  FFF1C790  05183F03          bsr.a   sub_FFF506A8  ; XREF OUT: 0xFFF506A8:sub_FFF506A8
  FFF1C794  05296E03          bsr.a   sub_FFF535BD  ; XREF OUT: 0xFFF535BD:sub_FFF535BD
  FFF1C798  05E00FFF          bsr.a   sub_FFF0D778  ; XREF OUT: 0xFFF0D778:sub_FFF0D778
  FFF1C79C  0593FE03          bsr.a   sub_FFF5C62F  ; XREF OUT: 0xFFF5C62F:sub_FFF5C62F
loc_FFF1C7A0:
  ; XREF IN: 0xFFF1C782(Code_Near_Jump)
  FFF1C7A0  EF61              mov.l   r6, r1
  FFF1C7A2  05541403          bsr.a   sub_FFF4DBF6  ; XREF OUT: 0xFFF4DBF6:sub_FFF4DBF6
  FFF1C7A6  EF61              mov.l   r6, r1
  FFF1C7A8  054D7D03          bsr.a   sub_FFF544F5  ; XREF OUT: 0xFFF544F5:sub_FFF544F5
  FFF1C7AC  05DFA1FE          bsr.a   sub_FFF0698B  ; XREF OUT: 0xFFF0698B:sub_FFF0698B
  FFF1C7B0  051F1B02          bsr.a   sub_FFF3E2CF  ; XREF OUT: 0xFFF3E2CF:sub_FFF3E2CF
  FFF1C7B4  05510FFF          bsr.a   sub_FFF0D705  ; XREF OUT: 0xFFF0D705:sub_FFF0D705
loc_FFF1C7B8:
  ; XREF IN: 0xFFF1C77E(Code_Near_Jump)
  FFF1C7B8  6107              cmp     #0, r7
  FFF1C7BA  1D                bne.s   loc_FFF1C7BF  ; XREF OUT: 0xFFF1C7BF:loc_FFF1C7BF
  FFF1C7BB  0595B2FF          bsr.a   sub_FFF17A50  ; XREF OUT: 0xFFF17A50:sub_FFF17A50
loc_FFF1C7BF:
  ; XREF IN: 0xFFF1C7BA(Code_Near_Jump)
  FFF1C7BF  EF61              mov.l   r6, r1
  FFF1C7C1  0575CD00          bsr.a   sub_FFF29536  ; XREF OUT: 0xFFF29536:sub_FFF29536
  FFF1C7C5  EF61              mov.l   r6, r1
  FFF1C7C7  054C0602          bsr.a   sub_FFF3CE13  ; XREF OUT: 0xFFF3CE13:sub_FFF3CE13
  FFF1C7CB  05A10602          bsr.a   sub_FFF3CE6C  ; XREF OUT: 0xFFF3CE6C:sub_FFF3CE6C
  FFF1C7CF  EF61              mov.l   r6, r1
  FFF1C7D1  0541EC00          bsr.a   sub_FFF2B412  ; XREF OUT: 0xFFF2B412:sub_FFF2B412
  FFF1C7D5  0563EC00          bsr.a   sub_FFF2B438  ; XREF OUT: 0xFFF2B438:sub_FFF2B438
  FFF1C7D9  FB82B3C20000      mov.l   #byte_C2B3, r8  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF1C7DF  6605              mov.l   #0, r5
  FFF1C7E1  FA845D0101        mov.b   #1, 15Dh[r8]
  FFF1C7E6  CB855E01          mov.b   r5, 15Eh[r8]
  FFF1C7EA  CB853001          mov.b   r5, 130h[r8]
  FFF1C7EE  CB857B01          mov.b   r5, 17Bh[r8]
  FFF1C7F2  CB857C01          mov.b   r5, 17Ch[r8]
  FFF1C7F6  05329301          bsr.a   sub_FFF35B28  ; XREF OUT: 0xFFF35B28:sub_FFF35B28
  FFF1C7FA  05F39201          bsr.a   sub_FFF35AED  ; XREF OUT: 0xFFF35AED:sub_FFF35AED
  FFF1C7FE  FB5221BB0000      mov.l   #byte_BB21, r5  ; XREF OUT: 0x0000BB21:byte_BB21
  FFF1C804  F85500            mov.w   #0, [r5]
  FFF1C807  0576B2FF          bsr.a   sub_FFF17A7D  ; XREF OUT: 0xFFF17A7D:sub_FFF17A7D
  FFF1C80B  6107              cmp     #0, r7
  FFF1C80D  1D                bne.s   loc_FFF1C812  ; XREF OUT: 0xFFF1C812:loc_FFF1C812
  FFF1C80E  051B77FF          bsr.a   sub_FFF13F29  ; XREF OUT: 0xFFF13F29:sub_FFF13F29
loc_FFF1C812:
  ; XREF IN: 0xFFF1C80D(Code_Near_Jump)
  FFF1C812  EF61              mov.l   r6, r1
  FFF1C814  053477FF          bsr.a   sub_FFF13F48  ; XREF OUT: 0xFFF13F48:sub_FFF13F48
  FFF1C818  EF61              mov.l   r6, r1
  FFF1C81A  05E51EFF          bsr.a   sub_FFF0E6FF  ; XREF OUT: 0xFFF0E6FF:sub_FFF0E6FF
  FFF1C81E  754280            mov.l   #-80h, r2
  FFF1C821  FB62D1C00000      mov.l   #byte_C0D1, r6  ; XREF OUT: 0x0000C0D1:byte_C0D1
  FFF1C827  C7623F            mov.b   r2, 3Fh[r6]
  FFF1C82A  C76240            mov.b   r2, 40h[r6]
  FFF1C82D  052C2102          bsr.a   sub_FFF3E959  ; XREF OUT: 0xFFF3E959:sub_FFF3E959
  FFF1C831  05962102          bsr.a   sub_FFF3E9C7  ; XREF OUT: 0xFFF3E9C7:sub_FFF3E9C7
  FFF1C835  053E6D02          bsr.a   sub_FFF43573  ; XREF OUT: 0xFFF43573:sub_FFF43573
  FFF1C839  6605              mov.l   #0, r5
  FFF1C83B  FBF2F9D00000      mov.l   #byte_D0F9, r15  ; XREF OUT: 0x0000D0F9:byte_D0F9
  FFF1C841  D76521            mov.w   r5, 42h[r6]
  FFF1C844  D3F5              mov.w   r5, [r15]
  FFF1C846  CB65DF01          mov.b   r5, 1DFh[r6]
  FFF1C84A  8165              mov.b   r5, 4[r6]
  FFF1C84C  FB52D6C00000      mov.l   #byte_C0D6, r5  ; XREF OUT: 0x0000C0D6:byte_C0D6
  FFF1C852  F86258025580      mov.l   #-7FAAFDA8h, [r6]
  FFF1C858  F85500            mov.w   #0, [r5]
  FFF1C85B  3C6700            mov.b   #0, 7[r6]
  FFF1C85E  6644              mov.l   #4, r4
  FFF1C860  6613              mov.l   #1, r3
  FFF1C862  FB529AC10000      mov.l   #byte_C19A, r5  ; XREF OUT: 0x0000C19A:byte_C19A
loc_FFF1C868:
  ; XREF IN: 0xFFF1C86D(Code_Near_Jump)
  FFF1C868  FD2053            mov.b   r3, [r5+]
  FFF1C86B  6014              sub     #1, r4
  FFF1C86D  21FB              bne.b   loc_FFF1C868  ; XREF OUT: 0xFFF1C868:loc_FFF1C868
  FFF1C86F  F964CD80          mov.b   #-80h, 0CDh[r6]
  FFF1C873  F989B20404        mov.w   #404h, 164h[r8]
  FFF1C878  05503C00          bsr.a   sub_FFF204C8  ; XREF OUT: 0xFFF204C8:sub_FFF204C8
  FFF1C87C  05B4DCFF          bsr.a   sub_FFF1A530  ; XREF OUT: 0xFFF1A530:sub_FFF1A530
  FFF1C880  05D1DCFF          bsr.a   sub_FFF1A551  ; XREF OUT: 0xFFF1A551:sub_FFF1A551
  FFF1C884  05B332FF          bsr.a   sub_FFF0FB37  ; XREF OUT: 0xFFF0FB37:sub_FFF0FB37
  FFF1C888  05C282FE          bsr.a   sub_FFF04B4A  ; XREF OUT: 0xFFF04B4A:sub_FFF04B4A
  FFF1C88C  05939D01          bsr.a   sub_FFF3661F  ; XREF OUT: 0xFFF3661F:sub_FFF3661F
  FFF1C890  05CB83FE          bsr.a   sub_FFF04C5B  ; XREF OUT: 0xFFF04C5B:sub_FFF04C5B
  FFF1C894  6602              mov.l   #0, r2
  FFF1C896  9162              mov.w   r2, 8[r6]
  FFF1C898  FB12DDC00000      mov.l   #byte_C0DD, r1  ; XREF OUT: 0x0000C0DD:byte_C0DD
  FFF1C89E  6613              mov.l   #1, r3
  FFF1C8A0  7F88              sstr.b
  FFF1C8A2  FB12FEC00000      mov.l   #byte_C0FE, r1  ; XREF OUT: 0x0000C0FE:byte_C0FE
  FFF1C8A8  6613              mov.l   #1, r3
  FFF1C8AA  6602              mov.l   #0, r2
  FFF1C8AC  7F88              sstr.b
  FFF1C8AE  F9642300          mov.b   #0, 23h[r6]
  FFF1C8B2  0574E301          bsr.a   sub_FFF3AC26  ; XREF OUT: 0xFFF3AC26:sub_FFF3AC26
  FFF1C8B6  0557D601          bsr.a   sub_FFF39F0D  ; XREF OUT: 0xFFF39F0D:sub_FFF39F0D
  FFF1C8BA  05189F01          bsr.a   sub_FFF367D2  ; XREF OUT: 0xFFF367D2:sub_FFF367D2
  FFF1C8BE  05265A02          bsr.a   sub_FFF422E4  ; XREF OUT: 0xFFF422E4:sub_FFF422E4
  FFF1C8C2  6107              cmp     #0, r7
  FFF1C8C4  1D                bne.s   loc_FFF1C8C9  ; XREF OUT: 0xFFF1C8C9:loc_FFF1C8C9
  FFF1C8C5  057E1303          bsr.a   sub_FFF4DC43  ; XREF OUT: 0xFFF4DC43:sub_FFF4DC43
loc_FFF1C8C9:
  ; XREF IN: 0xFFF1C8C4(Code_Near_Jump)
  FFF1C8C9  05417C03          bsr.a   sub_FFF5450A  ; XREF OUT: 0xFFF5450A:sub_FFF5450A
  FFF1C8CD  6611              mov.l   #1, r1
  FFF1C8CF  0506A703          bsr.a   sub_FFF56FD5  ; XREF OUT: 0xFFF56FD5:sub_FFF56FD5
  FFF1C8D3  6605              mov.l   #0, r5
  FFF1C8D5  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF1C8DB  C7652C            mov.b   r5, 2Ch[r6]
  FFF1C8DE  D765F0            mov.w   r5, 1E0h[r6]
  FFF1C8E1  5845              movu.b  [r4], r5
  FFF1C8E3  FBF2F6D00000      mov.l   #byte_D0F6, r15  ; XREF OUT: 0x0000D0F6:byte_D0F6
  FFF1C8E9  7625A300          and     #0A3h, r5
  FFF1C8ED  C345              mov.b   r5, [r4]
  FFF1C8EF  F04D              bclr    #5, [r4].b
  FFF1C8F1  F14C01            bclr    #4, 1[r4].b
  FFF1C8F4  6605              mov.l   #0, r5
  FFF1C8F6  C385              mov.b   r5, [r8]
  FFF1C8F8  F049              bclr    #1, [r4].b
  FFF1C8FA  C76541            mov.b   r5, 41h[r6]
  FFF1C8FD  C7F502            mov.b   r5, 2[r15]
  FFF1C900  C3F5              mov.b   r5, [r15]
  FFF1C902  B04D              movu.b  1[r4], r5
  FFF1C904  F9F40502          mov.b   #2, 5[r15]
  FFF1C908  752514            and     #14h, r5
  FFF1C90B  F048              bclr    #0, [r4].b
  FFF1C90D  804D              mov.b   r5, 1[r4]
  FFF1C90F  6654              mov.l   #5, r4
  FFF1C911  FB52E1C20000      mov.l   #byte_C2E1, r5  ; XREF OUT: 0x0000C2E1:byte_C2E1
  FFF1C917  7543FF            mov.l   #-1, r3
loc_FFF1C91A:
  ; XREF IN: 0xFFF1C91F(Code_Near_Jump)
  FFF1C91A  FD2053            mov.b   r3, [r5+]
  FFF1C91D  6014              sub     #1, r4
  FFF1C91F  21FB              bne.b   loc_FFF1C91A  ; XREF OUT: 0xFFF1C91A:loc_FFF1C91A
  FFF1C921  3F6803            rtsd    #0Ch, r6-r8
