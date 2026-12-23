; ============================================================================
; Function: sub_FFF60D5A
; Address:  0xFFF60D5A - 0xFFF60D62 (size=343 bytes, chunks=2)
; Callees (12):
;   -> 0xFFF7A588 (sub_FFF7A588) [Code_Near_Call]
;   -> 0xFFF7A535 (sub_FFF7A535) [Code_Near_Call]
;   -> 0xFFF78068 (sub_FFF78068) [Code_Near_Call]
;   -> 0xFFF76D76 (sub_FFF76D76) [Code_Near_Call]
;   -> 0xFFF773E7 (sub_FFF773E7) [Code_Near_Call]
;   -> 0xFFF77628 (sub_FFF77628) [Code_Near_Call]
;   -> 0xFFF76E97 (sub_FFF76E97) [Code_Near_Call]
;   -> 0xFFF78782 (sub_FFF78782) [Code_Near_Call]
;   -> 0xFFF78326 (sub_FFF78326) [Code_Near_Call]
;   -> 0xFFF7A54B (sub_FFF7A54B) [Code_Near_Call]
;   -> 0xFFF77EE7 (sub_FFF77EE7) [Code_Near_Call]
;   -> 0xFFF7741B (sub_FFF7741B) [Code_Near_Call]
; ============================================================================

; --- Chunk 0xFFF60D5A..0xFFF60D62 ---
sub_FFF60D5A:
  ; XREF IN: 0xFFF876D8(Data_Offset)
  FFF60D5A  A902              mov.l   arg_C[sp], r2
  FFF60D5C  A889              mov.l   arg_8[sp], r1
  FFF60D5E  049B7F01          bra.a   loc_FFF78CF9  ; XREF OUT: 0xFFF78CF9:loc_FFF78CF9
; --- Chunk 0xFFF78CF9..0xFFF78E48 ---
loc_FFF78CF9:
  ; XREF IN: 0xFFF60D5E(Code_Near_Jump)
  FFF78CF9  6E68              pushm   r6-r8
  FFF78CFB  7100A0            add     #-60h, sp, sp
  FFF78CFE  FB52EC2B0000      mov.l   #byte_2BEC, r5  ; XREF OUT: 0x00002BEC:byte_2BEC
  FFF78D04  EC58              mov.l   [r5], r8
  FFF78D06  6605              mov.l   #0, r5
  FFF78D08  EF27              mov.l   r2, r7
  FFF78D0A  EF14              mov.l   r1, r4
  FFF78D0C  E301              mov.l   r1, 6Ch+var_6C[sp]
  FFF78D0E  A40D              mov.l   r5, 6Ch+var_28[sp]
  FFF78D10  A38D              mov.l   r5, 6Ch+var_30[sp]
  FFF78D12  6101              cmp     #0, r1
  FFF78D14  1E                bne.s   loc_FFF78D1A  ; XREF OUT: 0xFFF78D1A:loc_FFF78D1A
  FFF78D15  3C0400            mov.b   #0, 6Ch+var_68[sp]
  FFF78D18  2E14              bra.b   loc_FFF78D2C  ; XREF OUT: 0xFFF78D2C:loc_FFF78D2C
loc_FFF78D1A:
  ; XREF IN: 0xFFF78D14(Code_Near_Jump)
  FFF78D1A  710104            add     #6Ch+var_68, sp, r1
  FFF78D1D  754337            mov.l   #37h, r3 ; '7'
  FFF78D20  EF42              mov.l   r4, r2
  FFF78D22  05661800          bsr.a   sub_FFF7A588  ; XREF OUT: 0xFFF7A588:sub_FFF7A588
  FFF78D26  711600            add     #0, r1, r6
  FFF78D29  3B0F01            bne.w   loc_FFF78E38  ; XREF OUT: 0xFFF78E38:loc_FFF78E38
