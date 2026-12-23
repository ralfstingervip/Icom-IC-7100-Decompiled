; ============================================================================
; Function: sub_FFF42A39
; Address:  0xFFF42A39 - 0xFFF42A5B (size=34 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF4270C (sub_FFF426FB) [Code_Near_Jump]
;   <- 0xFFF42743 (sub_FFF42629) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF42A5B (sub_FFF42A5B) [Code_Near_Call]
;   -> 0xFFF04E30 (sub_FFF04E30) [Code_Near_Call]
;   -> 0xFFF3F694 (sub_FFF3F694) [Code_Near_Call]
;   -> 0xFFF3F6B0 (sub_FFF3F6B0) [Code_Near_Call]
; ============================================================================

sub_FFF42A39:
  ; XREF IN: 0xFFF4270C(Code_Near_Jump), 0xFFF42743(Code_Near_Call)
  FFF42A39  6E67              pushm   r6-r7
  FFF42A3B  392000            bsr.w   sub_FFF42A5B  ; XREF OUT: 0xFFF42A5B:sub_FFF42A5B
  FFF42A3E  EF17              mov.l   r1, r7
  FFF42A40  05F023FC          bsr.a   sub_FFF04E30  ; XREF OUT: 0xFFF04E30:sub_FFF04E30
  FFF42A44  EF16              mov.l   r1, r6
  FFF42A46  054ECCFF          bsr.a   sub_FFF3F694  ; XREF OUT: 0xFFF3F694:sub_FFF3F694
  FFF42A4A  6101              cmp     #0, r1
  FFF42A4C  14                beq.s   loc_FFF42A50  ; XREF OUT: 0xFFF42A50:loc_FFF42A50
  FFF42A4D  7546FF            mov.l   #-1, r6
loc_FFF42A50:
  ; XREF IN: 0xFFF42A4C(Code_Near_Jump)
  FFF42A50  C376              mov.b   r6, [r7]
  FFF42A52  055ECCFF          bsr.a   sub_FFF3F6B0  ; XREF OUT: 0xFFF3F6B0:sub_FFF3F6B0
  FFF42A56  A079              mov.l   r1, 4[r7]
  FFF42A58  3F6702            rtsd    #8, r6-r7
