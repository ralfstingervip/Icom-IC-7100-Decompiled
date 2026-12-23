; ============================================================================
; Function: sub_FFF02812
; Address:  0xFFF02812 - 0xFFF02929 (size=279 bytes, chunks=1)
; Callers (13):
;   <- 0xFFF3DCA4 (sub_FFF3DC89) [Code_Near_Call]
;   <- 0xFFF3DD65 (sub_FFF3DD13) [Code_Near_Call]
;   <- 0xFFF3DD79 (sub_FFF3DD13) [Code_Near_Call]
;   <- 0xFFF3DD85 (sub_FFF3DD13) [Code_Near_Call]
;   <- 0xFFF3DD8C (sub_FFF3DD13) [Code_Near_Call]
;   <- 0xFFF3E0E7 (sub_FFF3E084) [Code_Near_Call]
;   <- 0xFFF3E0F1 (sub_FFF3E084) [Code_Near_Call]
;   <- 0xFFF3E0F7 (sub_FFF3E084) [Code_Near_Call]
;   <- 0xFFF3E100 (sub_FFF3E084) [Code_Near_Call]
;   <- 0xFFF3E106 (sub_FFF3E084) [Code_Near_Call]
;   <- 0xFFF3E118 (sub_FFF3E084) [Code_Near_Call]
;   <- 0xFFF3E120 (sub_FFF3E084) [Code_Near_Call]
;   <- 0xFFF3E131 (sub_FFF3E084) [Code_Near_Call]
; ============================================================================

sub_FFF02812:
  ; XREF IN: 0xFFF3DCA4(Code_Near_Call), 0xFFF3DD65(Code_Near_Call), 0xFFF3DD79(Code_Near_Call), 0xFFF3DD85(Code_Near_Call), 0xFFF3DD8C(Code_Near_Call), 0xFFF3E0E7(Code_Near_Call), 0xFFF3E0F1(Code_Near_Call), 0xFFF3E0F7(Code_Near_Call), ... (+5)
  FFF02812  6E25              pushm   r2-r5
  FFF02814  7FB8              clrpsw  i
