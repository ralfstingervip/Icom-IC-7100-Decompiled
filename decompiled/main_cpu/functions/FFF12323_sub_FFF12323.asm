; ============================================================================
; Function: sub_FFF12323
; Address:  0xFFF12323 - 0xFFF1232C (size=9 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF11940 (sub_FFF110E6) [Code_Near_Call]
;   <- 0xFFF12137 (sub_FFF1208F) [Code_Near_Call]
;   <- 0xFFF12276 (sub_FFF121E0) [Code_Near_Call]
; ============================================================================

sub_FFF12323:
  ; XREF IN: 0xFFF11940(Code_Near_Call), 0xFFF12137(Code_Near_Call), 0xFFF12276(Code_Near_Call)
  FFF12323  FB52748D0000      mov.l   #byte_8D74, r5  ; XREF OUT: 0x00008D74:byte_8D74
  FFF12329  F057              bset    #7, [r5].b
  FFF1232B  02                rts
