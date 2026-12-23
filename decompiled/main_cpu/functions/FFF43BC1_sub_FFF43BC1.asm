; ============================================================================
; Function: sub_FFF43BC1
; Address:  0xFFF43BC1 - 0xFFF43BC7 (size=417 bytes, chunks=2)
; Callers (1):
;   <- 0xFFF4EB4C (sub_FFF4EB2B) [Code_Near_Call]
; Callees (7):
;   -> 0xFFF43BC7 (sub_FFF43BC7) [Code_Near_Call]
;   -> 0xFFF4DE55 (sub_FFF4DE55) [Code_Near_Call]
;   -> 0xFFF7B5FB (sub_FFF7B5FB) [Code_Near_Call]
;   -> 0xFFF44FD2 (sub_FFF44FD2) [Code_Near_Call]
;   -> 0xFFF44FFF (sub_FFF44FFF) [Code_Near_Call]
;   -> 0xFFF4502C (sub_FFF4502C) [Code_Near_Call]
;   -> 0xFFF45059 (sub_FFF45059) [Code_Near_Call]
; ============================================================================

; --- Chunk 0xFFF43BC1..0xFFF43BC7 ---
sub_FFF43BC1:
  ; XREF IN: 0xFFF4EB4C(Code_Near_Call)
  FFF43BC1  390600            bsr.w   sub_FFF43BC7  ; XREF OUT: 0xFFF43BC7:sub_FFF43BC7
  FFF43BC4  388B00            bra.w   loc_FFF43C4F  ; XREF OUT: 0xFFF43C4F:loc_FFF43C4F
; --- Chunk 0xFFF43C4F..0xFFF43DEA ---
loc_FFF43C4F:
  ; XREF IN: 0xFFF43BC4(Code_Near_Jump)
  FFF43C4F  6E6A              pushm   r6-r10
  FFF43C51  7100E8            add     #-18h, sp, sp
  FFF43C54  6607              mov.l   #0, r7
  FFF43C56  05FFA100          bsr.a   sub_FFF4DE55  ; XREF OUT: 0xFFF4DE55:sub_FFF4DE55
  FFF43C5A  EF76              mov.l   r7, r6
  FFF43C5C  6101              cmp     #0, r1
  FFF43C5E  2124              bne.b   loc_FFF43C82  ; XREF OUT: 0xFFF43C82:loc_FFF43C82
  FFF43C60  EF01              mov.l   sp, r1
  FFF43C62  FB22A5CCF9FF      mov.l   #unk_FFF9CCA5, r2  ; XREF OUT: 0xFFF9CCA5:unk_FFF9CCA5
  FFF43C68  6683              mov.l   #8, r3
  FFF43C6A  7F8F              smovf
  FFF43C6C  710108            add     #2Ch+var_24, sp, r1
  FFF43C6F  FB22A5CCF9FF      mov.l   #unk_FFF9CCA5, r2  ; XREF OUT: 0xFFF9CCA5:unk_FFF9CCA5
  FFF43C75  6683              mov.l   #8, r3
  FFF43C77  7F8F              smovf
  FFF43C79  FBA27FDB0000      mov.l   #byte_DB7F, r10  ; XREF OUT: 0x0000DB7F:byte_DB7F
  FFF43C7F  38CF00            bra.w   loc_FFF43D4E  ; XREF OUT: 0xFFF43D4E:loc_FFF43D4E
