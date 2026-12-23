; ============================================================================
; Function: sub_FFF47C26
; Address:  0xFFF47C26 - 0xFFF47E18 (size=498 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF47B84 (sub_FFF47B13) [Code_Near_Call]
; Callees (14):
;   -> 0xFFF7B5FB (sub_FFF7B5FB) [Code_Near_Call]
;   -> 0xFFF47F2A (sub_FFF47F2A) [Code_Near_Call]
;   -> 0xFFF4AA7D (sub_FFF4AA7D) [Code_Near_Call]
;   -> 0xFFF35CF7 (sub_FFF35CF7) [Code_Near_Call]
;   -> 0xFFF48B30 (sub_FFF48B30) [Code_Near_Call]
;   -> 0xFFF47EA3 (sub_FFF47EA3) [Code_Near_Call]
;   -> 0xFFF4A938 (sub_FFF4A938) [Code_Near_Call]
;   -> 0xFFF4A921 (sub_FFF4A921) [Code_Near_Call]
;   -> 0xFFF47E18 (sub_FFF47E18) [Code_Near_Call]
;   -> 0xFFF4A6F7 (sub_FFF4A6F7) [Code_Near_Call]
;   -> 0xFFF4A7D6 (sub_FFF4A7D6) [Code_Near_Call]
;   -> 0xFFF4AB39 (sub_FFF4AB39) [Code_Near_Call]
;   -> 0xFFF35D14 (sub_FFF35D14) [Code_Near_Call]
;   -> 0xFFF47FB5 (sub_FFF47FB5) [Code_Near_Call]
; Strings referenced (1):
;   0xFFF9CCD7: 'GLL,GGA,RMC,GSA,VTG,ZDA,GSV,          '
; ============================================================================

sub_FFF47C26:
  ; XREF IN: 0xFFF47B84(Code_Near_Call)
  FFF47C26  6E68              pushm   r6-r8
  FFF47C28  6040              sub     #4, sp
  FFF47C2A  FB62A5E10000      mov.l   #byte_E1A5, r6  ; XREF OUT: 0x0000E1A5:byte_E1A5
  FFF47C30  F06C              bclr    #4, [r6].b
  FFF47C32  FB724EE20000      mov.l   #byte_E24E, r7  ; XREF OUT: 0x0000E24E:byte_E24E
  FFF47C38  717803            add     #3, r7, r8
  FFF47C3B  FB22D7CCF9FF      mov.l   #aGllGgaRmcGsaVt, r2; "GLL,GGA,RMC,GSA,VTG,ZDA,GSV,          "  ; XREF OUT: 0xFFF9CCD7:aGllGgaRmcGsaVt
  FFF47C41  EF81              mov.l   r8, r1
  FFF47C43  6643              mov.l   #4, r3
  FFF47C45  05B63903          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF47C49  6101              cmp     #0, r1
  FFF47C4B  2154              bne.b   loc_FFF47C9F  ; XREF OUT: 0xFFF47C9F:loc_FFF47C9F
  FFF47C4D  F064              bset    #4, [r6].b
  FFF47C4F  FB524DE20000      mov.l   #byte_E24D, r5  ; XREF OUT: 0x0000E24D:byte_E24D
  FFF47C55  5852              movu.b  [r5], r2
  FFF47C57  6604              mov.l   #0, r4
  FFF47C59  FB3214DD0000      mov.l   #byte_DD14, r3  ; XREF OUT: 0x0000DD14:byte_DD14
  FFF47C5F  EF71              mov.l   r7, r1
  FFF47C61  39C902            bsr.w   sub_FFF47F2A  ; XREF OUT: 0xFFF47F2A:sub_FFF47F2A
  FFF47C64  6101              cmp     #0, r1
  FFF47C66  3BAF01            bne.w   loc_FFF47E15  ; XREF OUT: 0xFFF47E15:loc_FFF47E15
  FFF47C69  EF72              mov.l   r7, r2
  FFF47C6B  FB129C0B0000      mov.l   #byte_B9C, r1  ; XREF OUT: 0x00000B9C:byte_B9C
  FFF47C71  6653              mov.l   #5, r3
  FFF47C73  390A2E            bsr.w   sub_FFF4AA7D  ; XREF OUT: 0xFFF4AA7D:sub_FFF4AA7D
  FFF47C76  FB529B0B0000      mov.l   #byte_B9B, r5  ; XREF OUT: 0x00000B9B:byte_B9B
  FFF47C7C  F854FF            mov.b   #-1, [r5]
  FFF47C7F  0578E0FE          bsr.a   sub_FFF35CF7  ; XREF OUT: 0xFFF35CF7:sub_FFF35CF7
  FFF47C83  EF73              mov.l   r7, r3
  FFF47C85  FB12510B0000      mov.l   #byte_B51, r1  ; XREF OUT: 0x00000B51:byte_B51
  FFF47C8B  6614              mov.l   #1, r4
  FFF47C8D  6642              mov.l   #4, r2
  FFF47C8F  39A10E            bsr.w   sub_FFF48B30  ; XREF OUT: 0xFFF48B30:sub_FFF48B30
  FFF47C92  EF73              mov.l   r7, r3
  FFF47C94  FB125A0B0000      mov.l   #byte_B5A, r1  ; XREF OUT: 0x00000B5A:byte_B5A
  FFF47C9A  6634              mov.l   #3, r4
  FFF47C9C  388200            bra.w   loc_FFF47D1E  ; XREF OUT: 0xFFF47D1E:loc_FFF47D1E
loc_FFF47C9F:
  ; XREF IN: 0xFFF47C4B(Code_Near_Jump)
  FFF47C9F  FB22DBCCF9FF      mov.l   #(aGllGgaRmcGsaVt+4), r2; "GGA,RMC,GSA,VTG,ZDA,GSV,          "  ; XREF OUT: 0xFFF9CCDB
  FFF47CA5  EF81              mov.l   r8, r1
  FFF47CA7  6643              mov.l   #4, r3
  FFF47CA9  05523903          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF47CAD  6101              cmp     #0, r1
  FFF47CAF  2174              bne.b   loc_FFF47D23  ; XREF OUT: 0xFFF47D23:loc_FFF47D23
  FFF47CB1  F064              bset    #4, [r6].b
  FFF47CB3  FB524DE20000      mov.l   #byte_E24D, r5  ; XREF OUT: 0x0000E24D:byte_E24D
  FFF47CB9  5852              movu.b  [r5], r2
  FFF47CBB  6604              mov.l   #0, r4
  FFF47CBD  FB3214DD0000      mov.l   #byte_DD14, r3  ; XREF OUT: 0x0000DD14:byte_DD14
  FFF47CC3  EF71              mov.l   r7, r1
  FFF47CC5  39DE01            bsr.w   sub_FFF47EA3  ; XREF OUT: 0xFFF47EA3:sub_FFF47EA3
  FFF47CC8  6101              cmp     #0, r1
  FFF47CCA  3B4B01            bne.w   loc_FFF47E15  ; XREF OUT: 0xFFF47E15:loc_FFF47E15
  FFF47CCD  EF72              mov.l   r7, r2
  FFF47CCF  EF01              mov.l   sp, r1
  FFF47CD1  6693              mov.l   #9, r3
  FFF47CD3  39652C            bsr.w   sub_FFF4A938  ; XREF OUT: 0xFFF4A938:sub_FFF4A938
  FFF47CD6  EC01              mov.l   4+var_4[sp], r1
  FFF47CD8  7401FFFFFF7F      cmp     #7FFFFFFFh, r1
  FFF47CDE  200D              beq.b   loc_FFF47CEB  ; XREF OUT: 0xFFF47CEB:loc_FFF47CEB
  FFF47CE0  39412C            bsr.w   sub_FFF4A921  ; XREF OUT: 0xFFF4A921:sub_FFF4A921
  FFF47CE3  FB52480B0000      mov.l   #byte_B48, r5  ; XREF OUT: 0x00000B48:byte_B48
  FFF47CE9  A259              mov.l   r1, 24h[r5]
loc_FFF47CEB:
  ; XREF IN: 0xFFF47CDE(Code_Near_Jump)
  FFF47CEB  EF72              mov.l   r7, r2
  FFF47CED  FB129C0B0000      mov.l   #byte_B9C, r1  ; XREF OUT: 0x00000B9C:byte_B9C
  FFF47CF3  6613              mov.l   #1, r3
  FFF47CF5  39882D            bsr.w   sub_FFF4AA7D  ; XREF OUT: 0xFFF4AA7D:sub_FFF4AA7D
  FFF47CF8  FB529B0B0000      mov.l   #byte_B9B, r5  ; XREF OUT: 0x00000B9B:byte_B9B
  FFF47CFE  F854FF            mov.b   #-1, [r5]
  FFF47D01  05F6DFFE          bsr.a   sub_FFF35CF7  ; XREF OUT: 0xFFF35CF7:sub_FFF35CF7
  FFF47D05  EF73              mov.l   r7, r3
  FFF47D07  FB12510B0000      mov.l   #byte_B51, r1  ; XREF OUT: 0x00000B51:byte_B51
  FFF47D0D  6624              mov.l   #2, r4
  FFF47D0F  6642              mov.l   #4, r2
  FFF47D11  391F0E            bsr.w   sub_FFF48B30  ; XREF OUT: 0xFFF48B30:sub_FFF48B30
  FFF47D14  EF73              mov.l   r7, r3
  FFF47D16  FB125A0B0000      mov.l   #byte_B5A, r1  ; XREF OUT: 0x00000B5A:byte_B5A
  FFF47D1C  6644              mov.l   #4, r4
loc_FFF47D1E:
  ; XREF IN: 0xFFF47C9C(Code_Near_Jump)
  FFF47D1E  6652              mov.l   #5, r2
  FFF47D20  388400            bra.w   loc_FFF47DA4  ; XREF OUT: 0xFFF47DA4:loc_FFF47DA4
loc_FFF47D23:
  ; XREF IN: 0xFFF47CAF(Code_Near_Jump)
  FFF47D23  FB22DFCCF9FF      mov.l   #(aGllGgaRmcGsaVt+8), r2; "RMC,GSA,VTG,ZDA,GSV,          "  ; XREF OUT: 0xFFF9CCDF
  FFF47D29  EF81              mov.l   r8, r1
  FFF47D2B  6643              mov.l   #4, r3
  FFF47D2D  05CE3803          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF47D31  6101              cmp     #0, r1
  FFF47D33  217B              bne.b   loc_FFF47DAE  ; XREF OUT: 0xFFF47DAE:loc_FFF47DAE
  FFF47D35  F064              bset    #4, [r6].b
  FFF47D37  FB524DE20000      mov.l   #byte_E24D, r5  ; XREF OUT: 0x0000E24D:byte_E24D
  FFF47D3D  5852              movu.b  [r5], r2
  FFF47D3F  6604              mov.l   #0, r4
  FFF47D41  FB3214DD0000      mov.l   #byte_DD14, r3  ; XREF OUT: 0x0000DD14:byte_DD14
  FFF47D47  EF71              mov.l   r7, r1
  FFF47D49  39CF00            bsr.w   sub_FFF47E18  ; XREF OUT: 0xFFF47E18:sub_FFF47E18
  FFF47D4C  6101              cmp     #0, r1
  FFF47D4E  3BC700            bne.w   loc_FFF47E15  ; XREF OUT: 0xFFF47E15:loc_FFF47E15
  FFF47D51  EF72              mov.l   r7, r2
  FFF47D53  FB126A0B0000      mov.l   #byte_B6A, r1  ; XREF OUT: 0x00000B6A:byte_B6A
  FFF47D59  6673              mov.l   #7, r3
  FFF47D5B  399C29            bsr.w   sub_FFF4A6F7  ; XREF OUT: 0xFFF4A6F7:sub_FFF4A6F7
  FFF47D5E  EF72              mov.l   r7, r2
  FFF47D60  FB12680B0000      mov.l   #byte_B68, r1  ; XREF OUT: 0x00000B68:byte_B68
  FFF47D66  6683              mov.l   #8, r3
  FFF47D68  396E2A            bsr.w   sub_FFF4A7D6  ; XREF OUT: 0xFFF4A7D6:sub_FFF4A7D6
  FFF47D6B  EF72              mov.l   r7, r2
  FFF47D6D  FB129C0B0000      mov.l   #byte_B9C, r1  ; XREF OUT: 0x00000B9C:byte_B9C
  FFF47D73  6613              mov.l   #1, r3
  FFF47D75  39082D            bsr.w   sub_FFF4AA7D  ; XREF OUT: 0xFFF4AA7D:sub_FFF4AA7D
  FFF47D78  EF72              mov.l   r7, r2
  FFF47D7A  FB129B0B0000      mov.l   #byte_B9B, r1  ; XREF OUT: 0x00000B9B:byte_B9B
  FFF47D80  6693              mov.l   #9, r3
  FFF47D82  39B72D            bsr.w   sub_FFF4AB39  ; XREF OUT: 0xFFF4AB39:sub_FFF4AB39
  FFF47D85  0572DFFE          bsr.a   sub_FFF35CF7  ; XREF OUT: 0xFFF35CF7:sub_FFF35CF7
  FFF47D89  EF73              mov.l   r7, r3
  FFF47D8B  FB12510B0000      mov.l   #byte_B51, r1  ; XREF OUT: 0x00000B51:byte_B51
  FFF47D91  6634              mov.l   #3, r4
  FFF47D93  6642              mov.l   #4, r2
  FFF47D95  399B0D            bsr.w   sub_FFF48B30  ; XREF OUT: 0xFFF48B30:sub_FFF48B30
  FFF47D98  6654              mov.l   #5, r4
  FFF47D9A  EF42              mov.l   r4, r2
  FFF47D9C  EF73              mov.l   r7, r3
  FFF47D9E  FB125A0B0000      mov.l   #byte_B5A, r1  ; XREF OUT: 0x00000B5A:byte_B5A
loc_FFF47DA4:
  ; XREF IN: 0xFFF47D20(Code_Near_Jump)
  FFF47DA4  398C0D            bsr.w   sub_FFF48B30  ; XREF OUT: 0xFFF48B30:sub_FFF48B30
  FFF47DA7  056DDFFE          bsr.a   sub_FFF35D14  ; XREF OUT: 0xFFF35D14:sub_FFF35D14
  FFF47DAB  3F6804            rtsd    #10h, r6-r8
loc_FFF47DAE:
  ; XREF IN: 0xFFF47D33(Code_Near_Jump)
  FFF47DAE  FB22E7CCF9FF      mov.l   #(aGllGgaRmcGsaVt+10h), r2; "VTG,ZDA,GSV,          "  ; XREF OUT: 0xFFF9CCE7
  FFF47DB4  EF81              mov.l   r8, r1
  FFF47DB6  6643              mov.l   #4, r3
  FFF47DB8  05433803          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF47DBC  6101              cmp     #0, r1
  FFF47DBE  2132              bne.b   loc_FFF47DF0  ; XREF OUT: 0xFFF47DF0:loc_FFF47DF0
  FFF47DC0  F064              bset    #4, [r6].b
  FFF47DC2  FB524DE20000      mov.l   #byte_E24D, r5  ; XREF OUT: 0x0000E24D:byte_E24D
  FFF47DC8  5852              movu.b  [r5], r2
  FFF47DCA  EF71              mov.l   r7, r1
  FFF47DCC  39E901            bsr.w   sub_FFF47FB5  ; XREF OUT: 0xFFF47FB5:sub_FFF47FB5
  FFF47DCF  6101              cmp     #0, r1
  FFF47DD1  2144              bne.b   loc_FFF47E15  ; XREF OUT: 0xFFF47E15:loc_FFF47E15
  FFF47DD3  EF72              mov.l   r7, r2
  FFF47DD5  FB126A0B0000      mov.l   #byte_B6A, r1  ; XREF OUT: 0x00000B6A:byte_B6A
  FFF47DDB  6653              mov.l   #5, r3
  FFF47DDD  391A29            bsr.w   sub_FFF4A6F7  ; XREF OUT: 0xFFF4A6F7:sub_FFF4A6F7
  FFF47DE0  EF72              mov.l   r7, r2
  FFF47DE2  FB12680B0000      mov.l   #byte_B68, r1  ; XREF OUT: 0x00000B68:byte_B68
  FFF47DE8  6613              mov.l   #1, r3
  FFF47DEA  39EC29            bsr.w   sub_FFF4A7D6  ; XREF OUT: 0xFFF4A7D6:sub_FFF4A7D6
  FFF47DED  3F6804            rtsd    #10h, r6-r8
loc_FFF47DF0:
  ; XREF IN: 0xFFF47DBE(Code_Near_Jump)
  FFF47DF0  FB22E3CCF9FF      mov.l   #(aGllGgaRmcGsaVt+0Ch), r2; "GSA,VTG,ZDA,GSV,          "  ; XREF OUT: 0xFFF9CCE3
  FFF47DF6  EF81              mov.l   r8, r1
  FFF47DF8  6643              mov.l   #4, r3
  FFF47DFA  05013803          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF47DFE  6101              cmp     #0, r1
  FFF47E00  2013              beq.b   loc_FFF47E13  ; XREF OUT: 0xFFF47E13:loc_FFF47E13
  FFF47E02  FB22EFCCF9FF      mov.l   #(aGllGgaRmcGsaVt+18h), r2; "GSV,          "  ; XREF OUT: 0xFFF9CCEF
  FFF47E08  EF81              mov.l   r8, r1
  FFF47E0A  6643              mov.l   #4, r3
  FFF47E0C  05EF3703          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF47E10  6101              cmp     #0, r1
  FFF47E12  1B                bne.s   loc_FFF47E15  ; XREF OUT: 0xFFF47E15:loc_FFF47E15
loc_FFF47E13:
  ; XREF IN: 0xFFF47E00(Code_Near_Jump)
  FFF47E13  F064              bset    #4, [r6].b
loc_FFF47E15:
  ; XREF IN: 0xFFF47C66(Code_Near_Jump), 0xFFF47CCA(Code_Near_Jump), 0xFFF47D4E(Code_Near_Jump), 0xFFF47DD1(Code_Near_Jump), 0xFFF47E12(Code_Near_Jump)
  FFF47E15  3F6804            rtsd    #10h, r6-r8
