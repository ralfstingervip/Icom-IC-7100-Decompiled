; ============================================================================
; Function: sub_FFF4FE07
; Address:  0xFFF4FE07 - 0xFFF4FEBC (size=846 bytes, chunks=2)
; Callers (1):
;   <- 0xFFF28E2F (sub_FFF28C7C) [Code_Near_Call]
; Callees (21):
;   -> 0xFFF58559 (sub_FFF58559) [Code_Near_Jump]
;   -> 0xFFF12284 (sub_FFF12284) [Code_Near_Call]
;   -> 0xFFF58559 (sub_FFF58559) [Code_Near_Call]
;   -> 0xFFF6B92F (sub_FFF6B92F) [Code_Near_Call]
;   -> 0xFFF6B93A (sub_FFF6B93A) [Code_Near_Call]
;   -> 0xFFF59FB1 (sub_FFF59FB1) [Code_Near_Call]
;   -> 0xFFF56EFB (sub_FFF56EFB) [Code_Near_Call]
;   -> 0xFFF56ED0 (sub_FFF56ED0) [Code_Near_Call]
;   -> 0xFFF12145 (sub_FFF12145) [Code_Near_Call]
;   -> 0xFFF58574 (sub_FFF58574) [Code_Near_Call]
;   -> 0xFFF4E033 (sub_FFF4E033) [Code_Near_Call]
;   -> 0xFFF4E06B (sub_FFF4E06B) [Code_Near_Call]
;   -> 0xFFF4E0A5 (sub_FFF4E0A5) [Code_Near_Call]
;   -> 0xFFF5852C (sub_FFF5852C) [Code_Near_Call]
;   -> 0xFFF1228B (sub_FFF1228B) [Code_Near_Call]
;   -> 0xFFF5A95C (sub_FFF5A95C) [Code_Near_Call]
;   -> 0xFFF5A96E (sub_FFF5A96E) [Code_Near_Call]
;   -> 0xFFF5A965 (sub_FFF5A965) [Code_Near_Call]
;   -> 0xFFF5A997 (sub_FFF5A997) [Code_Near_Call]
;   -> 0xFFF4FAE6 (sub_FFF4FAE6) [Code_Near_Call]
;   -> 0xFFF4FB5A (sub_FFF4FB5A) [Code_Near_Jump]
; ============================================================================

; --- Chunk 0xFFF4FE07..0xFFF4FEBC ---
sub_FFF4FE07:
  ; XREF IN: 0xFFF28E2F(Code_Near_Call)
  FFF4FE07  39DFFC            bsr.w   sub_FFF4FAE6  ; XREF OUT: 0xFFF4FAE6:sub_FFF4FAE6
  FFF4FE0A  FB42343E0000      mov.l   #byte_3E34, r4  ; XREF OUT: 0x00003E34:byte_3E34
  FFF4FE10  5C45              movu.w  [r4], r5
  FFF4FE12  6105              cmp     #0, r5
  FFF4FE14  3BA700            bne.w   loc_FFF4FEBB  ; XREF OUT: 0xFFF4FEBB:loc_FFF4FEBB
  FFF4FE17  FB42363E0000      mov.l   #byte_3E36, r4  ; XREF OUT: 0x00003E36:byte_3E36
  FFF4FE1D  5845              movu.b  [r4], r5
  FFF4FE1F  6105              cmp     #0, r5
  FFF4FE21  3B9A00            bne.w   loc_FFF4FEBB  ; XREF OUT: 0xFFF4FEBB:loc_FFF4FEBB
  FFF4FE24  FB523A3E0000      mov.l   #byte_3E3A, r5  ; XREF OUT: 0x00003E3A:byte_3E3A
  FFF4FE2A  FB42383E0000      mov.l   #byte_3E38, r4  ; XREF OUT: 0x00003E38:byte_3E38
  FFF4FE30  F85400            mov.b   #0, [r5]
  FFF4FE33  FB52303E0000      mov.l   #byte_3E30, r5  ; XREF OUT: 0x00003E30:byte_3E30
  FFF4FE39  F84500            mov.w   #0, [r4]
  FFF4FE3C  F457              btst    #7, [r5].b
  FFF4FE3E  16                beq.s   loc_FFF4FE44  ; XREF OUT: 0xFFF4FE44:loc_FFF4FE44
  FFF4FE3F  F05F              bclr    #7, [r5].b
  FFF4FE41  3819FD            bra.w   sub_FFF4FB5A  ; XREF OUT: 0xFFF4FB5A:sub_FFF4FB5A