loc_FFF43C82:
  ; XREF IN: 0xFFF43C5E(Code_Near_Jump)
  FFF43C82  FB527FDB0000      mov.l   #byte_DB7F, r5  ; XREF OUT: 0x0000DB7F:byte_DB7F
  FFF43C88  EF5A              mov.l   r5, r10
  FFF43C8A  F456              btst    #6, [r5].b
  FFF43C8C  3BA900            bne.w   loc_FFF43D35  ; XREF OUT: 0xFFF43D35:loc_FFF43D35
  FFF43C8F  FB9286DB0000      mov.l   #byte_DB86, r9  ; XREF OUT: 0x0000DB86:byte_DB86
  FFF43C95  FB22A5CCF9FF      mov.l   #unk_FFF9CCA5, r2  ; XREF OUT: 0xFFF9CCA5:unk_FFF9CCA5
  FFF43C9B  EF91              mov.l   r9, r1
  FFF43C9D  6683              mov.l   #8, r3
  FFF43C9F  055C7903          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF43CA3  6101              cmp     #0, r1
  FFF43CA5  2015              beq.b   loc_FFF43CBA  ; XREF OUT: 0xFFF43CBA:loc_FFF43CBA
  FFF43CA7  FB2291CCF9FF      mov.l   #unk_FFF9CC91, r2  ; XREF OUT: 0xFFF9CC91:unk_FFF9CC91
  FFF43CAD  EF91              mov.l   r9, r1
  FFF43CAF  6683              mov.l   #8, r3
  FFF43CB1  054A7903          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF43CB5  6101              cmp     #0, r1
  FFF43CB7  13                beq.s   loc_FFF43CBA  ; XREF OUT: 0xFFF43CBA:loc_FFF43CBA
  FFF43CB8  6617              mov.l   #1, r7
loc_FFF43CBA:
  ; XREF IN: 0xFFF43CA5(Code_Near_Jump), 0xFFF43CB7(Code_Near_Jump)
  FFF43CBA  FB828EDB0000      mov.l   #byte_DB8E, r8  ; XREF OUT: 0x0000DB8E:byte_DB8E
  FFF43CC0  FB22A5CCF9FF      mov.l   #unk_FFF9CCA5, r2  ; XREF OUT: 0xFFF9CCA5:unk_FFF9CCA5
  FFF43CC6  EF81              mov.l   r8, r1
  FFF43CC8  6683              mov.l   #8, r3
  FFF43CCA  05317903          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF43CCE  6101              cmp     #0, r1
  FFF43CD0  2015              beq.b   loc_FFF43CE5  ; XREF OUT: 0xFFF43CE5:loc_FFF43CE5
  FFF43CD2  FB2291CCF9FF      mov.l   #unk_FFF9CC91, r2  ; XREF OUT: 0xFFF9CC91:unk_FFF9CC91
  FFF43CD8  EF81              mov.l   r8, r1
  FFF43CDA  6683              mov.l   #8, r3
  FFF43CDC  051F7903          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF43CE0  6101              cmp     #0, r1
  FFF43CE2  13                beq.s   loc_FFF43CE5  ; XREF OUT: 0xFFF43CE5:loc_FFF43CE5
  FFF43CE3  6616              mov.l   #1, r6
loc_FFF43CE5:
  ; XREF IN: 0xFFF43CD0(Code_Near_Jump), 0xFFF43CE2(Code_Near_Jump)
  FFF43CE5  4B76              add     r7, r6
  FFF43CE7  5B65              movu.b  r6, r5
  FFF43CE9  6125              cmp     #2, r5
  FFF43CEB  202D              beq.b   loc_FFF43D18  ; XREF OUT: 0xFFF43D18:loc_FFF43D18
  FFF43CED  6105              cmp     #0, r5
  FFF43CEF  2029              beq.b   loc_FFF43D18  ; XREF OUT: 0xFFF43D18:loc_FFF43D18
  FFF43CF1  710108            add     #2Ch+var_24, sp, r1
  FFF43CF4  6107              cmp     #0, r7
  FFF43CF6  2012              beq.b   loc_FFF43D08  ; XREF OUT: 0xFFF43D08:loc_FFF43D08
  FFF43CF8  EF92              mov.l   r9, r2
  FFF43CFA  6683              mov.l   #8, r3
  FFF43CFC  7F8F              smovf
  FFF43CFE  EF01              mov.l   sp, r1
  FFF43D00  EF92              mov.l   r9, r2
  FFF43D02  6683              mov.l   #8, r3
  FFF43D04  7F8F              smovf
  FFF43D06  2E23              bra.b   loc_FFF43D29  ; XREF OUT: 0xFFF43D29:loc_FFF43D29
