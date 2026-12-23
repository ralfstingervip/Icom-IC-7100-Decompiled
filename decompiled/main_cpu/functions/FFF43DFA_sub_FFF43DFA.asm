; ============================================================================
; Function: sub_FFF43DFA
; Address:  0xFFF43DFA - 0xFFF43F29 (size=360 bytes, chunks=2)
; Callers (3):
;   <- 0xFFF28DB9 (sub_FFF28C7C) [Code_Near_Call]
;   <- 0xFFF28F36 (sub_FFF28ED0) [Code_Near_Call]
;   <- 0xFFF2909B (sub_FFF28FBC) [Code_Near_Call]
; Callees (15):
;   -> 0xFFF45D9C (sub_FFF45D9C) [Code_Near_Call]
;   -> 0xFFF45DAA (sub_FFF45DAA) [Code_Near_Call]
;   -> 0xFFF45457 (sub_FFF45457) [Code_Near_Call]
;   -> 0xFFF6D983 (sub_FFF6D983) [Code_Near_Call]
;   -> 0xFFF43B75 (sub_FFF43B75) [Code_Near_Call]
;   -> 0xFFF4550F (sub_FFF4550F) [Code_Near_Call]
;   -> 0xFFF45DE1 (sub_FFF45DE1) [Code_Near_Call]
;   -> 0xFFF4AF8A (sub_FFF4AF8A) [Code_Near_Call]
;   -> 0xFFF4B6C2 (sub_FFF4B6C2) [Code_Near_Call]
;   -> 0xFFF3D4AC (sub_FFF3D4AC) [Code_Near_Call]
;   -> 0xFFF45449 (sub_FFF45449) [Code_Near_Call]
;   -> 0xFFF19861 (sub_FFF19861) [Code_Near_Call]
;   -> 0xFFF7B5FB (sub_FFF7B5FB) [Code_Near_Call]
;   -> 0xFFF05BD0 (sub_FFF05BD0) [Code_Near_Call]
;   -> 0xFFF45FDF (sub_FFF45FDF) [Code_Near_Call]
; Strings referenced (1):
;   0xFFF9EDF4: '        '
; ============================================================================

; --- Chunk 0xFFF43DFA..0xFFF43F29 ---
sub_FFF43DFA:
  ; XREF IN: 0xFFF28DB9(Code_Near_Call), 0xFFF28F36(Code_Near_Call), 0xFFF2909B(Code_Near_Call)
  FFF43DFA  6E69              pushm   r6-r9
  FFF43DFC  05A01F00          bsr.a   sub_FFF45D9C  ; XREF OUT: 0xFFF45D9C:sub_FFF45D9C
  FFF43E00  6101              cmp     #0, r1
  FFF43E02  3A2201            beq.w   loc_FFF43F24  ; XREF OUT: 0xFFF43F24:loc_FFF43F24
  FFF43E05  05A51F00          bsr.a   sub_FFF45DAA  ; XREF OUT: 0xFFF45DAA:sub_FFF45DAA
  FFF43E09  054E1600          bsr.a   sub_FFF45457  ; XREF OUT: 0xFFF45457:sub_FFF45457
  FFF43E0D  EF19              mov.l   r1, r9
  FFF43E0F  6101              cmp     #0, r1
  FFF43E11  2013              beq.b   loc_FFF43E24  ; XREF OUT: 0xFFF43E24:loc_FFF43E24
  FFF43E13  FB52E1E90000      mov.l   #byte_E9E1, r5  ; XREF OUT: 0x0000E9E1:byte_E9E1
  FFF43E19  F054              bset    #4, [r5].b
  FFF43E1B  FB82E2E90000      mov.l   #byte_E9E2, r8  ; XREF OUT: 0x0000E9E2:byte_E9E2
  FFF43E21  38FA00            bra.w   loc_FFF43F1B  ; XREF OUT: 0xFFF43F1B:loc_FFF43F1B
