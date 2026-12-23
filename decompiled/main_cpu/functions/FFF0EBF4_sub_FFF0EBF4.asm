; ============================================================================
; Function: sub_FFF0EBF4
; Address:  0xFFF0EBF4 - 0xFFF0EC01 (size=13 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF1CDFC (sub_FFF1CD23) [Code_Near_Call]
;   <- 0xFFF29039 (sub_FFF28FBC) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF0EFF6 (sub_FFF0EFF6) [Code_Near_Call]
; ============================================================================

sub_FFF0EBF4:
  ; XREF IN: 0xFFF1CDFC(Code_Near_Call), 0xFFF29039(Code_Near_Call)
  FFF0EBF4  390204            bsr.w   sub_FFF0EFF6  ; XREF OUT: 0xFFF0EFF6:sub_FFF0EFF6
  FFF0EBF7  FB42F88C0000      mov.l   #byte_8CF8, r4  ; XREF OUT: 0x00008CF8:byte_8CF8
  FFF0EBFD  F84500            mov.w   #0, [r4]
  FFF0EC00  02                rts
