; ============================================================================
; Function: sub_FFF1A734
; Address:  0xFFF1A734 - 0xFFF1A79B (size=103 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF1A84F (sub_FFF1A79B) [Code_Near_Call]
;   <- 0xFFF1A895 (sub_FFF1A79B) [Code_Near_Call]
; ============================================================================

sub_FFF1A734:
  ; XREF IN: 0xFFF1A84F(Code_Near_Call), 0xFFF1A895(Code_Near_Call)
  FFF1A734  6E68              pushm   r6-r8
  FFF1A736  EF45              mov.l   r4, r5
  FFF1A738  FB4262340000      mov.l   #byte_3462, r4  ; XREF OUT: 0x00003462:byte_3462
  FFF1A73E  EF18              mov.l   r1, r8
  FFF1A740  EF21              mov.l   r2, r1
  FFF1A742  8C02              mov.b   arg_0[sp], r2
  FFF1A744  CD4F06            mov.b   6[r4], r15
  FFF1A747  5F37              movu.w  r3, r7
  FFF1A749  B143              movu.b  4[r4], r3
  FFF1A74B  CF55              mov.b   r5, r5
  FFF1A74D  FF245F            add     r5, r15, r4
  FFF1A750  FF252F            add     r2, r15, r5
  FFF1A753  4F34              mul     r3, r4
  FFF1A755  4F35              mul     r3, r5
  FFF1A757  EF46              mov.l   r4, r6
  FFF1A759  FF2F74            add     r7, r4, r15
  FFF1A75C  FF2475            add     r7, r5, r4
  FFF1A75F  5F11              movu.w  r1, r1
  FFF1A761  6A11              shar    #1, r1
  FFF1A763  474F              cmp     r4, r15
  FFF1A765  2809              bge.b   loc_FFF1A76E  ; XREF OUT: 0xFFF1A76E:loc_FFF1A76E
  FFF1A767  FF0314            sub     r1, r4, r3
  FFF1A76A  FF22F1            add     r15, r1, r2
  FFF1A76D  0F                bra.s   loc_FFF1A774  ; XREF OUT: 0xFFF1A774:loc_FFF1A774
loc_FFF1A76E:
  ; XREF IN: 0xFFF1A765(Code_Near_Jump)
  FFF1A76E  FF031F            sub     r1, r15, r3
  FFF1A771  FF2241            add     r4, r1, r2
loc_FFF1A774:
  ; XREF IN: 0xFFF1A76D(Code_Near_Jump)
  FFF1A774  D78601            mov.w   r6, 2[r8]
  FFF1A777  D78502            mov.w   r5, 4[r8]
  FFF1A77A  D78303            mov.w   r3, 6[r8]
  FFF1A77D  FF0432            sub     r3, r2, r4
  FFF1A780  4B23              add     r2, r3
  FFF1A782  4B56              add     r5, r6
  FFF1A784  FD748302          div     #2, r3
  FFF1A788  FD748602          div     #2, r6
  FFF1A78C  D78204            mov.w   r2, 8[r8]
  FFF1A78F  D78405            mov.w   r4, 0Ah[r8]
  FFF1A792  D78306            mov.w   r3, 0Ch[r8]
  FFF1A795  D78607            mov.w   r6, 0Eh[r8]
  FFF1A798  3F6803            rtsd    #0Ch, r6-r8
