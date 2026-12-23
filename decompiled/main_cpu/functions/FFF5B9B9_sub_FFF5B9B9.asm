; ============================================================================
; Function: sub_FFF5B9B9
; Address:  0xFFF5B9B9 - 0xFFF5BA86 (size=205 bytes, chunks=1)
; Callees (3):
;   -> 0xFFF5BFC3 (sub_FFF5BFC3) [Code_Near_Call]
;   -> 0xFFF1A9C9 (sub_FFF1A9C9) [Code_Near_Call]
;   -> 0xFFF1A9E2 (sub_FFF1A9E2) [Code_Near_Call]
; ============================================================================

sub_FFF5B9B9:
  FFF5B9B9  6E68              pushm   r6-r8
  FFF5B9BB  6040              sub     #4, sp
  FFF5B9BD  C5210907          mov.b   9[r2], 7[r1]
  FFF5B9C1  EF27              mov.l   r2, r7
  FFF5B9C3  EF18              mov.l   r1, r8
  FFF5B9C5  6252              add     #5, r2
  FFF5B9C7  6251              add     #5, r1
  FFF5B9C9  39FA05            bsr.w   sub_FFF5BFC3  ; XREF OUT: 0xFFF5BFC3:sub_FFF5BFC3
  FFF5B9CC  6101              cmp     #0, r1
  FFF5B9CE  3A9900            beq.w   loc_FFF5BA67  ; XREF OUT: 0xFFF5BA67:loc_FFF5BA67
  FFF5B9D1  B0FD              movu.b  3[r7], r5
  FFF5B9D3  6606              mov.l   #0, r6
  FFF5B9D5  7151D0            add     #-30h, r5, r1
  FFF5B9D8  B175              movu.b  4[r7], r5
  FFF5B9DA  63A1              mul     #0Ah, r1
  FFF5B9DC  7155D0            add     #-30h, r5, r5
  FFF5B9DF  4B51              add     r5, r1
  FFF5B9E1  6211              add     #1, r1
  FFF5B9E3  5B11              movu.b  r1, r1
  FFF5B9E5  75513B            cmp     #3Bh, r1 ; ';'
  FFF5B9E8  2B06              ble.b   loc_FFF5B9EE  ; XREF OUT: 0xFFF5B9EE:loc_FFF5B9EE
  FFF5B9EA  6601              mov.l   #0, r1
  FFF5B9EC  6616              mov.l   #1, r6
loc_FFF5B9EE:
  ; XREF IN: 0xFFF5B9E8(Code_Near_Jump)
  FFF5B9EE  05DBEFFB          bsr.a   sub_FFF1A9C9  ; XREF OUT: 0xFFF1A9C9:sub_FFF1A9C9
  FFF5B9F2  FD8415            shlr    #4, r1, r5
  FFF5B9F5  715530            add     #30h, r5, r5 ; '0'
  FFF5B9F8  64F1              and     #0Fh, r1
  FFF5B9FA  C78503            mov.b   r5, 3[r8]
  FFF5B9FD  711530            add     #30h, r1, r5 ; '0'
  FFF5BA00  C78504            mov.b   r5, 4[r8]
  FFF5BA03  6106              cmp     #0, r6
  FFF5BA05  2059              beq.b   loc_FFF5BA5E  ; XREF OUT: 0xFFF5BA5E:loc_FFF5BA5E
  FFF5BA07  5875              movu.b  [r7], r5
  FFF5BA09  7152D0            add     #-30h, r5, r2
  FFF5BA0C  B07D              movu.b  1[r7], r5
  FFF5BA0E  751264            mul     #64h, r2 ; 'd'
  FFF5BA11  7154D0            add     #-30h, r5, r4
  FFF5BA14  B0F5              movu.b  2[r7], r5
  FFF5BA16  63A4              mul     #0Ah, r4
  FFF5BA18  4B42              add     r4, r2
  FFF5BA1A  7155D0            add     #-30h, r5, r5
  FFF5BA1D  4B52              add     r5, r2
  FFF5BA1F  6212              add     #1, r2
  FFF5BA21  5F22              movu.w  r2, r2
  FFF5BA23  7552B4            cmp     #-4Ch, r2
  FFF5BA26  2313              bltu.b  loc_FFF5BA39  ; XREF OUT: 0xFFF5BA39:loc_FFF5BA39
  FFF5BA28  754530            mov.l   #30h, r5 ; '0'
  FFF5BA2B  C78503            mov.b   r5, 3[r8]
  FFF5BA2E  F989023030        mov.w   #3030h, 4[r8]
  FFF5BA33  C78506            mov.b   r5, 6[r8]
  FFF5BA36  7542B4            mov.l   #-4Ch, r2
