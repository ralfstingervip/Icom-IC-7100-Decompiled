; ============================================================================
; Function: sub_FFF3E44D
; Address:  0xFFF3E44D - 0xFFF3E4A3 (size=86 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF3E735 (sub_FFF3E6A9) [Code_Near_Call]
; ============================================================================

sub_FFF3E44D:
  ; XREF IN: 0xFFF3E735(Code_Near_Call)
  FFF3E44D  6E68              pushm   r6-r8
  FFF3E44F  EF37              mov.l   r3, r7
  FFF3E451  FB82F8090000      mov.l   #byte_9F8, r8  ; XREF OUT: 0x000009F8:byte_9F8
  FFF3E457  EF1F              mov.l   r1, r15
  FFF3E459  ED8402            mov.l   8[r8], r4
  FFF3E45C  ED8303            mov.l   0Ch[r8], r3
  FFF3E45F  5881              movu.b  [r8], r1
  FFF3E461  F87400            mov.b   #0, [r7]
  FFF3E464  F82400            mov.b   #0, [r2]
  FFF3E467  EF26              mov.l   r2, r6
  FFF3E469  ED8208            mov.l   20h[r8], r2
  FFF3E46C  6A11              shar    #1, r1
  FFF3E46E  EC25              mov.l   [r2], r5
  FFF3E470  6105              cmp     #0, r5
  FFF3E472  252C              bleu.b  loc_FFF3E49E  ; XREF OUT: 0xFFF3E49E:loc_FFF3E49E
  FFF3E474  4734              cmp     r3, r4
  FFF3E476  250B              bleu.b  loc_FFF3E481  ; XREF OUT: 0xFFF3E481:loc_FFF3E481
  FFF3E478  FC0745            neg     r4, r5
  FFF3E47B  6604              mov.l   #0, r4
  FFF3E47D  4B53              add     r5, r3
  FFF3E47F  4B5F              add     r5, r15
loc_FFF3E481:
  ; XREF IN: 0xFFF3E476(Code_Near_Jump)
  FFF3E481  474F              cmp     r4, r15
  FFF3E483  2209              bgeu.b  loc_FFF3E48C  ; XREF OUT: 0xFFF3E48C:loc_FFF3E48C
  FFF3E485  6601              mov.l   #0, r1
  FFF3E487  F86401            mov.b   #1, [r6]
  FFF3E48A  2E14              bra.b   loc_FFF3E49E  ; XREF OUT: 0xFFF3E49E:loc_FFF3E49E
loc_FFF3E48C:
  ; XREF IN: 0xFFF3E483(Code_Near_Jump)
  FFF3E48C  47F3              cmp     r15, r3
  FFF3E48E  2208              bgeu.b  loc_FFF3E496  ; XREF OUT: 0xFFF3E496:loc_FFF3E496
  FFF3E490  6601              mov.l   #0, r1
  FFF3E492  F87401            mov.b   #1, [r7]
  FFF3E495  09                bra.s   loc_FFF3E49E  ; XREF OUT: 0xFFF3E49E:loc_FFF3E49E
loc_FFF3E496:
  ; XREF IN: 0xFFF3E48E(Code_Near_Jump)
  FFF3E496  FF014F            sub     r4, r15, r1
  FFF3E499  06A1098101        divu    4[r8].l, r1
loc_FFF3E49E:
  ; XREF IN: 0xFFF3E472(Code_Near_Jump), 0xFFF3E48A(Code_Near_Jump), 0xFFF3E495(Code_Near_Jump)
  FFF3E49E  5B11              movu.b  r1, r1
  FFF3E4A0  3F6803            rtsd    #0Ch, r6-r8
