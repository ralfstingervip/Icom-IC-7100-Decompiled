; ============================================================================
; Function: sub_FFF01BDD
; Address:  0xFFF01BDD - 0xFFF01F6E (size=913 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF138AB (sub_FFF13887) [Code_Near_Jump]
; ============================================================================

sub_FFF01BDD:
  ; XREF IN: 0xFFF138AB(Code_Near_Jump)
  FFF01BDD  6E25              pushm   r2-r5
  FFF01BDF  FB4E48C008        mov.l   #byte_8C048, r4  ; XREF OUT: 0x0008C048:byte_8C048
  FFF01BE4  FB2E28C008        mov.l   #byte_8C028, r2  ; XREF OUT: 0x0008C028:byte_8C028
  FFF01BE9  5823              movu.b  [r2], r3
  FFF01BEB  7A03              bclr    #0, r3
  FFF01BED  C323              mov.b   r3, [r2]
  FFF01BEF  03                nop
  FFF01BF0  03                nop
  FFF01BF1  03                nop
  FFF01BF2  03                nop
  FFF01BF3  03                nop
  FFF01BF4  03                nop
  FFF01BF5  03                nop
  FFF01BF6  03                nop
  FFF01BF7  03                nop
  FFF01BF8  03                nop
  FFF01BF9  7803              bset    #0, r3
  FFF01BFB  C323              mov.b   r3, [r2]
  FFF01BFD  03                nop
  FFF01BFE  03                nop
  FFF01BFF  03                nop
  FFF01C00  03                nop
  FFF01C01  5845              movu.b  [r4], r5
  FFF01C03  7C25              btst    #2, r5
  FFF01C05  7E51              rolc    r1
  FFF01C07  7A03              bclr    #0, r3
  FFF01C09  C323              mov.b   r3, [r2]
  FFF01C0B  03                nop
  FFF01C0C  03                nop
  FFF01C0D  03                nop
  FFF01C0E  03                nop
  FFF01C0F  03                nop
  FFF01C10  03                nop
  FFF01C11  03                nop
  FFF01C12  03                nop
  FFF01C13  03                nop
  FFF01C14  03                nop
  FFF01C15  7803              bset    #0, r3
  FFF01C17  C323              mov.b   r3, [r2]
  FFF01C19  03                nop
  FFF01C1A  03                nop
  FFF01C1B  03                nop
  FFF01C1C  03                nop
  FFF01C1D  5845              movu.b  [r4], r5
  FFF01C1F  7C25              btst    #2, r5
  FFF01C21  7E51              rolc    r1
  FFF01C23  7A03              bclr    #0, r3
  FFF01C25  C323              mov.b   r3, [r2]
  FFF01C27  03                nop
  FFF01C28  03                nop
  FFF01C29  03                nop
  FFF01C2A  03                nop
  FFF01C2B  03                nop
  FFF01C2C  03                nop
  FFF01C2D  03                nop
  FFF01C2E  03                nop
  FFF01C2F  03                nop
  FFF01C30  03                nop
  FFF01C31  7803              bset    #0, r3
  FFF01C33  C323              mov.b   r3, [r2]
  FFF01C35  03                nop
  FFF01C36  03                nop
  FFF01C37  03                nop
  FFF01C38  03                nop
  FFF01C39  5845              movu.b  [r4], r5
  FFF01C3B  7C25              btst    #2, r5
  FFF01C3D  7E51              rolc    r1
  FFF01C3F  7A03              bclr    #0, r3
  FFF01C41  C323              mov.b   r3, [r2]
  FFF01C43  03                nop
  FFF01C44  03                nop
  FFF01C45  03                nop
  FFF01C46  03                nop
  FFF01C47  03                nop
  FFF01C48  03                nop
  FFF01C49  03                nop
  FFF01C4A  03                nop
  FFF01C4B  03                nop
  FFF01C4C  03                nop
  FFF01C4D  7803              bset    #0, r3
  FFF01C4F  C323              mov.b   r3, [r2]
  FFF01C51  03                nop
  FFF01C52  03                nop
  FFF01C53  03                nop
  FFF01C54  03                nop
  FFF01C55  5845              movu.b  [r4], r5
  FFF01C57  7C25              btst    #2, r5
  FFF01C59  7E51              rolc    r1
  FFF01C5B  7A03              bclr    #0, r3
  FFF01C5D  C323              mov.b   r3, [r2]
  FFF01C5F  03                nop
  FFF01C60  03                nop
  FFF01C61  03                nop
  FFF01C62  03                nop
  FFF01C63  03                nop
  FFF01C64  03                nop
  FFF01C65  03                nop
  FFF01C66  03                nop
  FFF01C67  03                nop
  FFF01C68  03                nop
  FFF01C69  7803              bset    #0, r3
  FFF01C6B  C323              mov.b   r3, [r2]
  FFF01C6D  03                nop
  FFF01C6E  03                nop
  FFF01C6F  03                nop
  FFF01C70  03                nop
  FFF01C71  5845              movu.b  [r4], r5
  FFF01C73  7C25              btst    #2, r5
  FFF01C75  7E51              rolc    r1
  FFF01C77  7A03              bclr    #0, r3
  FFF01C79  C323              mov.b   r3, [r2]
  FFF01C7B  03                nop
  FFF01C7C  03                nop
  FFF01C7D  03                nop
  FFF01C7E  03                nop
  FFF01C7F  03                nop
  FFF01C80  03                nop
  FFF01C81  03                nop
  FFF01C82  03                nop
  FFF01C83  03                nop
  FFF01C84  03                nop
  FFF01C85  7803              bset    #0, r3
  FFF01C87  C323              mov.b   r3, [r2]
  FFF01C89  03                nop
  FFF01C8A  03                nop
  FFF01C8B  03                nop
  FFF01C8C  03                nop
  FFF01C8D  5845              movu.b  [r4], r5
  FFF01C8F  7C25              btst    #2, r5
  FFF01C91  7E51              rolc    r1
  FFF01C93  7A03              bclr    #0, r3
  FFF01C95  C323              mov.b   r3, [r2]
  FFF01C97  03                nop
  FFF01C98  03                nop
  FFF01C99  03                nop
  FFF01C9A  03                nop
  FFF01C9B  03                nop
  FFF01C9C  03                nop
  FFF01C9D  03                nop
  FFF01C9E  03                nop
  FFF01C9F  03                nop
  FFF01CA0  03                nop
  FFF01CA1  7803              bset    #0, r3
  FFF01CA3  C323              mov.b   r3, [r2]
  FFF01CA5  03                nop
  FFF01CA6  03                nop
  FFF01CA7  03                nop
  FFF01CA8  03                nop
  FFF01CA9  5845              movu.b  [r4], r5
  FFF01CAB  7C25              btst    #2, r5
  FFF01CAD  7E51              rolc    r1
  FFF01CAF  7A03              bclr    #0, r3
  FFF01CB1  C323              mov.b   r3, [r2]
  FFF01CB3  03                nop
  FFF01CB4  03                nop
  FFF01CB5  03                nop
  FFF01CB6  03                nop
  FFF01CB7  03                nop
  FFF01CB8  03                nop
  FFF01CB9  03                nop
  FFF01CBA  03                nop
  FFF01CBB  03                nop
  FFF01CBC  03                nop
  FFF01CBD  7803              bset    #0, r3
  FFF01CBF  C323              mov.b   r3, [r2]
  FFF01CC1  03                nop
  FFF01CC2  03                nop
  FFF01CC3  03                nop
  FFF01CC4  03                nop
  FFF01CC5  5845              movu.b  [r4], r5
  FFF01CC7  7C25              btst    #2, r5
  FFF01CC9  7E51              rolc    r1
  FFF01CCB  7A03              bclr    #0, r3
  FFF01CCD  C323              mov.b   r3, [r2]
  FFF01CCF  03                nop
  FFF01CD0  03                nop
  FFF01CD1  03                nop
  FFF01CD2  03                nop
  FFF01CD3  03                nop
  FFF01CD4  03                nop
  FFF01CD5  03                nop
  FFF01CD6  03                nop
  FFF01CD7  03                nop
  FFF01CD8  03                nop
  FFF01CD9  7803              bset    #0, r3
  FFF01CDB  C323              mov.b   r3, [r2]
  FFF01CDD  03                nop
  FFF01CDE  03                nop
  FFF01CDF  03                nop
  FFF01CE0  03                nop
  FFF01CE1  5845              movu.b  [r4], r5
  FFF01CE3  7C25              btst    #2, r5
  FFF01CE5  7E51              rolc    r1
  FFF01CE7  7A03              bclr    #0, r3
  FFF01CE9  C323              mov.b   r3, [r2]
  FFF01CEB  03                nop
  FFF01CEC  03                nop
  FFF01CED  03                nop
  FFF01CEE  03                nop
  FFF01CEF  03                nop
  FFF01CF0  03                nop
  FFF01CF1  03                nop
  FFF01CF2  03                nop
  FFF01CF3  03                nop
  FFF01CF4  03                nop
  FFF01CF5  7803              bset    #0, r3
  FFF01CF7  C323              mov.b   r3, [r2]
  FFF01CF9  03                nop
  FFF01CFA  03                nop
  FFF01CFB  03                nop
  FFF01CFC  03                nop
  FFF01CFD  5845              movu.b  [r4], r5
  FFF01CFF  7C25              btst    #2, r5
  FFF01D01  7E51              rolc    r1
  FFF01D03  7A03              bclr    #0, r3
  FFF01D05  C323              mov.b   r3, [r2]
  FFF01D07  03                nop
  FFF01D08  03                nop
  FFF01D09  03                nop
  FFF01D0A  03                nop
  FFF01D0B  03                nop
  FFF01D0C  03                nop
  FFF01D0D  03                nop
  FFF01D0E  03                nop
  FFF01D0F  03                nop
  FFF01D10  03                nop
  FFF01D11  7803              bset    #0, r3
  FFF01D13  C323              mov.b   r3, [r2]
  FFF01D15  03                nop
  FFF01D16  03                nop
  FFF01D17  03                nop
  FFF01D18  03                nop
  FFF01D19  5845              movu.b  [r4], r5
  FFF01D1B  7C25              btst    #2, r5
  FFF01D1D  7E51              rolc    r1
  FFF01D1F  7A03              bclr    #0, r3
  FFF01D21  C323              mov.b   r3, [r2]
  FFF01D23  03                nop
  FFF01D24  03                nop
  FFF01D25  03                nop
  FFF01D26  03                nop
  FFF01D27  03                nop
  FFF01D28  03                nop
  FFF01D29  03                nop
  FFF01D2A  03                nop
  FFF01D2B  03                nop
  FFF01D2C  03                nop
  FFF01D2D  7803              bset    #0, r3
  FFF01D2F  C323              mov.b   r3, [r2]
  FFF01D31  03                nop
  FFF01D32  03                nop
  FFF01D33  03                nop
  FFF01D34  03                nop
  FFF01D35  5845              movu.b  [r4], r5
  FFF01D37  7C25              btst    #2, r5
  FFF01D39  7E51              rolc    r1
  FFF01D3B  7A03              bclr    #0, r3
  FFF01D3D  C323              mov.b   r3, [r2]
  FFF01D3F  03                nop
  FFF01D40  03                nop
  FFF01D41  03                nop
  FFF01D42  03                nop
  FFF01D43  03                nop
  FFF01D44  03                nop
  FFF01D45  03                nop
  FFF01D46  03                nop
  FFF01D47  03                nop
  FFF01D48  03                nop
  FFF01D49  7803              bset    #0, r3
  FFF01D4B  C323              mov.b   r3, [r2]
  FFF01D4D  03                nop
  FFF01D4E  03                nop
  FFF01D4F  03                nop
  FFF01D50  03                nop
  FFF01D51  5845              movu.b  [r4], r5
  FFF01D53  7C25              btst    #2, r5
  FFF01D55  7E51              rolc    r1
  FFF01D57  7A03              bclr    #0, r3
  FFF01D59  C323              mov.b   r3, [r2]
  FFF01D5B  03                nop
  FFF01D5C  03                nop
  FFF01D5D  03                nop
  FFF01D5E  03                nop
  FFF01D5F  03                nop
  FFF01D60  03                nop
  FFF01D61  03                nop
  FFF01D62  03                nop
  FFF01D63  03                nop
  FFF01D64  03                nop
  FFF01D65  7803              bset    #0, r3
  FFF01D67  C323              mov.b   r3, [r2]
  FFF01D69  03                nop
  FFF01D6A  03                nop
  FFF01D6B  03                nop
  FFF01D6C  03                nop
  FFF01D6D  5845              movu.b  [r4], r5
  FFF01D6F  7C25              btst    #2, r5
  FFF01D71  7E51              rolc    r1
  FFF01D73  7A03              bclr    #0, r3
  FFF01D75  C323              mov.b   r3, [r2]
  FFF01D77  03                nop
  FFF01D78  03                nop
  FFF01D79  03                nop
  FFF01D7A  03                nop
  FFF01D7B  03                nop
  FFF01D7C  03                nop
  FFF01D7D  03                nop
  FFF01D7E  03                nop
  FFF01D7F  03                nop
  FFF01D80  03                nop
  FFF01D81  7803              bset    #0, r3
  FFF01D83  C323              mov.b   r3, [r2]
  FFF01D85  03                nop
  FFF01D86  03                nop
  FFF01D87  03                nop
  FFF01D88  03                nop
  FFF01D89  5845              movu.b  [r4], r5
  FFF01D8B  7C25              btst    #2, r5
  FFF01D8D  7E51              rolc    r1
  FFF01D8F  7A03              bclr    #0, r3
  FFF01D91  C323              mov.b   r3, [r2]
  FFF01D93  03                nop
  FFF01D94  03                nop
  FFF01D95  03                nop
  FFF01D96  03                nop
  FFF01D97  03                nop
  FFF01D98  03                nop
  FFF01D99  03                nop
  FFF01D9A  03                nop
  FFF01D9B  03                nop
  FFF01D9C  03                nop
  FFF01D9D  7803              bset    #0, r3
  FFF01D9F  C323              mov.b   r3, [r2]
  FFF01DA1  03                nop
  FFF01DA2  03                nop
  FFF01DA3  03                nop
  FFF01DA4  03                nop
  FFF01DA5  5845              movu.b  [r4], r5
  FFF01DA7  7C25              btst    #2, r5
  FFF01DA9  7E51              rolc    r1
  FFF01DAB  7A03              bclr    #0, r3
  FFF01DAD  C323              mov.b   r3, [r2]
  FFF01DAF  03                nop
  FFF01DB0  03                nop
  FFF01DB1  03                nop
  FFF01DB2  03                nop
  FFF01DB3  03                nop
  FFF01DB4  03                nop
  FFF01DB5  03                nop
  FFF01DB6  03                nop
  FFF01DB7  03                nop
  FFF01DB8  03                nop
  FFF01DB9  7803              bset    #0, r3
  FFF01DBB  C323              mov.b   r3, [r2]
  FFF01DBD  03                nop
  FFF01DBE  03                nop
  FFF01DBF  03                nop
  FFF01DC0  03                nop
  FFF01DC1  5845              movu.b  [r4], r5
  FFF01DC3  7C25              btst    #2, r5
  FFF01DC5  7E51              rolc    r1
  FFF01DC7  7A03              bclr    #0, r3
  FFF01DC9  C323              mov.b   r3, [r2]
  FFF01DCB  03                nop
  FFF01DCC  03                nop
  FFF01DCD  03                nop
  FFF01DCE  03                nop
  FFF01DCF  03                nop
  FFF01DD0  03                nop
  FFF01DD1  03                nop
  FFF01DD2  03                nop
  FFF01DD3  03                nop
  FFF01DD4  03                nop
  FFF01DD5  7803              bset    #0, r3
  FFF01DD7  C323              mov.b   r3, [r2]
  FFF01DD9  03                nop
  FFF01DDA  03                nop
  FFF01DDB  03                nop
  FFF01DDC  03                nop
  FFF01DDD  5845              movu.b  [r4], r5
  FFF01DDF  7C25              btst    #2, r5
  FFF01DE1  7E51              rolc    r1
  FFF01DE3  7A03              bclr    #0, r3
  FFF01DE5  C323              mov.b   r3, [r2]
  FFF01DE7  03                nop
  FFF01DE8  03                nop
  FFF01DE9  03                nop
  FFF01DEA  03                nop
  FFF01DEB  03                nop
  FFF01DEC  03                nop
  FFF01DED  03                nop
  FFF01DEE  03                nop
  FFF01DEF  03                nop
  FFF01DF0  03                nop
  FFF01DF1  7803              bset    #0, r3
  FFF01DF3  C323              mov.b   r3, [r2]
  FFF01DF5  03                nop
  FFF01DF6  03                nop
  FFF01DF7  03                nop
  FFF01DF8  03                nop
  FFF01DF9  5845              movu.b  [r4], r5
  FFF01DFB  7C25              btst    #2, r5
  FFF01DFD  7E51              rolc    r1
  FFF01DFF  7A03              bclr    #0, r3
  FFF01E01  C323              mov.b   r3, [r2]
  FFF01E03  03                nop
  FFF01E04  03                nop
  FFF01E05  03                nop
  FFF01E06  03                nop
  FFF01E07  03                nop
  FFF01E08  03                nop
  FFF01E09  03                nop
  FFF01E0A  03                nop
  FFF01E0B  03                nop
  FFF01E0C  03                nop
  FFF01E0D  7803              bset    #0, r3
  FFF01E0F  C323              mov.b   r3, [r2]
  FFF01E11  03                nop
  FFF01E12  03                nop
  FFF01E13  03                nop
  FFF01E14  03                nop
  FFF01E15  5845              movu.b  [r4], r5
  FFF01E17  7C25              btst    #2, r5
  FFF01E19  7E51              rolc    r1
  FFF01E1B  7A03              bclr    #0, r3
  FFF01E1D  C323              mov.b   r3, [r2]
  FFF01E1F  03                nop
  FFF01E20  03                nop
  FFF01E21  03                nop
  FFF01E22  03                nop
  FFF01E23  03                nop
  FFF01E24  03                nop
  FFF01E25  03                nop
  FFF01E26  03                nop
  FFF01E27  03                nop
  FFF01E28  03                nop
  FFF01E29  7803              bset    #0, r3
  FFF01E2B  C323              mov.b   r3, [r2]
  FFF01E2D  03                nop
  FFF01E2E  03                nop
  FFF01E2F  03                nop
  FFF01E30  03                nop
  FFF01E31  5845              movu.b  [r4], r5
  FFF01E33  7C25              btst    #2, r5
  FFF01E35  7E51              rolc    r1
  FFF01E37  7A03              bclr    #0, r3
  FFF01E39  C323              mov.b   r3, [r2]
  FFF01E3B  03                nop
  FFF01E3C  03                nop
  FFF01E3D  03                nop
  FFF01E3E  03                nop
  FFF01E3F  03                nop
  FFF01E40  03                nop
  FFF01E41  03                nop
  FFF01E42  03                nop
  FFF01E43  03                nop
  FFF01E44  03                nop
  FFF01E45  7803              bset    #0, r3
  FFF01E47  C323              mov.b   r3, [r2]
  FFF01E49  03                nop
  FFF01E4A  03                nop
  FFF01E4B  03                nop
  FFF01E4C  03                nop
  FFF01E4D  5845              movu.b  [r4], r5
  FFF01E4F  7C25              btst    #2, r5
  FFF01E51  7E51              rolc    r1
  FFF01E53  7A03              bclr    #0, r3
  FFF01E55  C323              mov.b   r3, [r2]
  FFF01E57  03                nop
  FFF01E58  03                nop
  FFF01E59  03                nop
  FFF01E5A  03                nop
  FFF01E5B  03                nop
  FFF01E5C  03                nop
  FFF01E5D  03                nop
  FFF01E5E  03                nop
  FFF01E5F  03                nop
  FFF01E60  03                nop
  FFF01E61  7803              bset    #0, r3
  FFF01E63  C323              mov.b   r3, [r2]
  FFF01E65  03                nop
  FFF01E66  03                nop
  FFF01E67  03                nop
  FFF01E68  03                nop
  FFF01E69  5845              movu.b  [r4], r5
  FFF01E6B  7C25              btst    #2, r5
  FFF01E6D  7E51              rolc    r1
  FFF01E6F  7A03              bclr    #0, r3
  FFF01E71  C323              mov.b   r3, [r2]
  FFF01E73  03                nop
  FFF01E74  03                nop
  FFF01E75  03                nop
  FFF01E76  03                nop
  FFF01E77  03                nop
  FFF01E78  03                nop
  FFF01E79  03                nop
  FFF01E7A  03                nop
  FFF01E7B  03                nop
  FFF01E7C  03                nop
  FFF01E7D  7803              bset    #0, r3
  FFF01E7F  C323              mov.b   r3, [r2]
  FFF01E81  03                nop
  FFF01E82  03                nop
  FFF01E83  03                nop
  FFF01E84  03                nop
  FFF01E85  5845              movu.b  [r4], r5
  FFF01E87  7C25              btst    #2, r5
  FFF01E89  7E51              rolc    r1
  FFF01E8B  7A03              bclr    #0, r3
  FFF01E8D  C323              mov.b   r3, [r2]
  FFF01E8F  03                nop
  FFF01E90  03                nop
  FFF01E91  03                nop
  FFF01E92  03                nop
  FFF01E93  03                nop
  FFF01E94  03                nop
  FFF01E95  03                nop
  FFF01E96  03                nop
  FFF01E97  03                nop
  FFF01E98  03                nop
  FFF01E99  7803              bset    #0, r3
  FFF01E9B  C323              mov.b   r3, [r2]
  FFF01E9D  03                nop
  FFF01E9E  03                nop
  FFF01E9F  03                nop
  FFF01EA0  03                nop
  FFF01EA1  5845              movu.b  [r4], r5
  FFF01EA3  7C25              btst    #2, r5
  FFF01EA5  7E51              rolc    r1
  FFF01EA7  7A03              bclr    #0, r3
  FFF01EA9  C323              mov.b   r3, [r2]
  FFF01EAB  03                nop
  FFF01EAC  03                nop
  FFF01EAD  03                nop
  FFF01EAE  03                nop
  FFF01EAF  03                nop
  FFF01EB0  03                nop
  FFF01EB1  03                nop
  FFF01EB2  03                nop
  FFF01EB3  03                nop
  FFF01EB4  03                nop
  FFF01EB5  7803              bset    #0, r3
  FFF01EB7  C323              mov.b   r3, [r2]
  FFF01EB9  03                nop
  FFF01EBA  03                nop
  FFF01EBB  03                nop
  FFF01EBC  03                nop
  FFF01EBD  5845              movu.b  [r4], r5
  FFF01EBF  7C25              btst    #2, r5
  FFF01EC1  7E51              rolc    r1
  FFF01EC3  7A03              bclr    #0, r3
  FFF01EC5  C323              mov.b   r3, [r2]
  FFF01EC7  03                nop
  FFF01EC8  03                nop
  FFF01EC9  03                nop
  FFF01ECA  03                nop
  FFF01ECB  03                nop
  FFF01ECC  03                nop
  FFF01ECD  03                nop
  FFF01ECE  03                nop
  FFF01ECF  03                nop
  FFF01ED0  03                nop
  FFF01ED1  7803              bset    #0, r3
  FFF01ED3  C323              mov.b   r3, [r2]
  FFF01ED5  03                nop
  FFF01ED6  03                nop
  FFF01ED7  03                nop
  FFF01ED8  03                nop
  FFF01ED9  5845              movu.b  [r4], r5
  FFF01EDB  7C25              btst    #2, r5
  FFF01EDD  7E51              rolc    r1
  FFF01EDF  7A03              bclr    #0, r3
  FFF01EE1  C323              mov.b   r3, [r2]
  FFF01EE3  03                nop
  FFF01EE4  03                nop
  FFF01EE5  03                nop
  FFF01EE6  03                nop
  FFF01EE7  03                nop
  FFF01EE8  03                nop
  FFF01EE9  03                nop
  FFF01EEA  03                nop
  FFF01EEB  03                nop
  FFF01EEC  03                nop
  FFF01EED  7803              bset    #0, r3
  FFF01EEF  C323              mov.b   r3, [r2]
  FFF01EF1  03                nop
  FFF01EF2  03                nop
  FFF01EF3  03                nop
  FFF01EF4  03                nop
  FFF01EF5  5845              movu.b  [r4], r5
  FFF01EF7  7C25              btst    #2, r5
  FFF01EF9  7E51              rolc    r1
  FFF01EFB  7A03              bclr    #0, r3
  FFF01EFD  C323              mov.b   r3, [r2]
  FFF01EFF  03                nop
  FFF01F00  03                nop
  FFF01F01  03                nop
  FFF01F02  03                nop
  FFF01F03  03                nop
  FFF01F04  03                nop
  FFF01F05  03                nop
  FFF01F06  03                nop
  FFF01F07  03                nop
  FFF01F08  03                nop
  FFF01F09  7803              bset    #0, r3
  FFF01F0B  C323              mov.b   r3, [r2]
  FFF01F0D  03                nop
  FFF01F0E  03                nop
  FFF01F0F  03                nop
  FFF01F10  03                nop
  FFF01F11  5845              movu.b  [r4], r5
  FFF01F13  7C25              btst    #2, r5
  FFF01F15  7E51              rolc    r1
  FFF01F17  7A03              bclr    #0, r3
  FFF01F19  C323              mov.b   r3, [r2]
  FFF01F1B  03                nop
  FFF01F1C  03                nop
  FFF01F1D  03                nop
  FFF01F1E  03                nop
  FFF01F1F  03                nop
  FFF01F20  03                nop
  FFF01F21  03                nop
  FFF01F22  03                nop
  FFF01F23  03                nop
  FFF01F24  03                nop
  FFF01F25  7803              bset    #0, r3
  FFF01F27  C323              mov.b   r3, [r2]
  FFF01F29  03                nop
  FFF01F2A  03                nop
  FFF01F2B  03                nop
  FFF01F2C  03                nop
  FFF01F2D  5845              movu.b  [r4], r5
  FFF01F2F  7C25              btst    #2, r5
  FFF01F31  7E51              rolc    r1
  FFF01F33  7A03              bclr    #0, r3
  FFF01F35  C323              mov.b   r3, [r2]
  FFF01F37  03                nop
  FFF01F38  03                nop
  FFF01F39  03                nop
  FFF01F3A  03                nop
  FFF01F3B  03                nop
  FFF01F3C  03                nop
  FFF01F3D  03                nop
  FFF01F3E  03                nop
  FFF01F3F  03                nop
  FFF01F40  03                nop
  FFF01F41  7803              bset    #0, r3
  FFF01F43  C323              mov.b   r3, [r2]
  FFF01F45  03                nop
  FFF01F46  03                nop
  FFF01F47  03                nop
  FFF01F48  03                nop
  FFF01F49  5845              movu.b  [r4], r5
  FFF01F4B  7C25              btst    #2, r5
  FFF01F4D  7E51              rolc    r1
  FFF01F4F  7A03              bclr    #0, r3
  FFF01F51  C323              mov.b   r3, [r2]
  FFF01F53  03                nop
  FFF01F54  03                nop
  FFF01F55  03                nop
  FFF01F56  03                nop
  FFF01F57  03                nop
  FFF01F58  03                nop
  FFF01F59  03                nop
  FFF01F5A  03                nop
  FFF01F5B  03                nop
  FFF01F5C  03                nop
  FFF01F5D  7803              bset    #0, r3
  FFF01F5F  C323              mov.b   r3, [r2]
  FFF01F61  03                nop
  FFF01F62  03                nop
  FFF01F63  03                nop
  FFF01F64  03                nop
  FFF01F65  5845              movu.b  [r4], r5
  FFF01F67  7C25              btst    #2, r5
  FFF01F69  7E51              rolc    r1
  FFF01F6B  6F25              popm    r2-r5
  FFF01F6D  02                rts
