; ============================================================================
; Function: sub_FFF45D84
; Address:  0xFFF45D84 - 0xFFF45D9C (size=24 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF463A8 (sub_FFF463A8) [Code_Near_Call]
; ============================================================================

sub_FFF45D84:
  ; XREF IN: 0xFFF463A8(Code_Near_Call)
  FFF45D84  FB5265DC0000      mov.l   #byte_DC65, r5  ; XREF OUT: 0x0000DC65:byte_DC65
  FFF45D8A  F450              btst    #0, [r5].b
  FFF45D8C  12                beq.s   loc_FFF45D96  ; XREF OUT: 0xFFF45D96:loc_FFF45D96
  FFF45D8D  FB5261DC0000      mov.l   #byte_DC61, r5  ; XREF OUT: 0x0000DC61:byte_DC61
  FFF45D93  F456              btst    #6, [r5].b
  FFF45D95  14                beq.s   loc_FFF45D99  ; XREF OUT: 0xFFF45D99:loc_FFF45D99
loc_FFF45D96:
  ; XREF IN: 0xFFF45D8C(Code_Near_Jump)
  FFF45D96  6601              mov.l   #0, r1
  FFF45D98  02                rts
loc_FFF45D99:
  ; XREF IN: 0xFFF45D95(Code_Near_Jump)
  FFF45D99  6611              mov.l   #1, r1
  FFF45D9B  02                rts
