; ============================================================================
; Function: sub_FFF344AC
; Address:  0xFFF344AC - 0xFFF3453E (size=146 bytes, chunks=1)
; Callees (6):
;   -> 0xFFF5322B (sub_FFF5322B) [Code_Near_Call]
;   -> 0xFFF53198 (sub_FFF53198) [Code_Near_Call]
;   -> 0xFFF4CF29 (sub_FFF4CF29) [Code_Near_Call]
;   -> 0xFFF3E934 (sub_FFF3E934) [Code_Near_Call]
;   -> 0xFFF3EA12 (sub_FFF3EA12) [Code_Near_Call]
;   -> 0xFFF4D508 (sub_FFF4D508) [Code_Near_Call]
; ============================================================================

sub_FFF344AC:
  ; XREF IN: 0xFFF7FCAC(Data_Offset)
  FFF344AC  6E67              pushm   r6-r7
  FFF344AE  6080              sub     #8, sp
  FFF344B0  EF17              mov.l   r1, r7
  FFF344B2  0579ED01          bsr.a   sub_FFF5322B  ; XREF OUT: 0xFFF5322B:sub_FFF5322B
  FFF344B6  6616              mov.l   #1, r6
  FFF344B8  6101              cmp     #0, r1
  FFF344BA  15                beq.s   loc_FFF344BF  ; XREF OUT: 0xFFF344BF:loc_FFF344BF
  FFF344BB  6626              mov.l   #2, r6
  FFF344BD  2E75              bra.b   loc_FFF34532  ; XREF OUT: 0xFFF34532:loc_FFF34532
loc_FFF344BF:
  ; XREF IN: 0xFFF344BA(Code_Near_Jump)
  FFF344BF  05D9EC01          bsr.a   sub_FFF53198  ; XREF OUT: 0xFFF53198:sub_FFF53198
  FFF344C3  6111              cmp     #1, r1
  FFF344C5  211F              bne.b   loc_FFF344E4  ; XREF OUT: 0xFFF344E4:loc_FFF344E4
  FFF344C7  FB32FBAA0000      mov.l   #byte_AAFB, r3  ; XREF OUT: 0x0000AAFB:byte_AAFB
  FFF344CD  5834              movu.b  [r3], r4
  FFF344CF  FB52FC080000      mov.l   #byte_8FC, r5  ; XREF OUT: 0x000008FC:byte_8FC
  FFF344D5  FED451            movu.w  [r4, r5], r1
  FFF344D8  6612              mov.l   #1, r2
  FFF344DA  5B11              movu.b  r1, r1
  FFF344DC  054D8A01          bsr.a   sub_FFF4CF29  ; XREF OUT: 0xFFF4CF29:sub_FFF4CF29
  FFF344E0  EF16              mov.l   r1, r6
  FFF344E2  2E4A              bra.b   loc_FFF3452C  ; XREF OUT: 0xFFF3452C:loc_FFF3452C
loc_FFF344E4:
  ; XREF IN: 0xFFF344C5(Code_Near_Jump)
  FFF344E4  6101              cmp     #0, r1
  FFF344E6  2044              beq.b   loc_FFF3452A  ; XREF OUT: 0xFFF3452A:loc_FFF3452A
  FFF344E8  6121              cmp     #2, r1
  FFF344EA  2142              bne.b   loc_FFF3452C  ; XREF OUT: 0xFFF3452C:loc_FFF3452C
  FFF344EC  0548A400          bsr.a   sub_FFF3E934  ; XREF OUT: 0xFFF3E934:sub_FFF3E934
  FFF344F0  0522A500          bsr.a   sub_FFF3EA12  ; XREF OUT: 0xFFF3EA12:sub_FFF3EA12
  FFF344F4  FB32FBAA0000      mov.l   #byte_AAFB, r3  ; XREF OUT: 0x0000AAFB:byte_AAFB
  FFF344FA  5834              movu.b  [r3], r4
  FFF344FC  FB52FC080000      mov.l   #byte_8FC, r5  ; XREF OUT: 0x000008FC:byte_8FC
  FFF34502  FED452            movu.w  [r4, r5], r2
  FFF34505  EF01              mov.l   sp, r1
  FFF34507  5B22              movu.b  r2, r2
  FFF34509  05FF8F01          bsr.a   sub_FFF4D508  ; XREF OUT: 0xFFF4D508:sub_FFF4D508
  FFF3450D  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF34513  F456              btst    #6, [r5].b
  FFF34515  210F              bne.b   loc_FFF34524  ; XREF OUT: 0xFFF34524:loc_FFF34524
  FFF34517  FB42C1D50000      mov.l   #byte_D5C1, r4  ; XREF OUT: 0x0000D5C1:byte_D5C1
  FFF3451D  B14D              movu.b  5[r4], r5
  FFF3451F  FD74C506          tst     #6, r5
  FFF34523  1F                bne.s   loc_FFF3452A  ; XREF OUT: 0xFFF3452A:loc_FFF3452A
loc_FFF34524:
  ; XREF IN: 0xFFF34515(Code_Near_Jump)
  FFF34524  5805              movu.b  8+var_8[sp], r5
  FFF34526  75552F            cmp     #2Fh, r5 ; '/'
  FFF34529  13                beq.s   loc_FFF3452C  ; XREF OUT: 0xFFF3452C:loc_FFF3452C
loc_FFF3452A:
  ; XREF IN: 0xFFF344E6(Code_Near_Jump), 0xFFF34523(Code_Near_Jump)
  FFF3452A  6606              mov.l   #0, r6
loc_FFF3452C:
  ; XREF IN: 0xFFF344E2(Code_Near_Jump), 0xFFF344EA(Code_Near_Jump), 0xFFF34529(Code_Near_Jump)
  FFF3452C  6116              cmp     #1, r6
  FFF3452E  10                beq.s   loc_FFF34536  ; XREF OUT: 0xFFF34536:loc_FFF34536
  FFF3452F  6126              cmp     #2, r6
  FFF34531  1D                bne.s   loc_FFF34536  ; XREF OUT: 0xFFF34536:loc_FFF34536
loc_FFF34532:
  ; XREF IN: 0xFFF344BD(Code_Near_Jump)
  FFF34532  F87400            mov.b   #0, [r7]
  FFF34535  0C                bra.s   loc_FFF34539  ; XREF OUT: 0xFFF34539:loc_FFF34539
loc_FFF34536:
  ; XREF IN: 0xFFF3452E(Code_Near_Jump), 0xFFF34531(Code_Near_Jump)
  FFF34536  F87401            mov.b   #1, [r7]
loc_FFF34539:
  ; XREF IN: 0xFFF34535(Code_Near_Jump)
  FFF34539  EF61              mov.l   r6, r1
  FFF3453B  3F6704            rtsd    #10h, r6-r7
