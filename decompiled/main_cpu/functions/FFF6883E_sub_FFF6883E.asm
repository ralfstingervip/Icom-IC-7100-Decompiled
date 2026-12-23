; ============================================================================
; Function: sub_FFF6883E
; Address:  0xFFF6883E - 0xFFF68850 (size=18 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF68B81 (sub_FFF68B7F) [Code_Near_Call]
; ============================================================================

sub_FFF6883E:
  ; XREF IN: 0xFFF68B81(Code_Near_Call)
  FFF6883E  FB32481C0100      mov.l   #byte_11C48, r3  ; XREF OUT: 0x00011C48:byte_11C48
  FFF68844  5834              movu.b  [r3], r4
  FFF68846  FB52AFCFF9FF      mov.l   #(aLsbUsbCwCwRRtt+3Ch), r5; ""  ; XREF OUT: 0xFFF9CFAF
  FFF6884C  FEC451            movu.b  [r4, r5], r1
  FFF6884F  02                rts
