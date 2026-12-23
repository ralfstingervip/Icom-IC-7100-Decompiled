; ============================================================================
; Function: sub_FFF02929
; Address:  0xFFF02929 - 0xFFF02A3F (size=278 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF3DCD8 (sub_FFF3DCB1) [Code_Near_Call]
;   <- 0xFFF3E175 (sub_FFF3E140) [Code_Near_Call]
; ============================================================================

sub_FFF02929:
  ; XREF IN: 0xFFF3DCD8(Code_Near_Call), 0xFFF3E175(Code_Near_Call)
  FFF02929  6E25              pushm   r2-r5
  FFF0292B  7FB8              clrpsw  i
loc_FFF0292D:
  ; XREF IN: 0xFFF02932(Code_Near_Jump)
  FFF0292D  FD6A04            mvfc    psw, r4
  FFF02930  7D04              btst    #10h, r4
  FFF02932  21FB              bne.b   loc_FFF0292D  ; XREF OUT: 0xFFF0292D:loc_FFF0292D
  FFF02934  FB4E51C008        mov.l   #byte_8C051, r4  ; XREF OUT: 0x0008C051:byte_8C051
  FFF02939  FB2E31C008        mov.l   #byte_8C031, r2  ; XREF OUT: 0x0008C031:byte_8C031
  FFF0293E  5823              movu.b  [r2], r3
  FFF02940  7A03              bclr    #0, r3
  FFF02942  C323              mov.b   r3, [r2]
  FFF02944  03                nop
  FFF02945  03                nop
  FFF02946  03                nop
  FFF02947  03                nop
  FFF02948  03                nop
  FFF02949  03                nop
  FFF0294A  03                nop
  FFF0294B  03                nop
  FFF0294C  03                nop
  FFF0294D  03                nop
  FFF0294E  7803              bset    #0, r3
  FFF02950  C323              mov.b   r3, [r2]
  FFF02952  03                nop
  FFF02953  03                nop
  FFF02954  03                nop
  FFF02955  5845              movu.b  [r4], r5
  FFF02957  7C15              btst    #1, r5
  FFF02959  FDE821            bmgeu   #8, r1
  FFF0295C  FD6C11            rotr    #1, r1
  FFF0295F  7A03              bclr    #0, r3
  FFF02961  C323              mov.b   r3, [r2]
  FFF02963  03                nop
  FFF02964  03                nop
  FFF02965  03                nop
  FFF02966  03                nop
  FFF02967  03                nop
  FFF02968  03                nop
  FFF02969  03                nop
  FFF0296A  03                nop
  FFF0296B  03                nop
  FFF0296C  03                nop
  FFF0296D  7803              bset    #0, r3
  FFF0296F  C323              mov.b   r3, [r2]
  FFF02971  03                nop
  FFF02972  03                nop
  FFF02973  03                nop
  FFF02974  5845              movu.b  [r4], r5
  FFF02976  7C15              btst    #1, r5
  FFF02978  FDE821            bmgeu   #8, r1
  FFF0297B  FD6C11            rotr    #1, r1
  FFF0297E  7A03              bclr    #0, r3
  FFF02980  C323              mov.b   r3, [r2]
  FFF02982  03                nop
  FFF02983  03                nop
  FFF02984  03                nop
  FFF02985  03                nop
  FFF02986  03                nop
  FFF02987  03                nop
  FFF02988  03                nop
  FFF02989  03                nop
  FFF0298A  03                nop
  FFF0298B  03                nop
  FFF0298C  7803              bset    #0, r3
  FFF0298E  C323              mov.b   r3, [r2]
  FFF02990  03                nop
  FFF02991  03                nop
  FFF02992  03                nop
  FFF02993  5845              movu.b  [r4], r5
  FFF02995  7C15              btst    #1, r5
  FFF02997  FDE821            bmgeu   #8, r1
  FFF0299A  FD6C11            rotr    #1, r1
  FFF0299D  7A03              bclr    #0, r3
  FFF0299F  C323              mov.b   r3, [r2]
  FFF029A1  03                nop
  FFF029A2  03                nop
  FFF029A3  03                nop
  FFF029A4  03                nop
  FFF029A5  03                nop
  FFF029A6  03                nop
  FFF029A7  03                nop
  FFF029A8  03                nop
  FFF029A9  03                nop
  FFF029AA  03                nop
  FFF029AB  7803              bset    #0, r3
  FFF029AD  C323              mov.b   r3, [r2]
  FFF029AF  03                nop
  FFF029B0  03                nop
  FFF029B1  03                nop
  FFF029B2  5845              movu.b  [r4], r5
  FFF029B4  7C15              btst    #1, r5
  FFF029B6  FDE821            bmgeu   #8, r1
  FFF029B9  FD6C11            rotr    #1, r1
  FFF029BC  7A03              bclr    #0, r3
  FFF029BE  C323              mov.b   r3, [r2]
  FFF029C0  03                nop
  FFF029C1  03                nop
  FFF029C2  03                nop
  FFF029C3  03                nop
  FFF029C4  03                nop
  FFF029C5  03                nop
  FFF029C6  03                nop
  FFF029C7  03                nop
  FFF029C8  03                nop
  FFF029C9  03                nop
  FFF029CA  7803              bset    #0, r3
  FFF029CC  C323              mov.b   r3, [r2]
  FFF029CE  03                nop
  FFF029CF  03                nop
  FFF029D0  03                nop
  FFF029D1  5845              movu.b  [r4], r5
  FFF029D3  7C15              btst    #1, r5
  FFF029D5  FDE821            bmgeu   #8, r1
  FFF029D8  FD6C11            rotr    #1, r1
  FFF029DB  7A03              bclr    #0, r3
  FFF029DD  C323              mov.b   r3, [r2]
  FFF029DF  03                nop
  FFF029E0  03                nop
  FFF029E1  03                nop
  FFF029E2  03                nop
  FFF029E3  03                nop
  FFF029E4  03                nop
  FFF029E5  03                nop
  FFF029E6  03                nop
  FFF029E7  03                nop
  FFF029E8  03                nop
  FFF029E9  7803              bset    #0, r3
  FFF029EB  C323              mov.b   r3, [r2]
  FFF029ED  03                nop
  FFF029EE  03                nop
  FFF029EF  03                nop
  FFF029F0  5845              movu.b  [r4], r5
  FFF029F2  7C15              btst    #1, r5
  FFF029F4  FDE821            bmgeu   #8, r1
  FFF029F7  FD6C11            rotr    #1, r1
  FFF029FA  7A03              bclr    #0, r3
  FFF029FC  C323              mov.b   r3, [r2]
  FFF029FE  03                nop
  FFF029FF  03                nop
  FFF02A00  03                nop
  FFF02A01  03                nop
  FFF02A02  03                nop
  FFF02A03  03                nop
  FFF02A04  03                nop
  FFF02A05  03                nop
  FFF02A06  03                nop
  FFF02A07  03                nop
  FFF02A08  7803              bset    #0, r3
  FFF02A0A  C323              mov.b   r3, [r2]
  FFF02A0C  03                nop
  FFF02A0D  03                nop
  FFF02A0E  03                nop
  FFF02A0F  5845              movu.b  [r4], r5
  FFF02A11  7C15              btst    #1, r5
  FFF02A13  FDE821            bmgeu   #8, r1
  FFF02A16  FD6C11            rotr    #1, r1
  FFF02A19  7A03              bclr    #0, r3
  FFF02A1B  C323              mov.b   r3, [r2]
  FFF02A1D  03                nop
  FFF02A1E  03                nop
  FFF02A1F  03                nop
  FFF02A20  03                nop
  FFF02A21  03                nop
  FFF02A22  03                nop
  FFF02A23  03                nop
  FFF02A24  03                nop
  FFF02A25  03                nop
  FFF02A26  03                nop
  FFF02A27  7803              bset    #0, r3
  FFF02A29  C323              mov.b   r3, [r2]
  FFF02A2B  03                nop
  FFF02A2C  03                nop
  FFF02A2D  03                nop
  FFF02A2E  5845              movu.b  [r4], r5
  FFF02A30  7C15              btst    #1, r5
  FFF02A32  FDE821            bmgeu   #8, r1
  FFF02A35  FD6C11            rotr    #1, r1
  FFF02A38  5B11              movu.b  r1, r1
  FFF02A3A  7FA8              setpsw  i
  FFF02A3C  6F25              popm    r2-r5
  FFF02A3E  02                rts
