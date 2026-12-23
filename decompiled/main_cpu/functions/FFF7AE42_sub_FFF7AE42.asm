; ============================================================================
; Function: sub_FFF7AE42
; Address:  0xFFF7AE42 - 0xFFF7AF85 (size=323 bytes, chunks=1)
; Callers (10):
;   <- 0xFFF7B00F (sub_FFF7AFB4) [Code_Near_Call]
;   <- 0xFFF7B069 (sub_FFF7AFB4) [Code_Near_Call]
;   <- 0xFFF7B0C3 (sub_FFF7AFB4) [Code_Near_Call]
;   <- 0xFFF7B125 (sub_FFF7AFB4) [Code_Near_Call]
;   <- 0xFFF7B172 (sub_FFF7AFB4) [Code_Near_Call]
;   <- 0xFFF7B1B1 (sub_FFF7AFB4) [Code_Near_Call]
;   <- 0xFFF7B212 (sub_FFF7AFB4) [Code_Near_Call]
;   <- 0xFFF7B270 (sub_FFF7AFB4) [Code_Near_Call]
;   <- 0xFFF7B2D6 (sub_FFF7AFB4) [Code_Near_Call]
;   <- 0xFFF7B327 (sub_FFF7AFB4) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF7BD59 (sub_FFF7BD59) [Code_Near_Call]
;   -> 0xFFF7B83B (sub_FFF7B83B) [Code_Near_Call]
;   -> 0xFFF7B83B (sub_FFF7B83B) [Code_Near_Jump]
; ============================================================================

