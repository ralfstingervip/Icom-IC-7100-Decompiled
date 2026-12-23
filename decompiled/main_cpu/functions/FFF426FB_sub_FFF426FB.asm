; ============================================================================
; Function: sub_FFF426FB
; Address:  0xFFF426FB - 0xFFF4270F (size=20 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF09FC9 (sub_FFF09ECD) [Code_Near_Call]
;   <- 0xFFF1EF17 (sub_FFF1EF17) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF42A39 (sub_FFF42A39) [Code_Near_Jump]
; ============================================================================

sub_FFF426FB:
  ; XREF IN: 0xFFF09FC9(Code_Near_Call), 0xFFF1EF17(Code_Near_Call)
  FFF426FB  FB5292DA0000      mov.l   #byte_DA92, r5  ; XREF OUT: 0x0000DA92:byte_DA92
  FFF42701  F055              bset    #5, [r5].b
  FFF42703  FB4296DA0000      mov.l   #byte_DA96, r4  ; XREF OUT: 0x0000DA96:byte_DA96
  FFF42709  F84400            mov.b   #0, [r4]
  FFF4270C  382D03            bra.w   sub_FFF42A39  ; XREF OUT: 0xFFF42A39:sub_FFF42A39
