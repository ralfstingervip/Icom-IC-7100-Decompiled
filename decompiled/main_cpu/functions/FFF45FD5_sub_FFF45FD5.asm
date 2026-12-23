; ============================================================================
; Function: sub_FFF45FD5
; Address:  0xFFF45FD5 - 0xFFF45FDF (size=10 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF44180 (sub_FFF43FC3) [Code_Near_Call]
;   <- 0xFFF44978 (sub_FFF4490E) [Code_Near_Call]
; ============================================================================

sub_FFF45FD5:
  ; XREF IN: 0xFFF44180(Code_Near_Call), 0xFFF44978(Code_Near_Call)
  FFF45FD5  FB42D1DB0000      mov.l   #byte_DBD1, r4  ; XREF OUT: 0x0000DBD1:byte_DBD1
  FFF45FDB  F84401            mov.b   #1, [r4]
  FFF45FDE  02                rts
