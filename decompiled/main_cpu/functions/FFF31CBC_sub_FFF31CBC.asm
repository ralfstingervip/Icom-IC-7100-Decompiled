; ============================================================================
; Function: sub_FFF31CBC
; Address:  0xFFF31CBC - 0xFFF31D7E (size=194 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF2F62A (sub_FFF2F4CF) [Code_Near_Call]
; Callees (6):
;   -> 0xFFF2E6B7 (sub_FFF2E6B7) [Code_Near_Call]
;   -> 0xFFF2BE7B (sub_FFF2BE7B) [Code_Near_Call]
;   -> 0xFFF1AB07 (sub_FFF1AB07) [Code_Near_Call]
;   -> 0xFFF559D5 (sub_FFF559D5) [Code_Near_Call]
;   -> 0xFFF2E667 (sub_FFF2E667) [Code_Near_Call]
;   -> 0xFFF2501F (sub_FFF2501F) [Code_Near_Call]
; Strings referenced (1):
;   0xFFF9EACE: '(No Group)'
; ============================================================================

sub_FFF31CBC:
  ; XREF IN: 0xFFF2F62A(Code_Near_Call)
  FFF31CBC  6E6D              pushm   r6-r13
  FFF31CBE  6040              sub     #4, sp
  FFF31CC0  FB521E340000      mov.l   #byte_341E, r5  ; XREF OUT: 0x0000341E:byte_341E
  FFF31CC6  5C52              movu.w  [r5], r2
  FFF31CC8  FB7217B20000      mov.l   #byte_B217, r7  ; XREF OUT: 0x0000B217:byte_B217
  FFF31CCE  FBD21C1DF8FF      mov.l   #unk_FFF81D1C, r13  ; XREF OUT: 0xFFF81D1C:unk_FFF81D1C
  FFF31CD4  FDC525            shll    #5, r2, r5
  FFF31CD7  EF71              mov.l   r7, r1
  FFF31CD9  4B5D              add     r5, r13
  FFF31CDB  39DCC9            bsr.w   sub_FFF2E6B7  ; XREF OUT: 0xFFF2E6B7:sub_FFF2E6B7
  FFF31CDE  6608              mov.l   #0, r8
  FFF31CE0  717F09            add     #9, r7, r15
  FFF31CE3  EF8B              mov.l   r8, r11
  FFF31CE5  717A06            add     #6, r7, r10
  FFF31CE8  717907            add     #7, r7, r9
  FFF31CEB  E30F              mov.l   r15, 4+var_4[sp]
loc_FFF31CED:
  ; XREF IN: 0xFFF31D4E(Code_Near_Jump)
  FFF31CED  EC0C              mov.l   4+var_4[sp], r12
  FFF31CEF  FBE222340000      mov.l   #byte_3422, r14  ; XREF OUT: 0x00003422:byte_3422
  FFF31CF5  5CE6              movu.w  [r14], r6
  FFF31CF7  4BBC              add     r11, r12
  FFF31CF9  EFC1              mov.l   r12, r1
  FFF31CFB  754310            mov.l   #10h, r3
  FFF31CFE  754220            mov.l   #20h, r2 ; ' '
  FFF31D01  4B86              add     r8, r6
  FFF31D03  7F88              sstr.b
  FFF31D05  5B66              movu.b  r6, r6
  FFF31D07  45D610            cmp     10h[r13], r6
  FFF31D0A  2A37              bgt.b   loc_FFF31D41  ; XREF OUT: 0xFFF31D41:loc_FFF31D41
  FFF31D0C  6106              cmp     #0, r6
  FFF31D0E  211F              bne.b   loc_FFF31D2D  ; XREF OUT: 0xFFF31D2D:loc_FFF31D2D
  FFF31D10  F8A400            mov.b   #0, [r10]
  FFF31D13  3968A1            bsr.w   sub_FFF2BE7B  ; XREF OUT: 0xFFF2BE7B:sub_FFF2BE7B
  FFF31D16  FB22D9EAF9FF      mov.l   #unk_FFF9EAD9, r2  ; XREF OUT: 0xFFF9EAD9:unk_FFF9EAD9
  FFF31D1C  6101              cmp     #0, r1
  FFF31D1E  1F                bne.s   loc_FFF31D25  ; XREF OUT: 0xFFF31D25:loc_FFF31D25
  FFF31D1F  FB22CEEAF9FF      mov.l   #aNoGroup, r2; "(No Group)"  ; XREF OUT: 0xFFF9EACE:aNoGroup
loc_FFF31D25:
  ; XREF IN: 0xFFF31D1E(Code_Near_Jump)
  FFF31D25  EFC1              mov.l   r12, r1
  FFF31D27  05E08DFE          bsr.a   sub_FFF1AB07  ; XREF OUT: 0xFFF1AB07:sub_FFF1AB07
  FFF31D2B  2E16              bra.b   loc_FFF31D41  ; XREF OUT: 0xFFF31D41:loc_FFF31D41
loc_FFF31D2D:
  ; XREF IN: 0xFFF31D0E(Code_Near_Jump)
  FFF31D2D  716540            add     #40h, r6, r5 ; '@'
  FFF31D30  F8A401            mov.b   #1, [r10]
  FFF31D33  C395              mov.b   r5, [r9]
  FFF31D35  F994013A          mov.b   #3Ah, 1[r9] ; ':'
  FFF31D39  EFC1              mov.l   r12, r1
  FFF31D3B  EF82              mov.l   r8, r2
  FFF31D3D  05983C02          bsr.a   sub_FFF559D5  ; XREF OUT: 0xFFF559D5:sub_FFF559D5
loc_FFF31D41:
  ; XREF IN: 0xFFF31D0A(Code_Near_Jump), 0xFFF31D2B(Code_Near_Jump)
  FFF31D41  6218              add     #1, r8
  FFF31D43  71BB13            add     #13h, r11, r11
  FFF31D46  719913            add     #13h, r9, r9
  FFF31D49  71AA13            add     #13h, r10, r10
  FFF31D4C  6148              cmp     #4, r8
  FFF31D4E  299F              blt.b   loc_FFF31CED  ; XREF OUT: 0xFFF31CED:loc_FFF31CED
  FFF31D50  717352            add     #52h, r7, r3 ; 'R'
  FFF31D53  717204            add     #4, r7, r2
  FFF31D56  717102            add     #2, r7, r1
  FFF31D59  390EC9            bsr.w   sub_FFF2E667  ; XREF OUT: 0xFFF2E667:sub_FFF2E667
  FFF31D5C  717253            add     #53h, r7, r2 ; 'S'
  FFF31D5F  6601              mov.l   #0, r1
  FFF31D61  05BE32FF          bsr.a   sub_FFF2501F  ; XREF OUT: 0xFFF2501F:sub_FFF2501F
  FFF31D65  597553            movu.b  53h[r7], r5
  FFF31D68  6115              cmp     #1, r5
  FFF31D6A  12                beq.s   loc_FFF31D74  ; XREF OUT: 0xFFF31D74:loc_FFF31D74
  FFF31D6B  6125              cmp     #2, r5
  FFF31D6D  17                beq.s   loc_FFF31D74  ; XREF OUT: 0xFFF31D74:loc_FFF31D74
  FFF31D6E  6135              cmp     #3, r5
  FFF31D70  14                beq.s   loc_FFF31D74  ; XREF OUT: 0xFFF31D74:loc_FFF31D74
  FFF31D71  6145              cmp     #4, r5
  FFF31D73  18                bne.s   loc_FFF31D7B  ; XREF OUT: 0xFFF31D7B:loc_FFF31D7B
loc_FFF31D74:
  ; XREF IN: 0xFFF31D6A(Code_Near_Jump), 0xFFF31D6D(Code_Near_Jump), 0xFFF31D70(Code_Near_Jump)
  FFF31D74  F9745200          mov.b   #0, 52h[r7]
  FFF31D78  3F6D09            rtsd    #24h, r6-r13 ; '$'
loc_FFF31D7B:
  ; XREF IN: 0xFFF31D73(Code_Near_Jump)
  FFF31D7B  3F6D09            rtsd    #24h, r6-r13
