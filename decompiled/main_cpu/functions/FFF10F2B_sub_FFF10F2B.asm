; ============================================================================
; Function: sub_FFF10F2B
; Address:  0xFFF10F2B - 0xFFF10F43 (size=24 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1E495 (sub_FFF1E125) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF10EC0 (sub_FFF10EC0) [Code_Near_Call]
;   -> 0xFFF5322B (sub_FFF5322B) [Code_Near_Call]
; ============================================================================

sub_FFF10F2B:
  ; XREF IN: 0xFFF1E495(Code_Near_Call)
  FFF10F2B  7EA6              push.l  r6
  FFF10F2D  3993FF            bsr.w   sub_FFF10EC0  ; XREF OUT: 0xFFF10EC0:sub_FFF10EC0
  FFF10F30  6606              mov.l   #0, r6
  FFF10F32  6151              cmp     #5, r1
  FFF10F34  1A                bne.s   loc_FFF10F3E  ; XREF OUT: 0xFFF10F3E:loc_FFF10F3E
  FFF10F35  05F62204          bsr.a   sub_FFF5322B  ; XREF OUT: 0xFFF5322B:sub_FFF5322B
  FFF10F39  6101              cmp     #0, r1
  FFF10F3B  13                beq.s   loc_FFF10F3E  ; XREF OUT: 0xFFF10F3E:loc_FFF10F3E
  FFF10F3C  6616              mov.l   #1, r6
loc_FFF10F3E:
  ; XREF IN: 0xFFF10F34(Code_Near_Jump), 0xFFF10F3B(Code_Near_Jump)
  FFF10F3E  EF61              mov.l   r6, r1
  FFF10F40  3F6601            rtsd    #4, r6-r6
