; ============================================================================
; Function: sub_FFF3DE64
; Address:  0xFFF3DE64 - 0xFFF3DE7B (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF3DEA3 (sub_FFF3DEA3) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF197E9 (sub_FFF197E9) [Code_Near_Call]
;   -> 0xFFF3DEA8 (sub_FFF3DEA8) [Code_Near_Call]
;   -> 0xFFF3DFF7 (sub_FFF3DFF7) [Code_Near_Jump]
; ============================================================================

sub_FFF3DE64:
  ; XREF IN: 0xFFF3DEA3(Code_Near_Call)
  FFF3DE64  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF3DE6A  F451              btst    #1, [r5].b
  FFF3DE6C  200E              beq.b   loc_FFF3DE7A  ; XREF OUT: 0xFFF3DE7A:loc_FFF3DE7A
  FFF3DE6E  F059              bclr    #1, [r5].b
  FFF3DE70  0579B9FD          bsr.a   sub_FFF197E9  ; XREF OUT: 0xFFF197E9:sub_FFF197E9
  FFF3DE74  393400            bsr.w   sub_FFF3DEA8  ; XREF OUT: 0xFFF3DEA8:sub_FFF3DEA8
  FFF3DE77  388001            bra.w   sub_FFF3DFF7  ; XREF OUT: 0xFFF3DFF7:sub_FFF3DFF7
loc_FFF3DE7A:
  ; XREF IN: 0xFFF3DE6C(Code_Near_Jump)
  FFF3DE7A  02                rts
