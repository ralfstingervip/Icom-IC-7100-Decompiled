; ============================================================================
; Function: sub_FFF02EA8
; Address:  0xFFF02EA8 - 0xFFF02FF7 (size=335 bytes, chunks=1)
; Callers (30):
;   <- 0xFFF3933F (sub_FFF39314) [Code_Near_Call]
;   <- 0xFFF39346 (sub_FFF39314) [Code_Near_Call]
;   <- 0xFFF3934D (sub_FFF39314) [Code_Near_Call]
;   <- 0xFFF39354 (sub_FFF39314) [Code_Near_Call]
;   <- 0xFFF3935B (sub_FFF39314) [Code_Near_Call]
;   <- 0xFFF39362 (sub_FFF39314) [Code_Near_Call]
;   <- 0xFFF39369 (sub_FFF39314) [Code_Near_Call]
;   <- 0xFFF3937A (sub_FFF39314) [Code_Near_Call]
;   <- 0xFFF39441 (sub_FFF39438) [Code_Near_Call]
;   <- 0xFFF3944D (sub_FFF39438) [Code_Near_Call]
;   <- 0xFFF3946F (sub_FFF39460) [Code_Near_Call]
;   <- 0xFFF39475 (sub_FFF39460) [Code_Near_Call]
;   <- 0xFFF3948C (sub_FFF3947F) [Code_Near_Call]
;   <- 0xFFF39492 (sub_FFF3947F) [Code_Near_Call]
;   <- 0xFFF394A5 (sub_FFF3949C) [Code_Near_Call]
;   <- 0xFFF394CF (sub_FFF394BC) [Code_Near_Call]
;   <- 0xFFF394D5 (sub_FFF394BC) [Code_Near_Call]
;   <- 0xFFF394F1 (sub_FFF394DF) [Code_Near_Call]
;   <- 0xFFF394F7 (sub_FFF394DF) [Code_Near_Call]
;   <- 0xFFF39508 (sub_FFF39501) [Code_Near_Call]
;   <- 0xFFF3950E (sub_FFF39501) [Code_Near_Call]
;   <- 0xFFF39548 (sub_FFF3953F) [Code_Near_Call]
;   <- 0xFFF3965A (sub_FFF39626) [Code_Near_Call]
;   <- 0xFFF39666 (sub_FFF39626) [Code_Near_Call]
;   <- 0xFFF3966C (sub_FFF39626) [Code_Near_Call]
;   <- 0xFFF39672 (sub_FFF39626) [Code_Near_Call]
;   <- 0xFFF39678 (sub_FFF39626) [Code_Near_Call]
;   <- 0xFFF3967E (sub_FFF39626) [Code_Near_Call]
;   <- 0xFFF39684 (sub_FFF39626) [Code_Near_Call]
;   <- 0xFFF3968A (sub_FFF39626) [Code_Near_Call]
; ============================================================================

sub_FFF02EA8:
  ; XREF IN: 0xFFF3933F(Code_Near_Call), 0xFFF39346(Code_Near_Call), 0xFFF3934D(Code_Near_Call), 0xFFF39354(Code_Near_Call), 0xFFF3935B(Code_Near_Call), 0xFFF39362(Code_Near_Call), 0xFFF39369(Code_Near_Call), 0xFFF3937A(Code_Near_Call), ... (+22)
  FFF02EA8  6E28              pushm   r2-r8
  FFF02EAA  7FB8              clrpsw  i
loc_FFF02EAC:
  ; XREF IN: 0xFFF02EB1(Code_Near_Jump)
  FFF02EAC  FD6A04            mvfc    psw, r4
  FFF02EAF  7D04              btst    #10h, r4
  FFF02EB1  21FB              bne.b   loc_FFF02EAC  ; XREF OUT: 0xFFF02EAC:loc_FFF02EAC
  FFF02EB3  FB6E46C008        mov.l   #byte_8C046, r6  ; XREF OUT: 0x0008C046:byte_8C046
  FFF02EB8  FB4E26C008        mov.l   #byte_8C026, r4  ; XREF OUT: 0x0008C026:byte_8C026
  FFF02EBD  5845              movu.b  [r4], r5
  FFF02EBF  FB2E06C008        mov.l   #byte_8C006, r2  ; XREF OUT: 0x0008C006:byte_8C006
  FFF02EC4  5823              movu.b  [r2], r3
  FFF02EC6  6688              mov.l   #8, r8
loc_FFF02EC8:
  ; XREF IN: 0xFFF02F5B(Code_Near_Jump)
  FFF02EC8  6811              shlr    #1, r1
  FFF02ECA  2313              bltu.b  loc_FFF02EDD  ; XREF OUT: 0xFFF02EDD:loc_FFF02EDD
  FFF02ECC  7A43              bclr    #4, r3
  FFF02ECE  C323              mov.b   r3, [r2]
  FFF02ED0  03                nop
  FFF02ED1  03                nop
  FFF02ED2  03                nop
  FFF02ED3  03                nop
  FFF02ED4  03                nop
  FFF02ED5  03                nop
  FFF02ED6  03                nop
  FFF02ED7  03                nop
  FFF02ED8  03                nop
  FFF02ED9  03                nop
  FFF02EDA  03                nop
  FFF02EDB  2E14              bra.b   loc_FFF02EEF  ; XREF OUT: 0xFFF02EEF:loc_FFF02EEF
