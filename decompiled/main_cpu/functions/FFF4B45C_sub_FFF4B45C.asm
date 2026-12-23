; ============================================================================
; Function: sub_FFF4B45C
; Address:  0xFFF4B45C - 0xFFF4B46E (size=18 bytes, chunks=1)
; Callers (5):
;   <- 0xFFF1E657 (sub_FFF1E125) [Code_Near_Call]
;   <- 0xFFF20019 (sub_FFF20017) [Code_Near_Call]
;   <- 0xFFF20046 (sub_FFF20046) [Code_Near_Call]
;   <- 0xFFF3035D (sub_FFF30325) [Code_Near_Call]
;   <- 0xFFF4B3A9 (sub_FFF4B3A5) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF4B3FE (sub_FFF4B3FE) [Code_Near_Call]
; ============================================================================

sub_FFF4B45C:
  ; XREF IN: 0xFFF1E657(Code_Near_Call), 0xFFF20019(Code_Near_Call), 0xFFF20046(Code_Near_Call), 0xFFF3035D(Code_Near_Call), 0xFFF4B3A9(Code_Near_Call)
  FFF4B45C  FB12E8340000      mov.l   #byte_34E8, r1  ; XREF OUT: 0x000034E8:byte_34E8
  FFF4B462  399CFF            bsr.w   sub_FFF4B3FE  ; XREF OUT: 0xFFF4B3FE:sub_FFF4B3FE
  FFF4B465  6101              cmp     #0, r1
  FFF4B467  14                beq.s   loc_FFF4B46B  ; XREF OUT: 0xFFF4B46B:loc_FFF4B46B
  FFF4B468  6651              mov.l   #5, r1
  FFF4B46A  02                rts
loc_FFF4B46B:
  ; XREF IN: 0xFFF4B467(Code_Near_Jump)
  FFF4B46B  6631              mov.l   #3, r1
  FFF4B46D  02                rts
