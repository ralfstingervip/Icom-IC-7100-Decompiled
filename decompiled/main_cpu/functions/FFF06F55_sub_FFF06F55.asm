; ============================================================================
; Function: sub_FFF06F55
; Address:  0xFFF06F55 - 0xFFF06F67 (size=18 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF4661D (sub_FFF4655C) [Code_Near_Call]
; ============================================================================

sub_FFF06F55:
  ; XREF IN: 0xFFF4661D(Code_Near_Call)
  FFF06F55  FB523C8A0000      mov.l   #byte_8A3C, r5  ; XREF OUT: 0x00008A3C:byte_8A3C
  FFF06F5B  F456              btst    #6, [r5].b
  FFF06F5D  11                beq.s   loc_FFF06F66  ; XREF OUT: 0xFFF06F66:loc_FFF06F66
  FFF06F5E  FB523E8A0000      mov.l   #byte_8A3E, r5  ; XREF OUT: 0x00008A3E:byte_8A3E
  FFF06F64  F056              bset    #6, [r5].b
loc_FFF06F66:
  ; XREF IN: 0xFFF06F5D(Code_Near_Jump)
  FFF06F66  02                rts
