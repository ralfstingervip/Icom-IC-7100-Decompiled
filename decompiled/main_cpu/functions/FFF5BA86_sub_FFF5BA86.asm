; ============================================================================
; Function: sub_FFF5BA86
; Address:  0xFFF5BA86 - 0xFFF5BB17 (size=145 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF5BFC3 (sub_FFF5BFC3) [Code_Near_Call]
;   -> 0xFFF1A9C9 (sub_FFF1A9C9) [Code_Near_Call]
; ============================================================================

sub_FFF5BA86:
  FFF5BA86  6E68              pushm   r6-r8
  FFF5BA88  C5210806          mov.b   8[r2], 6[r1]
  FFF5BA8C  EF27              mov.l   r2, r7
  FFF5BA8E  EF18              mov.l   r1, r8
  FFF5BA90  6242              add     #4, r2
  FFF5BA92  6241              add     #4, r1
  FFF5BA94  392F05            bsr.w   sub_FFF5BFC3  ; XREF OUT: 0xFFF5BFC3:sub_FFF5BFC3
  FFF5BA97  6101              cmp     #0, r1
  FFF5BA99  2070              beq.b   loc_FFF5BB09  ; XREF OUT: 0xFFF5BB09:loc_FFF5BB09
  FFF5BA9B  B0F5              movu.b  2[r7], r5
  FFF5BA9D  6606              mov.l   #0, r6
  FFF5BA9F  7151D0            add     #-30h, r5, r1
  FFF5BAA2  63A1              mul     #0Ah, r1
  FFF5BAA4  497103            add     3[r7], r1
  FFF5BAA7  7211D100          add     #0D1h, r1, r1
  FFF5BAAB  5B11              movu.b  r1, r1
  FFF5BAAD  75513B            cmp     #3Bh, r1 ; ';'
  FFF5BAB0  2B06              ble.b   loc_FFF5BAB6  ; XREF OUT: 0xFFF5BAB6:loc_FFF5BAB6
  FFF5BAB2  6601              mov.l   #0, r1
  FFF5BAB4  6616              mov.l   #1, r6
loc_FFF5BAB6:
  ; XREF IN: 0xFFF5BAB0(Code_Near_Jump)
  FFF5BAB6  0513EFFB          bsr.a   sub_FFF1A9C9  ; XREF OUT: 0xFFF1A9C9:sub_FFF1A9C9
  FFF5BABA  FD8415            shlr    #4, r1, r5
  FFF5BABD  715530            add     #30h, r5, r5 ; '0'
  FFF5BAC0  64F1              and     #0Fh, r1
  FFF5BAC2  C78502            mov.b   r5, 2[r8]
  FFF5BAC5  711530            add     #30h, r1, r5 ; '0'
  FFF5BAC8  C78503            mov.b   r5, 3[r8]
  FFF5BACB  6106              cmp     #0, r6
  FFF5BACD  2039              beq.b   loc_FFF5BB06  ; XREF OUT: 0xFFF5BB06:loc_FFF5BB06
  FFF5BACF  5875              movu.b  [r7], r5
  FFF5BAD1  7151D0            add     #-30h, r5, r1
  FFF5BAD4  63A1              mul     #0Ah, r1
  FFF5BAD6  497101            add     1[r7], r1
  FFF5BAD9  7211D100          add     #0D1h, r1, r1
  FFF5BADD  5B11              movu.b  r1, r1
  FFF5BADF  75515A            cmp     #5Ah, r1 ; 'Z'
  FFF5BAE2  230F              bltu.b  loc_FFF5BAF1  ; XREF OUT: 0xFFF5BAF1:loc_FFF5BAF1
  FFF5BAE4  F989013030        mov.w   #3030h, 2[r8]
  FFF5BAE9  F989023030        mov.w   #3030h, 4[r8]
  FFF5BAEE  75415A            mov.l   #5Ah, r1 ; 'Z'
loc_FFF5BAF1:
  ; XREF IN: 0xFFF5BAE2(Code_Near_Jump)
  FFF5BAF1  05D8EEFB          bsr.a   sub_FFF1A9C9  ; XREF OUT: 0xFFF1A9C9:sub_FFF1A9C9
  FFF5BAF5  FD8415            shlr    #4, r1, r5
  FFF5BAF8  715530            add     #30h, r5, r5 ; '0'
  FFF5BAFB  64F1              and     #0Fh, r1
  FFF5BAFD  C385              mov.b   r5, [r8]
  FFF5BAFF  711530            add     #30h, r1, r5 ; '0'
  FFF5BB02  C78501            mov.b   r5, 1[r8]
  FFF5BB05  0E                bra.s   loc_FFF5BB0B  ; XREF OUT: 0xFFF5BB0B:loc_FFF5BB0B
loc_FFF5BB06:
  ; XREF IN: 0xFFF5BACD(Code_Near_Jump)
  FFF5BB06  D078              mov.w   [r7], [r8]
  FFF5BB08  0B                bra.s   loc_FFF5BB0B  ; XREF OUT: 0xFFF5BB0B:loc_FFF5BB0B
loc_FFF5BB09:
  ; XREF IN: 0xFFF5BA99(Code_Near_Jump)
  FFF5BB09  E078              mov.l   [r7], [r8]
loc_FFF5BB0B:
  ; XREF IN: 0xFFF5BB05(Code_Near_Jump), 0xFFF5BB08(Code_Near_Jump)
  FFF5BB0B  5885              movu.b  [r8], r5
  FFF5BB0D  755530            cmp     #30h, r5 ; '0'
  FFF5BB10  1C                bne.s   loc_FFF5BB14  ; XREF OUT: 0xFFF5BB14:loc_FFF5BB14
  FFF5BB11  F88420            mov.b   #20h, [r8] ; ' '
loc_FFF5BB14:
  ; XREF IN: 0xFFF5BB10(Code_Near_Jump)
  FFF5BB14  3F6803            rtsd    #0Ch, r6-r8
