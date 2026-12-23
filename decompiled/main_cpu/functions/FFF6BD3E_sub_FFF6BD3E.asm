; ============================================================================
; Function: sub_FFF6BD3E
; Address:  0xFFF6BD3E - 0xFFF6BD4F (size=17 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1FD16 (sub_FFF1FD08) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF6BCCE (sub_FFF6BCCE) [Code_Near_Call]
;   -> 0xFFF66158 (sub_FFF66158) [Code_Near_Jump]
; ============================================================================

sub_FFF6BD3E:
  ; XREF IN: 0xFFF1FD16(Code_Near_Call)
  FFF6BD3E  FB52D81A0100      mov.l   #byte_11AD8, r5  ; XREF OUT: 0x00011AD8:byte_11AD8
  FFF6BD44  F457              btst    #7, [r5].b
  FFF6BD46  10                beq.s   loc_FFF6BD4E  ; XREF OUT: 0xFFF6BD4E:loc_FFF6BD4E
  FFF6BD47  3987FF            bsr.w   sub_FFF6BCCE  ; XREF OUT: 0xFFF6BCCE:sub_FFF6BCCE
  FFF6BD4A  040EA4FF          bra.a   sub_FFF66158  ; XREF OUT: 0xFFF66158:sub_FFF66158
loc_FFF6BD4E:
  ; XREF IN: 0xFFF6BD46(Code_Near_Jump)
  FFF6BD4E  02                rts
