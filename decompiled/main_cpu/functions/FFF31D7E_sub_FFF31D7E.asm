; ============================================================================
; Function: sub_FFF31D7E
; Address:  0xFFF31D7E - 0xFFF31E34 (size=182 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF2F630 (sub_FFF2F4CF) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF2E6B7 (sub_FFF2E6B7) [Code_Near_Call]
;   -> 0xFFF50945 (sub_FFF50945) [Code_Near_Call]
;   -> 0xFFF2E667 (sub_FFF2E667) [Code_Near_Call]
;   -> 0xFFF2501F (sub_FFF2501F) [Code_Near_Call]
; ============================================================================

sub_FFF31D7E:
  ; XREF IN: 0xFFF2F630(Code_Near_Call)
  FFF31D7E  6E6B              pushm   r6-r11
  FFF31D80  FB521E340000      mov.l   #byte_341E, r5  ; XREF OUT: 0x0000341E:byte_341E
  FFF31D86  5C52              movu.w  [r5], r2
  FFF31D88  FB7217B20000      mov.l   #byte_B217, r7  ; XREF OUT: 0x0000B217:byte_B217
  FFF31D8E  FBA21C1DF8FF      mov.l   #unk_FFF81D1C, r10  ; XREF OUT: 0xFFF81D1C:unk_FFF81D1C
  FFF31D94  FDC525            shll    #5, r2, r5
  FFF31D97  EF71              mov.l   r7, r1
  FFF31D99  4B5A              add     r5, r10
  FFF31D9B  391CC9            bsr.w   sub_FFF2E6B7  ; XREF OUT: 0xFFF2E6B7:sub_FFF2E6B7
  FFF31D9E  6608              mov.l   #0, r8
  FFF31DA0  EF89              mov.l   r8, r9
  FFF31DA2  717606            add     #6, r7, r6
  FFF31DA5  717B09            add     #9, r7, r11
loc_FFF31DA8:
  ; XREF IN: 0xFFF31E04(Code_Near_Jump)
  FFF31DA8  FBE222340000      mov.l   #byte_3422, r14  ; XREF OUT: 0x00003422:byte_3422
  FFF31DAE  5CE5              movu.w  [r14], r5
  FFF31DB0  4B85              add     r8, r5
  FFF31DB2  6215              add     #1, r5
  FFF31DB4  5B53              movu.b  r5, r3
  FFF31DB6  59A510            movu.b  10h[r10], r5
  FFF31DB9  6215              add     #1, r5
  FFF31DBB  4735              cmp     r3, r5
  FFF31DBD  293D              blt.b   loc_FFF31DFA  ; XREF OUT: 0xFFF31DFA:loc_FFF31DFA
  FFF31DBF  66AF              mov.l   #0Ah, r15
  FFF31DC1  EF35              mov.l   r3, r5
  FFF31DC3  FC23F5            div     r15, r5
  FFF31DC6  715530            add     #30h, r5, r5 ; '0'
  FFF31DC9  C365              mov.b   r5, [r6]
  FFF31DCB  EF35              mov.l   r3, r5
  FFF31DCD  FC23F5            div     r15, r5
  FFF31DD0  4FF5              mul     r15, r5
  FFF31DD2  FF0453            sub     r5, r3, r4
  FFF31DD5  714530            add     #30h, r4, r5 ; '0'
  FFF31DD8  806D              mov.b   r5, 1[r6]
  FFF31DDA  3C623A            mov.b   #3Ah, 2[r6] ; ':'
  FFF31DDD  5865              movu.b  [r6], r5
  FFF31DDF  755530            cmp     #30h, r5 ; '0'
  FFF31DE2  1C                bne.s   loc_FFF31DE6  ; XREF OUT: 0xFFF31DE6:loc_FFF31DE6
  FFF31DE3  F8640F            mov.b   #0Fh, [r6]
loc_FFF31DE6:
  ; XREF IN: 0xFFF31DE2(Code_Near_Jump)
  FFF31DE6  B06D              movu.b  1[r6], r5
  FFF31DE8  755530            cmp     #30h, r5 ; '0'
  FFF31DEB  1C                bne.s   loc_FFF31DEF  ; XREF OUT: 0xFFF31DEF:loc_FFF31DEF
  FFF31DEC  3C610F            mov.b   #0Fh, 1[r6]
loc_FFF31DEF:
  ; XREF IN: 0xFFF31DEB(Code_Near_Jump)
  FFF31DEF  6013              sub     #1, r3
  FFF31DF1  FF21B9            add     r11, r9, r1
  FFF31DF4  5B32              movu.b  r3, r2
  FFF31DF6  054FEB01          bsr.a   sub_FFF50945  ; XREF OUT: 0xFFF50945:sub_FFF50945
loc_FFF31DFA:
  ; XREF IN: 0xFFF31DBD(Code_Near_Jump)
  FFF31DFA  6218              add     #1, r8
  FFF31DFC  719913            add     #13h, r9, r9
  FFF31DFF  716613            add     #13h, r6, r6
  FFF31E02  6148              cmp     #4, r8
  FFF31E04  29A4              blt.b   loc_FFF31DA8  ; XREF OUT: 0xFFF31DA8:loc_FFF31DA8
  FFF31E06  717352            add     #52h, r7, r3 ; 'R'
  FFF31E09  717204            add     #4, r7, r2
  FFF31E0C  717102            add     #2, r7, r1
  FFF31E0F  3958C8            bsr.w   sub_FFF2E667  ; XREF OUT: 0xFFF2E667:sub_FFF2E667
  FFF31E12  717253            add     #53h, r7, r2 ; 'S'
  FFF31E15  6601              mov.l   #0, r1
  FFF31E17  050832FF          bsr.a   sub_FFF2501F  ; XREF OUT: 0xFFF2501F:sub_FFF2501F
  FFF31E1B  597553            movu.b  53h[r7], r5
  FFF31E1E  6115              cmp     #1, r5
  FFF31E20  12                beq.s   loc_FFF31E2A  ; XREF OUT: 0xFFF31E2A:loc_FFF31E2A
  FFF31E21  6125              cmp     #2, r5
  FFF31E23  17                beq.s   loc_FFF31E2A  ; XREF OUT: 0xFFF31E2A:loc_FFF31E2A
  FFF31E24  6135              cmp     #3, r5
  FFF31E26  14                beq.s   loc_FFF31E2A  ; XREF OUT: 0xFFF31E2A:loc_FFF31E2A
  FFF31E27  6145              cmp     #4, r5
  FFF31E29  18                bne.s   loc_FFF31E31  ; XREF OUT: 0xFFF31E31:loc_FFF31E31
loc_FFF31E2A:
  ; XREF IN: 0xFFF31E20(Code_Near_Jump), 0xFFF31E23(Code_Near_Jump), 0xFFF31E26(Code_Near_Jump)
  FFF31E2A  F9745200          mov.b   #0, 52h[r7]
  FFF31E2E  3F6B06            rtsd    #18h, r6-r11
loc_FFF31E31:
  ; XREF IN: 0xFFF31E29(Code_Near_Jump)
  FFF31E31  3F6B06            rtsd    #18h, r6-r11
