; ============================================================================
; Function: sub_FFF38B74
; Address:  0xFFF38B74 - 0xFFF38B8F (size=27 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF5322B (sub_FFF5322B) [Code_Near_Call]
;   -> 0xFFF5310F (sub_FFF5310F) [Code_Near_Call]
; ============================================================================

sub_FFF38B74:
  ; XREF IN: 0xFFF38BE1(Data_Offset)
  FFF38B74  7EA6              push.l  r6
  FFF38B76  EF16              mov.l   r1, r6
  FFF38B78  05B3A601          bsr.a   sub_FFF5322B  ; XREF OUT: 0xFFF5322B:sub_FFF5322B
  FFF38B7C  6101              cmp     #0, r1
  FFF38B7E  15                beq.s   loc_FFF38B83  ; XREF OUT: 0xFFF38B83:loc_FFF38B83
  FFF38B7F  F86400            mov.b   #0, [r6]
  FFF38B82  08                bra.s   loc_FFF38B8A  ; XREF OUT: 0xFFF38B8A:loc_FFF38B8A
loc_FFF38B83:
  ; XREF IN: 0xFFF38B7E(Code_Near_Jump)
  FFF38B83  058CA501          bsr.a   sub_FFF5310F  ; XREF OUT: 0xFFF5310F:sub_FFF5310F
  FFF38B87  F86403            mov.b   #3, [r6]
loc_FFF38B8A:
  ; XREF IN: 0xFFF38B82(Code_Near_Jump)
  FFF38B8A  6611              mov.l   #1, r1
  FFF38B8C  3F6601            rtsd    #4, r6-r6