loc_FFF4FE44:
  ; XREF IN: 0xFFF4FE3E(Code_Near_Jump)
  FFF4FE44  F456              btst    #6, [r5].b
  FFF4FE46  16                beq.s   loc_FFF4FE4C  ; XREF OUT: 0xFFF4FE4C:loc_FFF4FE4C
  FFF4FE47  F05E              bclr    #6, [r5].b
  FFF4FE49  3825FD            bra.w   loc_FFF4FB6E  ; XREF OUT: 0xFFF4FB6E:loc_FFF4FB6E
loc_FFF4FE4C:
  ; XREF IN: 0xFFF4FE46(Code_Near_Jump)
  FFF4FE4C  FB42323E0000      mov.l   #byte_3E32, r4  ; XREF OUT: 0x00003E32:byte_3E32
  FFF4FE52  F442              btst    #2, [r4].b
  FFF4FE54  16                beq.s   loc_FFF4FE5A  ; XREF OUT: 0xFFF4FE5A:loc_FFF4FE5A
  FFF4FE55  F04A              bclr    #2, [r4].b
  FFF4FE57  38CBFE            bra.w   loc_FFF4FD22  ; XREF OUT: 0xFFF4FD22:loc_FFF4FD22
loc_FFF4FE5A:
  ; XREF IN: 0xFFF4FE54(Code_Near_Jump)
  FFF4FE5A  F447              btst    #7, [r4].b
  FFF4FE5C  16                beq.s   loc_FFF4FE62  ; XREF OUT: 0xFFF4FE62:loc_FFF4FE62
  FFF4FE5D  F04F              bclr    #7, [r4].b
  FFF4FE5F  3823FD            bra.w   loc_FFF4FB82  ; XREF OUT: 0xFFF4FB82:loc_FFF4FB82
loc_FFF4FE62:
  ; XREF IN: 0xFFF4FE5C(Code_Near_Jump)
  FFF4FE62  F455              btst    #5, [r5].b
  FFF4FE64  16                beq.s   loc_FFF4FE6A  ; XREF OUT: 0xFFF4FE6A:loc_FFF4FE6A
  FFF4FE65  F05D              bclr    #5, [r5].b
  FFF4FE67  383DFD            bra.w   loc_FFF4FBA4  ; XREF OUT: 0xFFF4FBA4:loc_FFF4FBA4
loc_FFF4FE6A:
  ; XREF IN: 0xFFF4FE64(Code_Near_Jump)
  FFF4FE6A  F454              btst    #4, [r5].b
  FFF4FE6C  14                beq.s   loc_FFF4FE70  ; XREF OUT: 0xFFF4FE70:loc_FFF4FE70
  FFF4FE6D  3853FD            bra.w   loc_FFF4FBC0  ; XREF OUT: 0xFFF4FBC0:loc_FFF4FBC0
loc_FFF4FE70:
  ; XREF IN: 0xFFF4FE6C(Code_Near_Jump)
  FFF4FE70  F453              btst    #3, [r5].b
  FFF4FE72  16                beq.s   loc_FFF4FE78  ; XREF OUT: 0xFFF4FE78:loc_FFF4FE78
  FFF4FE73  F05B              bclr    #3, [r5].b
  FFF4FE75  3895FD            bra.w   loc_FFF4FC0A  ; XREF OUT: 0xFFF4FC0A:loc_FFF4FC0A
loc_FFF4FE78:
  ; XREF IN: 0xFFF4FE72(Code_Near_Jump)
  FFF4FE78  F452              btst    #2, [r5].b
  FFF4FE7A  14                beq.s   loc_FFF4FE7E  ; XREF OUT: 0xFFF4FE7E:loc_FFF4FE7E
  FFF4FE7B  38A3FD            bra.w   loc_FFF4FC1E  ; XREF OUT: 0xFFF4FC1E:loc_FFF4FC1E
loc_FFF4FE7E:
  ; XREF IN: 0xFFF4FE7A(Code_Near_Jump)
  FFF4FE7E  F446              btst    #6, [r4].b
  FFF4FE80  16                beq.s   loc_FFF4FE86  ; XREF OUT: 0xFFF4FE86:loc_FFF4FE86
  FFF4FE81  F04E              bclr    #6, [r4].b
  FFF4FE83  383CFE            bra.w   loc_FFF4FCBF  ; XREF OUT: 0xFFF4FCBF:loc_FFF4FCBF
loc_FFF4FE86:
  ; XREF IN: 0xFFF4FE80(Code_Near_Jump)
  FFF4FE86  F55601            btst    #6, 1[r5].b
  FFF4FE89  17                beq.s   loc_FFF4FE90  ; XREF OUT: 0xFFF4FE90:loc_FFF4FE90
  FFF4FE8A  F15E01            bclr    #6, 1[r5].b
  FFF4FE8D  3865FF            bra.w   loc_FFF4FDF2  ; XREF OUT: 0xFFF4FDF2:loc_FFF4FDF2