loc_FFF43D08:
  ; XREF IN: 0xFFF43CF6(Code_Near_Jump)
  FFF43D08  EF82              mov.l   r8, r2
  FFF43D0A  6683              mov.l   #8, r3
  FFF43D0C  7F8F              smovf
  FFF43D0E  EF01              mov.l   sp, r1
  FFF43D10  EF82              mov.l   r8, r2
  FFF43D12  6683              mov.l   #8, r3
  FFF43D14  7F8F              smovf
  FFF43D16  2E13              bra.b   loc_FFF43D29  ; XREF OUT: 0xFFF43D29:loc_FFF43D29
loc_FFF43D18:
  ; XREF IN: 0xFFF43CEB(Code_Near_Jump), 0xFFF43CEF(Code_Near_Jump)
  FFF43D18  710108            add     #2Ch+var_24, sp, r1
  FFF43D1B  EF82              mov.l   r8, r2
  FFF43D1D  6683              mov.l   #8, r3
  FFF43D1F  7F8F              smovf
  FFF43D21  EF01              mov.l   sp, r1
  FFF43D23  EF92              mov.l   r9, r2
  FFF43D25  6683              mov.l   #8, r3
  FFF43D27  7F8F              smovf
loc_FFF43D29:
  ; XREF IN: 0xFFF43D06(Code_Near_Jump), 0xFFF43D16(Code_Near_Jump)
  FFF43D29  B38D              movu.b  2Ch+var_1D[sp], r5
  FFF43D2B  755547            cmp     #47h, r5 ; 'G'
  FFF43D2E  2120              bne.b   loc_FFF43D4E  ; XREF OUT: 0xFFF43D4E:loc_FFF43D4E
  FFF43D30  3C0F20            mov.b   #20h, 2Ch+var_1D[sp] ; ' '
  FFF43D33  2E1B              bra.b   loc_FFF43D4E  ; XREF OUT: 0xFFF43D4E:loc_FFF43D4E
loc_FFF43D35:
  ; XREF IN: 0xFFF43C8C(Code_Near_Jump)
  FFF43D35  710108            add     #2Ch+var_24, sp, r1
  FFF43D38  FB22AEDB0000      mov.l   #byte_DBAE, r2  ; XREF OUT: 0x0000DBAE:byte_DBAE
  FFF43D3E  6683              mov.l   #8, r3
  FFF43D40  7F8F              smovf
  FFF43D42  EF01              mov.l   sp, r1
  FFF43D44  FB22A6DB0000      mov.l   #byte_DBA6, r2  ; XREF OUT: 0x0000DBA6:byte_DBA6
  FFF43D4A  6683              mov.l   #8, r3
  FFF43D4C  7F8F              smovf
loc_FFF43D4E:
  ; XREF IN: 0xFFF43C7F(Code_Near_Jump), 0xFFF43D2E(Code_Near_Jump), 0xFFF43D33(Code_Near_Jump)
  FFF43D4E  F4A6              btst    #6, [r10].b
  FFF43D50  2146              bne.b   loc_FFF43D96  ; XREF OUT: 0xFFF43D96:loc_FFF43D96
  FFF43D52  FB6296DB0000      mov.l   #byte_DB96, r6  ; XREF OUT: 0x0000DB96:byte_DB96
  FFF43D58  FB2289CCF9FF      mov.l   #unk_FFF9CC89, r2  ; XREF OUT: 0xFFF9CC89:unk_FFF9CC89
  FFF43D5E  EF61              mov.l   r6, r1
  FFF43D60  6683              mov.l   #8, r3
  FFF43D62  05997803          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF43D66  6101              cmp     #0, r1
  FFF43D68  201F              beq.b   loc_FFF43D87  ; XREF OUT: 0xFFF43D87:loc_FFF43D87
  FFF43D6A  FB2291CCF9FF      mov.l   #unk_FFF9CC91, r2  ; XREF OUT: 0xFFF9CC91:unk_FFF9CC91
  FFF43D70  EF61              mov.l   r6, r1
  FFF43D72  6683              mov.l   #8, r3
  FFF43D74  05877803          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF43D78  6101              cmp     #0, r1
  FFF43D7A  200D              beq.b   loc_FFF43D87  ; XREF OUT: 0xFFF43D87:loc_FFF43D87
  FFF43D7C  710110            add     #2Ch+var_1C, sp, r1
  FFF43D7F  EF62              mov.l   r6, r2
  FFF43D81  6683              mov.l   #8, r3
  FFF43D83  7F8F              smovf
  FFF43D85  2E1E              bra.b   loc_FFF43DA3  ; XREF OUT: 0xFFF43DA3:loc_FFF43DA3
