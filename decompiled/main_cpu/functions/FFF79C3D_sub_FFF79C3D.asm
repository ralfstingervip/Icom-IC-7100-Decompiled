; ============================================================================
; Function: sub_FFF79C3D
; Address:  0xFFF79C3D - 0xFFF79CE3 (size=166 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF4306A (sub_FFF4306A) [Code_Near_Call]
; Callees (5):
;   -> 0xFFF71A5E (sub_FFF71A5E) [Code_Near_Call]
;   -> 0xFFF35CF7 (sub_FFF35CF7) [Code_Near_Call]
;   -> 0xFFF35D14 (sub_FFF35D14) [Code_Near_Call]
;   -> 0xFFF79B1D (sub_FFF79B1D) [Code_Near_Call]
;   -> 0xFFF7170F (sub_FFF7170F) [Code_Near_Call]
; ============================================================================

sub_FFF79C3D:
  ; XREF IN: 0xFFF4306A(Code_Near_Call)
  FFF79C3D  6080              sub     #8, sp
  FFF79C3F  FB520BFAF9FF      mov.l   #unk_FFF9FA0B, r5  ; XREF OUT: 0xFFF9FA0B:unk_FFF9FA0B
  FFF79C45  E050              mov.l   [r5], 8+var_8[sp]
  FFF79C47  710204            add     #8+var_4, sp, r2
  FFF79C4A  6601              mov.l   #0, r1
  FFF79C4C  05127EFF          bsr.a   sub_FFF71A5E  ; XREF OUT: 0xFFF71A5E:sub_FFF71A5E
  FFF79C50  6101              cmp     #0, r1
  FFF79C52  2805              bge.b   loc_FFF79C57  ; XREF OUT: 0xFFF79C57:loc_FFF79C57
  FFF79C54  388D00            bra.w   loc_FFF79CE1  ; XREF OUT: 0xFFF79CE1:loc_FFF79CE1
loc_FFF79C57:
  ; XREF IN: 0xFFF79C52(Code_Near_Jump)
  FFF79C57  05A0C0FB          bsr.a   sub_FFF35CF7  ; XREF OUT: 0xFFF35CF7:sub_FFF35CF7
  FFF79C5B  FB327B320100      mov.l   #byte_1327B, r3  ; XREF OUT: 0x0001327B:byte_1327B
  FFF79C61  5835              movu.b  [r3], r5
  FFF79C63  6105              cmp     #0, r5
  FFF79C65  2025              beq.b   loc_FFF79C8A  ; XREF OUT: 0xFFF79C8A:loc_FFF79C8A
  FFF79C67  FBF2EE880000      mov.l   #byte_88EE, r15  ; XREF OUT: 0x000088EE:byte_88EE
  FFF79C6D  5CF5              movu.w  [r15], r5
  FFF79C6F  6115              cmp     #1, r5
  FFF79C71  2116              bne.b   loc_FFF79C87  ; XREF OUT: 0xFFF79C87:loc_FFF79C87
  FFF79C73  B105              movu.b  8+var_4[sp], r5
  FFF79C75  6115              cmp     #1, r5
  FFF79C77  2110              bne.b   loc_FFF79C87  ; XREF OUT: 0xFFF79C87:loc_FFF79C87
  FFF79C79  FB42A4170000      mov.l   #byte_17A4, r4  ; XREF OUT: 0x000017A4:byte_17A4
  FFF79C7F  EC45              mov.l   [r4], r5
  FFF79C81  6115              cmp     #1, r5
  FFF79C83  14                beq.s   loc_FFF79C87  ; XREF OUT: 0xFFF79C87:loc_FFF79C87
  FFF79C84  F8F500            mov.w   #0, [r15]
loc_FFF79C87:
  ; XREF IN: 0xFFF79C71(Code_Near_Jump), 0xFFF79C77(Code_Near_Jump), 0xFFF79C83(Code_Near_Jump)
  FFF79C87  F83400            mov.b   #0, [r3]
loc_FFF79C8A:
  ; XREF IN: 0xFFF79C65(Code_Near_Jump)
  FFF79C8A  058AC0FB          bsr.a   sub_FFF35D14  ; XREF OUT: 0xFFF35D14:sub_FFF35D14
  FFF79C8E  B103              movu.b  8+var_4[sp], r3
  FFF79C90  FBF2EE880000      mov.l   #byte_88EE, r15  ; XREF OUT: 0x000088EE:byte_88EE
  FFF79C96  06C4F3            cmp     [r15].uw, r3
  FFF79C99  2048              beq.b   loc_FFF79CE1  ; XREF OUT: 0xFFF79CE1:loc_FFF79CE1
  FFF79C9B  FB42EC880000      mov.l   #byte_88EC, r4  ; XREF OUT: 0x000088EC:byte_88EC
  FFF79CA1  6113              cmp     #1, r3
  FFF79CA3  212A              bne.b   loc_FFF79CCD  ; XREF OUT: 0xFFF79CCD:loc_FFF79CCD
  FFF79CA5  5C45              movu.w  [r4], r5
  FFF79CA7  6015              sub     #1, r5
  FFF79CA9  D345              mov.w   r5, [r4]
  FFF79CAB  5F55              movu.w  r5, r5
  FFF79CAD  6105              cmp     #0, r5
  FFF79CAF  2132              bne.b   loc_FFF79CE1  ; XREF OUT: 0xFFF79CE1:loc_FFF79CE1
  FFF79CB1  F84504            mov.w   #4, [r4]
  FFF79CB4  D3F3              mov.w   r3, [r15]
  FFF79CB6  EF01              mov.l   sp, r1
  FFF79CB8  6602              mov.l   #0, r2
  FFF79CBA  3963FE            bsr.w   sub_FFF79B1D  ; XREF OUT: 0xFFF79B1D:sub_FFF79B1D
  FFF79CBD  7601FFB9          cmp     #-4601h, r1
  FFF79CC1  2120              bne.b   loc_FFF79CE1  ; XREF OUT: 0xFFF79CE1:loc_FFF79CE1
  FFF79CC3  FBF2EE880000      mov.l   #byte_88EE, r15  ; XREF OUT: 0x000088EE:byte_88EE
  FFF79CC9  F8F500            mov.w   #0, [r15]
  FFF79CCC  0E                bra.s   loc_FFF79CD2  ; XREF OUT: 0xFFF79CD2:loc_FFF79CD2
loc_FFF79CCD:
  ; XREF IN: 0xFFF79CA3(Code_Near_Jump)
  FFF79CCD  F84504            mov.w   #4, [r4]
  FFF79CD0  D3F3              mov.w   r3, [r15]
loc_FFF79CD2:
  ; XREF IN: 0xFFF79CCC(Code_Near_Jump)
  FFF79CD2  6601              mov.l   #0, r1
  FFF79CD4  053B7AFF          bsr.a   sub_FFF7170F  ; XREF OUT: 0xFFF7170F:sub_FFF7170F
  FFF79CD8  EF01              mov.l   sp, r1
  FFF79CDA  6612              mov.l   #1, r2
  FFF79CDC  3941FE            bsr.w   sub_FFF79B1D  ; XREF OUT: 0xFFF79B1D:sub_FFF79B1D
  FFF79CDF  6702              rtsd    #2
loc_FFF79CE1:
  ; XREF IN: 0xFFF79C54(Code_Near_Jump), 0xFFF79C99(Code_Near_Jump), 0xFFF79CAF(Code_Near_Jump), 0xFFF79CC1(Code_Near_Jump)
  FFF79CE1  6702              rtsd    #2