loc_FFF4FE90:
  ; XREF IN: 0xFFF4FE89(Code_Near_Jump)
  FFF4FE90  F451              btst    #1, [r5].b
  FFF4FE92  16                beq.s   loc_FFF4FE98  ; XREF OUT: 0xFFF4FE98:loc_FFF4FE98
  FFF4FE93  F059              bclr    #1, [r5].b
  FFF4FE95  384EFE            bra.w   loc_FFF4FCE3  ; XREF OUT: 0xFFF4FCE3:loc_FFF4FCE3
loc_FFF4FE98:
  ; XREF IN: 0xFFF4FE92(Code_Near_Jump)
  FFF4FE98  F445              btst    #5, [r4].b
  FFF4FE9A  2118              bne.b   loc_FFF4FEB2  ; XREF OUT: 0xFFF4FEB2:loc_FFF4FEB2
  FFF4FE9C  F444              btst    #4, [r4].b
  FFF4FE9E  2114              bne.b   loc_FFF4FEB2  ; XREF OUT: 0xFFF4FEB2:loc_FFF4FEB2
  FFF4FEA0  F443              btst    #3, [r4].b
  FFF4FEA2  2110              bne.b   loc_FFF4FEB2  ; XREF OUT: 0xFFF4FEB2:loc_FFF4FEB2
  FFF4FEA4  F450              btst    #0, [r5].b
  FFF4FEA6  14                beq.s   loc_FFF4FEAA  ; XREF OUT: 0xFFF4FEAA:loc_FFF4FEAA
  FFF4FEA7  3895FE            bra.w   loc_FFF4FD3C  ; XREF OUT: 0xFFF4FD3C:loc_FFF4FD3C
loc_FFF4FEAA:
  ; XREF IN: 0xFFF4FEA6(Code_Near_Jump)
  FFF4FEAA  F55701            btst    #7, 1[r5].b
  FFF4FEAD  200E              beq.b   loc_FFF4FEBB  ; XREF OUT: 0xFFF4FEBB:loc_FFF4FEBB
  FFF4FEAF  38E2FE            bra.w   loc_FFF4FD91  ; XREF OUT: 0xFFF4FD91:loc_FFF4FD91
loc_FFF4FEB2:
  ; XREF IN: 0xFFF4FE9A(Code_Near_Jump), 0xFFF4FE9E(Code_Near_Jump), 0xFFF4FEA2(Code_Near_Jump)
  FFF4FEB2  F04D              bclr    #5, [r4].b
  FFF4FEB4  F04C              bclr    #4, [r4].b
  FFF4FEB6  F04B              bclr    #3, [r4].b
  FFF4FEB8  3843FE            bra.w   loc_FFF4FCFB  ; XREF OUT: 0xFFF4FCFB:loc_FFF4FCFB
loc_FFF4FEBB:
  ; XREF IN: 0xFFF4FE14(Code_Near_Jump), 0xFFF4FE21(Code_Near_Jump), 0xFFF4FEAD(Code_Near_Jump)
  FFF4FEBB  02                rts
; --- Chunk 0xFFF4FB6E..0xFFF4FE07 ---
loc_FFF4FB6E:
  ; XREF IN: 0xFFF4FE49(Code_Near_Jump)
  FFF4FB6E  FB52343E0000      mov.l   #byte_3E34, r5  ; XREF OUT: 0x00003E34:byte_3E34
  FFF4FB74  F056              bset    #6, [r5].b
  FFF4FB76  FB22A5E80000      mov.l   #byte_E8A5, r2  ; XREF OUT: 0x0000E8A5:byte_E8A5
  FFF4FB7C  6621              mov.l   #2, r1
  FFF4FB7E  04DB8900          bra.a   sub_FFF58559  ; XREF OUT: 0xFFF58559:sub_FFF58559
loc_FFF4FB82:
  ; XREF IN: 0xFFF4FE5F(Code_Near_Jump)
  FFF4FB82  6040              sub     #4, sp
  FFF4FB84  FB52363E0000      mov.l   #byte_3E36, r5  ; XREF OUT: 0x00003E36:byte_3E36
  FFF4FB8A  F057              bset    #7, [r5].b
  FFF4FB8C  EF01              mov.l   sp, r1
  FFF4FB8E  05F626FC          bsr.a   sub_FFF12284  ; XREF OUT: 0xFFF12284:sub_FFF12284
  FFF4FB92  EC02              mov.l   4+var_4[sp], r2
  FFF4FB94  6601              mov.l   #0, r1
  FFF4FB96  5825              movu.b  [r2], r5
  FFF4FB98  75552F            cmp     #2Fh, r5 ; '/'
  FFF4FB9B  1B                bne.s   loc_FFF4FB9E  ; XREF OUT: 0xFFF4FB9E:loc_FFF4FB9E
  FFF4FB9C  6631              mov.l   #3, r1
