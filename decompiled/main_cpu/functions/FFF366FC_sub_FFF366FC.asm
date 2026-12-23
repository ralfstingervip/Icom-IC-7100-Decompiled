; ============================================================================
; Function: sub_FFF366FC
; Address:  0xFFF366FC - 0xFFF36708 (size=12 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF086C0 (sub_FFF086A4) [Code_Near_Call]
;   <- 0xFFF1F015 (sub_FFF1F00D) [Code_Near_Call]
; ============================================================================

sub_FFF366FC:
  ; XREF IN: 0xFFF086C0(Code_Near_Call), 0xFFF1F015(Code_Near_Call)
  FFF366FC  5B15              movu.b  r1, r5
  FFF366FE  6611              mov.l   #1, r1
  FFF36700  755516            cmp     #16h, r5
  FFF36703  2A04              bgt.b   loc_FFF36707  ; XREF OUT: 0xFFF36707:loc_FFF36707
  FFF36705  6621              mov.l   #2, r1
loc_FFF36707:
  ; XREF IN: 0xFFF36703(Code_Near_Jump)
  FFF36707  02                rts
