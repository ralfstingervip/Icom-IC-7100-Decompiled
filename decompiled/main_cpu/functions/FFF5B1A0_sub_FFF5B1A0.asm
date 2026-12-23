; ============================================================================
; Function: sub_FFF5B1A0
; Address:  0xFFF5B1A0 - 0xFFF5B3F8 (size=600 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF5AFBA (sub_FFF5AFB2) [Code_Near_Call]
;   <- 0xFFF5AFE8 (sub_FFF5AFE0) [Code_Near_Call]
; Callees (14):
;   -> 0xFFF5B3F8 (sub_FFF5B3F8) [Code_Near_Call]
;   -> 0xFFF7BCA1 (sub_FFF7BCA1) [Code_Near_Call]
;   -> 0xFFF5B448 (sub_FFF5B448) [Code_Near_Call]
;   -> 0xFFF7B729 (sub_FFF7B729) [Code_Near_Call]
;   -> 0xFFF7B83B (sub_FFF7B83B) [Code_Near_Call]
;   -> 0xFFF5B46D (sub_FFF5B46D) [Code_Near_Call]
;   -> 0xFFF7BC64 (sub_FFF7BC64) [Code_Near_Call]
;   -> 0xFFF7BD59 (sub_FFF7BD59) [Code_Near_Call]
;   -> 0xFFF5B41C (sub_FFF5B41C) [Code_Near_Call]
;   -> 0xFFF7BB78 (sub_FFF7BB78) [Code_Near_Call]
;   -> 0xFFF54111 (sub_FFF54111) [Code_Near_Call]
;   -> 0xFFF7BCD1 (sub_FFF7BCD1) [Code_Near_Call]
;   -> 0xFFF7BBF0 (sub_FFF7BBF0) [Code_Near_Call]
;   -> 0xFFF7BB04 (sub_FFF7BB04) [Code_Near_Call]
; ============================================================================

sub_FFF5B1A0:
  ; XREF IN: 0xFFF5AFBA(Code_Near_Call), 0xFFF5AFE8(Code_Near_Call)
  FFF5B1A0  6E6C              pushm   r6-r12
  FFF5B1A2  7100E0            add     #-20h, sp, sp
  FFF5B1A5  EF4B              mov.l   r4, r11
  FFF5B1A7  EF3A              mov.l   r3, r10
  FFF5B1A9  EF29              mov.l   r2, r9
  FFF5B1AB  EF18              mov.l   r1, r8
  FFF5B1AD  590C40            movu.b  20h+arg_0[sp], r12
  FFF5B1B0  394802            bsr.w   sub_FFF5B3F8  ; XREF OUT: 0xFFF5B3F8:sub_FFF5B3F8
  FFF5B1B3  05EE0A02          bsr.a   sub_FFF7BCA1  ; XREF OUT: 0xFFF7BCA1:sub_FFF7BCA1
  FFF5B1B7  EF16              mov.l   r1, r6
  FFF5B1B9  718104            add     #4, r8, r1
  FFF5B1BC  EF27              mov.l   r2, r7
  FFF5B1BE  398A02            bsr.w   sub_FFF5B448  ; XREF OUT: 0xFFF5B448:sub_FFF5B448
  FFF5B1C1  05E00A02          bsr.a   sub_FFF7BCA1  ; XREF OUT: 0xFFF7BCA1:sub_FFF7BCA1
  FFF5B1C5  6603              mov.l   #0, r3
  FFF5B1C7  FB420088C340      mov.l   #40C38800h, r4
  FFF5B1CD  055C0502          bsr.a   sub_FFF7B729  ; XREF OUT: 0xFFF7B729:sub_FFF7B729
  FFF5B1D1  EF13              mov.l   r1, r3
  FFF5B1D3  EF24              mov.l   r2, r4
  FFF5B1D5  EF72              mov.l   r7, r2
  FFF5B1D7  EF61              mov.l   r6, r1
  FFF5B1D9  05620602          bsr.a   sub_FFF7B83B  ; XREF OUT: 0xFFF7B83B:sub_FFF7B83B
  FFF5B1DD  EF17              mov.l   r1, r7
  FFF5B1DF  598108            movu.b  8[r8], r1
  FFF5B1E2  EF26              mov.l   r2, r6
  FFF5B1E4  398902            bsr.w   sub_FFF5B46D  ; XREF OUT: 0xFFF5B46D:sub_FFF5B46D
  FFF5B1E7  057D0A02          bsr.a   sub_FFF7BC64  ; XREF OUT: 0xFFF7BC64:sub_FFF7BC64
  FFF5B1EB  EF13              mov.l   r1, r3
  FFF5B1ED  EF24              mov.l   r2, r4
  FFF5B1EF  EF62              mov.l   r6, r2
  FFF5B1F1  EF71              mov.l   r7, r1
  FFF5B1F3  05660B02          bsr.a   sub_FFF7BD59  ; XREF OUT: 0xFFF7BD59:sub_FFF7BD59
  FFF5B1F7  E302              mov.l   r2, 20h+var_20[sp]
  FFF5B1F9  A009              mov.l   r1, 20h+var_1C[sp]
  FFF5B1FB  EF91              mov.l   r9, r1
  FFF5B1FD  391F02            bsr.w   sub_FFF5B41C  ; XREF OUT: 0xFFF5B41C:sub_FFF5B41C
  FFF5B200  05A10A02          bsr.a   sub_FFF7BCA1  ; XREF OUT: 0xFFF7BCA1:sub_FFF7BCA1
  FFF5B204  EF17              mov.l   r1, r7
  FFF5B206  719105            add     #5, r9, r1
  FFF5B209  EF26              mov.l   r2, r6
  FFF5B20B  393D02            bsr.w   sub_FFF5B448  ; XREF OUT: 0xFFF5B448:sub_FFF5B448
  FFF5B20E  05930A02          bsr.a   sub_FFF7BCA1  ; XREF OUT: 0xFFF7BCA1:sub_FFF7BCA1
  FFF5B212  6603              mov.l   #0, r3
  FFF5B214  FB420088C340      mov.l   #40C38800h, r4
  FFF5B21A  050F0502          bsr.a   sub_FFF7B729  ; XREF OUT: 0xFFF7B729:sub_FFF7B729
  FFF5B21E  EF13              mov.l   r1, r3
  FFF5B220  EF24              mov.l   r2, r4
  FFF5B222  EF62              mov.l   r6, r2
  FFF5B224  EF71              mov.l   r7, r1
  FFF5B226  05150602          bsr.a   sub_FFF7B83B  ; XREF OUT: 0xFFF7B83B:sub_FFF7B83B
  FFF5B22A  EF16              mov.l   r1, r6
  FFF5B22C  599109            movu.b  9[r9], r1
  FFF5B22F  EF27              mov.l   r2, r7
  FFF5B231  393C02            bsr.w   sub_FFF5B46D  ; XREF OUT: 0xFFF5B46D:sub_FFF5B46D
  FFF5B234  05300A02          bsr.a   sub_FFF7BC64  ; XREF OUT: 0xFFF7BC64:sub_FFF7BC64
  FFF5B238  EF13              mov.l   r1, r3
  FFF5B23A  EF24              mov.l   r2, r4
  FFF5B23C  EF72              mov.l   r7, r2
  FFF5B23E  EF61              mov.l   r6, r1
  FFF5B240  05190B02          bsr.a   sub_FFF7BD59  ; XREF OUT: 0xFFF7BD59:sub_FFF7BD59
  FFF5B244  A082              mov.l   r2, 20h+var_18[sp]
  FFF5B246  A089              mov.l   r1, 20h+var_14[sp]
  FFF5B248  EFA1              mov.l   r10, r1
  FFF5B24A  39AE01            bsr.w   sub_FFF5B3F8  ; XREF OUT: 0xFFF5B3F8:sub_FFF5B3F8
  FFF5B24D  05540A02          bsr.a   sub_FFF7BCA1  ; XREF OUT: 0xFFF7BCA1:sub_FFF7BCA1
  FFF5B251  EF17              mov.l   r1, r7
  FFF5B253  71A104            add     #4, r10, r1
  FFF5B256  EF26              mov.l   r2, r6
  FFF5B258  39F001            bsr.w   sub_FFF5B448  ; XREF OUT: 0xFFF5B448:sub_FFF5B448
  FFF5B25B  05460A02          bsr.a   sub_FFF7BCA1  ; XREF OUT: 0xFFF7BCA1:sub_FFF7BCA1
  FFF5B25F  6603              mov.l   #0, r3
  FFF5B261  FB420088C340      mov.l   #40C38800h, r4
  FFF5B267  05C20402          bsr.a   sub_FFF7B729  ; XREF OUT: 0xFFF7B729:sub_FFF7B729
  FFF5B26B  EF13              mov.l   r1, r3
  FFF5B26D  EF24              mov.l   r2, r4
  FFF5B26F  EF62              mov.l   r6, r2
  FFF5B271  EF71              mov.l   r7, r1
  FFF5B273  05C80502          bsr.a   sub_FFF7B83B  ; XREF OUT: 0xFFF7B83B:sub_FFF7B83B
  FFF5B277  EF16              mov.l   r1, r6
  FFF5B279  59A108            movu.b  8[r10], r1
  FFF5B27C  EF27              mov.l   r2, r7
  FFF5B27E  39EF01            bsr.w   sub_FFF5B46D  ; XREF OUT: 0xFFF5B46D:sub_FFF5B46D
  FFF5B281  05E30902          bsr.a   sub_FFF7BC64  ; XREF OUT: 0xFFF7BC64:sub_FFF7BC64
  FFF5B285  EF13              mov.l   r1, r3
  FFF5B287  EF24              mov.l   r2, r4
  FFF5B289  EF72              mov.l   r7, r2
  FFF5B28B  EF61              mov.l   r6, r1
  FFF5B28D  05CC0A02          bsr.a   sub_FFF7BD59  ; XREF OUT: 0xFFF7BD59:sub_FFF7BD59
  FFF5B291  A102              mov.l   r2, 20h+var_10[sp]
  FFF5B293  A109              mov.l   r1, 20h+var_C[sp]
  FFF5B295  EFB1              mov.l   r11, r1
  FFF5B297  398501            bsr.w   sub_FFF5B41C  ; XREF OUT: 0xFFF5B41C:sub_FFF5B41C
  FFF5B29A  05070A02          bsr.a   sub_FFF7BCA1  ; XREF OUT: 0xFFF7BCA1:sub_FFF7BCA1
  FFF5B29E  EF17              mov.l   r1, r7
  FFF5B2A0  71B105            add     #5, r11, r1
  FFF5B2A3  EF26              mov.l   r2, r6
  FFF5B2A5  39A301            bsr.w   sub_FFF5B448  ; XREF OUT: 0xFFF5B448:sub_FFF5B448
  FFF5B2A8  05F90902          bsr.a   sub_FFF7BCA1  ; XREF OUT: 0xFFF7BCA1:sub_FFF7BCA1
  FFF5B2AC  6603              mov.l   #0, r3
  FFF5B2AE  FB420088C340      mov.l   #40C38800h, r4
  FFF5B2B4  05750402          bsr.a   sub_FFF7B729  ; XREF OUT: 0xFFF7B729:sub_FFF7B729
  FFF5B2B8  EF13              mov.l   r1, r3
  FFF5B2BA  EF24              mov.l   r2, r4
  FFF5B2BC  EF62              mov.l   r6, r2
  FFF5B2BE  EF71              mov.l   r7, r1
  FFF5B2C0  057B0502          bsr.a   sub_FFF7B83B  ; XREF OUT: 0xFFF7B83B:sub_FFF7B83B
  FFF5B2C4  EF16              mov.l   r1, r6
  FFF5B2C6  59B109            movu.b  9[r11], r1
  FFF5B2C9  EF27              mov.l   r2, r7
  FFF5B2CB  39A201            bsr.w   sub_FFF5B46D  ; XREF OUT: 0xFFF5B46D:sub_FFF5B46D
  FFF5B2CE  05960902          bsr.a   sub_FFF7BC64  ; XREF OUT: 0xFFF7BC64:sub_FFF7BC64
  FFF5B2D2  EF13              mov.l   r1, r3
  FFF5B2D4  EF24              mov.l   r2, r4
  FFF5B2D6  EF72              mov.l   r7, r2
  FFF5B2D8  EF61              mov.l   r6, r1
  FFF5B2DA  057F0A02          bsr.a   sub_FFF7BD59  ; XREF OUT: 0xFFF7BD59:sub_FFF7BD59
  FFF5B2DE  A182              mov.l   r2, 20h+var_8[sp]
  FFF5B2E0  A189              mov.l   r1, 20h+var_4[sp]
  FFF5B2E2  A882              mov.l   20h+var_18[sp], r2
  FFF5B2E4  A889              mov.l   20h+var_14[sp], r1
  FFF5B2E6  6603              mov.l   #0, r3
  FFF5B2E8  FB420018C5C0      mov.l   #-3F3AE800h, r4
  FFF5B2EE  058A0802          bsr.a   sub_FFF7BB78  ; XREF OUT: 0xFFF7BB78:sub_FFF7BB78
  FFF5B2F2  6101              cmp     #0, r1
  FFF5B2F4  2016              beq.b   loc_FFF5B30A  ; XREF OUT: 0xFFF5B30A:loc_FFF5B30A
  FFF5B2F6  A882              mov.l   20h+var_18[sp], r2
  FFF5B2F8  A889              mov.l   20h+var_14[sp], r1
  FFF5B2FA  6603              mov.l   #0, r3
  FFF5B2FC  FB420018D540      mov.l   #40D51800h, r4
  FFF5B302  05390502          bsr.a   sub_FFF7B83B  ; XREF OUT: 0xFFF7B83B:sub_FFF7B83B
  FFF5B306  A082              mov.l   r2, 20h+var_18[sp]
  FFF5B308  A089              mov.l   r1, 20h+var_14[sp]
loc_FFF5B30A:
  ; XREF IN: 0xFFF5B2F4(Code_Near_Jump)
  FFF5B30A  A982              mov.l   20h+var_8[sp], r2
  FFF5B30C  A989              mov.l   20h+var_4[sp], r1
  FFF5B30E  6603              mov.l   #0, r3
  FFF5B310  FB420018C5C0      mov.l   #-3F3AE800h, r4
  FFF5B316  05620802          bsr.a   sub_FFF7BB78  ; XREF OUT: 0xFFF7BB78:sub_FFF7BB78
  FFF5B31A  6101              cmp     #0, r1
  FFF5B31C  2016              beq.b   loc_FFF5B332  ; XREF OUT: 0xFFF5B332:loc_FFF5B332
  FFF5B31E  A982              mov.l   20h+var_8[sp], r2
  FFF5B320  A989              mov.l   20h+var_4[sp], r1
  FFF5B322  6603              mov.l   #0, r3
  FFF5B324  FB420018D540      mov.l   #40D51800h, r4
  FFF5B32A  05110502          bsr.a   sub_FFF7B83B  ; XREF OUT: 0xFFF7B83B:sub_FFF7B83B
  FFF5B32E  A182              mov.l   r2, 20h+var_8[sp]
  FFF5B330  A189              mov.l   r1, 20h+var_4[sp]
loc_FFF5B332:
  ; XREF IN: 0xFFF5B31C(Code_Near_Jump)
  FFF5B332  710310            add     #20h+var_10, sp, r3
  FFF5B335  EF02              mov.l   sp, r2
  FFF5B337  FB1290120000      mov.l   #byte_1290, r1  ; XREF OUT: 0x00001290:byte_1290
  FFF5B33D  6604              mov.l   #0, r4
  FFF5B33F  05D28DFF          bsr.a   sub_FFF54111  ; XREF OUT: 0xFFF54111:sub_FFF54111
  FFF5B343  610C              cmp     #0, r12
  FFF5B345  2172              bne.b   loc_FFF5B3B7  ; XREF OUT: 0xFFF5B3B7:loc_FFF5B3B7
  FFF5B347  FB5290120000      mov.l   #byte_1290, r5  ; XREF OUT: 0x00001290:byte_1290
  FFF5B34D  EC52              mov.l   [r5], r2
  FFF5B34F  A859              mov.l   4[r5], r1
  FFF5B351  6603              mov.l   #0, r3
  FFF5B353  FB420088C340      mov.l   #40C38800h, r4
  FFF5B359  05000A02          bsr.a   sub_FFF7BD59  ; XREF OUT: 0xFFF7BD59:sub_FFF7BD59
  FFF5B35D  05740902          bsr.a   sub_FFF7BCD1  ; XREF OUT: 0xFFF7BCD1:sub_FFF7BCD1
  FFF5B361  FB6288120000      mov.l   #byte_1288, r6  ; XREF OUT: 0x00001288:byte_1288
  FFF5B367  FB5298120000      mov.l   #byte_1298, r5  ; XREF OUT: 0x00001298:byte_1298
  FFF5B36D  E361              mov.l   r1, [r6]
  FFF5B36F  EC52              mov.l   [r5], r2
  FFF5B371  A859              mov.l   4[r5], r1
  FFF5B373  6603              mov.l   #0, r3
  FFF5B375  EF34              mov.l   r3, r4
  FFF5B377  05790802          bsr.a   sub_FFF7BBF0  ; XREF OUT: 0xFFF7BBF0:sub_FFF7BBF0
  FFF5B37B  6101              cmp     #0, r1
  FFF5B37D  17                beq.s   loc_FFF5B384  ; XREF OUT: 0xFFF5B384:loc_FFF5B384
  FFF5B37E  3C66FF            mov.b   #-1, 6[r6]
  FFF5B381  3F6C0F            rtsd    #3Ch, r6-r12 ; '<'
loc_FFF5B384:
  ; XREF IN: 0xFFF5B37D(Code_Near_Jump)
  FFF5B384  FBF290120000      mov.l   #byte_1290, r15  ; XREF OUT: 0x00001290:byte_1290
  FFF5B38A  EDF202            mov.l   8[r15], r2
  FFF5B38D  EDF103            mov.l   0Ch[r15], r1
  FFF5B390  05410902          bsr.a   sub_FFF7BCD1  ; XREF OUT: 0xFFF7BCD1:sub_FFF7BCD1
  FFF5B394  5F15              movu.w  r1, r5
  FFF5B396  6C25              shll    #2, r5
  FFF5B398  FD74952D          divu    #2Dh, r5 ; '-'
  FFF5B39C  81E5              mov.b   r5, 6[r6]
  FFF5B39E  B1E5              movu.b  6[r6], r5
  FFF5B3A0  B1E3              movu.b  6[r6], r3
  FFF5B3A2  6815              shlr    #1, r5
  FFF5B3A4  6413              and     #1, r3
  FFF5B3A6  4B35              add     r3, r5
  FFF5B3A8  81E5              mov.b   r5, 6[r6]
  FFF5B3AA  B1E5              movu.b  6[r6], r5
  FFF5B3AC  755510            cmp     #10h, r5
  FFF5B3AF  2346              bltu.b  loc_FFF5B3F5  ; XREF OUT: 0xFFF5B3F5:loc_FFF5B3F5
  FFF5B3B1  3C6600            mov.b   #0, 6[r6]
  FFF5B3B4  3F6C0F            rtsd    #3Ch, r6-r12 ; '<'
loc_FFF5B3B7:
  ; XREF IN: 0xFFF5B345(Code_Near_Jump)
  FFF5B3B7  FB6290120000      mov.l   #byte_1290, r6  ; XREF OUT: 0x00001290:byte_1290
  FFF5B3BD  EC62              mov.l   [r6], r2
  FFF5B3BF  A869              mov.l   4[r6], r1
  FFF5B3C1  6603              mov.l   #0, r3
  FFF5B3C3  FB4200002440      mov.l   #40240000h, r4
  FFF5B3C9  053B0702          bsr.a   sub_FFF7BB04  ; XREF OUT: 0xFFF7BB04:sub_FFF7BB04
  FFF5B3CD  6101              cmp     #0, r1
  FFF5B3CF  12                beq.s   loc_FFF5B3D9  ; XREF OUT: 0xFFF5B3D9:loc_FFF5B3D9
  FFF5B3D0  F86200002440      mov.l   #40240000h, [r6]
  FFF5B3D6  3E6100            mov.l   #0, 4[r6]
loc_FFF5B3D9:
  ; XREF IN: 0xFFF5B3CF(Code_Near_Jump)
  FFF5B3D9  EC62              mov.l   [r6], r2
  FFF5B3DB  A869              mov.l   4[r6], r1
  FFF5B3DD  6603              mov.l   #0, r3
  FFF5B3DF  FB4200408F40      mov.l   #408F4000h, r4
  FFF5B3E5  05740902          bsr.a   sub_FFF7BD59  ; XREF OUT: 0xFFF7BD59:sub_FFF7BD59
  FFF5B3E9  05E80802          bsr.a   sub_FFF7BCD1  ; XREF OUT: 0xFFF7BCD1:sub_FFF7BCD1
  FFF5B3ED  FB6288120000      mov.l   #byte_1288, r6  ; XREF OUT: 0x00001288:byte_1288
  FFF5B3F3  90E1              mov.w   r1, 4[r6]
loc_FFF5B3F5:
  ; XREF IN: 0xFFF5B3AF(Code_Near_Jump)
  FFF5B3F5  3F6C0F            rtsd    #3Ch, r6-r12