loc_FFF4FB9E:
  ; XREF IN: 0xFFF4FB9B(Code_Near_Jump)
  FFF4FB9E  05BB8900          bsr.a   sub_FFF58559  ; XREF OUT: 0xFFF58559:sub_FFF58559
  FFF4FBA2  6701              rtsd    #1
loc_FFF4FBA4:
  ; XREF IN: 0xFFF4FE67(Code_Near_Jump)
  FFF4FBA4  FB52343E0000      mov.l   #byte_3E34, r5  ; XREF OUT: 0x00003E34:byte_3E34
  FFF4FBAA  FB22ADE80000      mov.l   #byte_E8AD, r2  ; XREF OUT: 0x0000E8AD:byte_E8AD
  FFF4FBB0  F055              bset    #5, [r5].b
  FFF4FBB2  5825              movu.b  [r2], r5
  FFF4FBB4  6601              mov.l   #0, r1
  FFF4FBB6  75552F            cmp     #2Fh, r5 ; '/'
  FFF4FBB9  1B                bne.s   loc_FFF4FBBC  ; XREF OUT: 0xFFF4FBBC:loc_FFF4FBBC
  FFF4FBBA  6631              mov.l   #3, r1
loc_FFF4FBBC:
  ; XREF IN: 0xFFF4FBB9(Code_Near_Jump)
  FFF4FBBC  049D8900          bra.a   sub_FFF58559  ; XREF OUT: 0xFFF58559:sub_FFF58559
loc_FFF4FBC0:
  ; XREF IN: 0xFFF4FE6D(Code_Near_Jump)
  FFF4FBC0  6080              sub     #8, sp
  FFF4FBC2  FB22F2E80000      mov.l   #byte_E8F2, r2  ; XREF OUT: 0x0000E8F2:byte_E8F2
  FFF4FBC8  5824              movu.b  [r2], r4
  FFF4FBCA  FB52343E0000      mov.l   #byte_3E34, r5  ; XREF OUT: 0x00003E34:byte_3E34
  FFF4FBD0  F054              bset    #4, [r5].b
  FFF4FBD2  FB32F1E80000      mov.l   #byte_E8F1, r3  ; XREF OUT: 0x0000E8F1:byte_E8F1
  FFF4FBD8  714501            add     #1, r4, r5
  FFF4FBDB  C334              mov.b   r4, [r3]
  FFF4FBDD  C325              mov.b   r5, [r2]
  FFF4FBDF  EF01              mov.l   sp, r1
  FFF4FBE1  6104              cmp     #0, r4
  FFF4FBE3  19                bne.s   loc_FFF4FBEC  ; XREF OUT: 0xFFF4FBEC:loc_FFF4FBEC
  FFF4FBE4  054BBD01          bsr.a   sub_FFF6B92F  ; XREF OUT: 0xFFF6B92F:sub_FFF6B92F
  FFF4FBE8  6611              mov.l   #1, r1
  FFF4FBEA  2E18              bra.b   loc_FFF4FC02  ; XREF OUT: 0xFFF4FC02:loc_FFF4FC02
loc_FFF4FBEC:
  ; XREF IN: 0xFFF4FBE3(Code_Near_Jump)
  FFF4FBEC  054EBD01          bsr.a   sub_FFF6B93A  ; XREF OUT: 0xFFF6B93A:sub_FFF6B93A
  FFF4FBF0  5805              movu.b  0Ch+var_C[sp], r5
  FFF4FBF2  6601              mov.l   #0, r1
  FFF4FBF4  75552F            cmp     #2Fh, r5 ; '/'
  FFF4FBF7  1B                bne.s   loc_FFF4FBFA  ; XREF OUT: 0xFFF4FBFA:loc_FFF4FBFA
  FFF4FBF8  6631              mov.l   #3, r1
loc_FFF4FBFA:
  ; XREF IN: 0xFFF4FBF7(Code_Near_Jump)
  FFF4FBFA  FB52303E0000      mov.l   #byte_3E30, r5  ; XREF OUT: 0x00003E30:byte_3E30
  FFF4FC00  F05C              bclr    #4, [r5].b
loc_FFF4FC02:
  ; XREF IN: 0xFFF4FBEA(Code_Near_Jump)
  FFF4FC02  EF02              mov.l   sp, r2
  FFF4FC04  05558900          bsr.a   sub_FFF58559  ; XREF OUT: 0xFFF58559:sub_FFF58559
  FFF4FC08  6702              rtsd    #2
loc_FFF4FC0A:
  ; XREF IN: 0xFFF4FE75(Code_Near_Jump)
  FFF4FC0A  FB52343E0000      mov.l   #byte_3E34, r5  ; XREF OUT: 0x00003E34:byte_3E34
  FFF4FC10  F053              bset    #3, [r5].b
  FFF4FC12  FB22581B0000      mov.l   #byte_1B58, r2  ; XREF OUT: 0x00001B58:byte_1B58
  FFF4FC18  6611              mov.l   #1, r1
  FFF4FC1A  043F8900          bra.a   sub_FFF58559  ; XREF OUT: 0xFFF58559:sub_FFF58559
