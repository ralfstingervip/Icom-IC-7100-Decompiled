; ============================================================================
; Function: sub_FFF4D617
; Address:  0xFFF4D617 - 0xFFF4D633 (size=28 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF4CECA (sub_FFF4CEA3) [Code_Near_Call]
;   <- 0xFFF4CEF0 (sub_FFF4CEA3) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF4F97E (sub_FFF4F97E) [Code_Near_Call]
; ============================================================================

sub_FFF4D617:
  ; XREF IN: 0xFFF4CECA(Code_Near_Call), 0xFFF4CEF0(Code_Near_Call)
  FFF4D617  7EA6              push.l  r6
  FFF4D619  6040              sub     #4, sp
  FFF4D61B  05632300          bsr.a   sub_FFF4F97E  ; XREF OUT: 0xFFF4F97E:sub_FFF4F97E
  FFF4D61F  E301              mov.l   r1, 4+var_4[sp]
  FFF4D621  5805              movu.b  4+var_4[sp], r5
  FFF4D623  7546FF            mov.l   #-1, r6
  FFF4D626  6125              cmp     #2, r5
  FFF4D628  14                beq.s   loc_FFF4D62C  ; XREF OUT: 0xFFF4D62C:loc_FFF4D62C
  FFF4D629  6115              cmp     #1, r5
  FFF4D62B  1B                bne.s   loc_FFF4D62E  ; XREF OUT: 0xFFF4D62E:loc_FFF4D62E
loc_FFF4D62C:
  ; XREF IN: 0xFFF4D628(Code_Near_Jump)
  FFF4D62C  B80E              movu.w  4+var_2[sp], r6
loc_FFF4D62E:
  ; XREF IN: 0xFFF4D62B(Code_Near_Jump)
  FFF4D62E  EF61              mov.l   r6, r1
  FFF4D630  3F6602            rtsd    #8, r6-r6
