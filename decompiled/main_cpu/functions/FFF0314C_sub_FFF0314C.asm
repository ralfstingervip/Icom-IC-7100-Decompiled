; ============================================================================
; Function: sub_FFF0314C
; Address:  0xFFF0314C - 0xFFF03154 (size=8 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF03146 (sub_FFF030DD) [Code_Near_Call]
;   <- 0xFFF39A0B (isr_vec_128) [Code_Near_Jump]
;   <- 0xFFF407C6 (isr_vec_127) [Code_Near_Jump]
; ============================================================================

sub_FFF0314C:
  ; XREF IN: 0xFFF03146(Code_Near_Call), 0xFFF39A0B(Code_Near_Jump), 0xFFF407C6(Code_Near_Jump)
  FFF0314C  FB5E008108        mov.l   #byte_88100, r5  ; XREF OUT: 0x00088100:byte_88100
  FFF03151  F055              bset    #5, [r5].b
  FFF03153  02                rts
