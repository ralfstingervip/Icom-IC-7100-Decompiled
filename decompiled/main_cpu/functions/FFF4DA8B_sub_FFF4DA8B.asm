; ============================================================================
; Function: sub_FFF4DA8B
; Address:  0xFFF4DA8B - 0xFFF4DAC9 (size=62 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF4CBF4 (sub_FFF4CBF0) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF5A82B (sub_FFF5A82B) [Code_Near_Call]
;   -> 0xFFF571AF (sub_FFF571AF) [Code_Near_Call]
;   -> 0xFFF57405 (sub_FFF57405) [Code_Near_Call]
;   -> 0xFFF57583 (sub_FFF57583) [Code_Near_Call]
; ============================================================================

sub_FFF4DA8B:
  ; XREF IN: 0xFFF4CBF4(Code_Near_Call)
  FFF4DA8B  7EA6              push.l  r6
  FFF4DA8D  6080              sub     #8, sp
  FFF4DA8F  059CCD00          bsr.a   sub_FFF5A82B  ; XREF OUT: 0xFFF5A82B:sub_FFF5A82B
  FFF4DA93  6616              mov.l   #1, r6
  FFF4DA95  6101              cmp     #0, r1
  FFF4DA97  212D              bne.b   loc_FFF4DAC4  ; XREF OUT: 0xFFF4DAC4:loc_FFF4DAC4
  FFF4DA99  05169700          bsr.a   sub_FFF571AF  ; XREF OUT: 0xFFF571AF:sub_FFF571AF
  FFF4DA9D  6101              cmp     #0, r1
  FFF4DA9F  2023              beq.b   loc_FFF4DAC2  ; XREF OUT: 0xFFF4DAC2:loc_FFF4DAC2
  FFF4DAA1  05649900          bsr.a   sub_FFF57405  ; XREF OUT: 0xFFF57405:sub_FFF57405
  FFF4DAA5  6111              cmp     #1, r1
  FFF4DAA7  201B              beq.b   loc_FFF4DAC2  ; XREF OUT: 0xFFF4DAC2:loc_FFF4DAC2
  FFF4DAA9  6161              cmp     #6, r1
  FFF4DAAB  2017              beq.b   loc_FFF4DAC2  ; XREF OUT: 0xFFF4DAC2:loc_FFF4DAC2
  FFF4DAAD  6131              cmp     #3, r1
  FFF4DAAF  15                beq.s   loc_FFF4DAB4  ; XREF OUT: 0xFFF4DAB4:loc_FFF4DAB4
  FFF4DAB0  6141              cmp     #4, r1
  FFF4DAB2  2112              bne.b   loc_FFF4DAC4  ; XREF OUT: 0xFFF4DAC4:loc_FFF4DAC4
loc_FFF4DAB4:
  ; XREF IN: 0xFFF4DAAF(Code_Near_Jump)
  FFF4DAB4  EF01              mov.l   sp, r1
  FFF4DAB6  6682              mov.l   #8, r2
  FFF4DAB8  05CB9A00          bsr.a   sub_FFF57583  ; XREF OUT: 0xFFF57583:sub_FFF57583
  FFF4DABC  5805              movu.b  8+var_8[sp], r5
  FFF4DABE  75552F            cmp     #2Fh, r5 ; '/'
  FFF4DAC1  1B                bne.s   loc_FFF4DAC4  ; XREF OUT: 0xFFF4DAC4:loc_FFF4DAC4
loc_FFF4DAC2:
  ; XREF IN: 0xFFF4DA9F(Code_Near_Jump), 0xFFF4DAA7(Code_Near_Jump), 0xFFF4DAAB(Code_Near_Jump)
  FFF4DAC2  6606              mov.l   #0, r6
loc_FFF4DAC4:
  ; XREF IN: 0xFFF4DA97(Code_Near_Jump), 0xFFF4DAB2(Code_Near_Jump), 0xFFF4DAC1(Code_Near_Jump)
  FFF4DAC4  EF61              mov.l   r6, r1
  FFF4DAC6  3F6603            rtsd    #0Ch, r6-r6
