; ============================================================================
; Function: sub_FFF01F95
; Address:  0xFFF01F95 - 0xFFF020A0 (size=267 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF45680 (isr_vec_161) [Code_Near_Call]
; ============================================================================

sub_FFF01F95:
  ; XREF IN: 0xFFF45680(Code_Near_Call)
  FFF01F95  6E26              pushm   r2-r6
  FFF01F97  FB4E47C008        mov.l   #byte_8C047, r4  ; XREF OUT: 0x0008C047:byte_8C047
  FFF01F9C  FB2E27C008        mov.l   #byte_8C027, r2  ; XREF OUT: 0x0008C027:byte_8C027
  FFF01FA1  5823              movu.b  [r2], r3
  FFF01FA3  7C71              btst    #7, r1
  FFF01FA5  FDE223            bmgeu   #2, r3
  FFF01FA8  7A03              bclr    #0, r3
  FFF01FAA  C323              mov.b   r3, [r2]
  FFF01FAC  FD6E11            rotl    #1, r1
  FFF01FAF  03                nop
  FFF01FB0  03                nop
  FFF01FB1  03                nop
  FFF01FB2  03                nop
  FFF01FB3  03                nop
  FFF01FB4  03                nop
  FFF01FB5  03                nop
  FFF01FB6  03                nop
  FFF01FB7  03                nop
  FFF01FB8  7803              bset    #0, r3
  FFF01FBA  C323              mov.b   r3, [r2]
  FFF01FBC  5845              movu.b  [r4], r5
  FFF01FBE  7C15              btst    #1, r5
  FFF01FC0  7E56              rolc    r6
  FFF01FC2  7C71              btst    #7, r1
  FFF01FC4  FDE223            bmgeu   #2, r3
  FFF01FC7  7A03              bclr    #0, r3
  FFF01FC9  C323              mov.b   r3, [r2]
  FFF01FCB  FD6E11            rotl    #1, r1
  FFF01FCE  03                nop
  FFF01FCF  03                nop
  FFF01FD0  03                nop
  FFF01FD1  03                nop
  FFF01FD2  03                nop
  FFF01FD3  03                nop
  FFF01FD4  03                nop
  FFF01FD5  03                nop
  FFF01FD6  03                nop
  FFF01FD7  7803              bset    #0, r3
  FFF01FD9  C323              mov.b   r3, [r2]
  FFF01FDB  5845              movu.b  [r4], r5
  FFF01FDD  7C15              btst    #1, r5
  FFF01FDF  7E56              rolc    r6
  FFF01FE1  7C71              btst    #7, r1
  FFF01FE3  FDE223            bmgeu   #2, r3
  FFF01FE6  7A03              bclr    #0, r3
  FFF01FE8  C323              mov.b   r3, [r2]
  FFF01FEA  FD6E11            rotl    #1, r1
  FFF01FED  03                nop
  FFF01FEE  03                nop
  FFF01FEF  03                nop
  FFF01FF0  03                nop
  FFF01FF1  03                nop
  FFF01FF2  03                nop
  FFF01FF3  03                nop
  FFF01FF4  03                nop
  FFF01FF5  03                nop
  FFF01FF6  7803              bset    #0, r3
  FFF01FF8  C323              mov.b   r3, [r2]
  FFF01FFA  5845              movu.b  [r4], r5
  FFF01FFC  7C15              btst    #1, r5
  FFF01FFE  7E56              rolc    r6
  FFF02000  7C71              btst    #7, r1
  FFF02002  FDE223            bmgeu   #2, r3
  FFF02005  7A03              bclr    #0, r3
  FFF02007  C323              mov.b   r3, [r2]
  FFF02009  FD6E11            rotl    #1, r1
  FFF0200C  03                nop
  FFF0200D  03                nop
  FFF0200E  03                nop
  FFF0200F  03                nop
  FFF02010  03                nop
  FFF02011  03                nop
  FFF02012  03                nop
  FFF02013  03                nop
  FFF02014  03                nop
  FFF02015  7803              bset    #0, r3
  FFF02017  C323              mov.b   r3, [r2]
  FFF02019  5845              movu.b  [r4], r5
  FFF0201B  7C15              btst    #1, r5
  FFF0201D  7E56              rolc    r6
  FFF0201F  7C71              btst    #7, r1
  FFF02021  FDE223            bmgeu   #2, r3
  FFF02024  7A03              bclr    #0, r3
  FFF02026  C323              mov.b   r3, [r2]
  FFF02028  FD6E11            rotl    #1, r1
  FFF0202B  03                nop
  FFF0202C  03                nop
  FFF0202D  03                nop
  FFF0202E  03                nop
  FFF0202F  03                nop
  FFF02030  03                nop
  FFF02031  03                nop
  FFF02032  03                nop
  FFF02033  03                nop
  FFF02034  7803              bset    #0, r3
  FFF02036  C323              mov.b   r3, [r2]
  FFF02038  5845              movu.b  [r4], r5
  FFF0203A  7C15              btst    #1, r5
  FFF0203C  7E56              rolc    r6
  FFF0203E  7C71              btst    #7, r1
  FFF02040  FDE223            bmgeu   #2, r3
  FFF02043  7A03              bclr    #0, r3
  FFF02045  C323              mov.b   r3, [r2]
  FFF02047  FD6E11            rotl    #1, r1
  FFF0204A  03                nop
  FFF0204B  03                nop
  FFF0204C  03                nop
  FFF0204D  03                nop
  FFF0204E  03                nop
  FFF0204F  03                nop
  FFF02050  03                nop
  FFF02051  03                nop
  FFF02052  03                nop
  FFF02053  7803              bset    #0, r3
  FFF02055  C323              mov.b   r3, [r2]
  FFF02057  5845              movu.b  [r4], r5
  FFF02059  7C15              btst    #1, r5
  FFF0205B  7E56              rolc    r6
  FFF0205D  7C71              btst    #7, r1
  FFF0205F  FDE223            bmgeu   #2, r3
  FFF02062  7A03              bclr    #0, r3
  FFF02064  C323              mov.b   r3, [r2]
  FFF02066  FD6E11            rotl    #1, r1
  FFF02069  03                nop
  FFF0206A  03                nop
  FFF0206B  03                nop
  FFF0206C  03                nop
  FFF0206D  03                nop
  FFF0206E  03                nop
  FFF0206F  03                nop
  FFF02070  03                nop
  FFF02071  03                nop
  FFF02072  7803              bset    #0, r3
  FFF02074  C323              mov.b   r3, [r2]
  FFF02076  5845              movu.b  [r4], r5
  FFF02078  7C15              btst    #1, r5
  FFF0207A  7E56              rolc    r6
  FFF0207C  7C71              btst    #7, r1
  FFF0207E  FDE223            bmgeu   #2, r3
  FFF02081  7A03              bclr    #0, r3
  FFF02083  C323              mov.b   r3, [r2]
  FFF02085  FD6E11            rotl    #1, r1
  FFF02088  03                nop
  FFF02089  03                nop
  FFF0208A  03                nop
  FFF0208B  03                nop
  FFF0208C  03                nop
  FFF0208D  03                nop
  FFF0208E  03                nop
  FFF0208F  03                nop
  FFF02090  03                nop
  FFF02091  7803              bset    #0, r3
  FFF02093  C323              mov.b   r3, [r2]
  FFF02095  5845              movu.b  [r4], r5
  FFF02097  7C15              btst    #1, r5
  FFF02099  7E56              rolc    r6
  FFF0209B  5B61              movu.b  r6, r1
  FFF0209D  6F26              popm    r2-r6
  FFF0209F  02                rts
