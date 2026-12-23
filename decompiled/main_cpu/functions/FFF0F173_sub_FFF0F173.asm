; ============================================================================
; Function: sub_FFF0F173
; Address:  0xFFF0F173 - 0xFFF0F17D (size=10 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF0EAC0 (sub_FFF0EA34) [Code_Near_Call]
; ============================================================================

sub_FFF0F173:
  ; XREF IN: 0xFFF0EAC0(Code_Near_Call)
  FFF0F173  FB42F88C0000      mov.l   #byte_8CF8, r4  ; XREF OUT: 0x00008CF8:byte_8CF8
  FFF0F179  3C4800            mov.b   #0, 8[r4]
  FFF0F17C  02                rts
