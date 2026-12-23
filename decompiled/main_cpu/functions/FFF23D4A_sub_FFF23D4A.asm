; ============================================================================
; Function: sub_FFF23D4A
; Address:  0xFFF23D4A - 0xFFF23D59 (size=15 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF23D59 (sub_FFF23D59) [Code_Near_Call]
; ============================================================================

sub_FFF23D4A:
  ; XREF IN: 0xFFF7F964(Data_Offset)
  FFF23D4A  390F00            bsr.w   sub_FFF23D59  ; XREF OUT: 0xFFF23D59:sub_FFF23D59
  FFF23D4D  FB52FCAA0000      mov.l   #byte_AAFC, r5  ; XREF OUT: 0x0000AAFC:byte_AAFC
  FFF23D53  F456              btst    #6, [r5].b
  FFF23D55  FCDB10            sceq.l  r1
  FFF23D58  02                rts