loc_FFF5BA39:
  ; XREF IN: 0xFFF5BA26(Code_Near_Jump)
  FFF5BA39  EF01              mov.l   sp, r1
  FFF5BA3B  05A7EFFB          bsr.a   sub_FFF1A9E2  ; XREF OUT: 0xFFF1A9E2:sub_FFF1A9E2
  FFF5BA3F  5805              movu.b  4+var_4[sp], r5
  FFF5BA41  64F5              and     #0Fh, r5
  FFF5BA43  715430            add     #30h, r5, r4 ; '0'
  FFF5BA46  C384              mov.b   r4, [r8]
  FFF5BA48  B00C              movu.b  4+var_3[sp], r4
  FFF5BA4A  6844              shlr    #4, r4
  FFF5BA4C  714530            add     #30h, r4, r5 ; '0'
  FFF5BA4F  C78501            mov.b   r5, 1[r8]
  FFF5BA52  B00D              movu.b  4+var_3[sp], r5
  FFF5BA54  64F5              and     #0Fh, r5
  FFF5BA56  715430            add     #30h, r5, r4 ; '0'
  FFF5BA59  C78402            mov.b   r4, 2[r8]
  FFF5BA5C  2E13              bra.b   loc_FFF5BA6F  ; XREF OUT: 0xFFF5BA6F:loc_FFF5BA6F
loc_FFF5BA5E:
  ; XREF IN: 0xFFF5BA05(Code_Near_Jump)
  FFF5BA5E  6633              mov.l   #3, r3
  FFF5BA60  EF81              mov.l   r8, r1
  FFF5BA62  EF72              mov.l   r7, r2
  FFF5BA64  7F8F              smovf
  FFF5BA66  09                bra.s   loc_FFF5BA6F  ; XREF OUT: 0xFFF5BA6F:loc_FFF5BA6F
loc_FFF5BA67:
  ; XREF IN: 0xFFF5B9CE(Code_Near_Jump)
  FFF5BA67  6653              mov.l   #5, r3
  FFF5BA69  EF81              mov.l   r8, r1
  FFF5BA6B  EF72              mov.l   r7, r2
  FFF5BA6D  7F8F              smovf
loc_FFF5BA6F:
  ; XREF IN: 0xFFF5BA5C(Code_Near_Jump), 0xFFF5BA66(Code_Near_Jump)
  FFF5BA6F  6623              mov.l   #2, r3
  FFF5BA71  EF84              mov.l   r8, r4
  FFF5BA73  754220            mov.l   #20h, r2 ; ' '
loc_FFF5BA76:
  ; XREF IN: 0xFFF5BA81(Code_Near_Jump)
  FFF5BA76  5845              movu.b  [r4], r5
  FFF5BA78  755530            cmp     #30h, r5 ; '0'
  FFF5BA7B  18                bne.s   loc_FFF5BA83  ; XREF OUT: 0xFFF5BA83:loc_FFF5BA83
  FFF5BA7C  FD2042            mov.b   r2, [r4+]
  FFF5BA7F  6013              sub     #1, r3
  FFF5BA81  21F5              bne.b   loc_FFF5BA76  ; XREF OUT: 0xFFF5BA76:loc_FFF5BA76
loc_FFF5BA83:
  ; XREF IN: 0xFFF5BA7B(Code_Near_Jump)
  FFF5BA83  3F6804            rtsd    #10h, r6-r8
