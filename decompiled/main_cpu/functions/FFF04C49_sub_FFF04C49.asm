; ============================================================================
; Function: sub_FFF04C49
; Address:  0xFFF04C49 - 0xFFF04C5B (size=18 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF12CD8 (sub_FFF1268F) [Code_Near_Call]
;   <- 0xFFF27918 (sub_FFF278DB) [Code_Near_Call]
; ============================================================================

sub_FFF04C49:
  ; XREF IN: 0xFFF12CD8(Code_Near_Call), 0xFFF27918(Code_Near_Call)
  FFF04C49  5B15              movu.b  r1, r5
  FFF04C4B  63E5              mul     #0Eh, r5
  FFF04C4D  5B22              movu.b  r2, r2
  FFF04C4F  FB424174F9FF      mov.l   #unk_FFF97441, r4  ; XREF OUT: 0xFFF97441:unk_FFF97441
  FFF04C55  4B25              add     r2, r5
  FFF04C57  FEC541            movu.b  [r5, r4], r1
  FFF04C5A  02                rts