loc_FFF02EDD:
  ; XREF IN: 0xFFF02ECA(Code_Near_Jump)
  FFF02EDD  7A45              bclr    #4, r5
  FFF02EDF  C345              mov.b   r5, [r4]
  FFF02EE1  7843              bset    #4, r3
  FFF02EE3  C323              mov.b   r3, [r2]
  FFF02EE5  03                nop
  FFF02EE6  03                nop
  FFF02EE7  03                nop
  FFF02EE8  03                nop
  FFF02EE9  03                nop
  FFF02EEA  03                nop
  FFF02EEB  03                nop
  FFF02EEC  03                nop
  FFF02EED  03                nop
  FFF02EEE  03                nop
loc_FFF02EEF:
  ; XREF IN: 0xFFF02EDB(Code_Near_Jump)
  FFF02EEF  03                nop
  FFF02EF0  03                nop
  FFF02EF1  03                nop
  FFF02EF2  03                nop
  FFF02EF3  03                nop
  FFF02EF4  03                nop
  FFF02EF5  03                nop
  FFF02EF6  03                nop
  FFF02EF7  03                nop
  FFF02EF8  03                nop
  FFF02EF9  03                nop
  FFF02EFA  03                nop
  FFF02EFB  03                nop
  FFF02EFC  03                nop
  FFF02EFD  03                nop
  FFF02EFE  03                nop
  FFF02EFF  03                nop
  FFF02F00  03                nop
  FFF02F01  03                nop
  FFF02F02  03                nop
  FFF02F03  03                nop
  FFF02F04  03                nop
  FFF02F05  03                nop
  FFF02F06  03                nop
  FFF02F07  03                nop
  FFF02F08  03                nop
  FFF02F09  03                nop
  FFF02F0A  03                nop
  FFF02F0B  03                nop
  FFF02F0C  03                nop
  FFF02F0D  03                nop
  FFF02F0E  03                nop
  FFF02F0F  03                nop
  FFF02F10  03                nop
  FFF02F11  03                nop
  FFF02F12  03                nop
  FFF02F13  03                nop
  FFF02F14  03                nop
  FFF02F15  03                nop
  FFF02F16  03                nop
  FFF02F17  03                nop
  FFF02F18  03                nop
  FFF02F19  03                nop
  FFF02F1A  03                nop
  FFF02F1B  03                nop
  FFF02F1C  03                nop
  FFF02F1D  7835              bset    #3, r5
  FFF02F1F  C345              mov.b   r5, [r4]
  FFF02F21  03                nop
  FFF02F22  03                nop
  FFF02F23  03                nop
  FFF02F24  03                nop
  FFF02F25  03                nop
  FFF02F26  03                nop
  FFF02F27  03                nop
  FFF02F28  03                nop
  FFF02F29  03                nop
  FFF02F2A  03                nop
  FFF02F2B  03                nop
  FFF02F2C  03                nop
  FFF02F2D  03                nop
  FFF02F2E  03                nop
  FFF02F2F  03                nop
  FFF02F30  03                nop
  FFF02F31  03                nop
  FFF02F32  03                nop
  FFF02F33  03                nop
  FFF02F34  03                nop
  FFF02F35  03                nop
  FFF02F36  03                nop
  FFF02F37  03                nop
  FFF02F38  03                nop
  FFF02F39  03                nop
  FFF02F3A  03                nop
  FFF02F3B  03                nop
  FFF02F3C  03                nop
  FFF02F3D  03                nop
  FFF02F3E  03                nop
  FFF02F3F  03                nop
  FFF02F40  03                nop
  FFF02F41  03                nop
  FFF02F42  03                nop
  FFF02F43  03                nop
  FFF02F44  03                nop
  FFF02F45  03                nop
  FFF02F46  03                nop
  FFF02F47  03                nop
  FFF02F48  03                nop
  FFF02F49  03                nop
  FFF02F4A  03                nop
  FFF02F4B  03                nop
  FFF02F4C  03                nop
  FFF02F4D  03                nop
  FFF02F4E  03                nop
  FFF02F4F  03                nop
  FFF02F50  03                nop
  FFF02F51  03                nop
  FFF02F52  03                nop
  FFF02F53  03                nop
  FFF02F54  03                nop
  FFF02F55  7A35              bclr    #3, r5
  FFF02F57  C345              mov.b   r5, [r4]
  FFF02F59  6018              sub     #1, r8
  FFF02F5B  3B6DFF            bne.w   loc_FFF02EC8  ; XREF OUT: 0xFFF02EC8:loc_FFF02EC8
  FFF02F5E  7A43              bclr    #4, r3
  FFF02F60  C323              mov.b   r3, [r2]
  FFF02F62  03                nop
  FFF02F63  03                nop
  FFF02F64  03                nop
  FFF02F65  03                nop
  FFF02F66  03                nop
  FFF02F67  03                nop
  FFF02F68  03                nop
  FFF02F69  03                nop
  FFF02F6A  03                nop
  FFF02F6B  03                nop
  FFF02F6C  03                nop
  FFF02F6D  03                nop
  FFF02F6E  03                nop
  FFF02F6F  03                nop
  FFF02F70  03                nop
  FFF02F71  03                nop
  FFF02F72  03                nop
  FFF02F73  03                nop
  FFF02F74  03                nop
  FFF02F75  03                nop
  FFF02F76  03                nop
  FFF02F77  03                nop
  FFF02F78  03                nop
  FFF02F79  03                nop
  FFF02F7A  03                nop
  FFF02F7B  03                nop
  FFF02F7C  03                nop
  FFF02F7D  03                nop
  FFF02F7E  03                nop
  FFF02F7F  03                nop
  FFF02F80  03                nop
  FFF02F81  03                nop
  FFF02F82  03                nop
  FFF02F83  03                nop
  FFF02F84  03                nop
  FFF02F85  03                nop
  FFF02F86  03                nop
  FFF02F87  03                nop
  FFF02F88  03                nop
  FFF02F89  03                nop
  FFF02F8A  03                nop
  FFF02F8B  03                nop
  FFF02F8C  03                nop
  FFF02F8D  03                nop
  FFF02F8E  03                nop
  FFF02F8F  03                nop
  FFF02F90  03                nop
  FFF02F91  03                nop
  FFF02F92  03                nop
  FFF02F93  03                nop
  FFF02F94  03                nop
  FFF02F95  03                nop
  FFF02F96  03                nop
  FFF02F97  03                nop
  FFF02F98  03                nop
  FFF02F99  03                nop
  FFF02F9A  03                nop
  FFF02F9B  03                nop
  FFF02F9C  03                nop
  FFF02F9D  03                nop
  FFF02F9E  03                nop
  FFF02F9F  03                nop
  FFF02FA0  03                nop
  FFF02FA1  03                nop
  FFF02FA2  03                nop
  FFF02FA3  03                nop
  FFF02FA4  03                nop
  FFF02FA5  03                nop
  FFF02FA6  03                nop
  FFF02FA7  03                nop
  FFF02FA8  03                nop
  FFF02FA9  03                nop
  FFF02FAA  03                nop
  FFF02FAB  03                nop
  FFF02FAC  03                nop
  FFF02FAD  03                nop
  FFF02FAE  03                nop
  FFF02FAF  03                nop
  FFF02FB0  03                nop
  FFF02FB1  03                nop
  FFF02FB2  03                nop
  FFF02FB3  03                nop
  FFF02FB4  7835              bset    #3, r5
  FFF02FB6  C345              mov.b   r5, [r4]
  FFF02FB8  03                nop
  FFF02FB9  03                nop
  FFF02FBA  03                nop
  FFF02FBB  03                nop
  FFF02FBC  03                nop
  FFF02FBD  03                nop
  FFF02FBE  03                nop
  FFF02FBF  03                nop
  FFF02FC0  03                nop
  FFF02FC1  03                nop
  FFF02FC2  03                nop
  FFF02FC3  03                nop
  FFF02FC4  03                nop
  FFF02FC5  03                nop
  FFF02FC6  03                nop
  FFF02FC7  03                nop
  FFF02FC8  03                nop
  FFF02FC9  03                nop
  FFF02FCA  03                nop
  FFF02FCB  03                nop
  FFF02FCC  03                nop
  FFF02FCD  03                nop
  FFF02FCE  03                nop
  FFF02FCF  03                nop
  FFF02FD0  03                nop
  FFF02FD1  03                nop
  FFF02FD2  03                nop
  FFF02FD3  03                nop
  FFF02FD4  03                nop
  FFF02FD5  03                nop
  FFF02FD6  03                nop
  FFF02FD7  03                nop
  FFF02FD8  03                nop
  FFF02FD9  03                nop
  FFF02FDA  03                nop
  FFF02FDB  03                nop
  FFF02FDC  03                nop
  FFF02FDD  5867              movu.b  [r6], r7
  FFF02FDF  7C47              btst    #4, r7
  FFF02FE1  6601              mov.l   #0, r1
  FFF02FE3  FDE021            bmgeu   #0, r1
  FFF02FE6  03                nop
  FFF02FE7  03                nop
  FFF02FE8  03                nop
  FFF02FE9  03                nop
  FFF02FEA  03                nop
  FFF02FEB  03                nop
  FFF02FEC  03                nop
  FFF02FED  03                nop
  FFF02FEE  7A35              bclr    #3, r5
  FFF02FF0  C345              mov.b   r5, [r4]
  FFF02FF2  7FA8              setpsw  i
  FFF02FF4  6F28              popm    r2-r8
  FFF02FF6  02                rts
