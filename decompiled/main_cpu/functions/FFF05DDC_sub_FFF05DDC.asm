; ============================================================================
; Function: sub_FFF05DDC
; Address:  0xFFF05DDC - 0xFFF05F31 (size=341 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1C054 (sub_FFF1B9B1) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF28053 (sub_FFF28053) [Code_Near_Call]
;   -> 0xFFF45411 (sub_FFF45411) [Code_Near_Call]
;   -> 0xFFF1ACD2 (sub_FFF1ACD2) [Code_Near_Call]
;   -> 0xFFFFC82E (sub_FFFFC82E) [Code_Near_Call]
; Strings referenced (6):
;   0xFFF9DC10: ' CPU M '
;   0xFFF9DC18: '1.11'
;   0xFFF9DC1D: '  C '
;   0xFFF9DC22: '  DSP I '
;   0xFFF9DC2B: '     S '
;   0xFFF9DC33: '              D '
; ============================================================================

sub_FFF05DDC:
  ; XREF IN: 0xFFF1C054(Code_Near_Call)
  FFF05DDC  6E68              pushm   r6-r8
  FFF05DDE  7100B8            add     #-48h, sp, sp
  FFF05DE1  EF01              mov.l   sp, r1
  FFF05DE3  754321            mov.l   #21h, r3 ; '!'
  FFF05DE6  754220            mov.l   #20h, r2 ; ' '
  FFF05DE9  7F88              sstr.b
  FFF05DEB  754724            mov.l   #24h, r7 ; '$'
  FFF05DEE  FF2107            add     sp, r7, r1
  FFF05DF1  754321            mov.l   #21h, r3 ; '!'
  FFF05DF4  754220            mov.l   #20h, r2 ; ' '
  FFF05DF7  7F88              sstr.b
  FFF05DF9  EF01              mov.l   sp, r1
  FFF05DFB  FB2210DCF9FF      mov.l   #aCpuM_0, r2; " CPU M "  ; XREF OUT: 0xFFF9DC10:aCpuM_0
  FFF05E01  6673              mov.l   #7, r3
  FFF05E03  7F8F              smovf
  FFF05E05  710307            add     #48h+var_41, sp, r3
  FFF05E08  FB4218DCF9FF      mov.l   #a111_1, r4; "1.11"  ; XREF OUT: 0xFFF9DC18:a111_1
  FFF05E0E  E043              mov.l   [r4], [r3]
  FFF05E10  71030B            add     #48h+var_3D, sp, r3
  FFF05E13  FB421DDCF9FF      mov.l   #aC_3, r4; "  C "  ; XREF OUT: 0xFFF9DC1D:aC_3
  FFF05E19  E043              mov.l   [r4], [r3]
  FFF05E1B  FB42D2B10000      mov.l   #byte_B1D2, r4  ; XREF OUT: 0x0000B1D2:byte_B1D2
  FFF05E21  5845              movu.b  [r4], r5
  FFF05E23  75462E            mov.l   #2Eh, r6 ; '.'
  FFF05E26  715530            add     #30h, r5, r5 ; '0'
  FFF05E29  838D              mov.b   r5, 48h+var_39[sp]
  FFF05E2B  B04D              movu.b  1[r4], r5
  FFF05E2D  8406              mov.b   r6, 48h+var_38[sp]
  FFF05E2F  715530            add     #30h, r5, r5 ; '0'
  FFF05E32  840D              mov.b   r5, 48h+var_37[sp]
  FFF05E34  B0C5              movu.b  2[r4], r5
  FFF05E36  710113            add     #48h+var_35, sp, r1
  FFF05E39  715530            add     #30h, r5, r5 ; '0'
  FFF05E3C  8485              mov.b   r5, 48h+var_36[sp]
  FFF05E3E  FB2222DCF9FF      mov.l   #aDspI_0, r2; "  DSP I "  ; XREF OUT: 0xFFF9DC22:aDspI_0
  FFF05E44  6683              mov.l   #8, r3
  FFF05E46  7F8F              smovf
  FFF05E48  FB5270040000      mov.l   #byte_470, r5  ; XREF OUT: 0x00000470:byte_470
  FFF05E4E  C550011B          mov.b   1[r5], 48h+var_2D[sp]
  FFF05E52  8706              mov.b   r6, 48h+var_2C[sp]
  FFF05E54  C550021D          mov.b   2[r5], 48h+var_2B[sp]
  FFF05E58  C550031E          mov.b   3[r5], 48h+var_2A[sp]
  FFF05E5C  EF01              mov.l   sp, r1
  FFF05E5E  66F4              mov.l   #0Fh, r4
  FFF05E60  754330            mov.l   #30h, r3 ; '0'
  FFF05E63  754221            mov.l   #21h, r2 ; '!'
  FFF05E66  05ED2102          bsr.a   sub_FFF28053  ; XREF OUT: 0xFFF28053:sub_FFF28053
  FFF05E6A  FF2107            add     sp, r7, r1
  FFF05E6D  FB222BDCF9FF      mov.l   #aS_2, r2; "     S "  ; XREF OUT: 0xFFF9DC2B:aS_2
  FFF05E73  6673              mov.l   #7, r3
  FFF05E75  7F8F              smovf
  FFF05E77  FB524BD90000      mov.l   #byte_D94B, r5  ; XREF OUT: 0x0000D94B:byte_D94B
  FFF05E7D  C4502B            mov.b   [r5], 48h+var_1D[sp]
  FFF05E80  C7062C            mov.b   r6, 48h+var_1C[sp]
  FFF05E83  C550012D          mov.b   1[r5], 48h+var_1B[sp]
  FFF05E87  C550022E          mov.b   2[r5], 48h+var_1A[sp]
  FFF05E8B  FF2107            add     sp, r7, r1
  FFF05E8E  62B1              add     #0Bh, r1
  FFF05E90  FB2233DCF9FF      mov.l   #aD_3, r2; "              D "  ; XREF OUT: 0xFFF9DC33:aD_3
  FFF05E96  754310            mov.l   #10h, r3
  FFF05E99  7F8F              smovf
  FFF05E9B  0576F503          bsr.a   sub_FFF45411  ; XREF OUT: 0xFFF45411:sub_FFF45411
  FFF05E9F  EF12              mov.l   r1, r2
  FFF05EA1  71013F            add     #48h+var_9, sp, r1
  FFF05EA4  6623              mov.l   #2, r3
  FFF05EA6  052C4E01          bsr.a   sub_FFF1ACD2  ; XREF OUT: 0xFFF1ACD2:sub_FFF1ACD2
  FFF05EAA  C500403F          mov.b   48h+var_8[sp], 48h+var_9[sp]
  FFF05EAE  C70640            mov.b   r6, 48h+var_8[sp]
  FFF05EB1  FF2107            add     sp, r7, r1
  FFF05EB4  66F4              mov.l   #0Fh, r4
  FFF05EB6  754330            mov.l   #30h, r3 ; '0'
  FFF05EB9  754221            mov.l   #21h, r2 ; '!'
  FFF05EBC  05972102          bsr.a   sub_FFF28053  ; XREF OUT: 0xFFF28053:sub_FFF28053
  FFF05EC0  7541FE            mov.l   #-2, r1
  FFF05EC3  056B690F          bsr.a   sub_FFFFC82E  ; XREF OUT: 0xFFFFC82E:sub_FFFFC82E
  FFF05EC7  6604              mov.l   #0, r4
  FFF05EC9  714607            add     #7, r4, r6
  FFF05ECC  4346              sub     r4, r6
  FFF05ECE  FDA861            shar    #8, r6, r1
  FFF05ED1  5B11              movu.b  r1, r1
  FFF05ED3  055B690F          bsr.a   sub_FFFFC82E  ; XREF OUT: 0xFFFFC82E:sub_FFFFC82E
  FFF05ED7  5B61              movu.b  r6, r1
  FFF05ED9  0555690F          bsr.a   sub_FFFFC82E  ; XREF OUT: 0xFFFFC82E:sub_FFFFC82E
  FFF05EDD  6621              mov.l   #2, r1
  FFF05EDF  054F690F          bsr.a   sub_FFFFC82E  ; XREF OUT: 0xFFFFC82E:sub_FFFFC82E
  FFF05EE3  7541FD            mov.l   #-3, r1
  FFF05EE6  0548690F          bsr.a   sub_FFFFC82E  ; XREF OUT: 0xFFFFC82E:sub_FFFFC82E
  FFF05EEA  7541FE            mov.l   #-2, r1
  FFF05EED  0541690F          bsr.a   sub_FFFFC82E  ; XREF OUT: 0xFFFFC82E:sub_FFFFC82E
  FFF05EF1  6604              mov.l   #0, r4
  FFF05EF3  714609            add     #9, r4, r6
  FFF05EF6  4346              sub     r4, r6
  FFF05EF8  FDA861            shar    #8, r6, r1
  FFF05EFB  5B11              movu.b  r1, r1
  FFF05EFD  0531690F          bsr.a   sub_FFFFC82E  ; XREF OUT: 0xFFFFC82E:sub_FFFFC82E
  FFF05F01  5B61              movu.b  r6, r1
  FFF05F03  052B690F          bsr.a   sub_FFFFC82E  ; XREF OUT: 0xFFFFC82E:sub_FFFFC82E
  FFF05F07  754721            mov.l   #21h, r7 ; '!'
  FFF05F0A  EF06              mov.l   sp, r6
  FFF05F0C  EF78              mov.l   r7, r8
loc_FFF05F0E:
  ; XREF IN: 0xFFF05F17(Code_Near_Jump)
  FFF05F0E  FD3861            movu.b  [r6+], r1
  FFF05F11  051D690F          bsr.a   sub_FFFFC82E  ; XREF OUT: 0xFFFFC82E:sub_FFFFC82E
  FFF05F15  6018              sub     #1, r8
  FFF05F17  21F7              bne.b   loc_FFF05F0E  ; XREF OUT: 0xFFF05F0E:loc_FFF05F0E
  FFF05F19  710624            add     #48h+var_24, sp, r6
loc_FFF05F1C:
  ; XREF IN: 0xFFF05F25(Code_Near_Jump)
  FFF05F1C  FD3861            movu.b  [r6+], r1
  FFF05F1F  050F690F          bsr.a   sub_FFFFC82E  ; XREF OUT: 0xFFFFC82E:sub_FFFFC82E
  FFF05F23  6017              sub     #1, r7
  FFF05F25  21F7              bne.b   loc_FFF05F1C  ; XREF OUT: 0xFFF05F1C:loc_FFF05F1C
  FFF05F27  7541FD            mov.l   #-3, r1
  FFF05F2A  0504690F          bsr.a   sub_FFFFC82E  ; XREF OUT: 0xFFFFC82E:sub_FFFFC82E
  FFF05F2E  3F6815            rtsd    #54h, r6-r8
