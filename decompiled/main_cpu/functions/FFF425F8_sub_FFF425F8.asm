; ============================================================================
; Function: sub_FFF425F8
; Address:  0xFFF425F8 - 0xFFF42614 (size=28 bytes, chunks=1)
; Callers (7):
;   <- 0xFFF09ED1 (sub_FFF09ECD) [Code_Near_Call]
;   <- 0xFFF09FD4 (sub_FFF09FD2) [Code_Near_Call]
;   <- 0xFFF1EECA (sub_FFF1EEBE) [Code_Near_Call]
;   <- 0xFFF429CD (sub_FFF429AC) [Code_Near_Call]
;   <- 0xFFF42A5B (sub_FFF42A5B) [Code_Near_Call]
;   <- 0xFFF42A85 (sub_FFF42A6F) [Code_Near_Call]
;   <- 0xFFF42ACD (sub_FFF42A6F) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF04E30 (sub_FFF04E30) [Code_Near_Call]
; ============================================================================

sub_FFF425F8:
  ; XREF IN: 0xFFF09ED1(Code_Near_Call), 0xFFF09FD4(Code_Near_Call), 0xFFF1EECA(Code_Near_Call), 0xFFF429CD(Code_Near_Call), 0xFFF42A5B(Code_Near_Call), 0xFFF42A85(Code_Near_Call), 0xFFF42ACD(Code_Near_Call)
  FFF425F8  7EA6              push.l  r6
  FFF425FA  053628FC          bsr.a   sub_FFF04E30  ; XREF OUT: 0xFFF04E30:sub_FFF04E30
  FFF425FE  6606              mov.l   #0, r6
  FFF42600  6101              cmp     #0, r1
  FFF42602  210D              bne.b   loc_FFF4260F  ; XREF OUT: 0xFFF4260F:loc_FFF4260F
  FFF42604  FB5293DA0000      mov.l   #byte_DA93, r5  ; XREF OUT: 0x0000DA93:byte_DA93
  FFF4260A  F457              btst    #7, [r5].b
  FFF4260C  13                beq.s   loc_FFF4260F  ; XREF OUT: 0xFFF4260F:loc_FFF4260F
  FFF4260D  6616              mov.l   #1, r6
loc_FFF4260F:
  ; XREF IN: 0xFFF42602(Code_Near_Jump), 0xFFF4260C(Code_Near_Jump)
  FFF4260F  EF61              mov.l   r6, r1
  FFF42611  3F6601            rtsd    #4, r6-r6
