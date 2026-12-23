; ============================================================================
; Function: verify_flash_page
; Address:  0x0000040C - 0x00000460 (size=84 bytes, chunks=1)
; Callers (1):
;   <- 0x000003B3 (cmd_dispatch) [Code_Near_Call]
; ============================================================================

verify_flash_page:
  ; XREF IN: 0x000003B3(Code_Near_Call)
  0000040C  7EA6              push.l  r6
  0000040E  B01C              movu.b  1[r1], r4
  00000410  B095              movu.b  2[r1], r5
  00000412  6D04              shll    #10h, r4
  00000414  6C85              shll    #8, r5
  00000416  4B54              add     r5, r4
  00000418  EF26              mov.l   r2, r6
  0000041A  7042000000FF      add     #-1000000h, r4, r2
  00000420  491203            add     3[r1], r2
  00000423  6241              add     #4, r1
  00000425  660F              mov.l   #0, r15
  00000427  EFF3              mov.l   r15, r3
loc_429:
  ; XREF IN: 0x0000043C(Code_Near_Jump)
  00000429  FEC324            movu.b  [r3, r2], r4
  0000042C  FEC315            movu.b  [r3, r1], r5
  0000042F  4745              cmp     r4, r5
  00000431  15                beq.s   loc_436  ; XREF OUT: 0x00000436:loc_436
  00000432  F86401            mov.b   #1, [r6]
  00000435  09                bra.s   loc_43E  ; XREF OUT: 0x0000043E:loc_43E
loc_436:
  ; XREF IN: 0x00000431(Code_Near_Jump)
  00000436  6213              add     #1, r3
  00000438  76030001          cmp     #100h, r3
  0000043C  23ED              bltu.b  loc_429  ; XREF OUT: 0x00000429:loc_429
loc_43E:
  ; XREF IN: 0x00000435(Code_Near_Jump)
  0000043E  740200FFFF00      cmp     #0FFFF00h, r2
  00000444  2317              bltu.b  loc_45B  ; XREF OUT: 0x0000045B:loc_45B
  00000446  5865              movu.b  [r6], r5
  00000448  6105              cmp     #0, r5
  0000044A  200F              beq.b   loc_459  ; XREF OUT: 0x00000459:loc_459
  0000044C  FB5200000000      mov.l   #ram_verify_fail_hook, r5  ; XREF OUT: 0x00000000:ram_verify_fail_hook
  00000452  7F15              jsr     r5
  00000454  6101              cmp     #0, r1
  00000456  13                beq.s   loc_459  ; XREF OUT: 0x00000459:loc_459
loc_457:
  ; XREF IN: 0x00000457(Code_Near_Jump)
  00000457  2E00              bra.b   loc_457  ; XREF OUT: 0x00000457:loc_457
loc_459:
  ; XREF IN: 0x0000044A(Code_Near_Jump), 0x00000456(Code_Near_Jump)
  00000459  586F              movu.b  [r6], r15
loc_45B:
  ; XREF IN: 0x00000444(Code_Near_Jump)
  0000045B  EFF1              mov.l   r15, r1
  0000045D  3F6601            rtsd    #4, r6-r6
