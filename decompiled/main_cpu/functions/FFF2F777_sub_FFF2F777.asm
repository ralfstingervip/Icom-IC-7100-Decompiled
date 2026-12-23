; ============================================================================
; Function: sub_FFF2F777
; Address:  0xFFF2F777 - 0xFFF2F813 (size=156 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF30134 (sub_FFF3006C) [Code_Near_Call]
;   <- 0xFFF306B6 (sub_FFF30325) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF2BE21 (sub_FFF2BE21) [Code_Near_Call]
;   -> 0xFFF1B387 (sub_FFF1B387) [Code_Near_Call]
; ============================================================================

sub_FFF2F777:
  ; XREF IN: 0xFFF30134(Code_Near_Call), 0xFFF306B6(Code_Near_Call)
  FFF2F777  6E68              pushm   r6-r8
  FFF2F779  711713            add     #13h, r1, r7
  FFF2F77C  EF16              mov.l   r1, r6
  FFF2F77E  EF71              mov.l   r7, r1
  FFF2F780  66D3              mov.l   #0Dh, r3
  FFF2F782  754220            mov.l   #20h, r2 ; ' '
  FFF2F785  7F88              sstr.b
  FFF2F787  716801            add     #1, r6, r8
  FFF2F78A  EF81              mov.l   r8, r1
  FFF2F78C  754312            mov.l   #12h, r3
  FFF2F78F  754220            mov.l   #20h, r2 ; ' '
  FFF2F792  7F88              sstr.b
  FFF2F794  FB521DD60000      mov.l   #byte_D61D, r5  ; XREF OUT: 0x0000D61D:byte_D61D
  FFF2F79A  F55748            btst    #7, 48h[r5].b
  FFF2F79D  2173              bne.b   loc_FFF2F810  ; XREF OUT: 0xFFF2F810:loc_FFF2F810
  FFF2F79F  EF71              mov.l   r7, r1
  FFF2F7A1  FB22A6340000      mov.l   #byte_34A6, r2  ; XREF OUT: 0x000034A6:byte_34A6
  FFF2F7A7  66C3              mov.l   #0Ch, r3
  FFF2F7A9  7F8F              smovf
  FFF2F7AB  3976C6            bsr.w   sub_FFF2BE21  ; XREF OUT: 0xFFF2BE21:sub_FFF2BE21
  FFF2F7AE  EF13              mov.l   r1, r3
  FFF2F7B0  EF71              mov.l   r7, r1
  FFF2F7B2  66C2              mov.l   #0Ch, r2
  FFF2F7B4  05D3BBFE          bsr.a   sub_FFF1B387  ; XREF OUT: 0xFFF1B387:sub_FFF1B387
  FFF2F7B8  6181              cmp     #8, r1
  FFF2F7BA  2525              bleu.b  loc_FFF2F7DF  ; XREF OUT: 0xFFF2F7DF:loc_FFF2F7DF
  FFF2F7BC  71651C            add     #1Ch, r6, r5
  FFF2F7BF  71641B            add     #1Bh, r6, r4
  FFF2F7C2  6643              mov.l   #4, r3
  FFF2F7C4  4745              cmp     r4, r5
  FFF2F7C6  2A0A              bgt.b   loc_FFF2F7D0  ; XREF OUT: 0xFFF2F7D0:loc_FFF2F7D0
  FFF2F7C8  EF51              mov.l   r5, r1
  FFF2F7CA  EF42              mov.l   r4, r2
  FFF2F7CC  7F8F              smovf
  FFF2F7CE  2E0E              bra.b   loc_FFF2F7DC  ; XREF OUT: 0xFFF2F7DC:loc_FFF2F7DC
loc_FFF2F7D0:
  ; XREF IN: 0xFFF2F7C6(Code_Near_Jump)
  FFF2F7D0  FF2153            add     r5, r3, r1
  FFF2F7D3  FF2243            add     r4, r3, r2
  FFF2F7D6  6011              sub     #1, r1
  FFF2F7D8  6012              sub     #1, r2
  FFF2F7DA  7F8B              smovb
loc_FFF2F7DC:
  ; XREF IN: 0xFFF2F7CE(Code_Near_Jump)
  FFF2F7DC  3CEB2F            mov.b   #2Fh, 1Bh[r6] ; '/'
loc_FFF2F7DF:
  ; XREF IN: 0xFFF2F7BA(Code_Near_Jump)
  FFF2F7DF  EF81              mov.l   r8, r1
  FFF2F7E1  FB221DD60000      mov.l   #byte_D61D, r2  ; XREF OUT: 0x0000D61D:byte_D61D
  FFF2F7E7  754312            mov.l   #12h, r3
  FFF2F7EA  7F8F              smovf
  FFF2F7EC  3935C6            bsr.w   sub_FFF2BE21  ; XREF OUT: 0xFFF2BE21:sub_FFF2BE21
  FFF2F7EF  EF13              mov.l   r1, r3
  FFF2F7F1  EF81              mov.l   r8, r1
  FFF2F7F3  754212            mov.l   #12h, r2
  FFF2F7F6  0591BBFE          bsr.a   sub_FFF1B387  ; XREF OUT: 0xFFF1B387:sub_FFF1B387
  FFF2F7FA  6101              cmp     #0, r1
  FFF2F7FC  1F                bne.s   loc_FFF2F803  ; XREF OUT: 0xFFF2F803:loc_FFF2F803
  FFF2F7FD  F86401            mov.b   #1, [r6]
  FFF2F800  3F6803            rtsd    #0Ch, r6-r8
loc_FFF2F803:
  ; XREF IN: 0xFFF2F7FC(Code_Near_Jump)
  FFF2F803  FB421AD60000      mov.l   #byte_D61A, r4  ; XREF OUT: 0x0000D61A:byte_D61A
  FFF2F809  B04D              movu.b  1[r4], r5
  FFF2F80B  6105              cmp     #0, r5
  FFF2F80D  FCD060            sceq.b  [r6]
loc_FFF2F810:
  ; XREF IN: 0xFFF2F79D(Code_Near_Jump)
  FFF2F810  3F6803            rtsd    #0Ch, r6-r8
