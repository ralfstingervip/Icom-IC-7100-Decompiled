; ============================================================================
; Function: sub_FFF4CF29
; Address:  0xFFF4CF29 - 0xFFF4CFF7 (size=206 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF3444E (sub_FFF34425) [Code_Near_Call]
;   <- 0xFFF344DC (sub_FFF344AC) [Code_Near_Call]
; Callees (15):
;   -> 0xFFF4D4E8 (sub_FFF4D4E8) [Code_Near_Call]
;   -> 0xFFF4D14F (sub_FFF4D14F) [Code_Near_Call]
;   -> 0xFFF4D4B0 (sub_FFF4D4B0) [Code_Near_Call]
;   -> 0xFFF4D283 (sub_FFF4D283) [Code_Near_Call]
;   -> 0xFFF4D4CD (sub_FFF4D4CD) [Code_Near_Call]
;   -> 0xFFF5AE35 (sub_FFF5AE35) [Code_Near_Call]
;   -> 0xFFF4D508 (sub_FFF4D508) [Code_Near_Call]
;   -> 0xFFF4D377 (sub_FFF4D377) [Code_Near_Call]
;   -> 0xFFF4D1E9 (sub_FFF4D1E9) [Code_Near_Call]
;   -> 0xFFF4D28F (sub_FFF4D28F) [Code_Near_Call]
;   -> 0xFFF3EFEA (sub_FFF3EFEA) [Code_Near_Call]
;   -> 0xFFF58F53 (sub_FFF58F53) [Code_Near_Call]
;   -> 0xFFF4CC86 (sub_FFF4CC86) [Code_Near_Call]
;   -> 0xFFF4CCA9 (sub_FFF4CCA9) [Code_Near_Call]
;   -> 0xFFF4D82A (sub_FFF4D82A) [Code_Near_Call]
; ============================================================================

sub_FFF4CF29:
  ; XREF IN: 0xFFF3444E(Code_Near_Call), 0xFFF344DC(Code_Near_Call)
  FFF4CF29  6E6A              pushm   r6-r10
  FFF4CF2B  7100F0            add     #-10h, sp, sp
  FFF4CF2E  5B17              movu.b  r1, r7
  FFF4CF30  EF71              mov.l   r7, r1
  FFF4CF32  EF29              mov.l   r2, r9
  FFF4CF34  39B405            bsr.w   sub_FFF4D4E8  ; XREF OUT: 0xFFF4D4E8:sub_FFF4D4E8
  FFF4CF37  6608              mov.l   #0, r8
  FFF4CF39  FB6EFFFF00        mov.l   #byte_FFFF, r6  ; XREF OUT: 0x0000FFFF:byte_FFFF
  FFF4CF3E  EF1A              mov.l   r1, r10
  FFF4CF40  6111              cmp     #1, r1
  FFF4CF42  17                beq.s   loc_FFF4CF49  ; XREF OUT: 0xFFF4CF49:loc_FFF4CF49
  FFF4CF43  6121              cmp     #2, r1
  FFF4CF45  2023              beq.b   loc_FFF4CF68  ; XREF OUT: 0xFFF4CF68:loc_FFF4CF68
  FFF4CF47  2E58              bra.b   loc_FFF4CF9F  ; XREF OUT: 0xFFF4CF9F:loc_FFF4CF9F
loc_FFF4CF49:
  ; XREF IN: 0xFFF4CF42(Code_Near_Jump)
  FFF4CF49  390602            bsr.w   sub_FFF4D14F  ; XREF OUT: 0xFFF4D14F:sub_FFF4D14F
  FFF4CF4C  6101              cmp     #0, r1
  FFF4CF4E  2065              beq.b   loc_FFF4CFB3  ; XREF OUT: 0xFFF4CFB3:loc_FFF4CFB3
  FFF4CF50  EF71              mov.l   r7, r1
  FFF4CF52  395E05            bsr.w   sub_FFF4D4B0  ; XREF OUT: 0xFFF4D4B0:sub_FFF4D4B0
  FFF4CF55  EF16              mov.l   r1, r6
  FFF4CF57  76018403          cmp     #384h, r1
  FFF4CF5B  2258              bgeu.b  loc_FFF4CFB3  ; XREF OUT: 0xFFF4CFB3:loc_FFF4CFB3
  FFF4CF5D  EF61              mov.l   r6, r1
  FFF4CF5F  392403            bsr.w   sub_FFF4D283  ; XREF OUT: 0xFFF4D283:sub_FFF4D283
  FFF4CF62  6101              cmp     #0, r1
  FFF4CF64  204F              beq.b   loc_FFF4CFB3  ; XREF OUT: 0xFFF4CFB3:loc_FFF4CFB3
  FFF4CF66  2E4F              bra.b   loc_FFF4CFB5  ; XREF OUT: 0xFFF4CFB5:loc_FFF4CFB5
loc_FFF4CF68:
  ; XREF IN: 0xFFF4CF45(Code_Near_Jump)
  FFF4CF68  EF71              mov.l   r7, r1
  FFF4CF6A  396305            bsr.w   sub_FFF4D4CD  ; XREF OUT: 0xFFF4D4CD:sub_FFF4D4CD
  FFF4CF6D  EF16              mov.l   r1, r6
  FFF4CF6F  7551C8            cmp     #-38h, r1
  FFF4CF72  2241              bgeu.b  loc_FFF4CFB3  ; XREF OUT: 0xFFF4CFB3:loc_FFF4CFB3
  FFF4CF74  EF01              mov.l   sp, r1
  FFF4CF76  EF62              mov.l   r6, r2
  FFF4CF78  05BDDE00          bsr.a   sub_FFF5AE35  ; XREF OUT: 0xFFF5AE35:sub_FFF5AE35
  FFF4CF7C  710108            add     #10h+var_8, sp, r1
  FFF4CF7F  EF72              mov.l   r7, r2
  FFF4CF81  398705            bsr.w   sub_FFF4D508  ; XREF OUT: 0xFFF4D508:sub_FFF4D508
  FFF4CF84  39CB01            bsr.w   sub_FFF4D14F  ; XREF OUT: 0xFFF4D14F:sub_FFF4D14F
  FFF4CF87  6101              cmp     #0, r1
  FFF4CF89  18                bne.s   loc_FFF4CF91  ; XREF OUT: 0xFFF4CF91:loc_FFF4CF91
  FFF4CF8A  B205              movu.b  10h+var_8[sp], r5
  FFF4CF8C  75552F            cmp     #2Fh, r5 ; '/'
  FFF4CF8F  2024              beq.b   loc_FFF4CFB3  ; XREF OUT: 0xFFF4CFB3:loc_FFF4CFB3
loc_FFF4CF91:
  ; XREF IN: 0xFFF4CF89(Code_Near_Jump)
  FFF4CF91  B18C              movu.b  10h+var_9[sp], r4
  FFF4CF93  45040F            cmp     10h+var_1[sp], r4
  FFF4CF96  201F              beq.b   loc_FFF4CFB5  ; XREF OUT: 0xFFF4CFB5:loc_FFF4CFB5
  FFF4CF98  FB6EFFFF00        mov.l   #byte_FFFF, r6  ; XREF OUT: 0x0000FFFF:byte_FFFF
  FFF4CF9D  2E18              bra.b   loc_FFF4CFB5  ; XREF OUT: 0xFFF4CFB5:loc_FFF4CFB5
loc_FFF4CF9F:
  ; XREF IN: 0xFFF4CF47(Code_Near_Jump)
  FFF4CF9F  710108            add     #10h+var_8, sp, r1
  FFF4CFA2  EF72              mov.l   r7, r2
  FFF4CFA4  396405            bsr.w   sub_FFF4D508  ; XREF OUT: 0xFFF4D508:sub_FFF4D508
  FFF4CFA7  39A801            bsr.w   sub_FFF4D14F  ; XREF OUT: 0xFFF4D14F:sub_FFF4D14F
  FFF4CFAA  6101              cmp     #0, r1
  FFF4CFAC  19                bne.s   loc_FFF4CFB5  ; XREF OUT: 0xFFF4CFB5:loc_FFF4CFB5
  FFF4CFAD  B205              movu.b  10h+var_8[sp], r5
  FFF4CFAF  75552F            cmp     #2Fh, r5 ; '/'
  FFF4CFB2  1B                bne.s   loc_FFF4CFB5  ; XREF OUT: 0xFFF4CFB5:loc_FFF4CFB5
loc_FFF4CFB3:
  ; XREF IN: 0xFFF4CF4E(Code_Near_Jump), 0xFFF4CF5B(Code_Near_Jump), 0xFFF4CF64(Code_Near_Jump), 0xFFF4CF72(Code_Near_Jump), 0xFFF4CF8F(Code_Near_Jump)
  FFF4CFB3  6618              mov.l   #1, r8
loc_FFF4CFB5:
  ; XREF IN: 0xFFF4CF66(Code_Near_Jump), 0xFFF4CF96(Code_Near_Jump), 0xFFF4CF9D(Code_Near_Jump), 0xFFF4CFAC(Code_Near_Jump), 0xFFF4CFB2(Code_Near_Jump)
  FFF4CFB5  5B99              movu.b  r9, r9
  FFF4CFB7  6109              cmp     #0, r9
  FFF4CFB9  2139              bne.b   loc_FFF4CFF2  ; XREF OUT: 0xFFF4CFF2:loc_FFF4CFF2
  FFF4CFBB  6108              cmp     #0, r8
  FFF4CFBD  2135              bne.b   loc_FFF4CFF2  ; XREF OUT: 0xFFF4CFF2:loc_FFF4CFF2
  FFF4CFBF  7706FFFF00        cmp     #0FFFFh, r6
  FFF4CFC4  2116              bne.b   loc_FFF4CFDA  ; XREF OUT: 0xFFF4CFDA:loc_FFF4CFDA
  FFF4CFC6  710108            add     #10h+var_8, sp, r1
  FFF4CFC9  39AE03            bsr.w   sub_FFF4D377  ; XREF OUT: 0xFFF4D377:sub_FFF4D377
  FFF4CFCC  6641              mov.l   #4, r1
  FFF4CFCE  391B02            bsr.w   sub_FFF4D1E9  ; XREF OUT: 0xFFF4D1E9:sub_FFF4D1E9
  FFF4CFD1  39BE02            bsr.w   sub_FFF4D28F  ; XREF OUT: 0xFFF4D28F:sub_FFF4D28F
  FFF4CFD4  051620FF          bsr.a   sub_FFF3EFEA  ; XREF OUT: 0xFFF3EFEA:sub_FFF3EFEA
  FFF4CFD8  2E17              bra.b   loc_FFF4CFEF  ; XREF OUT: 0xFFF4CFEF:loc_FFF4CFEF
loc_FFF4CFDA:
  ; XREF IN: 0xFFF4CFC4(Code_Near_Jump)
  FFF4CFDA  611A              cmp     #1, r10
  FFF4CFDC  210E              bne.b   loc_FFF4CFEA  ; XREF OUT: 0xFFF4CFEA:loc_FFF4CFEA
  FFF4CFDE  EF61              mov.l   r6, r1
  FFF4CFE0  0573BF00          bsr.a   sub_FFF58F53  ; XREF OUT: 0xFFF58F53:sub_FFF58F53
  FFF4CFE4  EF62              mov.l   r6, r2
  FFF4CFE6  39A0FC            bsr.w   sub_FFF4CC86  ; XREF OUT: 0xFFF4CC86:sub_FFF4CC86
  FFF4CFE9  0E                bra.s   loc_FFF4CFEF  ; XREF OUT: 0xFFF4CFEF:loc_FFF4CFEF
loc_FFF4CFEA:
  ; XREF IN: 0xFFF4CFDC(Code_Near_Jump)
  FFF4CFEA  5B61              movu.b  r6, r1
  FFF4CFEC  39BDFC            bsr.w   sub_FFF4CCA9  ; XREF OUT: 0xFFF4CCA9:sub_FFF4CCA9
loc_FFF4CFEF:
  ; XREF IN: 0xFFF4CFD8(Code_Near_Jump), 0xFFF4CFE9(Code_Near_Jump)
  FFF4CFEF  393B08            bsr.w   sub_FFF4D82A  ; XREF OUT: 0xFFF4D82A:sub_FFF4D82A
loc_FFF4CFF2:
  ; XREF IN: 0xFFF4CFB9(Code_Near_Jump), 0xFFF4CFBD(Code_Near_Jump)
  FFF4CFF2  EF81              mov.l   r8, r1
  FFF4CFF4  3F6A09            rtsd    #24h, r6-r10
