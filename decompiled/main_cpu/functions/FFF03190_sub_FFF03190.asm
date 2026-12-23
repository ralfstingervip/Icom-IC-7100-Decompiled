; ============================================================================
; Function: sub_FFF03190
; Address:  0xFFF03190 - 0xFFF03199 (size=9 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF18891 (sub_FFF18866) [Code_Near_Call]
;   <- 0xFFF1889D (sub_FFF18866) [Code_Near_Call]
;   <- 0xFFF1A45E (sub_FFF1A450) [Code_Near_Call]
;   <- 0xFFF3984A (sub_FFF39841) [Code_Near_Call]
; ============================================================================

sub_FFF03190:
  ; XREF IN: 0xFFF18891(Code_Near_Call), 0xFFF1889D(Code_Near_Call), 0xFFF1A45E(Code_Near_Call), 0xFFF3984A(Code_Near_Call)
  FFF03190  FB42F0880000      mov.l   #byte_88F0, r4  ; XREF OUT: 0x000088F0:byte_88F0
  FFF03196  5841              movu.b  [r4], r1
  FFF03198  02                rts