sub_FFF7AE42:
  ; XREF IN: 0xFFF7B00F(Code_Near_Call), 0xFFF7B069(Code_Near_Call), 0xFFF7B0C3(Code_Near_Call), 0xFFF7B125(Code_Near_Call), 0xFFF7B172(Code_Near_Call), 0xFFF7B1B1(Code_Near_Call), 0xFFF7B212(Code_Near_Call), 0xFFF7B270(Code_Near_Call), ... (+2)
  FFF7AE42  6E6B              pushm   r6-r11
  FFF7AE44  7100E0            add     #-20h, sp, sp
  FFF7AE47  EF24              mov.l   r2, r4
  FFF7AE49  EF13              mov.l   r1, r3
  FFF7AE4B  EF1A              mov.l   r1, r10
  FFF7AE4D  EF2B              mov.l   r2, r11
  FFF7AE4F  050A0F00          bsr.a   sub_FFF7BD59  ; XREF OUT: 0xFFF7BD59:sub_FFF7BD59
  FFF7AE53  E302              mov.l   r2, 20h+var_20[sp]
  FFF7AE55  A009              mov.l   r1, 20h+var_1C[sp]
  FFF7AE57  EF24              mov.l   r2, r4
  FFF7AE59  EF13              mov.l   r1, r3
  FFF7AE5B  05FE0E00          bsr.a   sub_FFF7BD59  ; XREF OUT: 0xFFF7BD59:sub_FFF7BD59
  FFF7AE5F  FB620080F8FF      mov.l   #unk_FFF88000, r6  ; XREF OUT: 0xFFF88000:unk_FFF88000
  FFF7AE65  E46004            mov.l   [r6], 20h+var_10[sp]
  FFF7AE68  E5600105          mov.l   4[r6], 20h+var_C[sp]
  FFF7AE6C  A082              mov.l   r2, 20h+var_18[sp]
  FFF7AE6E  A089              mov.l   r1, 20h+var_14[sp]
  FFF7AE70  A902              mov.l   20h+var_10[sp], r2
  FFF7AE72  A909              mov.l   20h+var_C[sp], r1
  FFF7AE74  A884              mov.l   20h+var_18[sp], r4
  FFF7AE76  A88B              mov.l   20h+var_14[sp], r3
  FFF7AE78  6286              add     #8, r6
  FFF7AE7A  E46006            mov.l   [r6], 20h+var_8[sp]
  FFF7AE7D  E5600107          mov.l   4[r6], 20h+var_4[sp]
  FFF7AE81  6286              add     #8, r6
  FFF7AE83  05D60E00          bsr.a   sub_FFF7BD59  ; XREF OUT: 0xFFF7BD59:sub_FFF7BD59
  FFF7AE87  EC64              mov.l   [r6], r4
  FFF7AE89  A86B              mov.l   4[r6], r3
  FFF7AE8B  6286              add     #8, r6
  FFF7AE8D  05AE0900          bsr.a   sub_FFF7B83B  ; XREF OUT: 0xFFF7B83B:sub_FFF7B83B
  FFF7AE91  A102              mov.l   r2, 20h+var_10[sp]
  FFF7AE93  A109              mov.l   r1, 20h+var_C[sp]
  FFF7AE95  A982              mov.l   20h+var_8[sp], r2
  FFF7AE97  A989              mov.l   20h+var_4[sp], r1
  FFF7AE99  A884              mov.l   20h+var_18[sp], r4
  FFF7AE9B  A88B              mov.l   20h+var_14[sp], r3
  FFF7AE9D  05BC0E00          bsr.a   sub_FFF7BD59  ; XREF OUT: 0xFFF7BD59:sub_FFF7BD59
  FFF7AEA1  EC64              mov.l   [r6], r4
  FFF7AEA3  A86B              mov.l   4[r6], r3
  FFF7AEA5  6286              add     #8, r6
  FFF7AEA7  05940900          bsr.a   sub_FFF7B83B  ; XREF OUT: 0xFFF7B83B:sub_FFF7B83B
  FFF7AEAB  A182              mov.l   r2, 20h+var_8[sp]
  FFF7AEAD  A189              mov.l   r1, 20h+var_4[sp]
  FFF7AEAF  A902              mov.l   20h+var_10[sp], r2
  FFF7AEB1  A909              mov.l   20h+var_C[sp], r1
  FFF7AEB3  A884              mov.l   20h+var_18[sp], r4
  FFF7AEB5  A88B              mov.l   20h+var_14[sp], r3
  FFF7AEB7  05A20E00          bsr.a   sub_FFF7BD59  ; XREF OUT: 0xFFF7BD59:sub_FFF7BD59
  FFF7AEBB  EC64              mov.l   [r6], r4
  FFF7AEBD  A86B              mov.l   4[r6], r3
  FFF7AEBF  6286              add     #8, r6
  FFF7AEC1  057A0900          bsr.a   sub_FFF7B83B  ; XREF OUT: 0xFFF7B83B:sub_FFF7B83B
  FFF7AEC5  A102              mov.l   r2, 20h+var_10[sp]
  FFF7AEC7  A109              mov.l   r1, 20h+var_C[sp]
  FFF7AEC9  A982              mov.l   20h+var_8[sp], r2
  FFF7AECB  A989              mov.l   20h+var_4[sp], r1
  FFF7AECD  A884              mov.l   20h+var_18[sp], r4
  FFF7AECF  A88B              mov.l   20h+var_14[sp], r3
  FFF7AED1  05880E00          bsr.a   sub_FFF7BD59  ; XREF OUT: 0xFFF7BD59:sub_FFF7BD59
  FFF7AED5  EC64              mov.l   [r6], r4
  FFF7AED7  A86B              mov.l   4[r6], r3
  FFF7AED9  6286              add     #8, r6
  FFF7AEDB  05600900          bsr.a   sub_FFF7B83B  ; XREF OUT: 0xFFF7B83B:sub_FFF7B83B
  FFF7AEDF  A182              mov.l   r2, 20h+var_8[sp]
  FFF7AEE1  A189              mov.l   r1, 20h+var_4[sp]
  FFF7AEE3  A902              mov.l   20h+var_10[sp], r2
  FFF7AEE5  A909              mov.l   20h+var_C[sp], r1
  FFF7AEE7  A884              mov.l   20h+var_18[sp], r4
  FFF7AEE9  A88B              mov.l   20h+var_14[sp], r3
  FFF7AEEB  056E0E00          bsr.a   sub_FFF7BD59  ; XREF OUT: 0xFFF7BD59:sub_FFF7BD59
  FFF7AEEF  EC64              mov.l   [r6], r4
  FFF7AEF1  A86B              mov.l   4[r6], r3
  FFF7AEF3  6286              add     #8, r6
  FFF7AEF5  05460900          bsr.a   sub_FFF7B83B  ; XREF OUT: 0xFFF7B83B:sub_FFF7B83B
  FFF7AEF9  A102              mov.l   r2, 20h+var_10[sp]
  FFF7AEFB  A109              mov.l   r1, 20h+var_C[sp]
  FFF7AEFD  A982              mov.l   20h+var_8[sp], r2
  FFF7AEFF  A989              mov.l   20h+var_4[sp], r1
  FFF7AF01  A884              mov.l   20h+var_18[sp], r4
  FFF7AF03  A88B              mov.l   20h+var_14[sp], r3
  FFF7AF05  716708            add     #8, r6, r7
  FFF7AF08  05510E00          bsr.a   sub_FFF7BD59  ; XREF OUT: 0xFFF7BD59:sub_FFF7BD59
  FFF7AF0C  EC64              mov.l   [r6], r4
  FFF7AF0E  A86B              mov.l   4[r6], r3
  FFF7AF10  052B0900          bsr.a   sub_FFF7B83B  ; XREF OUT: 0xFFF7B83B:sub_FFF7B83B
  FFF7AF14  A884              mov.l   20h+var_18[sp], r4
  FFF7AF16  A88B              mov.l   20h+var_14[sp], r3
  FFF7AF18  A182              mov.l   r2, 20h+var_8[sp]
  FFF7AF1A  A189              mov.l   r1, 20h+var_4[sp]
  FFF7AF1C  053D0E00          bsr.a   sub_FFF7BD59  ; XREF OUT: 0xFFF7BD59:sub_FFF7BD59
  FFF7AF20  A8F4              mov.l   8[r7], r4
  FFF7AF22  A8FB              mov.l   0Ch[r7], r3
  FFF7AF24  05170900          bsr.a   sub_FFF7B83B  ; XREF OUT: 0xFFF7B83B:sub_FFF7B83B
  FFF7AF28  A884              mov.l   20h+var_18[sp], r4
  FFF7AF2A  A88B              mov.l   20h+var_14[sp], r3
  FFF7AF2C  052D0E00          bsr.a   sub_FFF7BD59  ; XREF OUT: 0xFFF7BD59:sub_FFF7BD59
  FFF7AF30  EF18              mov.l   r1, r8
  FFF7AF32  EF29              mov.l   r2, r9
  FFF7AF34  A902              mov.l   20h+var_10[sp], r2
  FFF7AF36  A909              mov.l   20h+var_C[sp], r1
  FFF7AF38  A884              mov.l   20h+var_18[sp], r4
  FFF7AF3A  A88B              mov.l   20h+var_14[sp], r3
  FFF7AF3C  051D0E00          bsr.a   sub_FFF7BD59  ; XREF OUT: 0xFFF7BD59:sub_FFF7BD59
  FFF7AF40  EC74              mov.l   [r7], r4
  FFF7AF42  A87B              mov.l   4[r7], r3
  FFF7AF44  05F70800          bsr.a   sub_FFF7B83B  ; XREF OUT: 0xFFF7B83B:sub_FFF7B83B
  FFF7AF48  A884              mov.l   20h+var_18[sp], r4
  FFF7AF4A  A88B              mov.l   20h+var_14[sp], r3
  FFF7AF4C  050D0E00          bsr.a   sub_FFF7BD59  ; XREF OUT: 0xFFF7BD59:sub_FFF7BD59
  FFF7AF50  A974              mov.l   10h[r7], r4
  FFF7AF52  A97B              mov.l   14h[r7], r3
  FFF7AF54  05E70800          bsr.a   sub_FFF7B83B  ; XREF OUT: 0xFFF7B83B:sub_FFF7B83B
  FFF7AF58  EC04              mov.l   20h+var_20[sp], r4
  FFF7AF5A  A80B              mov.l   20h+var_1C[sp], r3
  FFF7AF5C  05FD0D00          bsr.a   sub_FFF7BD59  ; XREF OUT: 0xFFF7BD59:sub_FFF7BD59
  FFF7AF60  EF13              mov.l   r1, r3
  FFF7AF62  EF24              mov.l   r2, r4
  FFF7AF64  EF92              mov.l   r9, r2
  FFF7AF66  EF81              mov.l   r8, r1
  FFF7AF68  05D30800          bsr.a   sub_FFF7B83B  ; XREF OUT: 0xFFF7B83B:sub_FFF7B83B
  FFF7AF6C  EFB4              mov.l   r11, r4
  FFF7AF6E  EFA3              mov.l   r10, r3
  FFF7AF70  05E90D00          bsr.a   sub_FFF7BD59  ; XREF OUT: 0xFFF7BD59:sub_FFF7BD59
  FFF7AF74  EF13              mov.l   r1, r3
  FFF7AF76  EF24              mov.l   r2, r4
  FFF7AF78  EFB2              mov.l   r11, r2
  FFF7AF7A  EFA1              mov.l   r10, r1
  FFF7AF7C  710020            add     #20h, sp, sp ; ' '
  FFF7AF7F  6F6B              popm    r6-r11
  FFF7AF81  04BA0800          bra.a   sub_FFF7B83B  ; XREF OUT: 0xFFF7B83B:sub_FFF7B83B
