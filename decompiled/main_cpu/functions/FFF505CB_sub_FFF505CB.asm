; ============================================================================
; Function: sub_FFF505CB
; Address:  0xFFF505CB - 0xFFF5062F (size=100 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF41C8B (sub_FFF4184B) [Code_Near_Call]
; Callees (5):
;   -> 0xFFF4DCB9 (sub_FFF4DCB9) [Code_Near_Call]
;   -> 0xFFF5055F (sub_FFF5055F) [Code_Near_Call]
;   -> 0xFFF4627D (sub_FFF4627D) [Code_Near_Call]
;   -> 0xFFF5069E (sub_FFF5069E) [Code_Near_Call]
;   -> 0xFFF5069E (sub_FFF5069E) [Code_Near_Jump]
; ============================================================================

sub_FFF505CB:
  ; XREF IN: 0xFFF41C8B(Code_Near_Call)
  FFF505CB  FB42DEE90000      mov.l   #byte_E9DE, r4  ; XREF OUT: 0x0000E9DE:byte_E9DE
  FFF505D1  5845              movu.b  [r4], r5
  FFF505D3  6115              cmp     #1, r5
  FFF505D5  2145              bne.b   loc_FFF5061A  ; XREF OUT: 0xFFF5061A:loc_FFF5061A
  FFF505D7  05E2D6FF          bsr.a   sub_FFF4DCB9  ; XREF OUT: 0xFFF4DCB9:sub_FFF4DCB9
  FFF505DB  6101              cmp     #0, r1
  FFF505DD  203D              beq.b   loc_FFF5061A  ; XREF OUT: 0xFFF5061A:loc_FFF5061A
  FFF505DF  FB52DDE90000      mov.l   #byte_E9DD, r5  ; XREF OUT: 0x0000E9DD:byte_E9DD
  FFF505E5  F457              btst    #7, [r5].b
  FFF505E7  2119              bne.b   loc_FFF50600  ; XREF OUT: 0xFFF50600:loc_FFF50600
  FFF505E9  F057              bset    #7, [r5].b
  FFF505EB  FB5271DB0000      mov.l   #byte_DB71, r5  ; XREF OUT: 0x0000DB71:byte_DB71
  FFF505F1  F057              bset    #7, [r5].b
  FFF505F3  396CFF            bsr.w   sub_FFF5055F  ; XREF OUT: 0xFFF5055F:sub_FFF5055F
  FFF505F6  6111              cmp     #1, r1
  FFF505F8  18                bne.s   loc_FFF50600  ; XREF OUT: 0xFFF50600:loc_FFF50600
  FFF505F9  05845CFF          bsr.a   sub_FFF4627D  ; XREF OUT: 0xFFF4627D:sub_FFF4627D
  FFF505FD  39A100            bsr.w   sub_FFF5069E  ; XREF OUT: 0xFFF5069E:sub_FFF5069E
loc_FFF50600:
  ; XREF IN: 0xFFF505E7(Code_Near_Jump), 0xFFF505F8(Code_Near_Jump)
  FFF50600  395FFF            bsr.w   sub_FFF5055F  ; XREF OUT: 0xFFF5055F:sub_FFF5055F
  FFF50603  6111              cmp     #1, r1
  FFF50605  2129              bne.b   loc_FFF5062E  ; XREF OUT: 0xFFF5062E:loc_FFF5062E
  FFF50607  FB52C9E90000      mov.l   #byte_E9C9, r5  ; XREF OUT: 0x0000E9C9:byte_E9C9
  FFF5060D  5855              movu.b  [r5], r5
  FFF5060F  6105              cmp     #0, r5
  FFF50611  211D              bne.b   loc_FFF5062E  ; XREF OUT: 0xFFF5062E:loc_FFF5062E
  FFF50613  056A5CFF          bsr.a   sub_FFF4627D  ; XREF OUT: 0xFFF4627D:sub_FFF4627D
  FFF50617  388700            bra.w   sub_FFF5069E  ; XREF OUT: 0xFFF5069E:sub_FFF5069E
loc_FFF5061A:
  ; XREF IN: 0xFFF505D5(Code_Near_Jump), 0xFFF505DD(Code_Near_Jump)
  FFF5061A  FB52DDE90000      mov.l   #byte_E9DD, r5  ; XREF OUT: 0x0000E9DD:byte_E9DD
  FFF50620  F457              btst    #7, [r5].b
  FFF50622  200C              beq.b   loc_FFF5062E  ; XREF OUT: 0xFFF5062E:loc_FFF5062E
  FFF50624  F05F              bclr    #7, [r5].b
  FFF50626  FB5271DB0000      mov.l   #byte_DB71, r5  ; XREF OUT: 0x0000DB71:byte_DB71
  FFF5062C  F05F              bclr    #7, [r5].b
loc_FFF5062E:
  ; XREF IN: 0xFFF50605(Code_Near_Jump), 0xFFF50611(Code_Near_Jump), 0xFFF50622(Code_Near_Jump)
  FFF5062E  02                rts
