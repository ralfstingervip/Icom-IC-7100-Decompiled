; ============================================================================
; Function: sub_FFF4A071
; Address:  0xFFF4A071 - 0xFFF4A09D (size=44 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF49B8A (sub_FFF499A6) [Code_Near_Call]
; ============================================================================

sub_FFF4A071:
  ; XREF IN: 0xFFF49B8A(Code_Near_Call)
  FFF4A071  6E67              pushm   r6-r7
  FFF4A073  B305              movu.b  arg_0[sp], r5
  FFF4A075  5B37              movu.b  r3, r7
  FFF4A077  5B46              movu.b  r4, r6
  FFF4A079  EF53              mov.l   r5, r3
  FFF4A07B  7154FF            add     #-1, r5, r4
  FFF4A07E  EF2F              mov.l   r2, r15
  FFF4A080  6602              mov.l   #0, r2
  FFF4A082  2E12              bra.b   loc_FFF4A094  ; XREF OUT: 0xFFF4A094:loc_FFF4A094
loc_FFF4A084:
  ; XREF IN: 0xFFF4A098(Code_Near_Jump)
  FFF4A084  4726              cmp     r2, r6
  FFF4A086  1E                bne.s   loc_FFF4A08C  ; XREF OUT: 0xFFF4A08C:loc_FFF4A08C
  FFF4A087  4B3F              add     r3, r15
  FFF4A089  4B42              add     r4, r2
  FFF4A08B  0F                bra.s   loc_FFF4A092  ; XREF OUT: 0xFFF4A092:loc_FFF4A092
loc_FFF4A08C:
  ; XREF IN: 0xFFF4A086(Code_Near_Jump)
  FFF4A08C  FD38F5            movu.b  [r15+], r5
  FFF4A08F  FD2015            mov.b   r5, [r1+]
loc_FFF4A092:
  ; XREF IN: 0xFFF4A08B(Code_Near_Jump)
  FFF4A092  6212              add     #1, r2
loc_FFF4A094:
  ; XREF IN: 0xFFF4A082(Code_Near_Jump)
  FFF4A094  5B22              movu.b  r2, r2
  FFF4A096  4772              cmp     r7, r2
  FFF4A098  29EC              blt.b   loc_FFF4A084  ; XREF OUT: 0xFFF4A084:loc_FFF4A084
  FFF4A09A  3F6702            rtsd    #8, r6-r7
