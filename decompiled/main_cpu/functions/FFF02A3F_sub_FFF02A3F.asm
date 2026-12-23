; ============================================================================
; Function: sub_FFF02A3F
; Address:  0xFFF02A3F - 0xFFF02B56 (size=279 bytes, chunks=1)
; ============================================================================

sub_FFF02A3F:
  FFF02A3F  6E25              pushm   r2-r5
  FFF02A41  7FB8              clrpsw  i
loc_FFF02A43:
  ; XREF IN: 0xFFF02A48(Code_Near_Jump)
  FFF02A43  FD6A05            mvfc    psw, r5
  FFF02A46  7D05              btst    #10h, r5
  FFF02A48  21FB              bne.b   loc_FFF02A43  ; XREF OUT: 0xFFF02A43:loc_FFF02A43
  FFF02A4A  FB4E31C008        mov.l   #byte_8C031, r4  ; XREF OUT: 0x0008C031:byte_8C031
  FFF02A4F  5842              movu.b  [r4], r2
  FFF02A51  7C71              btst    #7, r1
  FFF02A53  FDE222            bmgeu   #2, r2
  FFF02A56  7A02              bclr    #0, r2
  FFF02A58  C342              mov.b   r2, [r4]
  FFF02A5A  6C11              shll    #1, r1
  FFF02A5C  7802              bset    #0, r2
  FFF02A5E  03                nop
  FFF02A5F  03                nop
  FFF02A60  03                nop
  FFF02A61  03                nop
  FFF02A62  03                nop
  FFF02A63  03                nop
  FFF02A64  03                nop
  FFF02A65  03                nop
  FFF02A66  03                nop
  FFF02A67  C342              mov.b   r2, [r4]
  FFF02A69  03                nop
  FFF02A6A  03                nop
  FFF02A6B  03                nop
  FFF02A6C  03                nop
  FFF02A6D  03                nop
  FFF02A6E  03                nop
  FFF02A6F  03                nop
  FFF02A70  03                nop
  FFF02A71  7C71              btst    #7, r1
  FFF02A73  FDE222            bmgeu   #2, r2
  FFF02A76  7A02              bclr    #0, r2
  FFF02A78  C342              mov.b   r2, [r4]
  FFF02A7A  6C11              shll    #1, r1
  FFF02A7C  7802              bset    #0, r2
  FFF02A7E  03                nop
  FFF02A7F  03                nop
  FFF02A80  03                nop
  FFF02A81  03                nop
  FFF02A82  03                nop
  FFF02A83  03                nop
  FFF02A84  03                nop
  FFF02A85  03                nop
  FFF02A86  03                nop
  FFF02A87  C342              mov.b   r2, [r4]
  FFF02A89  03                nop
  FFF02A8A  03                nop
  FFF02A8B  03                nop
  FFF02A8C  03                nop
  FFF02A8D  03                nop
  FFF02A8E  03                nop
  FFF02A8F  03                nop
  FFF02A90  03                nop
  FFF02A91  7C71              btst    #7, r1
  FFF02A93  FDE222            bmgeu   #2, r2
  FFF02A96  7A02              bclr    #0, r2
  FFF02A98  C342              mov.b   r2, [r4]
  FFF02A9A  6C11              shll    #1, r1
  FFF02A9C  7802              bset    #0, r2
  FFF02A9E  03                nop
  FFF02A9F  03                nop
  FFF02AA0  03                nop
  FFF02AA1  03                nop
  FFF02AA2  03                nop
  FFF02AA3  03                nop
  FFF02AA4  03                nop
  FFF02AA5  03                nop
  FFF02AA6  03                nop
  FFF02AA7  C342              mov.b   r2, [r4]
  FFF02AA9  03                nop
  FFF02AAA  03                nop
  FFF02AAB  03                nop
  FFF02AAC  03                nop
  FFF02AAD  03                nop
  FFF02AAE  03                nop
  FFF02AAF  03                nop
  FFF02AB0  03                nop
  FFF02AB1  7C71              btst    #7, r1
  FFF02AB3  FDE222            bmgeu   #2, r2
  FFF02AB6  7A02              bclr    #0, r2
  FFF02AB8  C342              mov.b   r2, [r4]
  FFF02ABA  6C11              shll    #1, r1
  FFF02ABC  7802              bset    #0, r2
  FFF02ABE  03                nop
  FFF02ABF  03                nop
  FFF02AC0  03                nop
  FFF02AC1  03                nop
  FFF02AC2  03                nop
  FFF02AC3  03                nop
  FFF02AC4  03                nop
  FFF02AC5  03                nop
  FFF02AC6  03                nop
  FFF02AC7  C342              mov.b   r2, [r4]
  FFF02AC9  03                nop
  FFF02ACA  03                nop
  FFF02ACB  03                nop
  FFF02ACC  03                nop
  FFF02ACD  03                nop
  FFF02ACE  03                nop
  FFF02ACF  03                nop
  FFF02AD0  03                nop
  FFF02AD1  7C71              btst    #7, r1
  FFF02AD3  FDE222            bmgeu   #2, r2
  FFF02AD6  7A02              bclr    #0, r2
  FFF02AD8  C342              mov.b   r2, [r4]
  FFF02ADA  6C11              shll    #1, r1
  FFF02ADC  7802              bset    #0, r2
  FFF02ADE  03                nop
  FFF02ADF  03                nop
  FFF02AE0  03                nop
  FFF02AE1  03                nop
  FFF02AE2  03                nop
  FFF02AE3  03                nop
  FFF02AE4  03                nop
  FFF02AE5  03                nop
  FFF02AE6  03                nop
  FFF02AE7  C342              mov.b   r2, [r4]
  FFF02AE9  03                nop
  FFF02AEA  03                nop
  FFF02AEB  03                nop
  FFF02AEC  03                nop
  FFF02AED  03                nop
  FFF02AEE  03                nop
  FFF02AEF  03                nop
  FFF02AF0  03                nop
  FFF02AF1  7C71              btst    #7, r1
  FFF02AF3  FDE222            bmgeu   #2, r2
  FFF02AF6  7A02              bclr    #0, r2
  FFF02AF8  C342              mov.b   r2, [r4]
  FFF02AFA  6C11              shll    #1, r1
  FFF02AFC  7802              bset    #0, r2
  FFF02AFE  03                nop
  FFF02AFF  03                nop
  FFF02B00  03                nop
  FFF02B01  03                nop
  FFF02B02  03                nop
  FFF02B03  03                nop
  FFF02B04  03                nop
  FFF02B05  03                nop
  FFF02B06  03                nop
  FFF02B07  C342              mov.b   r2, [r4]
  FFF02B09  03                nop
  FFF02B0A  03                nop
  FFF02B0B  03                nop
  FFF02B0C  03                nop
  FFF02B0D  03                nop
  FFF02B0E  03                nop
  FFF02B0F  03                nop
  FFF02B10  03                nop
  FFF02B11  7C71              btst    #7, r1
  FFF02B13  FDE222            bmgeu   #2, r2
  FFF02B16  7A02              bclr    #0, r2
  FFF02B18  C342              mov.b   r2, [r4]
  FFF02B1A  6C11              shll    #1, r1
  FFF02B1C  7802              bset    #0, r2
  FFF02B1E  03                nop
  FFF02B1F  03                nop
  FFF02B20  03                nop
  FFF02B21  03                nop
  FFF02B22  03                nop
  FFF02B23  03                nop
  FFF02B24  03                nop
  FFF02B25  03                nop
  FFF02B26  03                nop
  FFF02B27  C342              mov.b   r2, [r4]
  FFF02B29  03                nop
  FFF02B2A  03                nop
  FFF02B2B  03                nop
  FFF02B2C  03                nop
  FFF02B2D  03                nop
  FFF02B2E  03                nop
  FFF02B2F  03                nop
  FFF02B30  03                nop
  FFF02B31  7C71              btst    #7, r1
  FFF02B33  FDE222            bmgeu   #2, r2
  FFF02B36  7A02              bclr    #0, r2
  FFF02B38  C342              mov.b   r2, [r4]
  FFF02B3A  6C11              shll    #1, r1
  FFF02B3C  7802              bset    #0, r2
  FFF02B3E  03                nop
  FFF02B3F  03                nop
  FFF02B40  03                nop
  FFF02B41  03                nop
  FFF02B42  03                nop
  FFF02B43  03                nop
  FFF02B44  03                nop
  FFF02B45  03                nop
  FFF02B46  03                nop
  FFF02B47  C342              mov.b   r2, [r4]
  FFF02B49  03                nop
  FFF02B4A  03                nop
  FFF02B4B  03                nop
  FFF02B4C  03                nop
  FFF02B4D  03                nop
  FFF02B4E  03                nop
  FFF02B4F  03                nop
  FFF02B50  03                nop
  FFF02B51  7FA8              setpsw  i
  FFF02B53  6F25              popm    r2-r5
  FFF02B55  02                rts
