; ============================================================================
; Function: sub_FFF4AF8A
; Address:  0xFFF4AF8A - 0xFFF4AFA7 (size=29 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF43E58 (sub_FFF43DFA) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF4A675 (sub_FFF4A675) [Code_Near_Call]
;   -> 0xFFF58381 (sub_FFF58381) [Code_Near_Jump]
; ============================================================================

sub_FFF4AF8A:
  ; XREF IN: 0xFFF43E58(Code_Near_Call)
  FFF4AF8A  FB42D4E60000      mov.l   #byte_E6D4, r4  ; XREF OUT: 0x0000E6D4:byte_E6D4
  FFF4AF90  5845              movu.b  [r4], r5
  FFF4AF92  6105              cmp     #0, r5
  FFF4AF94  2012              beq.b   loc_FFF4AFA6  ; XREF OUT: 0xFFF4AFA6:loc_FFF4AFA6
  FFF4AF96  39DFF6            bsr.w   sub_FFF4A675  ; XREF OUT: 0xFFF4A675:sub_FFF4A675
  FFF4AF99  FB42D4E60000      mov.l   #byte_E6D4, r4  ; XREF OUT: 0x0000E6D4:byte_E6D4
  FFF4AF9F  F84400            mov.b   #0, [r4]
  FFF4AFA2  04DFD300          bra.a   sub_FFF58381  ; XREF OUT: 0xFFF58381:sub_FFF58381
loc_FFF4AFA6:
  ; XREF IN: 0xFFF4AF94(Code_Near_Jump)
  FFF4AFA6  02                rts