loc_FFF43E24:
  ; XREF IN: 0xFFF43E11(Code_Near_Jump)
  FFF43E24  FB52E2E90000      mov.l   #byte_E9E2, r5  ; XREF OUT: 0x0000E9E2:byte_E9E2
  FFF43E2A  EF58              mov.l   r5, r8
  FFF43E2C  F456              btst    #6, [r5].b
  FFF43E2E  2111              bne.b   loc_FFF43E3F  ; XREF OUT: 0xFFF43E3F:loc_FFF43E3F
  FFF43E30  FB52E3E90000      mov.l   #byte_E9E3, r5  ; XREF OUT: 0x0000E9E3:byte_E9E3
  FFF43E36  F058              bclr    #0, [r5].b
  FFF43E38  054B9B02          bsr.a   sub_FFF6D983  ; XREF OUT: 0xFFF6D983:sub_FFF6D983
  FFF43E3C  38DF00            bra.w   loc_FFF43F1B  ; XREF OUT: 0xFFF43F1B:loc_FFF43F1B
loc_FFF43E3F:
  ; XREF IN: 0xFFF43E2E(Code_Near_Jump)
  FFF43E3F  F08D              bclr    #5, [r8].b
  FFF43E41  F08C              bclr    #4, [r8].b
  FFF43E43  FB52E3E90000      mov.l   #byte_E9E3, r5  ; XREF OUT: 0x0000E9E3:byte_E9E3
  FFF43E49  F058              bclr    #0, [r5].b
  FFF43E4B  F08F              bclr    #7, [r8].b
  FFF43E4D  3928FD            bsr.w   sub_FFF43B75  ; XREF OUT: 0xFFF43B75:sub_FFF43B75
  FFF43E50  05BF1600          bsr.a   sub_FFF4550F  ; XREF OUT: 0xFFF4550F:sub_FFF4550F
  FFF43E54  058D1F00          bsr.a   sub_FFF45DE1  ; XREF OUT: 0xFFF45DE1:sub_FFF45DE1
  FFF43E58  05327100          bsr.a   sub_FFF4AF8A  ; XREF OUT: 0xFFF4AF8A:sub_FFF4AF8A
  FFF43E5C  05667800          bsr.a   sub_FFF4B6C2  ; XREF OUT: 0xFFF4B6C2:sub_FFF4B6C2
  FFF43E60  05239B02          bsr.a   sub_FFF6D983  ; XREF OUT: 0xFFF6D983:sub_FFF6D983
  FFF43E64  FB72E1E90000      mov.l   #byte_E9E1, r7  ; XREF OUT: 0x0000E9E1:byte_E9E1
  FFF43E6A  F473              btst    #3, [r7].b
  FFF43E6C  FCDB32            scgeu.l r3
  FFF43E6F  FB22F4E90000      mov.l   #byte_E9F4, r2  ; XREF OUT: 0x0000E9F4:byte_E9F4
  FFF43E75  FB12E4E90000      mov.l   #byte_E9E4, r1  ; XREF OUT: 0x0000E9E4:byte_E9E4
  FFF43E7B  053196FF          bsr.a   sub_FFF3D4AC  ; XREF OUT: 0xFFF3D4AC:sub_FFF3D4AC
  FFF43E7F  05CA1500          bsr.a   sub_FFF45449  ; XREF OUT: 0xFFF45449:sub_FFF45449
  FFF43E83  6101              cmp     #0, r1
  FFF43E85  3A8100            beq.w   loc_FFF43F06  ; XREF OUT: 0xFFF43F06:loc_FFF43F06
  FFF43E88  F473              btst    #3, [r7].b
  FFF43E8A  FCDB60            sceq.l  r6
  FFF43E8D  207B              beq.b   loc_FFF43F08  ; XREF OUT: 0xFFF43F08:loc_FFF43F08
  FFF43E8F  FB3247C30000      mov.l   #byte_C347, r3  ; XREF OUT: 0x0000C347:byte_C347
  FFF43E95  5835              movu.b  [r3], r5
  FFF43E97  6105              cmp     #0, r5
  FFF43E99  206F              beq.b   loc_FFF43F08  ; XREF OUT: 0xFFF43F08:loc_FFF43F08
  FFF43E9B  FB52C2890000      mov.l   #byte_89C2, r5  ; XREF OUT: 0x000089C2:byte_89C2
  FFF43EA1  F457              btst    #7, [r5].b
  FFF43EA3  2165              bne.b   loc_FFF43F08  ; XREF OUT: 0xFFF43F08:loc_FFF43F08
  FFF43EA5  05BC59FD          bsr.a   sub_FFF19861  ; XREF OUT: 0xFFF19861:sub_FFF19861
  FFF43EA9  6101              cmp     #0, r1
  FFF43EAB  215D              bne.b   loc_FFF43F08  ; XREF OUT: 0xFFF43F08:loc_FFF43F08
  FFF43EAD  FB42E4E90000      mov.l   #byte_E9E4, r4  ; XREF OUT: 0x0000E9E4:byte_E9E4
  FFF43EB3  5845              movu.b  [r4], r5
  FFF43EB5  6475              and     #7, r5
  FFF43EB7  6115              cmp     #1, r5
  FFF43EB9  2045              beq.b   loc_FFF43EFE  ; XREF OUT: 0xFFF43EFE:loc_FFF43EFE
  FFF43EBB  6125              cmp     #2, r5
  FFF43EBD  2041              beq.b   loc_FFF43EFE  ; XREF OUT: 0xFFF43EFE:loc_FFF43EFE
  FFF43EBF  FB3247C30000      mov.l   #byte_C347, r3  ; XREF OUT: 0x0000C347:byte_C347
  FFF43EC5  5835              movu.b  [r3], r5
  FFF43EC7  6125              cmp     #2, r5
  FFF43EC9  2131              bne.b   loc_FFF43EFA  ; XREF OUT: 0xFFF43EFA:loc_FFF43EFA
  FFF43ECB  FB2210EA0000      mov.l   #byte_EA10, r2  ; XREF OUT: 0x0000EA10:byte_EA10
  FFF43ED1  FB1222EA0000      mov.l   #byte_EA22, r1  ; XREF OUT: 0x0000EA22:byte_EA22
  FFF43ED7  6683              mov.l   #8, r3
  FFF43ED9  05227703          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF43EDD  6101              cmp     #0, r1
  FFF43EDF  211B              bne.b   loc_FFF43EFA  ; XREF OUT: 0xFFF43EFA:loc_FFF43EFA
  FFF43EE1  FB22F4EDF9FF      mov.l   #asc_FFF9EDF4, r2; "        "  ; XREF OUT: 0xFFF9EDF4:asc_FFF9EDF4
  FFF43EE7  FB1222EA0000      mov.l   #byte_EA22, r1  ; XREF OUT: 0x0000EA22:byte_EA22
  FFF43EED  6683              mov.l   #8, r3
  FFF43EEF  050C7703          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF43EF3  6101              cmp     #0, r1
  FFF43EF5  15                beq.s   loc_FFF43EFA  ; XREF OUT: 0xFFF43EFA:loc_FFF43EFA
  FFF43EF6  75411C            mov.l   #1Ch, r1
  FFF43EF9  08                bra.s   loc_FFF43F01  ; XREF OUT: 0xFFF43F01:loc_FFF43F01
