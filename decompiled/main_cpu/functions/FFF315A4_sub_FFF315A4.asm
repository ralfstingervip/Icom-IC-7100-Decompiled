; ============================================================================
; Function: sub_FFF315A4
; Address:  0xFFF315A4 - 0xFFF316AD (size=265 bytes, chunks=1)
; Callees (14):
;   -> 0xFFF2E6B7 (sub_FFF2E6B7) [Code_Near_Call]
;   -> 0xFFF54E36 (sub_FFF54E36) [Code_Near_Call]
;   -> 0xFFF49950 (sub_FFF49950) [Code_Near_Call]
;   -> 0xFFF49930 (sub_FFF49930) [Code_Near_Call]
;   -> 0xFFF488FE (sub_FFF488FE) [Code_Near_Call]
;   -> 0xFFF54DF9 (sub_FFF54DF9) [Code_Near_Call]
;   -> 0xFFF54E12 (sub_FFF54E12) [Code_Near_Call]
;   -> 0xFFF48752 (sub_FFF48752) [Code_Near_Call]
;   -> 0xFFF1AD00 (sub_FFF1AD00) [Code_Near_Call]
;   -> 0xFFF28053 (sub_FFF28053) [Code_Near_Call]
;   -> 0xFFF2FE66 (sub_FFF2FE66) [Code_Near_Call]
;   -> 0xFFF2F9C5 (sub_FFF2F9C5) [Code_Near_Call]
;   -> 0xFFF2FA3C (sub_FFF2FA3C) [Code_Near_Call]
;   -> 0xFFF2501F (sub_FFF2501F) [Code_Near_Call]
; ============================================================================

sub_FFF315A4:
  ; XREF IN: 0xFFF81A54(Data_Offset)
  FFF315A4  6E6D              pushm   r6-r13
  FFF315A6  60C0              sub     #0Ch, sp
  FFF315A8  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF315AE  B94D              movu.w  0Ah[r4], r5
  FFF315B0  FBC202B30000      mov.l   #byte_B302, r12  ; XREF OUT: 0x0000B302:byte_B302
  FFF315B6  7152DB            add     #-25h, r5, r2
  FFF315B9  EFC1              mov.l   r12, r1
  FFF315BB  5F22              movu.w  r2, r2
  FFF315BD  39FAD0            bsr.w   sub_FFF2E6B7  ; XREF OUT: 0xFFF2E6B7:sub_FFF2E6B7
  FFF315C0  FB4227DD0000      mov.l   #byte_DD27, r4  ; XREF OUT: 0x0000DD27:byte_DD27
  FFF315C6  5845              movu.b  [r4], r5
  FFF315C8  6115              cmp     #1, r5
  FFF315CA  2162              bne.b   loc_FFF3162C  ; XREF OUT: 0xFFF3162C:loc_FFF3162C
  FFF315CC  056A3802          bsr.a   sub_FFF54E36  ; XREF OUT: 0xFFF54E36:sub_FFF54E36
  FFF315D0  EF16              mov.l   r1, r6
  FFF315D2  057E8301          bsr.a   sub_FFF49950  ; XREF OUT: 0xFFF49950:sub_FFF49950
  FFF315D6  EF1D              mov.l   r1, r13
  FFF315D8  05588301          bsr.a   sub_FFF49930  ; XREF OUT: 0xFFF49930:sub_FFF49930
  FFF315DC  8201              mov.b   r1, 0Ch+var_4[sp]
  FFF315DE  661A              mov.l   #1, r10
  FFF315E0  610D              cmp     #0, r13
  FFF315E2  17                beq.s   loc_FFF315E9  ; XREF OUT: 0xFFF315E9:loc_FFF315E9
  FFF315E3  051B7301          bsr.a   sub_FFF488FE  ; XREF OUT: 0xFFF488FE:sub_FFF488FE
  FFF315E7  EF1A              mov.l   r1, r10
loc_FFF315E9:
  ; XREF IN: 0xFFF315E2(Code_Near_Jump)
  FFF315E9  EF01              mov.l   sp, r1
  FFF315EB  EF62              mov.l   r6, r2
  FFF315ED  050C3802          bsr.a   sub_FFF54DF9  ; XREF OUT: 0xFFF54DF9:sub_FFF54DF9
  FFF315F1  710104            add     #0Ch+var_8, sp, r1
  FFF315F4  EF62              mov.l   r6, r2
  FFF315F6  051C3802          bsr.a   sub_FFF54E12  ; XREF OUT: 0xFFF54E12:sub_FFF54E12
  FFF315FA  FB62FA370000      mov.l   #byte_37FA, r6  ; XREF OUT: 0x000037FA:byte_37FA
  FFF31600  754924            mov.l   #24h, r9 ; '$'
  FFF31603  6608              mov.l   #0, r8
  FFF31605  71C702            add     #2, r12, r7
  FFF31608  71CB05            add     #5, r12, r11