loc_FFF4FC1E:
  ; XREF IN: 0xFFF4FE7B(Code_Near_Jump)
  FFF4FC1E  6E68              pushm   r6-r8
  FFF4FC20  6080              sub     #8, sp
  FFF4FC22  058FA300          bsr.a   sub_FFF59FB1  ; XREF OUT: 0xFFF59FB1:sub_FFF59FB1
  FFF4FC26  6607              mov.l   #0, r7
  FFF4FC28  EF16              mov.l   r1, r6
  FFF4FC2A  6101              cmp     #0, r1
  FFF4FC2C  207B              beq.b   loc_FFF4FCA7  ; XREF OUT: 0xFFF4FCA7:loc_FFF4FCA7
  FFF4FC2E  6226              add     #2, r6
  FFF4FC30  5B66              movu.b  r6, r6
  FFF4FC32  FB82F4E80000      mov.l   #byte_E8F4, r8  ; XREF OUT: 0x0000E8F4:byte_E8F4
loc_FFF4FC38:
  ; XREF IN: 0xFFF4FC7D(Code_Near_Jump)
  FFF4FC38  5884              movu.b  [r8], r4
  FFF4FC3A  4764              cmp     r6, r4
  FFF4FC3C  286B              bge.b   loc_FFF4FCA7  ; XREF OUT: 0xFFF4FCA7:loc_FFF4FCA7
  FFF4FC3E  FB32F3E80000      mov.l   #byte_E8F3, r3  ; XREF OUT: 0x0000E8F3:byte_E8F3
  FFF4FC44  C334              mov.b   r4, [r3]
  FFF4FC46  6104              cmp     #0, r4
  FFF4FC48  211C              bne.b   loc_FFF4FC64  ; XREF OUT: 0xFFF4FC64:loc_FFF4FC64
  FFF4FC4A  EF01              mov.l   sp, r1
  FFF4FC4C  EF42              mov.l   r4, r2
  FFF4FC4E  05AD7200          bsr.a   sub_FFF56EFB  ; XREF OUT: 0xFFF56EFB:sub_FFF56EFB
  FFF4FC52  6136              cmp     #3, r6
  FFF4FC54  1F                bne.s   loc_FFF4FC5B  ; XREF OUT: 0xFFF4FC5B:loc_FFF4FC5B
  FFF4FC55  5885              movu.b  [r8], r5
  FFF4FC57  6215              add     #1, r5
  FFF4FC59  C385              mov.b   r5, [r8]
loc_FFF4FC5B:
  ; XREF IN: 0xFFF4FC54(Code_Near_Jump)
  FFF4FC5B  5805              movu.b  20h+var_20[sp], r5
  FFF4FC5D  75552F            cmp     #2Fh, r5 ; '/'
  FFF4FC60  2131              bne.b   loc_FFF4FC91  ; XREF OUT: 0xFFF4FC91:loc_FFF4FC91
  FFF4FC62  2E15              bra.b   loc_FFF4FC77  ; XREF OUT: 0xFFF4FC77:loc_FFF4FC77
loc_FFF4FC64:
  ; XREF IN: 0xFFF4FC48(Code_Near_Jump)
  FFF4FC64  6114              cmp     #1, r4
  FFF4FC66  2119              bne.b   loc_FFF4FC7F  ; XREF OUT: 0xFFF4FC7F:loc_FFF4FC7F
  FFF4FC68  EF01              mov.l   sp, r1
  FFF4FC6A  EF42              mov.l   r4, r2
  FFF4FC6C  058F7200          bsr.a   sub_FFF56EFB  ; XREF OUT: 0xFFF56EFB:sub_FFF56EFB
  FFF4FC70  5805              movu.b  20h+var_20[sp], r5
  FFF4FC72  75552F            cmp     #2Fh, r5 ; '/'
  FFF4FC75  211C              bne.b   loc_FFF4FC91  ; XREF OUT: 0xFFF4FC91:loc_FFF4FC91
loc_FFF4FC77:
  ; XREF IN: 0xFFF4FC62(Code_Near_Jump)
  FFF4FC77  5885              movu.b  [r8], r5
  FFF4FC79  6215              add     #1, r5
  FFF4FC7B  C385              mov.b   r5, [r8]
  FFF4FC7D  2EBB              bra.b   loc_FFF4FC38  ; XREF OUT: 0xFFF4FC38:loc_FFF4FC38
