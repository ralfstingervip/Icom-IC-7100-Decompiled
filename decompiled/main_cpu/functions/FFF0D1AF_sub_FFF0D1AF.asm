; ============================================================================
; Function: sub_FFF0D1AF
; Address:  0xFFF0D1AF - 0xFFF0D2C4 (size=277 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF0D8D1 (sub_FFF0D89D) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF175AE (sub_FFF175AE) [Code_Near_Call]
;   -> 0xFFF1ACD2 (sub_FFF1ACD2) [Code_Near_Call]
; ============================================================================

sub_FFF0D1AF:
  ; XREF IN: 0xFFF0D8D1(Code_Near_Call)
  FFF0D1AF  6E68              pushm   r6-r8
  FFF0D1B1  7100D8            add     #-28h, sp, sp
  FFF0D1B4  FB8274030000      mov.l   #byte_374, r8  ; XREF OUT: 0x00000374:byte_374
  FFF0D1BA  ED8502            mov.l   8[r8], r5
  FFF0D1BD  754620            mov.l   #20h, r6 ; ' '
  FFF0D1C0  75251F            and     #1Fh, r5
  FFF0D1C3  4356              sub     r5, r6
  FFF0D1C5  ED8501            mov.l   4[r8], r5
  FFF0D1C8  ED8402            mov.l   8[r8], r4
  FFF0D1CB  A85B              mov.l   4[r5], r3
  FFF0D1CD  FF2546            add     r4, r6, r5
  FFF0D1D0  6015              sub     #1, r5
  FFF0D1D2  EF17              mov.l   r1, r7
  FFF0D1D4  4753              cmp     r5, r3
  FFF0D1D6  2207              bgeu.b  loc_FFF0D1DD  ; XREF OUT: 0xFFF0D1DD:loc_FFF0D1DD
  FFF0D1D8  FF0643            sub     r4, r3, r6
  FFF0D1DB  6216              add     #1, r6
loc_FFF0D1DD:
  ; XREF IN: 0xFFF0D1D6(Code_Near_Jump)
  FFF0D1DD  FD9845            shlr    #18h, r4, r5
  FFF0D1E0  C305              mov.b   r5, 28h+var_28[sp]
  FFF0D1E2  FD9045            shlr    #10h, r4, r5
  FFF0D1E5  800D              mov.b   r5, 28h+var_27[sp]
  FFF0D1E7  FD8845            shlr    #8, r4, r5
  FFF0D1EA  660F              mov.l   #0, r15
  FFF0D1EC  8085              mov.b   r5, 28h+var_26[sp]
  FFF0D1EE  73F580DE01        add     #1DE80h, r15, r5
  FFF0D1F3  43F5              sub     r15, r5
  FFF0D1F5  808C              mov.b   r4, 28h+var_25[sp]
  FFF0D1F7  8106              mov.b   r6, 28h+var_24[sp]
  FFF0D1F9  4754              cmp     r5, r4
  FFF0D1FB  2356              bltu.b  loc_FFF0D251  ; XREF OUT: 0xFFF0D251:loc_FFF0D251
  FFF0D1FD  6603              mov.l   #0, r3
  FFF0D1FF  733520DF01        add     #1DF20h, r3, r5
  FFF0D204  43F5              sub     r15, r5
  FFF0D206  4754              cmp     r5, r4
  FFF0D208  2225              bgeu.b  loc_FFF0D22D  ; XREF OUT: 0xFFF0D22D:loc_FFF0D22D
  FFF0D20A  FB52FFA80000      mov.l   #byte_A8FF, r5  ; XREF OUT: 0x0000A8FF:byte_A8FF
  FFF0D210  5855              movu.b  [r5], r5
  FFF0D212  FB3E80DE01        mov.l   #byte_1DE80, r3  ; XREF OUT: 0x0001DE80:byte_1DE80
  FFF0D217  7615A000          mul     #0A0h, r5
  FFF0D21B  FF21F3            add     r15, r3, r1
  FFF0D21E  4B51              add     r5, r1
  FFF0D220  6605              mov.l   #0, r5
  FFF0D222  4B35              add     r3, r5
  FFF0D224  43F5              sub     r15, r5
  FFF0D226  FF0554            sub     r5, r4, r5
  FFF0D229  4B51              add     r5, r1
  FFF0D22B  2E20              bra.b   loc_FFF0D24B  ; XREF OUT: 0xFFF0D24B:loc_FFF0D24B
loc_FFF0D22D:
  ; XREF IN: 0xFFF0D208(Code_Near_Jump)
  FFF0D22D  6605              mov.l   #0, r5
  FFF0D22F  735520DF01        add     #1DF20h, r5, r5
  FFF0D234  43F5              sub     r15, r5
  FFF0D236  715310            add     #10h, r5, r3
  FFF0D239  6605              mov.l   #0, r5
  FFF0D23B  735190E301        add     #1E390h, r5, r1
  FFF0D240  4734              cmp     r3, r4
  FFF0D242  2207              bgeu.b  loc_FFF0D249  ; XREF OUT: 0xFFF0D249:loc_FFF0D249
  FFF0D244  735180E301        add     #1E380h, r5, r1
loc_FFF0D249:
  ; XREF IN: 0xFFF0D242(Code_Near_Jump)
  FFF0D249  43F1              sub     r15, r1
loc_FFF0D24B:
  ; XREF IN: 0xFFF0D22B(Code_Near_Jump)
  FFF0D24B  710205            add     #28h+var_23, sp, r2
  FFF0D24E  EF63              mov.l   r6, r3
  FFF0D250  08                bra.s   loc_FFF0D258  ; XREF OUT: 0xFFF0D258:loc_FFF0D258
loc_FFF0D251:
  ; XREF IN: 0xFFF0D1FB(Code_Near_Jump)
  FFF0D251  710205            add     #28h+var_23, sp, r2
  FFF0D254  EF63              mov.l   r6, r3
  FFF0D256  EF41              mov.l   r4, r1
loc_FFF0D258:
  ; XREF IN: 0xFFF0D250(Code_Near_Jump)
  FFF0D258  0556A300          bsr.a   sub_FFF175AE  ; XREF OUT: 0xFFF175AE:sub_FFF175AE
  FFF0D25C  6605              mov.l   #0, r5
  FFF0D25E  735585C301        add     #1C385h, r5, r5
  FFF0D263  660F              mov.l   #0, r15
  FFF0D265  ED8202            mov.l   8[r8], r2
  FFF0D268  43F5              sub     r15, r5
  FFF0D26A  4752              cmp     r5, r2
  FFF0D26C  2433              bgtu.b  loc_FFF0D29F  ; XREF OUT: 0xFFF0D29F:loc_FFF0D29F
  FFF0D26E  6605              mov.l   #0, r5
  FFF0D270  735585C301        add     #1C385h, r5, r5
  FFF0D275  FF2426            add     r2, r6, r4
  FFF0D278  43F5              sub     r15, r5
  FFF0D27A  4754              cmp     r5, r4
  FFF0D27C  2323              bltu.b  loc_FFF0D29F  ; XREF OUT: 0xFFF0D29F:loc_FFF0D29F
  FFF0D27E  FB32B3C20000      mov.l   #byte_C2B3, r3  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF0D284  5A358001          movu.b  180h[r3], r5
  FFF0D288  6624              mov.l   #2, r4
  FFF0D28A  FF0354            sub     r5, r4, r3
  FFF0D28D  6605              mov.l   #0, r5
  FFF0D28F  735585C301        add     #1C385h, r5, r5
  FFF0D294  FF04F5            sub     r15, r5, r4
  FFF0D297  4324              sub     r2, r4
  FFF0D299  710505            add     #28h+var_23, sp, r5
  FFF0D29C  FE0453            mov.b   r3, [r4, r5]
loc_FFF0D29F:
  ; XREF IN: 0xFFF0D26C(Code_Near_Jump), 0xFFF0D27C(Code_Near_Jump)
  FFF0D29F  716305            add     #5, r6, r3
  FFF0D2A2  EF02              mov.l   sp, r2
  FFF0D2A4  EF71              mov.l   r7, r1
  FFF0D2A6  052CDA00          bsr.a   sub_FFF1ACD2  ; XREF OUT: 0xFFF1ACD2:sub_FFF1ACD2
  FFF0D2AA  ED8502            mov.l   8[r8], r5
  FFF0D2AD  4B65              add     r6, r5
  FFF0D2AF  6C16              shll    #1, r6
  FFF0D2B1  E78502            mov.l   r5, 8[r8]
  FFF0D2B4  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF0D2BA  FF2176            add     r7, r6, r1
  FFF0D2BD  F054              bset    #4, [r5].b
  FFF0D2BF  62A1              add     #0Ah, r1
  FFF0D2C1  3F680D            rtsd    #34h, r6-r8
