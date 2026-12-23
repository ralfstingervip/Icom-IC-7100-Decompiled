; ============================================================================
; Function: sub_FFF43FC3
; Address:  0xFFF43FC3 - 0xFFF44187 (size=452 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF441D7 (sub_FFF44187) [Code_Near_Call]
; Callees (11):
;   -> 0xFFF454AC (sub_FFF454AC) [Code_Near_Call]
;   -> 0xFFF454B7 (sub_FFF454B7) [Code_Near_Call]
;   -> 0xFFF454C2 (sub_FFF454C2) [Code_Near_Call]
;   -> 0xFFF454CD (sub_FFF454CD) [Code_Near_Call]
;   -> 0xFFF7B5FB (sub_FFF7B5FB) [Code_Near_Call]
;   -> 0xFFF442F7 (sub_FFF442F7) [Code_Near_Call]
;   -> 0xFFF45DCA (sub_FFF45DCA) [Code_Near_Call]
;   -> 0xFFF4DE97 (sub_FFF4DE97) [Code_Near_Call]
;   -> 0xFFF454E8 (sub_FFF454E8) [Code_Near_Call]
;   -> 0xFFF365D4 (sub_FFF365D4) [Code_Near_Call]
;   -> 0xFFF45FD5 (sub_FFF45FD5) [Code_Near_Call]
; ============================================================================

sub_FFF43FC3:
  ; XREF IN: 0xFFF441D7(Code_Near_Call)
  FFF43FC3  7EA6              push.l  r6
  FFF43FC5  7100DC            add     #-24h, sp, sp
  FFF43FC8  710114            add     #24h+var_10, sp, r1
  FFF43FCB  05E11400          bsr.a   sub_FFF454AC  ; XREF OUT: 0xFFF454AC:sub_FFF454AC
  FFF43FCF  71010C            add     #24h+var_18, sp, r1
  FFF43FD2  05E51400          bsr.a   sub_FFF454B7  ; XREF OUT: 0xFFF454B7:sub_FFF454B7
  FFF43FD6  71011C            add     #24h+var_8, sp, r1
  FFF43FD9  05E91400          bsr.a   sub_FFF454C2  ; XREF OUT: 0xFFF454C2:sub_FFF454C2
  FFF43FDD  EF01              mov.l   sp, r1
  FFF43FDF  05EE1400          bsr.a   sub_FFF454CD  ; XREF OUT: 0xFFF454CD:sub_FFF454CD
  FFF43FE3  FB22A5CCF9FF      mov.l   #unk_FFF9CCA5, r2  ; XREF OUT: 0xFFF9CCA5:unk_FFF9CCA5
  FFF43FE9  710114            add     #24h+var_10, sp, r1
  FFF43FEC  6683              mov.l   #8, r3
  FFF43FEE  050D7603          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF43FF2  6101              cmp     #0, r1
  FFF43FF4  210C              bne.b   loc_FFF44000  ; XREF OUT: 0xFFF44000:loc_FFF44000
  FFF43FF6  710114            add     #24h+var_10, sp, r1
  FFF43FF9  6683              mov.l   #8, r3
  FFF43FFB  754220            mov.l   #20h, r2 ; ' '
  FFF43FFE  7F88              sstr.b
loc_FFF44000:
  ; XREF IN: 0xFFF43FF4(Code_Near_Jump)
  FFF44000  FB22A5CCF9FF      mov.l   #unk_FFF9CCA5, r2  ; XREF OUT: 0xFFF9CCA5:unk_FFF9CCA5
  FFF44006  71010C            add     #24h+var_18, sp, r1
  FFF44009  6683              mov.l   #8, r3
  FFF4400B  05F07503          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF4400F  6101              cmp     #0, r1
  FFF44011  210C              bne.b   loc_FFF4401D  ; XREF OUT: 0xFFF4401D:loc_FFF4401D
  FFF44013  71010C            add     #24h+var_18, sp, r1
  FFF44016  6683              mov.l   #8, r3
  FFF44018  754220            mov.l   #20h, r2 ; ' '
  FFF4401B  7F88              sstr.b
loc_FFF4401D:
  ; XREF IN: 0xFFF44011(Code_Near_Jump)
  FFF4401D  710114            add     #24h+var_10, sp, r1
  FFF44020  6682              mov.l   #8, r2
  FFF44022  39D502            bsr.w   sub_FFF442F7  ; XREF OUT: 0xFFF442F7:sub_FFF442F7
  FFF44025  6101              cmp     #0, r1
  FFF44027  211A              bne.b   loc_FFF44041  ; XREF OUT: 0xFFF44041:loc_FFF44041
  FFF44029  71010C            add     #24h+var_18, sp, r1
  FFF4402C  6682              mov.l   #8, r2
  FFF4402E  39C902            bsr.w   sub_FFF442F7  ; XREF OUT: 0xFFF442F7:sub_FFF442F7
  FFF44031  6101              cmp     #0, r1
  FFF44033  210E              bne.b   loc_FFF44041  ; XREF OUT: 0xFFF44041:loc_FFF44041
  FFF44035  71011C            add     #24h+var_8, sp, r1
  FFF44038  6682              mov.l   #8, r2
  FFF4403A  39BD02            bsr.w   sub_FFF442F7  ; XREF OUT: 0xFFF442F7:sub_FFF442F7
  FFF4403D  6101              cmp     #0, r1
  FFF4403F  2036              beq.b   loc_FFF44075  ; XREF OUT: 0xFFF44075:loc_FFF44075
loc_FFF44041:
  ; XREF IN: 0xFFF44027(Code_Near_Jump), 0xFFF44033(Code_Near_Jump)
  FFF44041  710114            add     #24h+var_10, sp, r1
  FFF44044  6683              mov.l   #8, r3
  FFF44046  754220            mov.l   #20h, r2 ; ' '
  FFF44049  7F88              sstr.b
  FFF4404B  71010C            add     #24h+var_18, sp, r1
  FFF4404E  6683              mov.l   #8, r3
  FFF44050  754220            mov.l   #20h, r2 ; ' '
  FFF44053  7F88              sstr.b
  FFF44055  71011C            add     #24h+var_8, sp, r1
  FFF44058  6683              mov.l   #8, r3
  FFF4405A  754220            mov.l   #20h, r2 ; ' '
  FFF4405D  7F88              sstr.b
  FFF4405F  EF01              mov.l   sp, r1
  FFF44061  66C3              mov.l   #0Ch, r3
  FFF44063  754220            mov.l   #20h, r2 ; ' '
  FFF44066  7F88              sstr.b
  FFF44068  05621D00          bsr.a   sub_FFF45DCA  ; XREF OUT: 0xFFF45DCA:sub_FFF45DCA
  FFF4406C  FB42E4E90000      mov.l   #byte_E9E4, r4  ; XREF OUT: 0x0000E9E4:byte_E9E4
  FFF44072  F84400            mov.b   #0, [r4]
loc_FFF44075:
  ; XREF IN: 0xFFF4403F(Code_Near_Jump)
  FFF44075  71021C            add     #24h+var_8, sp, r2
  FFF44078  FB1222EA0000      mov.l   #byte_EA22, r1  ; XREF OUT: 0x0000EA22:byte_EA22
  FFF4407E  6683              mov.l   #8, r3
  FFF44080  057B7503          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF44084  6101              cmp     #0, r1
  FFF44086  3BA200            bne.w   loc_FFF44128  ; XREF OUT: 0xFFF44128:loc_FFF44128
  FFF44089  FB6291CCF9FF      mov.l   #unk_FFF9CC91, r6  ; XREF OUT: 0xFFF9CC91:unk_FFF9CC91
  FFF4408F  EF62              mov.l   r6, r2
  FFF44091  FB1222EA0000      mov.l   #byte_EA22, r1  ; XREF OUT: 0x0000EA22:byte_EA22
  FFF44097  6683              mov.l   #8, r3
  FFF44099  05627503          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF4409D  6101              cmp     #0, r1
  FFF4409F  3A8900            beq.w   loc_FFF44128  ; XREF OUT: 0xFFF44128:loc_FFF44128
  FFF440A2  FBF27FDB0000      mov.l   #byte_DB7F, r15  ; XREF OUT: 0x0000DB7F:byte_DB7F
  FFF440A8  F0FF              bclr    #7, [r15].b
  FFF440AA  05ED9D00          bsr.a   sub_FFF4DE97  ; XREF OUT: 0xFFF4DE97:sub_FFF4DE97
  FFF440AE  6101              cmp     #0, r1
  FFF440B0  2078              beq.b   loc_FFF44128  ; XREF OUT: 0xFFF44128:loc_FFF44128
  FFF440B2  FB52E1E90000      mov.l   #byte_E9E1, r5  ; XREF OUT: 0x0000E9E1:byte_E9E1
  FFF440B8  F457              btst    #7, [r5].b
  FFF440BA  216E              bne.b   loc_FFF44128  ; XREF OUT: 0xFFF44128:loc_FFF44128
  FFF440BC  052C1400          bsr.a   sub_FFF454E8  ; XREF OUT: 0xFFF454E8:sub_FFF454E8
  FFF440C0  6101              cmp     #0, r1
  FFF440C2  2166              bne.b   loc_FFF44128  ; XREF OUT: 0xFFF44128:loc_FFF44128
  FFF440C4  FB42E4E90000      mov.l   #byte_E9E4, r4  ; XREF OUT: 0x0000E9E4:byte_E9E4
  FFF440CA  5845              movu.b  [r4], r5
  FFF440CC  FD74C507          tst     #7, r5
  FFF440D0  2158              bne.b   loc_FFF44128  ; XREF OUT: 0xFFF44128:loc_FFF44128
  FFF440D2  F446              btst    #6, [r4].b
  FFF440D4  2154              bne.b   loc_FFF44128  ; XREF OUT: 0xFFF44128:loc_FFF44128
  FFF440D6  EF62              mov.l   r6, r2
  FFF440D8  EF01              mov.l   sp, r1
  FFF440DA  6683              mov.l   #8, r3
  FFF440DC  051F7503          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF440E0  6101              cmp     #0, r1
  FFF440E2  2046              beq.b   loc_FFF44128  ; XREF OUT: 0xFFF44128:loc_FFF44128
  FFF440E4  FB2289CCF9FF      mov.l   #unk_FFF9CC89, r2  ; XREF OUT: 0xFFF9CC89:unk_FFF9CC89
  FFF440EA  EF01              mov.l   sp, r1
  FFF440EC  6683              mov.l   #8, r3
  FFF440EE  050D7503          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF440F2  6101              cmp     #0, r1
  FFF440F4  2034              beq.b   loc_FFF44128  ; XREF OUT: 0xFFF44128:loc_FFF44128
  FFF440F6  05DE24FF          bsr.a   sub_FFF365D4  ; XREF OUT: 0xFFF365D4:sub_FFF365D4
  FFF440FA  FBF27FDB0000      mov.l   #byte_DB7F, r15  ; XREF OUT: 0x0000DB7F:byte_DB7F
  FFF44100  F0F7              bset    #7, [r15].b
  FFF44102  FB129EDB0000      mov.l   #byte_DB9E, r1  ; XREF OUT: 0x0000DB9E:byte_DB9E
  FFF44108  EF02              mov.l   sp, r2
  FFF4410A  6683              mov.l   #8, r3
  FFF4410C  7F8F              smovf
  FFF4410E  FB12A6DB0000      mov.l   #byte_DBA6, r1  ; XREF OUT: 0x0000DBA6:byte_DBA6
  FFF44114  71020C            add     #24h+var_18, sp, r2
  FFF44117  6683              mov.l   #8, r3
  FFF44119  7F8F              smovf
  FFF4411B  FB12AEDB0000      mov.l   #byte_DBAE, r1  ; XREF OUT: 0x0000DBAE:byte_DBAE
  FFF44121  710214            add     #24h+var_10, sp, r2
  FFF44124  6683              mov.l   #8, r3
  FFF44126  7F8F              smovf
loc_FFF44128:
  ; XREF IN: 0xFFF44086(Code_Near_Jump), 0xFFF4409F(Code_Near_Jump), 0xFFF440B0(Code_Near_Jump), 0xFFF440BA(Code_Near_Jump), 0xFFF440C2(Code_Near_Jump), 0xFFF440D0(Code_Near_Jump), 0xFFF440D4(Code_Near_Jump), 0xFFF440E2(Code_Near_Jump), ... (+1)
  FFF44128  FB12B6DB0000      mov.l   #byte_DBB6, r1  ; XREF OUT: 0x0000DBB6:byte_DBB6
  FFF4412E  71021C            add     #24h+var_8, sp, r2
  FFF44131  6683              mov.l   #8, r3
  FFF44133  7F8F              smovf
  FFF44135  05B31300          bsr.a   sub_FFF454E8  ; XREF OUT: 0xFFF454E8:sub_FFF454E8
  FFF44139  6101              cmp     #0, r1
  FFF4413B  213D              bne.b   loc_FFF44178  ; XREF OUT: 0xFFF44178:loc_FFF44178
  FFF4413D  FB1208EA0000      mov.l   #byte_EA08, r1  ; XREF OUT: 0x0000EA08:byte_EA08
  FFF44143  710214            add     #24h+var_10, sp, r2
  FFF44146  6683              mov.l   #8, r3
  FFF44148  7F8F              smovf
  FFF4414A  FB1200EA0000      mov.l   #byte_EA00, r1  ; XREF OUT: 0x0000EA00:byte_EA00
  FFF44150  71020C            add     #24h+var_18, sp, r2
  FFF44153  6683              mov.l   #8, r3
  FFF44155  7F8F              smovf
  FFF44157  FB1210EA0000      mov.l   #byte_EA10, r1  ; XREF OUT: 0x0000EA10:byte_EA10
  FFF4415D  71021C            add     #24h+var_8, sp, r2
  FFF44160  6683              mov.l   #8, r3
  FFF44162  7F8F              smovf
  FFF44164  FB12F4E90000      mov.l   #byte_E9F4, r1  ; XREF OUT: 0x0000E9F4:byte_E9F4
  FFF4416A  EF02              mov.l   sp, r2
  FFF4416C  66C3              mov.l   #0Ch, r3
  FFF4416E  7F8F              smovf
  FFF44170  FB52E2E90000      mov.l   #byte_E9E2, r5  ; XREF OUT: 0x0000E9E2:byte_E9E2
  FFF44176  F052              bset    #2, [r5].b
loc_FFF44178:
  ; XREF IN: 0xFFF4413B(Code_Near_Jump)
  FFF44178  FB5283DB0000      mov.l   #byte_DB83, r5  ; XREF OUT: 0x0000DB83:byte_DB83
  FFF4417E  F056              bset    #6, [r5].b
  FFF44180  05551E00          bsr.a   sub_FFF45FD5  ; XREF OUT: 0xFFF45FD5:sub_FFF45FD5
  FFF44184  3F660A            rtsd    #28h, r6-r6
