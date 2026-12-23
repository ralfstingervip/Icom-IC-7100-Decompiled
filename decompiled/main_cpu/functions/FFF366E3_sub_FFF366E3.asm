; ============================================================================
; Function: sub_FFF366E3
; Address:  0xFFF366E3 - 0xFFF366FC (size=25 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF08438 (sub_FFF08408) [Code_Near_Call]
;   <- 0xFFF1F047 (sub_FFF1F036) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF36673 (sub_FFF36673) [Code_Near_Call]
; ============================================================================

sub_FFF366E3:
  ; XREF IN: 0xFFF08438(Code_Near_Call), 0xFFF1F047(Code_Near_Call)
  FFF366E3  FB5200D60000      mov.l   #byte_D600, r5  ; XREF OUT: 0x0000D600:byte_D600
  FFF366E9  7C01              btst    #0, r1
  FFF366EB  FCF452            bmgeu   #5, [r5].b
  FFF366EE  3985FF            bsr.w   sub_FFF36673  ; XREF OUT: 0xFFF36673:sub_FFF36673
  FFF366F1  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF366F7  F055              bset    #5, [r5].b
  FFF366F9  F054              bset    #4, [r5].b
  FFF366FB  02                rts
