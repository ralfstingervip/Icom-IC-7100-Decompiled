; ============================================================================
; Function: sub_FFF5683D
; Address:  0xFFF5683D - 0xFFF56933 (size=246 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF53922 (sub_FFF537EE) [Code_Near_Call]
;   <- 0xFFF56648 (sub_FFF565B0) [Code_Near_Call]
;   <- 0xFFF5666B (sub_FFF5665B) [Code_Near_Jump]
;   <- 0xFFF56818 (sub_FFF5677A) [Code_Near_Call]
; Callees (5):
;   -> 0xFFF56EFB (sub_FFF56EFB) [Code_Near_Call]
;   -> 0xFFF56ED0 (sub_FFF56ED0) [Code_Near_Call]
;   -> 0xFFF7B5FB (sub_FFF7B5FB) [Code_Near_Call]
;   -> 0xFFF56E91 (sub_FFF56E91) [Code_Near_Call]
;   -> 0xFFF4FAB6 (sub_FFF4FAB6) [Code_Near_Call]
; Strings referenced (1):
;   0xFFF9EF3C: '        '
; ============================================================================

sub_FFF5683D:
  ; XREF IN: 0xFFF53922(Code_Near_Call), 0xFFF56648(Code_Near_Call), 0xFFF5666B(Code_Near_Jump), 0xFFF56818(Code_Near_Call)
  FFF5683D  6E6D              pushm   r6-r13
  FFF5683F  6080              sub     #8, sp
  FFF56841  FB623CEFF9FF      mov.l   #asc_FFF9EF3C, r6; "        "  ; XREF OUT: 0xFFF9EF3C:asc_FFF9EF3C
  FFF56847  3E0104            mov.l   #4, 8+var_4[sp]
  FFF5684A  FB72C9420000      mov.l   #byte_42C9, r7  ; XREF OUT: 0x000042C9:byte_42C9
  FFF56850  FBA2FC080000      mov.l   #byte_8FC, r10  ; XREF OUT: 0x000008FC:byte_8FC
  FFF56856  FBB2C5420000      mov.l   #byte_42C5, r11  ; XREF OUT: 0x000042C5:byte_42C5
  FFF5685C  FB82CD420000      mov.l   #byte_42CD, r8  ; XREF OUT: 0x000042CD:byte_42CD
  FFF56862  FB92D1420000      mov.l   #byte_42D1, r9  ; XREF OUT: 0x000042D1:byte_42D1
  FFF56868  FBC211430000      mov.l   #byte_4311, r12  ; XREF OUT: 0x00004311:byte_4311
  FFF5686E  FBD244090000      mov.l   #byte_944, r13  ; XREF OUT: 0x00000944:byte_944
loc_FFF56874:
  ; XREF IN: 0xFFF5692D(Code_Near_Jump)
  FFF56874  58B4              movu.b  [r11], r4
  FFF56876  6104              cmp     #0, r4
  FFF56878  2010              beq.b   loc_FFF56888  ; XREF OUT: 0xFFF56888:loc_FFF56888
  FFF5687A  6114              cmp     #1, r4
  FFF5687C  2012              beq.b   loc_FFF5688E  ; XREF OUT: 0xFFF5688E:loc_FFF5688E
  FFF5687E  6124              cmp     #2, r4
  FFF56880  2014              beq.b   loc_FFF56894  ; XREF OUT: 0xFFF56894:loc_FFF56894
  FFF56882  6134              cmp     #3, r4
  FFF56884  2016              beq.b   loc_FFF5689A  ; XREF OUT: 0xFFF5689A:loc_FFF5689A
  FFF56886  2E20              bra.b   loc_FFF568A6  ; XREF OUT: 0xFFF568A6:loc_FFF568A6
loc_FFF56888:
  ; XREF IN: 0xFFF56878(Code_Near_Jump)
  FFF56888  EFC1              mov.l   r12, r1
  FFF5688A  6602              mov.l   #0, r2
  FFF5688C  2E25              bra.b   loc_FFF568B1  ; XREF OUT: 0xFFF568B1:loc_FFF568B1
loc_FFF5688E:
  ; XREF IN: 0xFFF5687C(Code_Near_Jump)
  FFF5688E  EFC1              mov.l   r12, r1
  FFF56890  6602              mov.l   #0, r2
  FFF56892  2E0C              bra.b   loc_FFF5689E  ; XREF OUT: 0xFFF5689E:loc_FFF5689E
loc_FFF56894:
  ; XREF IN: 0xFFF56880(Code_Near_Jump)
  FFF56894  EFC1              mov.l   r12, r1
  FFF56896  6612              mov.l   #1, r2
  FFF56898  2E19              bra.b   loc_FFF568B1  ; XREF OUT: 0xFFF568B1:loc_FFF568B1
loc_FFF5689A:
  ; XREF IN: 0xFFF56884(Code_Near_Jump)
  FFF5689A  EFC1              mov.l   r12, r1
  FFF5689C  6612              mov.l   #1, r2
loc_FFF5689E:
  ; XREF IN: 0xFFF56892(Code_Near_Jump)
  FFF5689E  395D06            bsr.w   sub_FFF56EFB  ; XREF OUT: 0xFFF56EFB:sub_FFF56EFB
  FFF568A1  F88401            mov.b   #1, [r8]
  FFF568A4  2E1D              bra.b   loc_FFF568C1  ; XREF OUT: 0xFFF568C1:loc_FFF568C1
loc_FFF568A6:
  ; XREF IN: 0xFFF56886(Code_Near_Jump)
  FFF568A6  7554FF            cmp     #-1, r4
  FFF568A9  200C              beq.b   loc_FFF568B5  ; XREF OUT: 0xFFF568B5:loc_FFF568B5
  FFF568AB  6024              sub     #2, r4
  FFF568AD  5B42              movu.b  r4, r2
  FFF568AF  EFC1              mov.l   r12, r1
loc_FFF568B1:
  ; XREF IN: 0xFFF5688C(Code_Near_Jump), 0xFFF56898(Code_Near_Jump)
  FFF568B1  391F06            bsr.w   sub_FFF56ED0  ; XREF OUT: 0xFFF56ED0:sub_FFF56ED0
  FFF568B4  0A                bra.s   loc_FFF568BE  ; XREF OUT: 0xFFF568BE:loc_FFF568BE
loc_FFF568B5:
  ; XREF IN: 0xFFF568A9(Code_Near_Jump)
  FFF568B5  EFC1              mov.l   r12, r1
  FFF568B7  6683              mov.l   #8, r3
  FFF568B9  754220            mov.l   #20h, r2 ; ' '
  FFF568BC  7F88              sstr.b
loc_FFF568BE:
  ; XREF IN: 0xFFF568B4(Code_Near_Jump)
  FFF568BE  F88400            mov.b   #0, [r8]
loc_FFF568C1:
  ; XREF IN: 0xFFF568A4(Code_Near_Jump)
  FFF568C1  58B5              movu.b  [r11], r5
  FFF568C3  7555FF            cmp     #-1, r5
  FFF568C6  2039              beq.b   loc_FFF568FF  ; XREF OUT: 0xFFF568FF:loc_FFF568FF
  FFF568C8  EFC1              mov.l   r12, r1
  FFF568CA  6683              mov.l   #8, r3
  FFF568CC  EF62              mov.l   r6, r2
  FFF568CE  052D4D02          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF568D2  6101              cmp     #0, r1
  FFF568D4  1A                bne.s   loc_FFF568DE  ; XREF OUT: 0xFFF568DE:loc_FFF568DE
  FFF568D5  EFC1              mov.l   r12, r1
  FFF568D7  6683              mov.l   #8, r3
  FFF568D9  75422D            mov.l   #2Dh, r2 ; '-'
  FFF568DC  7F88              sstr.b
loc_FFF568DE:
  ; XREF IN: 0xFFF568D4(Code_Near_Jump)
  FFF568DE  58B1              movu.b  [r11], r1
  FFF568E0  39B105            bsr.w   sub_FFF56E91  ; XREF OUT: 0xFFF56E91:sub_FFF56E91
  FFF568E3  E301              mov.l   r1, 8+var_8[sp]
  FFF568E5  5805              movu.b  8+var_8[sp], r5
  FFF568E7  6105              cmp     #0, r5
  FFF568E9  19                bne.s   loc_FFF568F2  ; XREF OUT: 0xFFF568F2:loc_FFF568F2
  FFF568EA  F87401            mov.b   #1, [r7]
  FFF568ED  F894FF            mov.b   #-1, [r9]
  FFF568F0  2E1C              bra.b   loc_FFF5690C  ; XREF OUT: 0xFFF5690C:loc_FFF5690C
loc_FFF568F2:
  ; XREF IN: 0xFFF568E9(Code_Near_Jump)
  FFF568F2  EC02              mov.l   8+var_8[sp], r2
  FFF568F4  F87400            mov.b   #0, [r7]
  FFF568F7  EF91              mov.l   r9, r1
  FFF568F9  05BD91FF          bsr.a   sub_FFF4FAB6  ; XREF OUT: 0xFFF4FAB6:sub_FFF4FAB6
  FFF568FD  2E0F              bra.b   loc_FFF5690C  ; XREF OUT: 0xFFF5690C:loc_FFF5690C
loc_FFF568FF:
  ; XREF IN: 0xFFF568C6(Code_Near_Jump)
  FFF568FF  F87400            mov.b   #0, [r7]
  FFF56902  EF91              mov.l   r9, r1
  FFF56904  754310            mov.l   #10h, r3
  FFF56907  754220            mov.l   #20h, r2 ; ' '
  FFF5690A  7F88              sstr.b
loc_FFF5690C:
  ; XREF IN: 0xFFF568F0(Code_Near_Jump), 0xFFF568FD(Code_Near_Jump)
  FFF5690C  FD38B5            movu.b  [r11+], r5
  FFF5690F  EFD1              mov.l   r13, r1
  FFF56911  FD21A5            mov.w   r5, [r10+]
  FFF56914  EFC2              mov.l   r12, r2
  FFF56916  6683              mov.l   #8, r3
  FFF56918  7F8F              smovf
  FFF5691A  ED0F01            mov.l   8+var_4[sp], r15
  FFF5691D  628D              add     #8, r13
  FFF5691F  628C              add     #8, r12
  FFF56921  6218              add     #1, r8
  FFF56923  719910            add     #10h, r9, r9
  FFF56926  6217              add     #1, r7
  FFF56928  601F              sub     #1, r15
  FFF5692A  E70F01            mov.l   r15, 8+var_4[sp]
  FFF5692D  3B47FF            bne.w   loc_FFF56874  ; XREF OUT: 0xFFF56874:loc_FFF56874
  FFF56930  3F6D0A            rtsd    #28h, r6-r13
