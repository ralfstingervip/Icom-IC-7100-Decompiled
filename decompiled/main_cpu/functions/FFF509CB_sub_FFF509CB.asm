; ============================================================================
; Function: sub_FFF509CB
; Address:  0xFFF509CB - 0xFFF509DE (size=19 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF2BBC8 (sub_FFF2B8AD) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF51C67 (sub_FFF51C67) [Code_Near_Call]
;   -> 0xFFF51BA8 (sub_FFF51BA8) [Code_Near_Call]
;   -> 0xFFF51D49 (sub_FFF51D49) [Code_Near_Jump]
; ============================================================================

sub_FFF509CB:
  ; XREF IN: 0xFFF2BBC8(Code_Near_Call)
  FFF509CB  5F11              movu.w  r1, r1
  FFF509CD  399A12            bsr.w   sub_FFF51C67  ; XREF OUT: 0xFFF51C67:sub_FFF51C67
  FFF509D0  EF12              mov.l   r1, r2
  FFF509D2  FB12680D0000      mov.l   #byte_D68, r1  ; XREF OUT: 0x00000D68:byte_D68
  FFF509D8  39D011            bsr.w   sub_FFF51BA8  ; XREF OUT: 0xFFF51BA8:sub_FFF51BA8
  FFF509DB  386E13            bra.w   sub_FFF51D49  ; XREF OUT: 0xFFF51D49:sub_FFF51D49
