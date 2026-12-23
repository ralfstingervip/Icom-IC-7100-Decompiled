; ============================================================================
; Function: sub_FFF6FF11
; Address:  0xFFF6FF11 - 0xFFF6FF4C (size=59 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF64DD1 (sub_FFF64D38) [Code_Near_Call]
; ============================================================================

sub_FFF6FF11:
  ; XREF IN: 0xFFF64DD1(Code_Near_Call)
  FFF6FF11  6605              mov.l   #0, r5
  FFF6FF13  FB429F2B0100      mov.l   #byte_12B9F, r4  ; XREF OUT: 0x00012B9F:byte_12B9F
  FFF6FF19  C345              mov.b   r5, [r4]
  FFF6FF1B  FB429E2B0100      mov.l   #byte_12B9E, r4  ; XREF OUT: 0x00012B9E:byte_12B9E
  FFF6FF21  C345              mov.b   r5, [r4]
  FFF6FF23  FB42A12B0100      mov.l   #byte_12BA1, r4  ; XREF OUT: 0x00012BA1:byte_12BA1
  FFF6FF29  C345              mov.b   r5, [r4]
  FFF6FF2B  FB42A22B0100      mov.l   #byte_12BA2, r4  ; XREF OUT: 0x00012BA2:byte_12BA2
  FFF6FF31  C345              mov.b   r5, [r4]
  FFF6FF33  FB42A32B0100      mov.l   #byte_12BA3, r4  ; XREF OUT: 0x00012BA3:byte_12BA3
  FFF6FF39  C345              mov.b   r5, [r4]
  FFF6FF3B  FB429D2B0100      mov.l   #byte_12B9D, r4  ; XREF OUT: 0x00012B9D:byte_12B9D
  FFF6FF41  C345              mov.b   r5, [r4]
  FFF6FF43  FB42A02B0100      mov.l   #byte_12BA0, r4  ; XREF OUT: 0x00012BA0:byte_12BA0
  FFF6FF49  C345              mov.b   r5, [r4]
  FFF6FF4B  02                rts
