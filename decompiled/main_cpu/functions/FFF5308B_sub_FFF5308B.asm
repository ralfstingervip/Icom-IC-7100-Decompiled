; ============================================================================
; Function: sub_FFF5308B
; Address:  0xFFF5308B - 0xFFF5309A (size=15 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF371D0 (sub_FFF37194) [Code_Near_Call]
; ============================================================================

sub_FFF5308B:
  ; XREF IN: 0xFFF371D0(Code_Near_Call)
  FFF5308B  FB5262EB0000      mov.l   #byte_EB62, r5  ; XREF OUT: 0x0000EB62:byte_EB62
  FFF53091  6601              mov.l   #0, r1
  FFF53093  F55788            btst    #7, 88h[r5].b
  FFF53096  1B                bne.s   loc_FFF53099  ; XREF OUT: 0xFFF53099:loc_FFF53099
  FFF53097  66A1              mov.l   #0Ah, r1
loc_FFF53099:
  ; XREF IN: 0xFFF53096(Code_Near_Jump)
  FFF53099  02                rts