loc_FFF02816:
  ; XREF IN: 0xFFF0281B(Code_Near_Jump)
  FFF02816  FD6A05            mvfc    psw, r5
  FFF02819  7D05              btst    #10h, r5
  FFF0281B  21FB              bne.b   loc_FFF02816  ; XREF OUT: 0xFFF02816:loc_FFF02816
  FFF0281D  FB4E31C008        mov.l   #byte_8C031, r4  ; XREF OUT: 0x0008C031:byte_8C031
  FFF02822  5842              movu.b  [r4], r2
  FFF02824  7C01              btst    #0, r1
  FFF02826  FDE222            bmgeu   #2, r2
  FFF02829  7A02              bclr    #0, r2
  FFF0282B  C342              mov.b   r2, [r4]
  FFF0282D  6811              shlr    #1, r1
  FFF0282F  7802              bset    #0, r2
  FFF02831  03                nop
  FFF02832  03                nop
  FFF02833  03                nop
  FFF02834  03                nop
  FFF02835  03                nop
  FFF02836  03                nop
  FFF02837  03                nop
  FFF02838  03                nop
  FFF02839  03                nop
  FFF0283A  C342              mov.b   r2, [r4]
  FFF0283C  03                nop
  FFF0283D  03                nop
  FFF0283E  03                nop
  FFF0283F  03                nop
  FFF02840  03                nop
  FFF02841  03                nop
  FFF02842  03                nop
  FFF02843  03                nop
  FFF02844  7C01              btst    #0, r1
  FFF02846  FDE222            bmgeu   #2, r2
  FFF02849  7A02              bclr    #0, r2
  FFF0284B  C342              mov.b   r2, [r4]
  FFF0284D  6811              shlr    #1, r1
  FFF0284F  7802              bset    #0, r2
  FFF02851  03                nop
  FFF02852  03                nop
  FFF02853  03                nop
  FFF02854  03                nop
  FFF02855  03                nop
  FFF02856  03                nop
  FFF02857  03                nop
  FFF02858  03                nop
  FFF02859  03                nop
  FFF0285A  C342              mov.b   r2, [r4]
  FFF0285C  03                nop
  FFF0285D  03                nop
  FFF0285E  03                nop
  FFF0285F  03                nop
  FFF02860  03                nop
  FFF02861  03                nop
  FFF02862  03                nop
  FFF02863  03                nop
  FFF02864  7C01              btst    #0, r1
  FFF02866  FDE222            bmgeu   #2, r2
  FFF02869  7A02              bclr    #0, r2
  FFF0286B  C342              mov.b   r2, [r4]
  FFF0286D  6811              shlr    #1, r1
  FFF0286F  7802              bset    #0, r2
  FFF02871  03                nop
  FFF02872  03                nop
  FFF02873  03                nop
  FFF02874  03                nop
  FFF02875  03                nop
  FFF02876  03                nop
  FFF02877  03                nop
  FFF02878  03                nop
  FFF02879  03                nop
  FFF0287A  C342              mov.b   r2, [r4]
  FFF0287C  03                nop
  FFF0287D  03                nop
  FFF0287E  03                nop
  FFF0287F  03                nop
  FFF02880  03                nop
  FFF02881  03                nop
  FFF02882  03                nop
  FFF02883  03                nop
  FFF02884  7C01              btst    #0, r1
  FFF02886  FDE222            bmgeu   #2, r2
  FFF02889  7A02              bclr    #0, r2
  FFF0288B  C342              mov.b   r2, [r4]
  FFF0288D  6811              shlr    #1, r1
  FFF0288F  7802              bset    #0, r2
  FFF02891  03                nop
  FFF02892  03                nop
  FFF02893  03                nop
  FFF02894  03                nop
  FFF02895  03                nop
  FFF02896  03                nop
  FFF02897  03                nop
  FFF02898  03                nop
  FFF02899  03                nop
  FFF0289A  C342              mov.b   r2, [r4]
  FFF0289C  03                nop
  FFF0289D  03                nop
  FFF0289E  03                nop
  FFF0289F  03                nop
  FFF028A0  03                nop
  FFF028A1  03                nop
  FFF028A2  03                nop
  FFF028A3  03                nop
  FFF028A4  7C01              btst    #0, r1
  FFF028A6  FDE222            bmgeu   #2, r2
  FFF028A9  7A02              bclr    #0, r2
  FFF028AB  C342              mov.b   r2, [r4]
  FFF028AD  6811              shlr    #1, r1
  FFF028AF  7802              bset    #0, r2
  FFF028B1  03                nop
  FFF028B2  03                nop
  FFF028B3  03                nop
  FFF028B4  03                nop
  FFF028B5  03                nop
  FFF028B6  03                nop
  FFF028B7  03                nop
  FFF028B8  03                nop
  FFF028B9  03                nop
  FFF028BA  C342              mov.b   r2, [r4]
  FFF028BC  03                nop
  FFF028BD  03                nop
  FFF028BE  03                nop
  FFF028BF  03                nop
  FFF028C0  03                nop
  FFF028C1  03                nop
  FFF028C2  03                nop
  FFF028C3  03                nop
  FFF028C4  7C01              btst    #0, r1
  FFF028C6  FDE222            bmgeu   #2, r2
  FFF028C9  7A02              bclr    #0, r2
  FFF028CB  C342              mov.b   r2, [r4]
  FFF028CD  6811              shlr    #1, r1
  FFF028CF  7802              bset    #0, r2
  FFF028D1  03                nop
  FFF028D2  03                nop
  FFF028D3  03                nop
  FFF028D4  03                nop
  FFF028D5  03                nop
  FFF028D6  03                nop
  FFF028D7  03                nop
  FFF028D8  03                nop
  FFF028D9  03                nop
  FFF028DA  C342              mov.b   r2, [r4]
  FFF028DC  03                nop
  FFF028DD  03                nop
  FFF028DE  03                nop
  FFF028DF  03                nop
  FFF028E0  03                nop
  FFF028E1  03                nop
  FFF028E2  03                nop
  FFF028E3  03                nop
  FFF028E4  7C01              btst    #0, r1
  FFF028E6  FDE222            bmgeu   #2, r2
  FFF028E9  7A02              bclr    #0, r2
  FFF028EB  C342              mov.b   r2, [r4]
  FFF028ED  6811              shlr    #1, r1
  FFF028EF  7802              bset    #0, r2
  FFF028F1  03                nop
  FFF028F2  03                nop
  FFF028F3  03                nop
  FFF028F4  03                nop
  FFF028F5  03                nop
  FFF028F6  03                nop
  FFF028F7  03                nop
  FFF028F8  03                nop
  FFF028F9  03                nop
  FFF028FA  C342              mov.b   r2, [r4]
  FFF028FC  03                nop
  FFF028FD  03                nop
  FFF028FE  03                nop
  FFF028FF  03                nop
  FFF02900  03                nop
  FFF02901  03                nop
  FFF02902  03                nop
  FFF02903  03                nop
  FFF02904  7C01              btst    #0, r1
  FFF02906  FDE222            bmgeu   #2, r2
  FFF02909  7A02              bclr    #0, r2
  FFF0290B  C342              mov.b   r2, [r4]
  FFF0290D  6811              shlr    #1, r1
  FFF0290F  7802              bset    #0, r2
  FFF02911  03                nop
  FFF02912  03                nop
  FFF02913  03                nop
  FFF02914  03                nop
  FFF02915  03                nop
  FFF02916  03                nop
  FFF02917  03                nop
  FFF02918  03                nop
  FFF02919  03                nop
  FFF0291A  C342              mov.b   r2, [r4]
  FFF0291C  03                nop
  FFF0291D  03                nop
  FFF0291E  03                nop
  FFF0291F  03                nop
  FFF02920  03                nop
  FFF02921  03                nop
  FFF02922  03                nop
  FFF02923  03                nop
  FFF02924  7FA8              setpsw  i
  FFF02926  6F25              popm    r2-r5
  FFF02928  02                rts
