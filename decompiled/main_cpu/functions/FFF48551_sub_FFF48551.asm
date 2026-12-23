; ============================================================================
; Function: sub_FFF48551
; Address:  0xFFF48551 - 0xFFF48627 (size=214 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF49062 (sub_FFF49014) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF483D9 (sub_FFF483D9) [Code_Near_Call]
; ============================================================================

sub_FFF48551:
  ; XREF IN: 0xFFF49062(Code_Near_Call)
  FFF48551  6E69              pushm   r6-r9
  FFF48553  60C0              sub     #0Ch, sp
  FFF48555  EF39              mov.l   r3, r9
  FFF48557  EF28              mov.l   r2, r8
  FFF48559  EF16              mov.l   r1, r6
  FFF4855B  FB2292EEF9FF      mov.l   #unk_FFF9EE92, r2  ; XREF OUT: 0xFFF9EE92:unk_FFF9EE92
  FFF48561  EF01              mov.l   sp, r1
  FFF48563  66C3              mov.l   #0Ch, r3
  FFF48565  6617              mov.l   #1, r7
  FFF48567  7F8F              smovf
  FFF48569  6603              mov.l   #0, r3
  FFF4856B  6642              mov.l   #4, r2
  FFF4856D  EF61              mov.l   r6, r1
  FFF4856F  396AFE            bsr.w   sub_FFF483D9  ; XREF OUT: 0xFFF483D9:sub_FFF483D9
  FFF48572  6101              cmp     #0, r1
  FFF48574  3BAE00            bne.w   loc_FFF48622  ; XREF OUT: 0xFFF48622:loc_FFF48622
  FFF48577  6603              mov.l   #0, r3
  FFF48579  6622              mov.l   #2, r2
  FFF4857B  EF81              mov.l   r8, r1
  FFF4857D  395CFE            bsr.w   sub_FFF483D9  ; XREF OUT: 0xFFF483D9:sub_FFF483D9
  FFF48580  6101              cmp     #0, r1
  FFF48582  3BA000            bne.w   loc_FFF48622  ; XREF OUT: 0xFFF48622:loc_FFF48622
  FFF48585  6603              mov.l   #0, r3
  FFF48587  6622              mov.l   #2, r2
  FFF48589  EF91              mov.l   r9, r1
  FFF4858B  394EFE            bsr.w   sub_FFF483D9  ; XREF OUT: 0xFFF483D9:sub_FFF483D9
  FFF4858E  6101              cmp     #0, r1
  FFF48590  3B9200            bne.w   loc_FFF48622  ; XREF OUT: 0xFFF48622:loc_FFF48622
  FFF48593  5885              movu.b  [r8], r5
  FFF48595  7154D0            add     #-30h, r5, r4
  FFF48598  598501            movu.b  1[r8], r5
  FFF4859B  63A4              mul     #0Ah, r4
  FFF4859D  7155D0            add     #-30h, r5, r5
  FFF485A0  4B45              add     r4, r5
  FFF485A2  5B55              movu.b  r5, r5
  FFF485A4  6115              cmp     #1, r5
  FFF485A6  297A              blt.b   loc_FFF48620  ; XREF OUT: 0xFFF48620:loc_FFF48620
  FFF485A8  61C5              cmp     #0Ch, r5
  FFF485AA  2A76              bgt.b   loc_FFF48620  ; XREF OUT: 0xFFF48620:loc_FFF48620
  FFF485AC  7151FF            add     #-1, r5, r1
  FFF485AF  6607              mov.l   #0, r7
  FFF485B1  FD3864            movu.b  [r6+], r4
  FFF485B4  FB26D0            mov.l   #-30h, r2
  FFF485B7  FF2542            add     r4, r2, r5
  FFF485BA  FD3864            movu.b  [r6+], r4
  FFF485BD  7615E803          mul     #3E8h, r5
  FFF485C1  EF53              mov.l   r5, r3
  FFF485C3  FF2542            add     r4, r2, r5
  FFF485C6  751564            mul     #64h, r5 ; 'd'
  FFF485C9  4B53              add     r5, r3
  FFF485CB  5865              movu.b  [r6], r5
  FFF485CD  4B25              add     r2, r5
  FFF485CF  63A5              mul     #0Ah, r5
  FFF485D1  4B53              add     r5, r3
  FFF485D3  B06D              movu.b  1[r6], r5
  FFF485D5  4B25              add     r2, r5
  FFF485D7  4B53              add     r5, r3
  FFF485D9  5F34              movu.w  r3, r4
  FFF485DB  FD74C403          tst     #3, r4
  FFF485DF  2110              bne.b   loc_FFF485EF  ; XREF OUT: 0xFFF485EF:loc_FFF485EF
  FFF485E1  EF45              mov.l   r4, r5
  FFF485E3  FD748564          div     #64h, r5 ; 'd'
  FFF485E7  751564            mul     #64h, r5 ; 'd'
  FFF485EA  FF0354            sub     r5, r4, r3
  FFF485ED  2110              bne.b   loc_FFF485FD  ; XREF OUT: 0xFFF485FD:loc_FFF485FD
loc_FFF485EF:
  ; XREF IN: 0xFFF485DF(Code_Near_Jump)
  FFF485EF  EF45              mov.l   r4, r5
  FFF485F1  FD78859001        div     #190h, r5
  FFF485F6  76159001          mul     #190h, r5
  FFF485FA  4354              sub     r5, r4
  FFF485FC  1F                bne.s   loc_FFF48603  ; XREF OUT: 0xFFF48603:loc_FFF48603
loc_FFF485FD:
  ; XREF IN: 0xFFF485ED(Code_Near_Jump)
  FFF485FD  B00D              movu.b  0Ch+var_B[sp], r5
  FFF485FF  6215              add     #1, r5
  FFF48601  800D              mov.b   r5, 0Ch+var_B[sp]
loc_FFF48603:
  ; XREF IN: 0xFFF485FC(Code_Near_Jump)
  FFF48603  5895              movu.b  [r9], r5
  FFF48605  7154D0            add     #-30h, r5, r4
  FFF48608  599501            movu.b  1[r9], r5
  FFF4860B  63A4              mul     #0Ah, r4
  FFF4860D  7155D0            add     #-30h, r5, r5
  FFF48610  4B54              add     r5, r4
  FFF48612  5B44              movu.b  r4, r4
  FFF48614  6104              cmp     #0, r4
  FFF48616  12                beq.s   loc_FFF48620  ; XREF OUT: 0xFFF48620:loc_FFF48620
  FFF48617  5B11              movu.b  r1, r1
  FFF48619  FEC105            movu.b  [r1, sp], r5
  FFF4861C  4754              cmp     r5, r4
  FFF4861E  2B04              ble.b   loc_FFF48622  ; XREF OUT: 0xFFF48622:loc_FFF48622
loc_FFF48620:
  ; XREF IN: 0xFFF485A6(Code_Near_Jump), 0xFFF485AA(Code_Near_Jump), 0xFFF48616(Code_Near_Jump)
  FFF48620  6617              mov.l   #1, r7
loc_FFF48622:
  ; XREF IN: 0xFFF48574(Code_Near_Jump), 0xFFF48582(Code_Near_Jump), 0xFFF48590(Code_Near_Jump), 0xFFF4861E(Code_Near_Jump)
  FFF48622  EF71              mov.l   r7, r1
  FFF48624  3F6907            rtsd    #1Ch, r6-r9
