; ============================================================================
; Function: sub_FFF14226
; Address:  0xFFF14226 - 0xFFF1425C (size=54 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF37C90 (sub_FFF37C90) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF14213 (sub_FFF14213) [Code_Near_Call]
; ============================================================================

sub_FFF14226:
  ; XREF IN: 0xFFF37C90(Code_Near_Call)
  FFF14226  7EA6              push.l  r6
  FFF14228  FB320CC10000      mov.l   #byte_C10C, r3  ; XREF OUT: 0x0000C10C:byte_C10C
  FFF1422E  5834              movu.b  [r3], r4
  FFF14230  754666            mov.l   #66h, r6 ; 'f'
  FFF14233  6104              cmp     #0, r4
  FFF14235  2022              beq.b   loc_FFF14257  ; XREF OUT: 0xFFF14257:loc_FFF14257
  FFF14237  7145FF            add     #-1, r4, r5
  FFF1423A  FB1237BF0000      mov.l   #byte_BF37, r1  ; XREF OUT: 0x0000BF37:byte_BF37
  FFF14240  751518            mul     #18h, r5
  FFF14243  4B51              add     r5, r1
  FFF14245  39CEFF            bsr.w   sub_FFF14213  ; XREF OUT: 0xFFF14213:sub_FFF14213
  FFF14248  6101              cmp     #0, r1
  FFF1424A  210D              bne.b   loc_FFF14257  ; XREF OUT: 0xFFF14257:loc_FFF14257
  FFF1424C  FB320CC10000      mov.l   #byte_C10C, r3  ; XREF OUT: 0x0000C10C:byte_C10C
  FFF14252  5835              movu.b  [r3], r5
  FFF14254  715655            add     #55h, r5, r6 ; 'U'
loc_FFF14257:
  ; XREF IN: 0xFFF14235(Code_Near_Jump), 0xFFF1424A(Code_Near_Jump)
  FFF14257  5B61              movu.b  r6, r1
  FFF14259  3F6601            rtsd    #4, r6-r6
