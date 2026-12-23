; ============================================================================
; Function: sub_FFF0EC2B
; Address:  0xFFF0EC2B - 0xFFF0EC41 (size=22 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF0ED6D (sub_FFF0EC95) [Code_Near_Call]
; ============================================================================

sub_FFF0EC2B:
  ; XREF IN: 0xFFF0ED6D(Code_Near_Call)
  FFF0EC2B  FB32578D0000      mov.l   #byte_8D57, r3  ; XREF OUT: 0x00008D57:byte_8D57
  FFF0EC31  5835              movu.b  [r3], r5
  FFF0EC33  FB42108D0000      mov.l   #byte_8D10, r4  ; XREF OUT: 0x00008D10:byte_8D10
  FFF0EC39  FEC541            movu.b  [r5, r4], r1
  FFF0EC3C  6215              add     #1, r5
  FFF0EC3E  C335              mov.b   r5, [r3]
  FFF0EC40  02                rts
