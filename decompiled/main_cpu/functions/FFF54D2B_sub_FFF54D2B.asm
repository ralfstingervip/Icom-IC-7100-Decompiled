; ============================================================================
; Function: sub_FFF54D2B
; Address:  0xFFF54D2B - 0xFFF54D60 (size=53 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF5B635 (sub_FFF5B624) [Code_Near_Call]
;   <- 0xFFF5B83D (sub_FFF5B74F) [Code_Near_Call]
;   <- 0xFFF5C628 (sub_FFF5C4C1) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF56523 (sub_FFF56523) [Code_Near_Call]
;   -> 0xFFF54D1B (sub_FFF54D1B) [Code_Near_Call]
; ============================================================================

sub_FFF54D2B:
  ; XREF IN: 0xFFF5B635(Code_Near_Call), 0xFFF5B83D(Code_Near_Call), 0xFFF5C628(Code_Near_Call)
  FFF54D2B  7EA6              push.l  r6
  FFF54D2D  6080              sub     #8, sp
  FFF54D2F  5B16              movu.b  r1, r6
  FFF54D31  6603              mov.l   #0, r3
  FFF54D33  EF02              mov.l   sp, r2
  FFF54D35  710104            add     #8+var_4, sp, r1
  FFF54D38  05EB1700          bsr.a   sub_FFF56523  ; XREF OUT: 0xFFF56523:sub_FFF56523
  FFF54D3C  B105              movu.b  8+var_4[sp], r5
  FFF54D3E  6125              cmp     #2, r5
  FFF54D40  19                bne.s   loc_FFF54D49  ; XREF OUT: 0xFFF54D49:loc_FFF54D49
  FFF54D41  5804              movu.b  8+var_8[sp], r4
  FFF54D43  6104              cmp     #0, r4
  FFF54D45  11                beq.s   loc_FFF54D4E  ; XREF OUT: 0xFFF54D4E:loc_FFF54D4E
  FFF54D46  4764              cmp     r6, r4
  FFF54D48  16                beq.s   loc_FFF54D4E  ; XREF OUT: 0xFFF54D4E:loc_FFF54D4E
loc_FFF54D49:
  ; XREF IN: 0xFFF54D40(Code_Near_Jump)
  FFF54D49  7556FF            cmp     #-1, r6
  FFF54D4C  2111              bne.b   loc_FFF54D5D  ; XREF OUT: 0xFFF54D5D:loc_FFF54D5D
loc_FFF54D4E:
  ; XREF IN: 0xFFF54D45(Code_Near_Jump), 0xFFF54D48(Code_Near_Jump)
  FFF54D4E  39CDFF            bsr.w   sub_FFF54D1B  ; XREF OUT: 0xFFF54D1B:sub_FFF54D1B
  FFF54D51  FB42D6E90000      mov.l   #byte_E9D6, r4  ; XREF OUT: 0x0000E9D6:byte_E9D6
  FFF54D57  F84400            mov.b   #0, [r4]
  FFF54D5A  3F6603            rtsd    #0Ch, r6-r6
loc_FFF54D5D:
  ; XREF IN: 0xFFF54D4C(Code_Near_Jump)
  FFF54D5D  3F6603            rtsd    #0Ch, r6-r6