loc_FFF78D2C:
  ; XREF IN: 0xFFF78D18(Code_Near_Jump)
  FFF78D2C  710404            add     #6Ch+var_68, sp, r4
  FFF78D2F  E304              mov.l   r4, 6Ch+var_6C[sp]
  FFF78D31  EC81              mov.l   [r8], r1
  FFF78D33  05021800          bsr.a   sub_FFF7A535  ; XREF OUT: 0xFFF7A535:sub_FFF7A535
  FFF78D37  6601              mov.l   #0, r1
  FFF78D39  392FF3            bsr.w   sub_FFF78068  ; XREF OUT: 0xFFF78068:sub_FFF78068
  FFF78D3C  EC04              mov.l   6Ch+var_6C[sp], r4
  FFF78D3E  71033C            add     #6Ch+var_30, sp, r3
  FFF78D41  5845              movu.b  [r4], r5
  FFF78D43  6105              cmp     #0, r5
  FFF78D45  214D              bne.b   loc_FFF78D92  ; XREF OUT: 0xFFF78D92:loc_FFF78D92
  FFF78D47  EF31              mov.l   r3, r1
  FFF78D49  392DE0            bsr.w   sub_FFF76D76  ; XREF OUT: 0xFFF76D76:sub_FFF76D76
  FFF78D4C  711600            add     #0, r1, r6
  FFF78D4F  3B9E00            bne.w   loc_FFF78DED  ; XREF OUT: 0xFFF78DED:loc_FFF78DED
  FFF78D52  AB8C              mov.l   6Ch+var_30[sp], r4
  FFF78D54  A945              mov.l   10h[r4], r5
  FFF78D56  7505FF            cmp     #-1, r5
  FFF78D59  18                bne.s   loc_FFF78D61  ; XREF OUT: 0xFFF78D61:loc_FFF78D61
  FFF78D5A  3E4400            mov.l   #0, 10h[r4]
  FFF78D5D  AB8C              mov.l   6Ch+var_30[sp], r4
  FFF78D5F  A945              mov.l   10h[r4], r5
loc_FFF78D61:
  ; XREF IN: 0xFFF78D59(Code_Near_Jump)
  FFF78D61  6105              cmp     #0, r5
  FFF78D63  2027              beq.b   loc_FFF78D8A  ; XREF OUT: 0xFFF78D8A:loc_FFF78D8A
  FFF78D65  A485              mov.l   r5, 6Ch+var_24[sp]
  FFF78D67  AB5C              mov.l   34h[r5], r4
  FFF78D69  A40C              mov.l   r4, 6Ch+var_28[sp]
  FFF78D6B  A8C5              mov.l   8[r4], r5
  FFF78D6D  6215              add     #1, r5
  FFF78D6F  A0C5              mov.l   r5, 8[r4]
  FFF78D71  AC81              mov.l   6Ch+var_24[sp], r1
  FFF78D73  3974E6            bsr.w   sub_FFF773E7  ; XREF OUT: 0xFFF773E7:sub_FFF773E7
  FFF78D76  AC81              mov.l   6Ch+var_24[sp], r1
  FFF78D78  6622              mov.l   #2, r2
  FFF78D7A  39AEE8            bsr.w   sub_FFF77628  ; XREF OUT: 0xFFF77628:sub_FFF77628
  FFF78D7D  AC0C              mov.l   6Ch+var_28[sp], r4
  FFF78D7F  A8C5              mov.l   8[r4], r5
  FFF78D81  6015              sub     #1, r5
  FFF78D83  A0C5              mov.l   r5, 8[r4]
  FFF78D85  AB8D              mov.l   6Ch+var_30[sp], r5
  FFF78D87  3E5400            mov.l   #0, 10h[r5]
loc_FFF78D8A:
  ; XREF IN: 0xFFF78D63(Code_Near_Jump)
  FFF78D8A  AB89              mov.l   6Ch+var_30[sp], r1
  FFF78D8C  390BE1            bsr.w   sub_FFF76E97  ; XREF OUT: 0xFFF76E97:sub_FFF76E97
  FFF78D8F  38AE00            bra.w   loc_FFF78E3D  ; XREF OUT: 0xFFF78E3D:loc_FFF78E3D
