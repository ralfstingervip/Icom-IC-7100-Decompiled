; ============================================================================
; Function: sub_FFF4A55E
; Address:  0xFFF4A55E - 0xFFF4A573 (size=21 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF441DC (sub_FFF44187) [Code_Near_Jump]
;   <- 0xFFF66D34 (sub_FFF66CAF) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF469CF (sub_FFF469CF) [Code_Near_Call]
; ============================================================================

sub_FFF4A55E:
  ; XREF IN: 0xFFF441DC(Code_Near_Jump), 0xFFF66D34(Code_Near_Call)
  FFF4A55E  7EA6              push.l  r6
  FFF4A560  5B16              movu.b  r1, r6
  FFF4A562  6106              cmp     #0, r6
  FFF4A564  14                beq.s   loc_FFF4A568  ; XREF OUT: 0xFFF4A568:loc_FFF4A568
  FFF4A565  396AC4            bsr.w   sub_FFF469CF  ; XREF OUT: 0xFFF469CF:sub_FFF469CF
loc_FFF4A568:
  ; XREF IN: 0xFFF4A564(Code_Near_Jump)
  FFF4A568  FB42A40C0000      mov.l   #byte_CA4, r4  ; XREF OUT: 0x00000CA4:byte_CA4
  FFF4A56E  C346              mov.b   r6, [r4]
  FFF4A570  3F6601            rtsd    #4, r6-r6
