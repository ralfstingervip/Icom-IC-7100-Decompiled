; ============================================================================
; Function: sub_FFF5CD2A
; Address:  0xFFF5CD2A - 0xFFF5CD8B (size=97 bytes, chunks=1)
; Callers (7):
;   <- 0xFFF49401 (sub_FFF493EC) [Code_Near_Call]
;   <- 0xFFF4941D (sub_FFF493EC) [Code_Near_Call]
;   <- 0xFFF4943D (sub_FFF49426) [Code_Near_Call]
;   <- 0xFFF5CB79 (sub_FFF5CB18) [Code_Near_Call]
;   <- 0xFFF5CBA1 (sub_FFF5CB18) [Code_Near_Call]
;   <- 0xFFF5CC84 (sub_FFF5CBFC) [Code_Near_Call]
;   <- 0xFFF5CCAC (sub_FFF5CBFC) [Code_Near_Call]
; ============================================================================

sub_FFF5CD2A:
  ; XREF IN: 0xFFF49401(Code_Near_Call), 0xFFF4941D(Code_Near_Call), 0xFFF4943D(Code_Near_Call), 0xFFF5CB79(Code_Near_Call), 0xFFF5CBA1(Code_Near_Call), 0xFFF5CC84(Code_Near_Call), 0xFFF5CCAC(Code_Near_Call)
  FFF5CD2A  6E68              pushm   r6-r8
  FFF5CD2C  60C0              sub     #0Ch, sp
  FFF5CD2E  EF16              mov.l   r1, r6
  FFF5CD30  5B27              movu.b  r2, r7
  FFF5CD32  EF38              mov.l   r3, r8
  FFF5CD34  FB2268EFF9FF      mov.l   #unk_FFF9EF68, r2  ; XREF OUT: 0xFFF9EF68:unk_FFF9EF68
  FFF5CD3A  EF01              mov.l   sp, r1
  FFF5CD3C  66C3              mov.l   #0Ch, r3
  FFF5CD3E  7F8F              smovf
  FFF5CD40  5F65              movu.w  r6, r5
  FFF5CD42  FD74C503          tst     #3, r5
  FFF5CD46  2110              bne.b   loc_FFF5CD56  ; XREF OUT: 0xFFF5CD56:loc_FFF5CD56
  FFF5CD48  EF54              mov.l   r5, r4
  FFF5CD4A  FD748464          div     #64h, r4 ; 'd'
  FFF5CD4E  751464            mul     #64h, r4 ; 'd'
  FFF5CD51  FF0345            sub     r4, r5, r3
  FFF5CD54  2110              bne.b   loc_FFF5CD64  ; XREF OUT: 0xFFF5CD64:loc_FFF5CD64
loc_FFF5CD56:
  ; XREF IN: 0xFFF5CD46(Code_Near_Jump)
  FFF5CD56  EF54              mov.l   r5, r4
  FFF5CD58  FD78849001        div     #190h, r4
  FFF5CD5D  76149001          mul     #190h, r4
  FFF5CD61  4345              sub     r4, r5
  FFF5CD63  1F                bne.s   loc_FFF5CD6A  ; XREF OUT: 0xFFF5CD6A:loc_FFF5CD6A
loc_FFF5CD64:
  ; XREF IN: 0xFFF5CD54(Code_Near_Jump)
  FFF5CD64  B00D              movu.b  0Ch+var_B[sp], r5
  FFF5CD66  6215              add     #1, r5
  FFF5CD68  800D              mov.b   r5, 0Ch+var_B[sp]
loc_FFF5CD6A:
  ; XREF IN: 0xFFF5CD63(Code_Near_Jump)
  FFF5CD6A  6602              mov.l   #0, r2
  FFF5CD6C  6117              cmp     #1, r7
  FFF5CD6E  2B16              ble.b   loc_FFF5CD84  ; XREF OUT: 0xFFF5CD84:loc_FFF5CD84
  FFF5CD70  6017              sub     #1, r7
  FFF5CD72  5B71              movu.b  r7, r1
  FFF5CD74  6603              mov.l   #0, r3
  FFF5CD76  EF04              mov.l   sp, r4
  FFF5CD78  08                bra.s   loc_FFF5CD80  ; XREF OUT: 0xFFF5CD80:loc_FFF5CD80
loc_FFF5CD79:
  ; XREF IN: 0xFFF5CD82(Code_Near_Jump)
  FFF5CD79  FD3845            movu.b  [r4+], r5
  FFF5CD7C  6213              add     #1, r3
  FFF5CD7E  4B52              add     r5, r2
loc_FFF5CD80:
  ; XREF IN: 0xFFF5CD78(Code_Near_Jump)
  FFF5CD80  4713              cmp     r1, r3
  FFF5CD82  29F7              blt.b   loc_FFF5CD79  ; XREF OUT: 0xFFF5CD79:loc_FFF5CD79
loc_FFF5CD84:
  ; XREF IN: 0xFFF5CD6E(Code_Near_Jump)
  FFF5CD84  5B81              movu.b  r8, r1
  FFF5CD86  4B21              add     r2, r1
  FFF5CD88  3F6806            rtsd    #18h, r6-r8
