; ============================================================================
; Function: sub_FFF06F43
; Address:  0xFFF06F43 - 0xFFF06F55 (size=18 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF44405 (sub_FFF44368) [Code_Near_Jump]
; ============================================================================

sub_FFF06F43:
  ; XREF IN: 0xFFF44405(Code_Near_Jump)
  FFF06F43  FB523C8A0000      mov.l   #byte_8A3C, r5  ; XREF OUT: 0x00008A3C:byte_8A3C
  FFF06F49  F457              btst    #7, [r5].b
  FFF06F4B  11                beq.s   loc_FFF06F54  ; XREF OUT: 0xFFF06F54:loc_FFF06F54
  FFF06F4C  FB523E8A0000      mov.l   #byte_8A3E, r5  ; XREF OUT: 0x00008A3E:byte_8A3E
  FFF06F52  F057              bset    #7, [r5].b
loc_FFF06F54:
  ; XREF IN: 0xFFF06F4B(Code_Near_Jump)
  FFF06F54  02                rts