loc_FFF78D92:
  ; XREF IN: 0xFFF78D45(Code_Near_Jump)
  FFF78D92  710540            add     #6Ch+var_2C, sp, r5
  FFF78D95  7EA5              push.l  r5
  FFF78D97  710448            add     #70h+var_28, sp, r4
  FFF78D9A  710104            add     #70h+var_6C, sp, r1
  FFF78D9D  6602              mov.l   #0, r2
  FFF78D9F  39E3F9            bsr.w   sub_FFF78782  ; XREF OUT: 0xFFF78782:sub_FFF78782
  FFF78DA2  6240              add     #4, sp
  FFF78DA4  711600            add     #0, r1, r6
  FFF78DA7  2146              bne.b   loc_FFF78DED  ; XREF OUT: 0xFFF78DED:loc_FFF78DED
  FFF78DA9  AC0C              mov.l   6Ch+var_28[sp], r4
  FFF78DAB  A8C5              mov.l   8[r4], r5
  FFF78DAD  6215              add     #1, r5
  FFF78DAF  A0C5              mov.l   r5, 8[r4]
  FFF78DB1  7EA7              push.l  r7
  FFF78DB3  71054C            add     #70h+var_24, sp, r5
  FFF78DB6  7EA5              push.l  r5
  FFF78DB8  710554            add     #74h+var_20, sp, r5
  FFF78DBB  7EA5              push.l  r5
  FFF78DBD  AC8A              mov.l   78h+var_2C[sp], r2
  FFF78DBF  71030C            add     #78h+var_6C, sp, r3
  FFF78DC2  710150            add     #78h+var_28, sp, r1
  FFF78DC5  6604              mov.l   #0, r4
  FFF78DC7  395FF5            bsr.w   sub_FFF78326  ; XREF OUT: 0xFFF78326:sub_FFF78326
  FFF78DCA  62C0              add     #0Ch, sp
  FFF78DCC  711600            add     #0, r1, r6
  FFF78DCF  211E              bne.b   loc_FFF78DED  ; XREF OUT: 0xFFF78DED:loc_FFF78DED
  FFF78DD1  AC81              mov.l   6Ch+var_24[sp], r1
  FFF78DD3  5815              movu.b  [r1], r5
  FFF78DD5  6125              cmp     #2, r5
  FFF78DD7  17                beq.s   loc_FFF78DDE  ; XREF OUT: 0xFFF78DDE:loc_FFF78DDE
  FFF78DD8  FB6AEDB9          mov.l   #-4613h, r6
  FFF78DDC  2E0C              bra.b   loc_FFF78DE8  ; XREF OUT: 0xFFF78DE8:loc_FFF78DE8
loc_FFF78DDE:
  ; XREF IN: 0xFFF78DD7(Code_Near_Jump)
  FFF78DDE  A81D              mov.l   4[r1], r5
  FFF78DE0  7C65              btst    #6, r5
  FFF78DE2  2126              bne.b   loc_FFF78E08  ; XREF OUT: 0xFFF78E08:loc_FFF78E08
  FFF78DE4  FB6AF9B9          mov.l   #-4607h, r6
loc_FFF78DE8:
  ; XREF IN: 0xFFF78DDC(Code_Near_Jump)
  FFF78DE8  6622              mov.l   #2, r2
  FFF78DEA  393EE8            bsr.w   sub_FFF77628  ; XREF OUT: 0xFFF77628:sub_FFF77628
loc_FFF78DED:
  ; XREF IN: 0xFFF78D4F(Code_Near_Jump), 0xFFF78DA7(Code_Near_Jump), 0xFFF78DCF(Code_Near_Jump)
  FFF78DED  AB89              mov.l   6Ch+var_30[sp], r1
  FFF78DEF  6101              cmp     #0, r1
  FFF78DF1  14                beq.s   loc_FFF78DF5  ; XREF OUT: 0xFFF78DF5:loc_FFF78DF5
  FFF78DF2  39A5E0            bsr.w   sub_FFF76E97  ; XREF OUT: 0xFFF76E97:sub_FFF76E97
