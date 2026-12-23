; ============================================================================
; Function: sub_FFF22B64
; Address:  0xFFF22B64 - 0xFFF22B88 (size=36 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF22A3B (sub_FFF22A0E) [Code_Near_Call]
;   <- 0xFFF22A6B (sub_FFF22A0E) [Code_Near_Call]
; ============================================================================

sub_FFF22B64:
  ; XREF IN: 0xFFF22A3B(Code_Near_Call), 0xFFF22A6B(Code_Near_Call)
  FFF22B64  FB5203D60000      mov.l   #byte_D603, r5  ; XREF OUT: 0x0000D603:byte_D603
  FFF22B6A  F1560B            bset    #6, 0Bh[r5].b
  FFF22B6D  F15D0B            bclr    #5, 0Bh[r5].b
  FFF22B70  3C5A00            mov.b   #0, 0Ah[r5]
  FFF22B73  FB1203D60000      mov.l   #byte_D603, r1  ; XREF OUT: 0x0000D603:byte_D603
  FFF22B79  66A3              mov.l   #0Ah, r3
  FFF22B7B  66F2              mov.l   #0Fh, r2
  FFF22B7D  7F88              sstr.b
  FFF22B7F  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF22B85  F054              bset    #4, [r5].b
  FFF22B87  02                rts
