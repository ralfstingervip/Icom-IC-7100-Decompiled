; ============================================================================
; Function: sub_FFF268BA
; Address:  0xFFF268BA - 0xFFF268CD (size=19 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF2684E (sub_FFF26811) [Code_Near_Call]
; ============================================================================

sub_FFF268BA:
  ; XREF IN: 0xFFF2684E(Code_Near_Call)
  FFF268BA  FB42FCAE0000      mov.l   #byte_AEFC, r4  ; XREF OUT: 0x0000AEFC:byte_AEFC
  FFF268C0  5845              movu.b  [r4], r5
  FFF268C2  FB42F0B10000      mov.l   #byte_B1F0, r4  ; XREF OUT: 0x0000B1F0:byte_B1F0
  FFF268C8  CB457503          mov.b   r5, 375h[r4]
  FFF268CC  02                rts