loc_FFF3160B:
  ; XREF IN: 0xFFF31625(Code_Near_Jump)
  FFF3160B  B8E2              movu.w  4[r6], r2
  FFF3160D  FF21B8            add     r11, r8, r1
  FFF31610  39A7D0            bsr.w   sub_FFF2E6B7  ; XREF OUT: 0xFFF2E6B7:sub_FFF2E6B7
  FFF31613  C5670101          mov.b   1[r6], 1[r7]
  FFF31617  C5670302          mov.b   3[r6], 2[r7]
  FFF3161B  C067              mov.b   [r6], [r7]
  FFF3161D  6258              add     #5, r8
  FFF3161F  6257              add     #5, r7
  FFF31621  6266              add     #6, r6
  FFF31623  6019              sub     #1, r9
  FFF31625  21E6              bne.b   loc_FFF3160B  ; XREF OUT: 0xFFF3160B:loc_FFF3160B
  FFF31627  610D              cmp     #0, r13
  FFF31629  10                beq.s   loc_FFF31631  ; XREF OUT: 0xFFF31631:loc_FFF31631
  FFF3162A  2E12              bra.b   loc_FFF3163C  ; XREF OUT: 0xFFF3163C:loc_FFF3163C
loc_FFF3162C:
  ; XREF IN: 0xFFF315CA(Code_Near_Jump)
  FFF3162C  661A              mov.l   #1, r10
  FFF3162E  3C0800            mov.b   #0, 0Ch+var_4[sp]
loc_FFF31631:
  ; XREF IN: 0xFFF31629(Code_Near_Jump)
  FFF31631  FB3297C8F9FF      mov.l   #off_FFF9C897, r3  ; XREF OUT: 0xFFF9C897:off_FFF9C897
  FFF31637  E030              mov.l   [r3], 0Ch+var_C[sp]
  FFF31639  E43001            mov.l   [r3], 0Ch+var_8[sp]
loc_FFF3163C:
  ; XREF IN: 0xFFF3162A(Code_Near_Jump)
  FFF3163C  FB62FFFFFF7F      mov.l   #7FFFFFFFh, r6
  FFF31642  613A              cmp     #3, r10
  FFF31644  1F                bne.s   loc_FFF3164B  ; XREF OUT: 0xFFF3164B:loc_FFF3164B
  FFF31645  050D7101          bsr.a   sub_FFF48752  ; XREF OUT: 0xFFF48752:sub_FFF48752
  FFF31649  EF16              mov.l   r1, r6
loc_FFF3164B:
  ; XREF IN: 0xFFF31644(Code_Near_Jump)
  FFF3164B  72C7B600          add     #0B6h, r12, r7
  FFF3164F  710208            add     #0Ch+var_4, sp, r2
  FFF31652  EF71              mov.l   r7, r1
  FFF31654  6613              mov.l   #1, r3
  FFF31656  05AA96FE          bsr.a   sub_FFF1AD00  ; XREF OUT: 0xFFF1AD00:sub_FFF1AD00
  FFF3165A  59C5B6            movu.b  0B6h[r12], r5
  FFF3165D  755530            cmp     #30h, r5 ; '0'
  FFF31660  19                bne.s   loc_FFF31669  ; XREF OUT: 0xFFF31669:loc_FFF31669
  FFF31661  C5CCB7B6          mov.b   0B7h[r12], 0B6h[r12]
  FFF31665  F9C4B720          mov.b   #20h, 0B7h[r12] ; ' '
loc_FFF31669:
  ; XREF IN: 0xFFF31660(Code_Near_Jump)
  FFF31669  EF71              mov.l   r7, r1
  FFF3166B  66F4              mov.l   #0Fh, r4
  FFF3166D  754330            mov.l   #30h, r3 ; '0'
  FFF31670  6622              mov.l   #2, r2
  FFF31672  05E169FF          bsr.a   sub_FFF28053  ; XREF OUT: 0xFFF28053:sub_FFF28053
  FFF31676  EF62              mov.l   r6, r2
  FFF31678  FB624DC30000      mov.l   #byte_C34D, r6  ; XREF OUT: 0x0000C34D:byte_C34D
  FFF3167E  B06B              movu.b  1[r6], r3
  FFF31680  72C1B800          add     #0B8h, r12, r1
  FFF31684  6614              mov.l   #1, r4
  FFF31686  39E0E7            bsr.w   sub_FFF2FE66  ; XREF OUT: 0xFFF2FE66:sub_FFF2FE66
  FFF31689  5863              movu.b  [r6], r3
  FFF3168B  EF02              mov.l   sp, r2
  FFF3168D  72C1C000          add     #0C0h, r12, r1
  FFF31691  3934E3            bsr.w   sub_FFF2F9C5  ; XREF OUT: 0xFFF2F9C5:sub_FFF2F9C5
  FFF31694  5863              movu.b  [r6], r3
  FFF31696  710204            add     #0Ch+var_8, sp, r2
  FFF31699  72C1CA00          add     #0CAh, r12, r1
  FFF3169D  399FE3            bsr.w   sub_FFF2FA3C  ; XREF OUT: 0xFFF2FA3C:sub_FFF2FA3C
  FFF316A0  72C2D500          add     #0D5h, r12, r2
  FFF316A4  6601              mov.l   #0, r1
  FFF316A6  057939FF          bsr.a   sub_FFF2501F  ; XREF OUT: 0xFFF2501F:sub_FFF2501F
  FFF316AA  3F6D0B            rtsd    #2Ch, r6-r13
