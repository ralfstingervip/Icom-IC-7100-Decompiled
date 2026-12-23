; ============================================================================
; Function: sub_FFF6BD59
; Address:  0xFFF6BD59 - 0xFFF6BD78 (size=31 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1FD44 (sub_FFF1FD2E) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF660F7 (sub_FFF660F7) [Code_Near_Call]
; ============================================================================

sub_FFF6BD59:
  ; XREF IN: 0xFFF1FD44(Code_Near_Call)
  FFF6BD59  FB52D81A0100      mov.l   #byte_11AD8, r5  ; XREF OUT: 0x00011AD8:byte_11AD8
  FFF6BD5F  F457              btst    #7, [r5].b
  FFF6BD61  2016              beq.b   loc_FFF6BD77  ; XREF OUT: 0xFFF6BD77:loc_FFF6BD77
  FFF6BD63  F456              btst    #6, [r5].b
  FFF6BD65  2112              bne.b   loc_FFF6BD77  ; XREF OUT: 0xFFF6BD77:loc_FFF6BD77
  FFF6BD67  6602              mov.l   #0, r2
  FFF6BD69  6611              mov.l   #1, r1
  FFF6BD6B  058CA3FF          bsr.a   sub_FFF660F7  ; XREF OUT: 0xFFF660F7:sub_FFF660F7
  FFF6BD6F  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF6BD75  F054              bset    #4, [r5].b
loc_FFF6BD77:
  ; XREF IN: 0xFFF6BD61(Code_Near_Jump), 0xFFF6BD65(Code_Near_Jump)
  FFF6BD77  02                rts