loc_FFF4FC7F:
  ; XREF IN: 0xFFF4FC66(Code_Near_Jump)
  FFF4FC7F  6024              sub     #2, r4
  FFF4FC81  EF01              mov.l   sp, r1
  FFF4FC83  5B42              movu.b  r4, r2
  FFF4FC85  054B7200          bsr.a   sub_FFF56ED0  ; XREF OUT: 0xFFF56ED0:sub_FFF56ED0
  FFF4FC89  5805              movu.b  20h+var_20[sp], r5
  FFF4FC8B  75552F            cmp     #2Fh, r5 ; '/'
  FFF4FC8E  1B                bne.s   loc_FFF4FC91  ; XREF OUT: 0xFFF4FC91:loc_FFF4FC91
  FFF4FC8F  6637              mov.l   #3, r7
loc_FFF4FC91:
  ; XREF IN: 0xFFF4FC60(Code_Near_Jump), 0xFFF4FC75(Code_Near_Jump), 0xFFF4FC8E(Code_Near_Jump)
  FFF4FC91  5885              movu.b  [r8], r5
  FFF4FC93  EF02              mov.l   sp, r2
  FFF4FC95  6215              add     #1, r5
  FFF4FC97  C385              mov.b   r5, [r8]
  FFF4FC99  FB52343E0000      mov.l   #byte_3E34, r5  ; XREF OUT: 0x00003E34:byte_3E34
  FFF4FC9F  F052              bset    #2, [r5].b
  FFF4FCA1  EF71              mov.l   r7, r1
  FFF4FCA3  05B68800          bsr.a   sub_FFF58559  ; XREF OUT: 0xFFF58559:sub_FFF58559
loc_FFF4FCA7:
  ; XREF IN: 0xFFF4FC2C(Code_Near_Jump), 0xFFF4FC3C(Code_Near_Jump)
  FFF4FCA7  FB82F4E80000      mov.l   #byte_E8F4, r8  ; XREF OUT: 0x0000E8F4:byte_E8F4
  FFF4FCAD  4486              cmp     [r8], r6
  FFF4FCAF  2A0D              bgt.b   loc_FFF4FCBC  ; XREF OUT: 0xFFF4FCBC:loc_FFF4FCBC
  FFF4FCB1  FB52303E0000      mov.l   #byte_3E30, r5  ; XREF OUT: 0x00003E30:byte_3E30
  FFF4FCB7  F05A              bclr    #2, [r5].b
  FFF4FCB9  3F6805            rtsd    #14h, r6-r8
loc_FFF4FCBC:
  ; XREF IN: 0xFFF4FCAF(Code_Near_Jump)
  FFF4FCBC  3F6805            rtsd    #14h, r6-r8
loc_FFF4FCBF:
  ; XREF IN: 0xFFF4FE83(Code_Near_Jump)
  FFF4FCBF  6080              sub     #8, sp
  FFF4FCC1  FB52363E0000      mov.l   #byte_3E36, r5  ; XREF OUT: 0x00003E36:byte_3E36
  FFF4FCC7  F056              bset    #6, [r5].b
  FFF4FCC9  EF02              mov.l   sp, r2
  FFF4FCCB  710104            add     #28h+var_24, sp, r1
  FFF4FCCE  057724FC          bsr.a   sub_FFF12145  ; XREF OUT: 0xFFF12145:sub_FFF12145
  FFF4FCD2  5805              movu.b  28h+var_28[sp], r5
  FFF4FCD4  6611              mov.l   #1, r1
  FFF4FCD6  6105              cmp     #0, r5
  FFF4FCD8  1B                bne.s   loc_FFF4FCDB  ; XREF OUT: 0xFFF4FCDB:loc_FFF4FCDB
  FFF4FCD9  6601              mov.l   #0, r1
loc_FFF4FCDB:
  ; XREF IN: 0xFFF4FCD8(Code_Near_Jump)
  FFF4FCDB  A80A              mov.l   28h+var_24[sp], r2
  FFF4FCDD  057C8800          bsr.a   sub_FFF58559  ; XREF OUT: 0xFFF58559:sub_FFF58559
  FFF4FCE1  6702              rtsd    #2
loc_FFF4FCE3:
  ; XREF IN: 0xFFF4FE95(Code_Near_Jump)
  FFF4FCE3  FB52343E0000      mov.l   #byte_3E34, r5  ; XREF OUT: 0x00003E34:byte_3E34
  FFF4FCE9  F051              bset    #1, [r5].b
  FFF4FCEB  6040              sub     #4, sp
  FFF4FCED  FB52A2340000      mov.l   #byte_34A2, r5  ; XREF OUT: 0x000034A2:byte_34A2
  FFF4FCF3  C050              mov.b   [r5], 2Ch+var_2C[sp]
  FFF4FCF5  057F8800          bsr.a   sub_FFF58574  ; XREF OUT: 0xFFF58574:sub_FFF58574
  FFF4FCF9  6701              rtsd    #1
