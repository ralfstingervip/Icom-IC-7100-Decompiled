; ============================================================================
; Function: sub_FFF36EEE
; Address:  0xFFF36EEE - 0xFFF36EFA (size=12 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF37348 (sub_FFF372A8) [Code_Near_Call]
;   <- 0xFFF3742A (sub_FFF373DE) [Code_Near_Call]
;   <- 0xFFF38D3F (sub_FFF38D31) [Code_Near_Call]
; ============================================================================

sub_FFF36EEE:
  ; XREF IN: 0xFFF37348(Code_Near_Call), 0xFFF3742A(Code_Near_Call), 0xFFF38D3F(Code_Near_Call)
  FFF36EEE  FB42AC070000      mov.l   #byte_7AC, r4  ; XREF OUT: 0x000007AC:byte_7AC
  FFF36EF4  F9494BFFFF        mov.w   #-1, 96h[r4]
  FFF36EF9  02                rts
