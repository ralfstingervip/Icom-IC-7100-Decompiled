; ============================================================================
; Function: sub_FFF05D04
; Address:  0xFFF05D04 - 0xFFF05D15 (size=17 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF18F8F (sub_FFF18F4B) [Code_Near_Call]
;   <- 0xFFF4353D (sub_FFF43507) [Code_Near_Jump]
; ============================================================================

sub_FFF05D04:
  ; XREF IN: 0xFFF18F8F(Code_Near_Call), 0xFFF4353D(Code_Near_Jump)
  FFF05D04  FB52C2890000      mov.l   #byte_89C2, r5  ; XREF OUT: 0x000089C2:byte_89C2
  FFF05D0A  F056              bset    #6, [r5].b
  FFF05D0C  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF05D12  F056              bset    #6, [r5].b
  FFF05D14  02                rts