loc_FFF4FCFB:
  ; XREF IN: 0xFFF4FEB8(Code_Near_Jump)
  FFF4FCFB  7100E8            add     #-18h, sp, sp
  FFF4FCFE  FB52363E0000      mov.l   #byte_3E36, r5  ; XREF OUT: 0x00003E36:byte_3E36
  FFF4FD04  F055              bset    #5, [r5].b
  FFF4FD06  EF01              mov.l   sp, r1
  FFF4FD08  052BE3FF          bsr.a   sub_FFF4E033  ; XREF OUT: 0xFFF4E033:sub_FFF4E033
  FFF4FD0C  710108            add     #44h+var_3C, sp, r1
  FFF4FD0F  055CE3FF          bsr.a   sub_FFF4E06B  ; XREF OUT: 0xFFF4E06B:sub_FFF4E06B
  FFF4FD13  710110            add     #44h+var_34, sp, r1
  FFF4FD16  058FE3FF          bsr.a   sub_FFF4E0A5  ; XREF OUT: 0xFFF4E0A5:sub_FFF4E0A5
  FFF4FD1A  EF01              mov.l   sp, r1
  FFF4FD1C  05108800          bsr.a   sub_FFF5852C  ; XREF OUT: 0xFFF5852C:sub_FFF5852C
  FFF4FD20  6706              rtsd    #6
loc_FFF4FD22:
  ; XREF IN: 0xFFF4FE57(Code_Near_Jump)
  FFF4FD22  6040              sub     #4, sp
  FFF4FD24  FB52363E0000      mov.l   #byte_3E36, r5  ; XREF OUT: 0x00003E36:byte_3E36
  FFF4FD2A  F054              bset    #4, [r5].b
  FFF4FD2C  EF01              mov.l   sp, r1
  FFF4FD2E  055D25FC          bsr.a   sub_FFF1228B  ; XREF OUT: 0xFFF1228B:sub_FFF1228B
  FFF4FD32  EC02              mov.l   48h+var_48[sp], r2
  FFF4FD34  6611              mov.l   #1, r1
  FFF4FD36  05238800          bsr.a   sub_FFF58559  ; XREF OUT: 0xFFF58559:sub_FFF58559
  FFF4FD3A  6701              rtsd    #1
loc_FFF4FD3C:
  ; XREF IN: 0xFFF4FEA7(Code_Near_Jump)
  FFF4FD3C  7EA6              push.l  r6
  FFF4FD3E  6080              sub     #8, sp
  FFF4FD40  051CAC00          bsr.a   sub_FFF5A95C  ; XREF OUT: 0xFFF5A95C:sub_FFF5A95C
  FFF4FD44  EF16              mov.l   r1, r6
  FFF4FD46  6101              cmp     #0, r1
  FFF4FD48  2034              beq.b   loc_FFF4FD7C  ; XREF OUT: 0xFFF4FD7C:loc_FFF4FD7C
  FFF4FD4A  FB42F6E80000      mov.l   #byte_E8F6, r4  ; XREF OUT: 0x0000E8F6:byte_E8F6
  FFF4FD50  5842              movu.b  [r4], r2
  FFF4FD52  FB52F5E80000      mov.l   #byte_E8F5, r5  ; XREF OUT: 0x0000E8F5:byte_E8F5
  FFF4FD58  C352              mov.b   r2, [r5]
  FFF4FD5A  EF01              mov.l   sp, r1
  FFF4FD5C  0512AC00          bsr.a   sub_FFF5A96E  ; XREF OUT: 0xFFF5A96E:sub_FFF5A96E
  FFF4FD60  FB42F6E80000      mov.l   #byte_E8F6, r4  ; XREF OUT: 0x0000E8F6:byte_E8F6
  FFF4FD66  5845              movu.b  [r4], r5
  FFF4FD68  EF02              mov.l   sp, r2
  FFF4FD6A  6215              add     #1, r5
  FFF4FD6C  C345              mov.b   r5, [r4]
  FFF4FD6E  FB52343E0000      mov.l   #byte_3E34, r5  ; XREF OUT: 0x00003E34:byte_3E34
  FFF4FD74  F050              bset    #0, [r5].b
  FFF4FD76  6611              mov.l   #1, r1
  FFF4FD78  05E18700          bsr.a   sub_FFF58559  ; XREF OUT: 0xFFF58559:sub_FFF58559
loc_FFF4FD7C:
  ; XREF IN: 0xFFF4FD48(Code_Near_Jump)
  FFF4FD7C  FB42F6E80000      mov.l   #byte_E8F6, r4  ; XREF OUT: 0x0000E8F6:byte_E8F6
  FFF4FD82  4446              cmp     [r4], r6
  FFF4FD84  2A0A              bgt.b   loc_FFF4FD8E  ; XREF OUT: 0xFFF4FD8E:loc_FFF4FD8E
  FFF4FD86  FB52303E0000      mov.l   #byte_3E30, r5  ; XREF OUT: 0x00003E30:byte_3E30
  FFF4FD8C  F058              bclr    #0, [r5].b
