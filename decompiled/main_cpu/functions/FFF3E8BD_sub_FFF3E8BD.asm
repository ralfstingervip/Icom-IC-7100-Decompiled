; ============================================================================
; Function: sub_FFF3E8BD
; Address:  0xFFF3E8BD - 0xFFF3E8D8 (size=27 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF3E59F (sub_FFF3E55A) [Code_Near_Call]
;   <- 0xFFF3E718 (sub_FFF3E6A9) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF29BAE (sub_FFF29BAE) [Code_Near_Call]
;   -> 0xFFF04C68 (sub_FFF04C68) [Code_Near_Jump]
; ============================================================================

sub_FFF3E8BD:
  ; XREF IN: 0xFFF3E59F(Code_Near_Call), 0xFFF3E718(Code_Near_Call)
  FFF3E8BD  7EA6              push.l  r6
  FFF3E8BF  5B16              movu.b  r1, r6
  FFF3E8C1  755616            cmp     #16h, r6
  FFF3E8C4  210C              bne.b   loc_FFF3E8D0  ; XREF OUT: 0xFFF3E8D0:loc_FFF3E8D0
  FFF3E8C6  05E8B2FE          bsr.a   sub_FFF29BAE  ; XREF OUT: 0xFFF29BAE:sub_FFF29BAE
  FFF3E8CA  6101              cmp     #0, r1
  FFF3E8CC  1C                bne.s   loc_FFF3E8D0  ; XREF OUT: 0xFFF3E8D0:loc_FFF3E8D0
  FFF3E8CD  754615            mov.l   #15h, r6
loc_FFF3E8D0:
  ; XREF IN: 0xFFF3E8C4(Code_Near_Jump), 0xFFF3E8CC(Code_Near_Jump)
  FFF3E8D0  EF61              mov.l   r6, r1
  FFF3E8D2  7EB6              pop     r6
  FFF3E8D4  049463FC          bra.a   sub_FFF04C68  ; XREF OUT: 0xFFF04C68:sub_FFF04C68