loc_FFF43EFA:
  ; XREF IN: 0xFFF43EC9(Code_Near_Jump), 0xFFF43EDF(Code_Near_Jump), 0xFFF43EF5(Code_Near_Jump)
  FFF43EFA  754117            mov.l   #17h, r1
  FFF43EFD  0C                bra.s   loc_FFF43F01  ; XREF OUT: 0xFFF43F01:loc_FFF43F01
loc_FFF43EFE:
  ; XREF IN: 0xFFF43EB9(Code_Near_Jump), 0xFFF43EBD(Code_Near_Jump)
  FFF43EFE  754118            mov.l   #18h, r1
loc_FFF43F01:
  ; XREF IN: 0xFFF43EF9(Code_Near_Jump), 0xFFF43EFD(Code_Near_Jump)
  FFF43F01  05CF1CFC          bsr.a   sub_FFF05BD0  ; XREF OUT: 0xFFF05BD0:sub_FFF05BD0
  FFF43F05  0B                bra.s   loc_FFF43F08  ; XREF OUT: 0xFFF43F08:loc_FFF43F08
loc_FFF43F06:
  ; XREF IN: 0xFFF43E85(Code_Near_Jump)
  FFF43F06  6606              mov.l   #0, r6
loc_FFF43F08:
  ; XREF IN: 0xFFF43E8D(Code_Near_Jump), 0xFFF43E99(Code_Near_Jump), 0xFFF43EA3(Code_Near_Jump), 0xFFF43EAB(Code_Near_Jump), 0xFFF43F05(Code_Near_Jump)
  FFF43F08  F474              btst    #4, [r7].b
  FFF43F0A  2011              beq.b   loc_FFF43F1B  ; XREF OUT: 0xFFF43F1B:loc_FFF43F1B
  FFF43F0C  F07C              bclr    #4, [r7].b
  FFF43F0E  FB5218D60000      mov.l   #byte_D618, r5  ; XREF OUT: 0x0000D618:byte_D618
  FFF43F14  F07B              bclr    #3, [r7].b
  FFF43F16  7C06              btst    #0, r6
  FFF43F18  FCFC52            bmgeu   #7, [r5].b
