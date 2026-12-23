; ============================================================================
; Function: sub_FFF5CD8B
; Address:  0xFFF5CD8B - 0xFFF5CDFA (size=111 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF4945C (sub_FFF49426) [Code_Near_Call]
;   <- 0xFFF5CBC1 (sub_FFF5CB18) [Code_Near_Call]
;   <- 0xFFF5CCCC (sub_FFF5CBFC) [Code_Near_Call]
; ============================================================================

sub_FFF5CD8B:
  ; XREF IN: 0xFFF4945C(Code_Near_Call), 0xFFF5CBC1(Code_Near_Call), 0xFFF5CCCC(Code_Near_Call)
  FFF5CD8B  6E67              pushm   r6-r7
  FFF5CD8D  60C0              sub     #0Ch, sp
  FFF5CD8F  EF16              mov.l   r1, r6
  FFF5CD91  EF27              mov.l   r2, r7
  FFF5CD93  FB2274EFF9FF      mov.l   #unk_FFF9EF74, r2  ; XREF OUT: 0xFFF9EF74:unk_FFF9EF74
  FFF5CD99  EF01              mov.l   sp, r1
  FFF5CD9B  66C3              mov.l   #0Ch, r3
  FFF5CD9D  7F8F              smovf
  FFF5CD9F  5F64              movu.w  r6, r4
  FFF5CDA1  FD74C403          tst     #3, r4
  FFF5CDA5  2110              bne.b   loc_FFF5CDB5  ; XREF OUT: 0xFFF5CDB5:loc_FFF5CDB5
  FFF5CDA7  EF45              mov.l   r4, r5
  FFF5CDA9  FD748564          div     #64h, r5 ; 'd'
  FFF5CDAD  751564            mul     #64h, r5 ; 'd'
  FFF5CDB0  FF0354            sub     r5, r4, r3
  FFF5CDB3  2110              bne.b   loc_FFF5CDC3  ; XREF OUT: 0xFFF5CDC3:loc_FFF5CDC3
loc_FFF5CDB5:
  ; XREF IN: 0xFFF5CDA5(Code_Near_Jump)
  FFF5CDB5  EF45              mov.l   r4, r5
  FFF5CDB7  FD78859001        div     #190h, r5
  FFF5CDBC  76159001          mul     #190h, r5
  FFF5CDC0  4354              sub     r5, r4
  FFF5CDC2  1F                bne.s   loc_FFF5CDC9  ; XREF OUT: 0xFFF5CDC9:loc_FFF5CDC9
loc_FFF5CDC3:
  ; XREF IN: 0xFFF5CDB3(Code_Near_Jump)
  FFF5CDC3  B00D              movu.b  0Ch+var_B[sp], r5
  FFF5CDC5  6215              add     #1, r5
  FFF5CDC7  800D              mov.b   r5, 0Ch+var_B[sp]
loc_FFF5CDC9:
  ; XREF IN: 0xFFF5CDC2(Code_Near_Jump)
  FFF5CDC9  6602              mov.l   #0, r2
  FFF5CDCB  EF24              mov.l   r2, r4
  FFF5CDCD  6611              mov.l   #1, r1
loc_FFF5CDCF:
  ; XREF IN: 0xFFF5CDEA(Code_Near_Jump)
  FFF5CDCF  FEC403            movu.b  [r4, sp], r3
  FFF5CDD2  FF0537            sub     r3, r7, r5
  FFF5CDD5  DF55              mov.w   r5, r5
  FFF5CDD7  6105              cmp     #0, r5
  FFF5CDD9  2B07              ble.b   loc_FFF5CDE0  ; XREF OUT: 0xFFF5CDE0:loc_FFF5CDE0
  FFF5CDDB  4337              sub     r3, r7
  FFF5CDDD  6211              add     #1, r1
  FFF5CDDF  0D                bra.s   loc_FFF5CDE4  ; XREF OUT: 0xFFF5CDE4:loc_FFF5CDE4
loc_FFF5CDE0:
  ; XREF IN: 0xFFF5CDD9(Code_Near_Jump)
  FFF5CDE0  EF72              mov.l   r7, r2
  FFF5CDE2  66C4              mov.l   #0Ch, r4
loc_FFF5CDE4:
  ; XREF IN: 0xFFF5CDDF(Code_Near_Jump)
  FFF5CDE4  6214              add     #1, r4
  FFF5CDE6  5B44              movu.b  r4, r4
  FFF5CDE8  61C4              cmp     #0Ch, r4
  FFF5CDEA  29E5              blt.b   loc_FFF5CDCF  ; XREF OUT: 0xFFF5CDCF:loc_FFF5CDCF
  FFF5CDEC  5B11              movu.b  r1, r1
  FFF5CDEE  751164            mul     #64h, r1 ; 'd'
  FFF5CDF1  5B22              movu.b  r2, r2
  FFF5CDF3  4B21              add     r2, r1
  FFF5CDF5  5F11              movu.w  r1, r1
  FFF5CDF7  3F6705            rtsd    #14h, r6-r7
