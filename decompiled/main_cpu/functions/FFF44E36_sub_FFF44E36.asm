; ============================================================================
; Function: sub_FFF44E36
; Address:  0xFFF44E36 - 0xFFF44E47 (size=17 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF4EA4F (sub_FFF4E93D) [Code_Near_Call]
;   <- 0xFFF4EB50 (sub_FFF4EB2B) [Code_Near_Call]
; ============================================================================

sub_FFF44E36:
  ; XREF IN: 0xFFF4EA4F(Code_Near_Call), 0xFFF4EB50(Code_Near_Call)
  FFF44E36  FB5265DC0000      mov.l   #byte_DC65, r5  ; XREF OUT: 0x0000DC65:byte_DC65
  FFF44E3C  F051              bset    #1, [r5].b
  FFF44E3E  FB5261DC0000      mov.l   #byte_DC61, r5  ; XREF OUT: 0x0000DC61:byte_DC61
  FFF44E44  F056              bset    #6, [r5].b
  FFF44E46  02                rts