loc_FFF43F1B:
  ; XREF IN: 0xFFF43E21(Code_Near_Jump), 0xFFF43E3C(Code_Near_Jump), 0xFFF43F0A(Code_Near_Jump)
  FFF43F1B  7C09              btst    #0, r9
  FFF43F1D  FCF882            bmgeu   #6, [r8].b
  FFF43F20  05BF2000          bsr.a   sub_FFF45FDF  ; XREF OUT: 0xFFF45FDF:sub_FFF45FDF
loc_FFF43F24:
  ; XREF IN: 0xFFF43E02(Code_Near_Jump)
  FFF43F24  6F69              popm    r6-r9
  FFF43F26  383D06            bra.w   loc_FFF44563  ; XREF OUT: 0xFFF44563:loc_FFF44563
; --- Chunk 0xFFF44563..0xFFF4459C ---
loc_FFF44563:
  ; XREF IN: 0xFFF43F26(Code_Near_Jump)
  FFF44563  FB527EDB0000      mov.l   #byte_DB7E, r5  ; XREF OUT: 0x0000DB7E:byte_DB7E
  FFF44569  F452              btst    #2, [r5].b
  FFF4456B  200E              beq.b   loc_FFF44579  ; XREF OUT: 0xFFF44579:loc_FFF44579
  FFF4456D  FB5284DB0000      mov.l   #byte_DB84, r5  ; XREF OUT: 0x0000DB84:byte_DB84
  FFF44573  F457              btst    #7, [r5].b
  FFF44575  210E              bne.b   loc_FFF44583  ; XREF OUT: 0xFFF44583:loc_FFF44583
  FFF44577  2E16              bra.b   loc_FFF4458D  ; XREF OUT: 0xFFF4458D:loc_FFF4458D
loc_FFF44579:
  ; XREF IN: 0xFFF4456B(Code_Near_Jump)
  FFF44579  FB52E2E90000      mov.l   #byte_E9E2, r5  ; XREF OUT: 0x0000E9E2:byte_E9E2
  FFF4457F  F456              btst    #6, [r5].b
  FFF44581  200C              beq.b   loc_FFF4458D  ; XREF OUT: 0xFFF4458D:loc_FFF4458D
loc_FFF44583:
  ; XREF IN: 0xFFF44575(Code_Near_Jump)
  FFF44583  FB42CC3F0000      mov.l   #byte_3FCC, r4  ; XREF OUT: 0x00003FCC:byte_3FCC
  FFF44589  F849F401          mov.w   #1F4h, [r4]
loc_FFF4458D:
  ; XREF IN: 0xFFF44577(Code_Near_Jump), 0xFFF44581(Code_Near_Jump)
  FFF4458D  FB4285DB0000      mov.l   #byte_DB85, r4  ; XREF OUT: 0x0000DB85:byte_DB85
  FFF44593  5845              movu.b  [r4], r5
  FFF44595  6105              cmp     #0, r5
  FFF44597  1C                bne.s   loc_FFF4459B  ; XREF OUT: 0xFFF4459B:loc_FFF4459B
  FFF44598  F84401            mov.b   #1, [r4]
loc_FFF4459B:
  ; XREF IN: 0xFFF44597(Code_Near_Jump)
  FFF4459B  02                rts
