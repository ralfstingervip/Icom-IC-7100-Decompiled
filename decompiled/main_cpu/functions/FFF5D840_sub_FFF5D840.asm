; ============================================================================
; Function: sub_FFF5D840
; Address:  0xFFF5D840 - 0xFFF5D853 (size=19 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF5F6EE (sub_FFF5F6C0) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF652BD (sub_FFF652BD) [Code_Near_Call]
; ============================================================================

sub_FFF5D840:
  ; XREF IN: 0xFFF5F6EE(Code_Near_Call)
  FFF5D840  FB5258150000      mov.l   #byte_1558, r5  ; XREF OUT: 0x00001558:byte_1558
  FFF5D846  EC51              mov.l   [r5], r1
  FFF5D848  6603              mov.l   #0, r3
  FFF5D84A  6622              mov.l   #2, r2
  FFF5D84C  05717A00          bsr.a   sub_FFF652BD  ; XREF OUT: 0xFFF652BD:sub_FFF652BD
  FFF5D850  6601              mov.l   #0, r1
  FFF5D852  02                rts
