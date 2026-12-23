; ============================================================================
; Function: sub_FFF69EFF
; Address:  0xFFF69EFF - 0xFFF69FD6 (size=215 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF6A313 (sub_FFF6A2BA) [Code_Near_Call]
; Callees (8):
;   -> 0xFFF5CFC9 (sub_FFF5CFC9) [Code_Near_Call]
;   -> 0xFFF5E085 (sub_FFF5E085) [Code_Near_Call]
;   -> 0xFFF5E27D (sub_FFF5E27D) [Code_Near_Call]
;   -> 0xFFF5CFDB (sub_FFF5CFDB) [Code_Near_Call]
;   -> 0xFFF05BD0 (sub_FFF05BD0) [Code_Near_Call]
;   -> 0xFFF5E091 (sub_FFF5E091) [Code_Near_Call]
;   -> 0xFFF3C0ED (sub_FFF3C0ED) [Code_Near_Call]
;   -> 0xFFF10FAE (sub_FFF10FAE) [Code_Near_Call]
; ============================================================================

sub_FFF69EFF:
  ; XREF IN: 0xFFF6A313(Code_Near_Call)
  FFF69EFF  7EA6              push.l  r6
  FFF69F01  6040              sub     #4, sp
  FFF69F03  FB62581C0100      mov.l   #byte_11C58, r6  ; XREF OUT: 0x00011C58:byte_11C58
  FFF69F09  C361              mov.b   r1, [r6]
  FFF69F0B  5B11              movu.b  r1, r1
  FFF69F0D  6161              cmp     #6, r1
  FFF69F0F  2012              beq.b   loc_FFF69F21  ; XREF OUT: 0xFFF69F21:loc_FFF69F21
  FFF69F11  6171              cmp     #7, r1
  FFF69F13  2021              beq.b   loc_FFF69F34  ; XREF OUT: 0xFFF69F34:loc_FFF69F34
  FFF69F15  6181              cmp     #8, r1
  FFF69F17  2071              beq.b   loc_FFF69F88  ; XREF OUT: 0xFFF69F88:loc_FFF69F88
  FFF69F19  6191              cmp     #9, r1
  FFF69F1B  3A8400            beq.w   loc_FFF69F9F  ; XREF OUT: 0xFFF69F9F:loc_FFF69F9F
  FFF69F1E  38B300            bra.w   loc_FFF69FD1  ; XREF OUT: 0xFFF69FD1:loc_FFF69FD1
loc_FFF69F21:
  ; XREF IN: 0xFFF69F0F(Code_Near_Jump)
  FFF69F21  05A830FF          bsr.a   sub_FFF5CFC9  ; XREF OUT: 0xFFF5CFC9:sub_FFF5CFC9
  FFF69F25  6101              cmp     #0, r1
  FFF69F27  3AAA00            beq.w   loc_FFF69FD1  ; XREF OUT: 0xFFF69FD1:loc_FFF69FD1
  FFF69F2A  055B41FF          bsr.a   sub_FFF5E085  ; XREF OUT: 0xFFF5E085:sub_FFF5E085
  FFF69F2E  F86407            mov.b   #7, [r6]
  FFF69F31  38A000            bra.w   loc_FFF69FD1  ; XREF OUT: 0xFFF69FD1:loc_FFF69FD1
loc_FFF69F34:
  ; XREF IN: 0xFFF69F13(Code_Near_Jump)
  FFF69F34  EF01              mov.l   sp, r1
  FFF69F36  054743FF          bsr.a   sub_FFF5E27D  ; XREF OUT: 0xFFF5E27D:sub_FFF5E27D
  FFF69F3A  6101              cmp     #0, r1
  FFF69F3C  2138              bne.b   loc_FFF69F74  ; XREF OUT: 0xFFF69F74:loc_FFF69F74
  FFF69F3E  660F              mov.l   #0, r15
  FFF69F40  73F320DF01        add     #1DF20h, r15, r3
  FFF69F45  43F3              sub     r15, r3
  FFF69F47  FF05FF            sub     r15, r15, r5
  FFF69F4A  4353              sub     r5, r3
  FFF69F4C  71353F            add     #3Fh, r3, r5 ; '?'
  FFF69F4F  6855              shlr    #5, r5
  FFF69F51  75154C            mul     #4Ch, r5 ; 'L'
  FFF69F54  715558            add     #58h, r5, r5 ; 'X'
  FFF69F57  6895              shlr    #9, r5
  FFF69F59  6215              add     #1, r5
  FFF69F5B  FB3220140000      mov.l   #byte_1420, r3  ; XREF OUT: 0x00001420:byte_1420
  FFF69F61  068435            cmp     [r3].l, r5
  FFF69F64  250B              bleu.b  loc_FFF69F6F  ; XREF OUT: 0xFFF69F6F:loc_FFF69F6F
  FFF69F66  6612              mov.l   #1, r2
  FFF69F68  754129            mov.l   #29h, r1 ; ')'
  FFF69F6B  EFF3              mov.l   r15, r3
  FFF69F6D  2E59              bra.b   loc_FFF69FC6  ; XREF OUT: 0xFFF69FC6:loc_FFF69FC6
loc_FFF69F6F:
  ; XREF IN: 0xFFF69F64(Code_Near_Jump)
  FFF69F6F  F86408            mov.b   #8, [r6]
  FFF69F72  2E5B              bra.b   loc_FFF69FCD  ; XREF OUT: 0xFFF69FCD:loc_FFF69FCD
loc_FFF69F74:
  ; XREF IN: 0xFFF69F3C(Code_Near_Jump)
  FFF69F74  7501FF            cmp     #-1, r1
  FFF69F77  215A              bne.b   loc_FFF69FD1  ; XREF OUT: 0xFFF69FD1:loc_FFF69FD1
  FFF69F79  F86400            mov.b   #0, [r6]
  FFF69F7C  055F30FF          bsr.a   sub_FFF5CFDB  ; XREF OUT: 0xFFF5CFDB:sub_FFF5CFDB
  FFF69F80  6621              mov.l   #2, r1
  FFF69F82  054EBCF9          bsr.a   sub_FFF05BD0  ; XREF OUT: 0xFFF05BD0:sub_FFF05BD0
  FFF69F86  2E4B              bra.b   loc_FFF69FD1  ; XREF OUT: 0xFFF69FD1:loc_FFF69FD1
loc_FFF69F88:
  ; XREF IN: 0xFFF69F17(Code_Near_Jump)
  FFF69F88  054130FF          bsr.a   sub_FFF5CFC9  ; XREF OUT: 0xFFF5CFC9:sub_FFF5CFC9
  FFF69F8C  6101              cmp     #0, r1
  FFF69F8E  2043              beq.b   loc_FFF69FD1  ; XREF OUT: 0xFFF69FD1:loc_FFF69FD1
  FFF69F90  FB12591C0100      mov.l   #byte_11C59, r1  ; XREF OUT: 0x00011C59:byte_11C59
  FFF69F96  05FB40FF          bsr.a   sub_FFF5E091  ; XREF OUT: 0xFFF5E091:sub_FFF5E091
  FFF69F9A  F86409            mov.b   #9, [r6]
  FFF69F9D  2E34              bra.b   loc_FFF69FD1  ; XREF OUT: 0xFFF69FD1:loc_FFF69FD1
loc_FFF69F9F:
  ; XREF IN: 0xFFF69F1B(Code_Near_Jump)
  FFF69F9F  EF01              mov.l   sp, r1
  FFF69FA1  05DC42FF          bsr.a   sub_FFF5E27D  ; XREF OUT: 0xFFF5E27D:sub_FFF5E27D
  FFF69FA5  6101              cmp     #0, r1
  FFF69FA7  2113              bne.b   loc_FFF69FBA  ; XREF OUT: 0xFFF69FBA:loc_FFF69FBA
  FFF69FA9  7541D0            mov.l   #-30h, r1
  FFF69FAC  054121FD          bsr.a   sub_FFF3C0ED  ; XREF OUT: 0xFFF3C0ED:sub_FFF3C0ED
  FFF69FB0  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF69FB6  F054              bset    #4, [r5].b
  FFF69FB8  2E12              bra.b   loc_FFF69FCA  ; XREF OUT: 0xFFF69FCA:loc_FFF69FCA
loc_FFF69FBA:
  ; XREF IN: 0xFFF69FA7(Code_Near_Jump)
  FFF69FBA  7501FF            cmp     #-1, r1
  FFF69FBD  2114              bne.b   loc_FFF69FD1  ; XREF OUT: 0xFFF69FD1:loc_FFF69FD1
  FFF69FBF  6603              mov.l   #0, r3
  FFF69FC1  6612              mov.l   #1, r2
  FFF69FC3  754127            mov.l   #27h, r1 ; '''
loc_FFF69FC6:
  ; XREF IN: 0xFFF69F6D(Code_Near_Jump)
  FFF69FC6  05E86FFA          bsr.a   sub_FFF10FAE  ; XREF OUT: 0xFFF10FAE:sub_FFF10FAE
loc_FFF69FCA:
  ; XREF IN: 0xFFF69FB8(Code_Near_Jump)
  FFF69FCA  F86400            mov.b   #0, [r6]
loc_FFF69FCD:
  ; XREF IN: 0xFFF69F72(Code_Near_Jump)
  FFF69FCD  050E30FF          bsr.a   sub_FFF5CFDB  ; XREF OUT: 0xFFF5CFDB:sub_FFF5CFDB
loc_FFF69FD1:
  ; XREF IN: 0xFFF69F1E(Code_Near_Jump), 0xFFF69F27(Code_Near_Jump), 0xFFF69F31(Code_Near_Jump), 0xFFF69F77(Code_Near_Jump), 0xFFF69F86(Code_Near_Jump), 0xFFF69F8E(Code_Near_Jump), 0xFFF69F9D(Code_Near_Jump), 0xFFF69FBD(Code_Near_Jump)
  FFF69FD1  5861              movu.b  [r6], r1
  FFF69FD3  3F6602            rtsd    #8, r6-r6
