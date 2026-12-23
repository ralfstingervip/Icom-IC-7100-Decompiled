; ============================================================================
; Function: sub_FFF10E72
; Address:  0xFFF10E72 - 0xFFF10E80 (size=14 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF0F98A (sub_FFF0F95F) [Code_Near_Call]
;   <- 0xFFF0FA18 (sub_FFF0F95F) [Code_Near_Call]
;   <- 0xFFF10B90 (sub_FFF10B63) [Code_Near_Call]
; ============================================================================

sub_FFF10E72:
  ; XREF IN: 0xFFF0F98A(Code_Near_Call), 0xFFF0FA18(Code_Near_Call), 0xFFF10B90(Code_Near_Call)
  FFF10E72  FB32598D0000      mov.l   #byte_8D59, r3  ; XREF OUT: 0x00008D59:byte_8D59
  FFF10E78  5834              movu.b  [r3], r4
  FFF10E7A  EF15              mov.l   r1, r5
  FFF10E7C  FF3145            mul     r4, r5, r1
  FFF10E7F  02                rts
