; ============================================================================
; Function: sub_FFF4F996
; Address:  0xFFF4F996 - 0xFFF4F99F (size=9 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF6865F (sub_FFF68448) [Code_Near_Call]
; ============================================================================

sub_FFF4F996:
  ; XREF IN: 0xFFF6865F(Code_Near_Call)
  FFF4F996  FB52503E0000      mov.l   #byte_3E50, r5  ; XREF OUT: 0x00003E50:byte_3E50
  FFF4F99C  EC51              mov.l   [r5], r1
  FFF4F99E  02                rts
