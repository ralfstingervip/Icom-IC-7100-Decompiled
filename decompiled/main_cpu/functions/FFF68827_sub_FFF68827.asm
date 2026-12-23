; ============================================================================
; Function: sub_FFF68827
; Address:  0xFFF68827 - 0xFFF68830 (size=9 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF413A2 (sub_FFF41339) [Code_Near_Call]
;   <- 0xFFF414A7 (sub_FFF41339) [Code_Near_Call]
; ============================================================================

sub_FFF68827:
  ; XREF IN: 0xFFF413A2(Code_Near_Call), 0xFFF414A7(Code_Near_Call)
  FFF68827  FB42491C0100      mov.l   #byte_11C49, r4  ; XREF OUT: 0x00011C49:byte_11C49
  FFF6882D  5841              movu.b  [r4], r1
  FFF6882F  02                rts