loc_FFF4FD8E:
  ; XREF IN: 0xFFF4FD84(Code_Near_Jump)
  FFF4FD8E  3F6603            rtsd    #0Ch, r6-r6
loc_FFF4FD91:
  ; XREF IN: 0xFFF4FEAF(Code_Near_Jump)
  FFF4FD91  6E67              pushm   r6-r7
  FFF4FD93  6080              sub     #8, sp
  FFF4FD95  05D0AB00          bsr.a   sub_FFF5A965  ; XREF OUT: 0xFFF5A965:sub_FFF5A965
  FFF4FD99  EF17              mov.l   r1, r7
  FFF4FD9B  6101              cmp     #0, r1
  FFF4FD9D  203F              beq.b   loc_FFF4FDDC  ; XREF OUT: 0xFFF4FDDC:loc_FFF4FDDC
  FFF4FD9F  FB42F8E80000      mov.l   #byte_E8F8, r4  ; XREF OUT: 0x0000E8F8:byte_E8F8
  FFF4FDA5  5842              movu.b  [r4], r2
  FFF4FDA7  FB52F7E80000      mov.l   #byte_E8F7, r5  ; XREF OUT: 0x0000E8F7:byte_E8F7
  FFF4FDAD  C352              mov.b   r2, [r5]
  FFF4FDAF  EF01              mov.l   sp, r1
  FFF4FDB1  05E6AB00          bsr.a   sub_FFF5A997  ; XREF OUT: 0xFFF5A997:sub_FFF5A997
  FFF4FDB5  5805              movu.b  64h+var_64[sp], r5
  FFF4FDB7  6606              mov.l   #0, r6
  FFF4FDB9  75552F            cmp     #2Fh, r5 ; '/'
  FFF4FDBC  1B                bne.s   loc_FFF4FDBF  ; XREF OUT: 0xFFF4FDBF:loc_FFF4FDBF
  FFF4FDBD  6636              mov.l   #3, r6
loc_FFF4FDBF:
  ; XREF IN: 0xFFF4FDBC(Code_Near_Jump)
  FFF4FDBF  FB42F8E80000      mov.l   #byte_E8F8, r4  ; XREF OUT: 0x0000E8F8:byte_E8F8
  FFF4FDC5  5845              movu.b  [r4], r5
  FFF4FDC7  EF02              mov.l   sp, r2
  FFF4FDC9  6215              add     #1, r5
  FFF4FDCB  C345              mov.b   r5, [r4]
  FFF4FDCD  FB52343E0000      mov.l   #byte_3E34, r5  ; XREF OUT: 0x00003E34:byte_3E34
  FFF4FDD3  F15701            bset    #7, 1[r5].b
  FFF4FDD6  EF61              mov.l   r6, r1
  FFF4FDD8  05818700          bsr.a   sub_FFF58559  ; XREF OUT: 0xFFF58559:sub_FFF58559
loc_FFF4FDDC:
  ; XREF IN: 0xFFF4FD9D(Code_Near_Jump)
  FFF4FDDC  FB42F8E80000      mov.l   #byte_E8F8, r4  ; XREF OUT: 0x0000E8F8:byte_E8F8
  FFF4FDE2  4447              cmp     [r4], r7
  FFF4FDE4  2A0B              bgt.b   loc_FFF4FDEF  ; XREF OUT: 0xFFF4FDEF:loc_FFF4FDEF
  FFF4FDE6  FB52303E0000      mov.l   #byte_3E30, r5  ; XREF OUT: 0x00003E30:byte_3E30
  FFF4FDEC  F15F01            bclr    #7, 1[r5].b
loc_FFF4FDEF:
  ; XREF IN: 0xFFF4FDE4(Code_Near_Jump)
  FFF4FDEF  3F6704            rtsd    #10h, r6-r7
loc_FFF4FDF2:
  ; XREF IN: 0xFFF4FE8D(Code_Near_Jump)
  FFF4FDF2  FB52343E0000      mov.l   #byte_3E34, r5  ; XREF OUT: 0x00003E34:byte_3E34
  FFF4FDF8  F15601            bset    #6, 1[r5].b
  FFF4FDFB  FB22B5E80000      mov.l   #byte_E8B5, r2  ; XREF OUT: 0x0000E8B5:byte_E8B5
  FFF4FE01  6601              mov.l   #0, r1
  FFF4FE03  04568700          bra.a   sub_FFF58559  ; XREF OUT: 0xFFF58559:sub_FFF58559
