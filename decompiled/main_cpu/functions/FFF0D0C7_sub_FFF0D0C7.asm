; ============================================================================
; Function: sub_FFF0D0C7
; Address:  0xFFF0D0C7 - 0xFFF0D1AF (size=232 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF0D018 (sub_FFF0CFC1) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF175AE (sub_FFF175AE) [Code_Near_Call]
;   -> 0xFFF1AE9E (sub_FFF1AE9E) [Code_Near_Call]
;   -> 0xFFF1ACD2 (sub_FFF1ACD2) [Code_Near_Call]
; ============================================================================

sub_FFF0D0C7:
  ; XREF IN: 0xFFF0D018(Code_Near_Call)
  FFF0D0C7  6E67              pushm   r6-r7
  FFF0D0C9  7100D8            add     #-28h, sp, sp
  FFF0D0CC  FBF274030000      mov.l   #byte_374, r15  ; XREF OUT: 0x00000374:byte_374
  FFF0D0D2  EDF502            mov.l   8[r15], r5
  FFF0D0D5  EDF401            mov.l   4[r15], r4
  FFF0D0D8  75251F            and     #1Fh, r5
  FFF0D0DB  754620            mov.l   #20h, r6 ; ' '
  FFF0D0DE  4356              sub     r5, r6
  FFF0D0E0  A84D              mov.l   4[r4], r5
  FFF0D0E2  EDF402            mov.l   8[r15], r4
  FFF0D0E5  6612              mov.l   #1, r2
  FFF0D0E7  4342              sub     r4, r2
  FFF0D0E9  FF0326            sub     r2, r6, r3
  FFF0D0EC  EF17              mov.l   r1, r7
  FFF0D0EE  4735              cmp     r3, r5
  FFF0D0F0  2205              bgeu.b  loc_FFF0D0F5  ; XREF OUT: 0xFFF0D0F5:loc_FFF0D0F5
  FFF0D0F2  FF2652            add     r5, r2, r6
loc_FFF0D0F5:
  ; XREF IN: 0xFFF0D0F0(Code_Near_Jump)
  FFF0D0F5  FD9845            shlr    #18h, r4, r5
  FFF0D0F8  C305              mov.b   r5, 28h+var_28[sp]
  FFF0D0FA  FD9045            shlr    #10h, r4, r5
  FFF0D0FD  800D              mov.b   r5, 28h+var_27[sp]
  FFF0D0FF  FD8845            shlr    #8, r4, r5
  FFF0D102  6602              mov.l   #0, r2
  FFF0D104  8085              mov.b   r5, 28h+var_26[sp]
  FFF0D106  732580DE01        add     #1DE80h, r2, r5
  FFF0D10B  4325              sub     r2, r5
  FFF0D10D  808C              mov.b   r4, 28h+var_25[sp]
  FFF0D10F  8106              mov.b   r6, 28h+var_24[sp]
  FFF0D111  4754              cmp     r5, r4
  FFF0D113  2357              bltu.b  loc_FFF0D16A  ; XREF OUT: 0xFFF0D16A:loc_FFF0D16A
  FFF0D115  6603              mov.l   #0, r3
  FFF0D117  733520DF01        add     #1DF20h, r3, r5
  FFF0D11C  4325              sub     r2, r5
  FFF0D11E  4754              cmp     r5, r4
  FFF0D120  2225              bgeu.b  loc_FFF0D145  ; XREF OUT: 0xFFF0D145:loc_FFF0D145
  FFF0D122  FB52FFA80000      mov.l   #byte_A8FF, r5  ; XREF OUT: 0x0000A8FF:byte_A8FF
  FFF0D128  5855              movu.b  [r5], r5
  FFF0D12A  FB3E80DE01        mov.l   #byte_1DE80, r3  ; XREF OUT: 0x0001DE80:byte_1DE80
  FFF0D12F  7615A000          mul     #0A0h, r5
  FFF0D133  FF2123            add     r2, r3, r1
  FFF0D136  4B51              add     r5, r1
  FFF0D138  6605              mov.l   #0, r5
  FFF0D13A  4B35              add     r3, r5
  FFF0D13C  4325              sub     r2, r5
  FFF0D13E  FF0554            sub     r5, r4, r5
  FFF0D141  4B51              add     r5, r1
  FFF0D143  2E21              bra.b   loc_FFF0D164  ; XREF OUT: 0xFFF0D164:loc_FFF0D164
loc_FFF0D145:
  ; XREF IN: 0xFFF0D120(Code_Near_Jump)
  FFF0D145  733320DF01        add     #1DF20h, r3, r3
  FFF0D14A  4323              sub     r2, r3
  FFF0D14C  713510            add     #10h, r3, r5
  FFF0D14F  4754              cmp     r5, r4
  FFF0D151  220A              bgeu.b  loc_FFF0D15B  ; XREF OUT: 0xFFF0D15B:loc_FFF0D15B
  FFF0D153  6605              mov.l   #0, r5
  FFF0D155  735180E301        add     #1E380h, r5, r1
  FFF0D15A  08                bra.s   loc_FFF0D162  ; XREF OUT: 0xFFF0D162:loc_FFF0D162
loc_FFF0D15B:
  ; XREF IN: 0xFFF0D151(Code_Near_Jump)
  FFF0D15B  6605              mov.l   #0, r5
  FFF0D15D  735190E301        add     #1E390h, r5, r1
loc_FFF0D162:
  ; XREF IN: 0xFFF0D15A(Code_Near_Jump)
  FFF0D162  4321              sub     r2, r1
loc_FFF0D164:
  ; XREF IN: 0xFFF0D143(Code_Near_Jump)
  FFF0D164  710205            add     #28h+var_23, sp, r2
  FFF0D167  EF63              mov.l   r6, r3
  FFF0D169  08                bra.s   loc_FFF0D171  ; XREF OUT: 0xFFF0D171:loc_FFF0D171
loc_FFF0D16A:
  ; XREF IN: 0xFFF0D113(Code_Near_Jump)
  FFF0D16A  710205            add     #28h+var_23, sp, r2
  FFF0D16D  EF63              mov.l   r6, r3
  FFF0D16F  EF41              mov.l   r4, r1
loc_FFF0D171:
  ; XREF IN: 0xFFF0D169(Code_Near_Jump)
  FFF0D171  053DA400          bsr.a   sub_FFF175AE  ; XREF OUT: 0xFFF175AE:sub_FFF175AE
  FFF0D175  716205            add     #5, r6, r2
  FFF0D178  EF01              mov.l   sp, r1
  FFF0D17A  0524DD00          bsr.a   sub_FFF1AE9E  ; XREF OUT: 0xFFF1AE9E:sub_FFF1AE9E
  FFF0D17E  710505            add     #28h+var_23, sp, r5
  FFF0D181  FE0651            mov.b   r1, [r6, r5]
  FFF0D184  716306            add     #6, r6, r3
  FFF0D187  EF02              mov.l   sp, r2
  FFF0D189  EF71              mov.l   r7, r1
  FFF0D18B  0547DB00          bsr.a   sub_FFF1ACD2  ; XREF OUT: 0xFFF1ACD2:sub_FFF1ACD2
  FFF0D18F  FBF274030000      mov.l   #byte_374, r15  ; XREF OUT: 0x00000374:byte_374
  FFF0D195  EDF502            mov.l   8[r15], r5
  FFF0D198  4B65              add     r6, r5
  FFF0D19A  E7F502            mov.l   r5, 8[r15]
  FFF0D19D  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF0D1A3  F054              bset    #4, [r5].b
  FFF0D1A5  6C16              shll    #1, r6
  FFF0D1A7  FF2176            add     r7, r6, r1
  FFF0D1AA  62C1              add     #0Ch, r1
  FFF0D1AC  3F670C            rtsd    #30h, r6-r7
