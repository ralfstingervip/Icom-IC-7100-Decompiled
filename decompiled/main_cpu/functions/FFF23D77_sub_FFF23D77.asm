; ============================================================================
; Function: sub_FFF23D77
; Address:  0xFFF23D77 - 0xFFF23D86 (size=15 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF23D86 (sub_FFF23D86) [Code_Near_Call]
; ============================================================================

sub_FFF23D77:
  ; XREF IN: 0xFFF7F96C(Data_Offset)
  FFF23D77  390F00            bsr.w   sub_FFF23D86  ; XREF OUT: 0xFFF23D86:sub_FFF23D86
  FFF23D7A  FB52FCAA0000      mov.l   #byte_AAFC, r5  ; XREF OUT: 0x0000AAFC:byte_AAFC
  FFF23D80  F456              btst    #6, [r5].b
  FFF23D82  FCDB10            sceq.l  r1
  FFF23D85  02                rts
