; ============================================================================
; Function: sub_FFF0EA2B
; Address:  0xFFF0EA2B - 0xFFF0EA34 (size=9 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF18FD5 (sub_FFF18F4B) [Code_Near_Call]
; ============================================================================

sub_FFF0EA2B:
  ; XREF IN: 0xFFF18FD5(Code_Near_Call)
  FFF0EA2B  FB42F88C0000      mov.l   #byte_8CF8, r4  ; XREF OUT: 0x00008CF8:byte_8CF8
  FFF0EA31  B049              movu.b  1[r4], r1
  FFF0EA33  02                rts
