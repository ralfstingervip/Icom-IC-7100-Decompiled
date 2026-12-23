; ============================================================================
; Function: sub_FFF68C74
; Address:  0xFFF68C74 - 0xFFF68C85 (size=17 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF22DE0 (sub_FFF22E6C) [Code_Near_Call]
;   <- 0xFFF68A11 (sub_FFF68976) [Code_Near_Call]
;   <- 0xFFF68B49 (sub_FFF68976) [Code_Near_Call]
; ============================================================================

sub_FFF68C74:
  ; XREF IN: 0xFFF22DE0(Code_Near_Call), 0xFFF68A11(Code_Near_Call), 0xFFF68B49(Code_Near_Call)
  FFF68C74  FB424A1C0100      mov.l   #byte_11C4A, r4  ; XREF OUT: 0x00011C4A:byte_11C4A
  FFF68C7A  5B11              movu.b  r1, r1
  FFF68C7C  FEC145            movu.b  [r1, r4], r5
  FFF68C7F  6105              cmp     #0, r5
  FFF68C81  FCDB11            scne.l  r1
  FFF68C84  02                rts