loc_FFF43D87:
  ; XREF IN: 0xFFF43D68(Code_Near_Jump), 0xFFF43D7A(Code_Near_Jump)
  FFF43D87  710110            add     #2Ch+var_1C, sp, r1
  FFF43D8A  FB2289CCF9FF      mov.l   #unk_FFF9CC89, r2  ; XREF OUT: 0xFFF9CC89:unk_FFF9CC89
  FFF43D90  6683              mov.l   #8, r3
  FFF43D92  7F8F              smovf
  FFF43D94  2E0F              bra.b   loc_FFF43DA3  ; XREF OUT: 0xFFF43DA3:loc_FFF43DA3
loc_FFF43D96:
  ; XREF IN: 0xFFF43D50(Code_Near_Jump)
  FFF43D96  710110            add     #2Ch+var_1C, sp, r1
  FFF43D99  FB229EDB0000      mov.l   #byte_DB9E, r2  ; XREF OUT: 0x0000DB9E:byte_DB9E
  FFF43D9F  6683              mov.l   #8, r3
  FFF43DA1  7F8F              smovf
loc_FFF43DA3:
  ; XREF IN: 0xFFF43D85(Code_Near_Jump), 0xFFF43D94(Code_Near_Jump)
  FFF43DA3  FB128C160100      mov.l   #byte_1168C, r1  ; XREF OUT: 0x0001168C:byte_1168C
  FFF43DA9  710210            add     #2Ch+var_1C, sp, r2
  FFF43DAC  6683              mov.l   #8, r3
  FFF43DAE  7F8F              smovf
  FFF43DB0  FB1294160100      mov.l   #byte_11694, r1  ; XREF OUT: 0x00011694:byte_11694
  FFF43DB6  710208            add     #2Ch+var_24, sp, r2
  FFF43DB9  6683              mov.l   #8, r3
  FFF43DBB  7F8F              smovf
  FFF43DBD  FB129C160100      mov.l   #byte_1169C, r1  ; XREF OUT: 0x0001169C:byte_1169C
  FFF43DC3  EF02              mov.l   sp, r2
  FFF43DC5  6683              mov.l   #8, r3
  FFF43DC7  7F8F              smovf
  FFF43DC9  EF01              mov.l   sp, r1
  FFF43DCB  05071200          bsr.a   sub_FFF44FD2  ; XREF OUT: 0xFFF44FD2:sub_FFF44FD2
  FFF43DCF  710108            add     #2Ch+var_24, sp, r1
  FFF43DD2  052D1200          bsr.a   sub_FFF44FFF  ; XREF OUT: 0xFFF44FFF:sub_FFF44FFF
  FFF43DD6  710110            add     #2Ch+var_1C, sp, r1
  FFF43DD9  05531200          bsr.a   sub_FFF4502C  ; XREF OUT: 0xFFF4502C:sub_FFF4502C
  FFF43DDD  FB1272DB0000      mov.l   #byte_DB72, r1  ; XREF OUT: 0x0000DB72:byte_DB72
  FFF43DE3  05761200          bsr.a   sub_FFF45059  ; XREF OUT: 0xFFF45059:sub_FFF45059
  FFF43DE7  3F6A0B            rtsd    #2Ch, r6-r10 ; ','
