; ============================================================================
; Function: sub_FFF2B438
; Address:  0xFFF2B438 - 0xFFF2B455 (size=29 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1C7D5 (sub_FFF1C774) [Code_Near_Call]
; ============================================================================

sub_FFF2B438:
  ; XREF IN: 0xFFF1C7D5(Code_Near_Call)
  FFF2B438  FB12B8C40000      mov.l   #byte_C4B8, r1  ; XREF OUT: 0x0000C4B8:byte_C4B8
  FFF2B43E  FB3AA401          mov.l   #1A4h, r3
  FFF2B442  6602              mov.l   #0, r2
  FFF2B444  7F88              sstr.b
  FFF2B446  FB125CC60000      mov.l   #byte_C65C, r1  ; XREF OUT: 0x0000C65C:byte_C65C
  FFF2B44C  FB3A3B01          mov.l   #13Bh, r3
  FFF2B450  6602              mov.l   #0, r2
  FFF2B452  7F88              sstr.b
  FFF2B454  02                rts
