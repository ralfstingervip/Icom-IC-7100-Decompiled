; ============================================================================
; Function: sub_FFF59A76
; Address:  0xFFF59A76 - 0xFFF59A9E (size=40 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF4B6DF (sub_FFF4B6D7) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF59D8B (sub_FFF59D8B) [Code_Near_Call]
;   -> 0xFFF59DEB (sub_FFF59DEB) [Code_Near_Call]
;   -> 0xFFF59C15 (sub_FFF59C15) [Code_Near_Call]
;   -> 0xFFF5A09C (sub_FFF5A09C) [Code_Near_Call]
; ============================================================================

sub_FFF59A76:
  ; XREF IN: 0xFFF4B6DF(Code_Near_Call)
  FFF59A76  7EA6              push.l  r6
  FFF59A78  5B16              movu.b  r1, r6
  FFF59A7A  EF61              mov.l   r6, r1
  FFF59A7C  390F03            bsr.w   sub_FFF59D8B  ; XREF OUT: 0xFFF59D8B:sub_FFF59D8B
  FFF59A7F  755132            cmp     #32h, r1 ; '2'
  FFF59A82  2219              bgeu.b  loc_FFF59A9B  ; XREF OUT: 0xFFF59A9B:loc_FFF59A9B
  FFF59A84  396703            bsr.w   sub_FFF59DEB  ; XREF OUT: 0xFFF59DEB:sub_FFF59DEB
  FFF59A87  6126              cmp     #2, r6
  FFF59A89  2807              bge.b   loc_FFF59A90  ; XREF OUT: 0xFFF59A90:loc_FFF59A90
  FFF59A8B  6601              mov.l   #0, r1
  FFF59A8D  398801            bsr.w   sub_FFF59C15  ; XREF OUT: 0xFFF59C15:sub_FFF59C15
loc_FFF59A90:
  ; XREF IN: 0xFFF59A89(Code_Near_Jump)
  FFF59A90  FB120CD00000      mov.l   #byte_D00C, r1  ; XREF OUT: 0x0000D00C:byte_D00C
  FFF59A96  6602              mov.l   #0, r2
  FFF59A98  390406            bsr.w   sub_FFF5A09C  ; XREF OUT: 0xFFF5A09C:sub_FFF5A09C
loc_FFF59A9B:
  ; XREF IN: 0xFFF59A82(Code_Near_Jump)
  FFF59A9B  3F6601            rtsd    #4, r6-r6
