; ============================================================================
; Function: sub_FFF48D34
; Address:  0xFFF48D34 - 0xFFF48E07 (size=211 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF491DC (sub_FFF46DA1) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF480C4 (sub_FFF480C4) [Code_Near_Call]
;   -> 0xFFF48A3E (sub_FFF48A3E) [Code_Near_Call]
;   -> 0xFFF48C65 (sub_FFF48C65) [Code_Near_Call]
; ============================================================================

sub_FFF48D34:
  ; XREF IN: 0xFFF491DC(Code_Near_Call)
  FFF48D34  6E67              pushm   r6-r7
  FFF48D36  7100E0            add     #-20h, sp, sp
  FFF48D39  5B22              movu.b  r2, r2
  FFF48D3B  EF17              mov.l   r1, r7
  FFF48D3D  3987F3            bsr.w   sub_FFF480C4  ; XREF OUT: 0xFFF480C4:sub_FFF480C4
  FFF48D40  6616              mov.l   #1, r6
  FFF48D42  6111              cmp     #1, r1
  FFF48D44  3ABE00            beq.w   loc_FFF48E02  ; XREF OUT: 0xFFF48E02:loc_FFF48E02
  FFF48D47  EF01              mov.l   sp, r1
  FFF48D49  754318            mov.l   #18h, r3
  FFF48D4C  6602              mov.l   #0, r2
  FFF48D4E  7F88              sstr.b
  FFF48D50  6040              sub     #4, sp
  FFF48D52  6614              mov.l   #1, r4
  FFF48D54  F80409            mov.b   #9, 24h+var_24[sp]
  FFF48D57  71011C            add     #24h+var_8, sp, r1
  FFF48D5A  EF43              mov.l   r4, r3
  FFF48D5C  EF72              mov.l   r7, r2
  FFF48D5E  39E0FC            bsr.w   sub_FFF48A3E  ; XREF OUT: 0xFFF48A3E:sub_FFF48A3E
  FFF48D61  6240              add     #4, sp
  FFF48D63  6101              cmp     #0, r1
  FFF48D65  3B9D00            bne.w   loc_FFF48E02  ; XREF OUT: 0xFFF48E02:loc_FFF48E02
  FFF48D68  6040              sub     #4, sp
  FFF48D6A  F80409            mov.b   #9, 24h+var_24[sp]
  FFF48D6D  710120            add     #24h+var_4, sp, r1
  FFF48D70  6614              mov.l   #1, r4
  FFF48D72  6623              mov.l   #2, r3
  FFF48D74  EF72              mov.l   r7, r2
  FFF48D76  39C8FC            bsr.w   sub_FFF48A3E  ; XREF OUT: 0xFFF48A3E:sub_FFF48A3E
  FFF48D79  6240              add     #4, sp
  FFF48D7B  6101              cmp     #0, r1
  FFF48D7D  3B8500            bne.w   loc_FFF48E02  ; XREF OUT: 0xFFF48E02:loc_FFF48E02
  FFF48D80  B604              movu.b  20h+var_8[sp], r4
  FFF48D82  45041C            cmp     20h+var_4[sp], r4
  FFF48D85  297D              blt.b   loc_FFF48E02  ; XREF OUT: 0xFFF48E02:loc_FFF48E02
  FFF48D87  EF01              mov.l   sp, r1
  FFF48D89  EF72              mov.l   r7, r2
  FFF48D8B  39DAFE            bsr.w   sub_FFF48C65  ; XREF OUT: 0xFFF48C65:sub_FFF48C65
  FFF48D8E  B707              movu.b  20h+var_4[sp], r7
  FFF48D90  6117              cmp     #1, r7
  FFF48D92  211A              bne.b   loc_FFF48DAC  ; XREF OUT: 0xFFF48DAC:loc_FFF48DAC
  FFF48D94  FB12D4380000      mov.l   #byte_38D4, r1  ; XREF OUT: 0x000038D4:byte_38D4
  FFF48D9A  7543D8            mov.l   #-28h, r3
  FFF48D9D  6602              mov.l   #0, r2
  FFF48D9F  7F88              sstr.b
  FFF48DA1  FB420EE20000      mov.l   #byte_E20E, r4  ; XREF OUT: 0x0000E20E:byte_E20E
  FFF48DA7  F84400            mov.b   #0, [r4]
  FFF48DAA  B707              movu.b  20h+var_4[sp], r7
loc_FFF48DAC:
  ; XREF IN: 0xFFF48D92(Code_Near_Jump)
  FFF48DAC  FDC275            shll    #2, r7, r5
  FFF48DAF  6045              sub     #4, r5
  FFF48DB1  FB62D4380000      mov.l   #byte_38D4, r6  ; XREF OUT: 0x000038D4:byte_38D4
  FFF48DB7  6365              mul     #6, r5
  FFF48DB9  4B56              add     r5, r6
  FFF48DBB  EF02              mov.l   sp, r2
  FFF48DBD  EF61              mov.l   r6, r1
  FFF48DBF  6663              mov.l   #6, r3
  FFF48DC1  7F8F              smovf
  FFF48DC3  710206            add     #20h+var_1A, sp, r2
  FFF48DC6  716106            add     #6, r6, r1
  FFF48DC9  6663              mov.l   #6, r3
  FFF48DCB  7F8F              smovf
  FFF48DCD  71020C            add     #20h+var_14, sp, r2
  FFF48DD0  71610C            add     #0Ch, r6, r1
  FFF48DD3  6663              mov.l   #6, r3
  FFF48DD5  7F8F              smovf
  FFF48DD7  710212            add     #20h+var_E, sp, r2
  FFF48DDA  716112            add     #12h, r6, r1
  FFF48DDD  6663              mov.l   #6, r3
  FFF48DDF  7F8F              smovf
  FFF48DE1  450718            cmp     20h+var_8[sp], r7
  FFF48DE4  2113              bne.b   loc_FFF48DF7  ; XREF OUT: 0xFFF48DF7:loc_FFF48DF7
  FFF48DE6  FB420EE20000      mov.l   #byte_E20E, r4  ; XREF OUT: 0x0000E20E:byte_E20E
  FFF48DEC  FB52A5E10000      mov.l   #byte_E1A5, r5  ; XREF OUT: 0x0000E1A5:byte_E1A5
  FFF48DF2  F84401            mov.b   #1, [r4]
  FFF48DF5  F057              bset    #7, [r5].b
loc_FFF48DF7:
  ; XREF IN: 0xFFF48DE4(Code_Near_Jump)
  FFF48DF7  FB42D5E90000      mov.l   #byte_E9D5, r4  ; XREF OUT: 0x0000E9D5:byte_E9D5
  FFF48DFD  F84478            mov.b   #78h, [r4] ; 'x'
  FFF48E00  6606              mov.l   #0, r6
loc_FFF48E02:
  ; XREF IN: 0xFFF48D44(Code_Near_Jump), 0xFFF48D65(Code_Near_Jump), 0xFFF48D7D(Code_Near_Jump), 0xFFF48D85(Code_Near_Jump)
  FFF48E02  EF61              mov.l   r6, r1
  FFF48E04  3F670A            rtsd    #28h, r6-r7