loc_FFF78DF5:
  ; XREF IN: 0xFFF78DF1(Code_Near_Jump)
  FFF78DF5  AC0C              mov.l   6Ch+var_28[sp], r4
  FFF78DF7  6104              cmp     #0, r4
  FFF78DF9  17                beq.s   loc_FFF78E00  ; XREF OUT: 0xFFF78E00:loc_FFF78E00
  FFF78DFA  A8C5              mov.l   8[r4], r5
  FFF78DFC  6015              sub     #1, r5
  FFF78DFE  A0C5              mov.l   r5, 8[r4]
loc_FFF78E00:
  ; XREF IN: 0xFFF78DF9(Code_Near_Jump)
  FFF78E00  EC81              mov.l   [r8], r1
  FFF78E02  05491700          bsr.a   sub_FFF7A54B  ; XREF OUT: 0xFFF7A54B:sub_FFF7A54B
  FFF78E06  2E32              bra.b   loc_FFF78E38  ; XREF OUT: 0xFFF78E38:loc_FFF78E38
loc_FFF78E08:
  ; XREF IN: 0xFFF78DE2(Code_Near_Jump)
  FFF78E08  39DFF0            bsr.w   sub_FFF77EE7  ; XREF OUT: 0xFFF77EE7:sub_FFF77EE7
  FFF78E0B  AC81              mov.l   6Ch+var_24[sp], r1
  FFF78E0D  390EE6            bsr.w   sub_FFF7741B  ; XREF OUT: 0xFFF7741B:sub_FFF7741B
  FFF78E10  AB8D              mov.l   6Ch+var_30[sp], r5
  FFF78E12  A951              mov.l   10h[r5], r1
  FFF78E14  6101              cmp     #0, r1
  FFF78E16  2013              beq.b   loc_FFF78E29  ; XREF OUT: 0xFFF78E29:loc_FFF78E29
  FFF78E18  7501FF            cmp     #-1, r1
  FFF78E1B  200E              beq.b   loc_FFF78E29  ; XREF OUT: 0xFFF78E29:loc_FFF78E29
  FFF78E1D  39CAE5            bsr.w   sub_FFF773E7  ; XREF OUT: 0xFFF773E7:sub_FFF773E7
  FFF78E20  AB8D              mov.l   6Ch+var_30[sp], r5
  FFF78E22  6622              mov.l   #2, r2
  FFF78E24  A951              mov.l   10h[r5], r1
  FFF78E26  3902E8            bsr.w   sub_FFF77628  ; XREF OUT: 0xFFF77628:sub_FFF77628
loc_FFF78E29:
  ; XREF IN: 0xFFF78E16(Code_Near_Jump), 0xFFF78E1B(Code_Near_Jump)
  FFF78E29  AB8D              mov.l   6Ch+var_30[sp], r5
  FFF78E2B  E5051204          mov.l   6Ch+var_24[sp], 10h[r5]
  FFF78E2F  AC0C              mov.l   6Ch+var_28[sp], r4
  FFF78E31  A8C5              mov.l   8[r4], r5
  FFF78E33  6015              sub     #1, r5
  FFF78E35  A0C5              mov.l   r5, 8[r4]
  FFF78E37  0E                bra.s   loc_FFF78E3D  ; XREF OUT: 0xFFF78E3D:loc_FFF78E3D
loc_FFF78E38:
  ; XREF IN: 0xFFF78D29(Code_Near_Jump), 0xFFF78E06(Code_Near_Jump)
  FFF78E38  EF61              mov.l   r6, r1
  FFF78E3A  3F681B            rtsd    #6Ch, r6-r8 ; 'l'
loc_FFF78E3D:
  ; XREF IN: 0xFFF78D8F(Code_Near_Jump), 0xFFF78E37(Code_Near_Jump)
  FFF78E3D  EC81              mov.l   [r8], r1
  FFF78E3F  050C1700          bsr.a   sub_FFF7A54B  ; XREF OUT: 0xFFF7A54B:sub_FFF7A54B
  FFF78E43  6601              mov.l   #0, r1
  FFF78E45  3F681B            rtsd    #6Ch, r6-r8 ; 'l'
