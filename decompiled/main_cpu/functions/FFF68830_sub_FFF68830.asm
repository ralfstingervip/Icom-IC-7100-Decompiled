; ============================================================================
; Function: sub_FFF68830
; Address:  0xFFF68830 - 0xFFF6883E (size=14 bytes, chunks=1)
; Callers (6):
;   <- 0xFFF12FF5 (sub_FFF1268F) [Code_Near_Call]
;   <- 0xFFF1300D (sub_FFF1268F) [Code_Near_Call]
;   <- 0xFFF1433D (sub_FFF14307) [Code_Near_Call]
;   <- 0xFFF1E91A (sub_FFF1E125) [Code_Near_Call]
;   <- 0xFFF36980 (sub_FFF368DF) [Code_Near_Call]
;   <- 0xFFF414A0 (sub_FFF41339) [Code_Near_Call]
; ============================================================================

sub_FFF68830:
  ; XREF IN: 0xFFF12FF5(Code_Near_Call), 0xFFF1300D(Code_Near_Call), 0xFFF1433D(Code_Near_Call), 0xFFF1E91A(Code_Near_Call), 0xFFF36980(Code_Near_Call), 0xFFF414A0(Code_Near_Call)
  FFF68830  FB42481C0100      mov.l   #byte_11C48, r4  ; XREF OUT: 0x00011C48:byte_11C48
  FFF68836  5845              movu.b  [r4], r5
  FFF68838  6105              cmp     #0, r5
  FFF6883A  FCDB11            scne.l  r1
  FFF6883D  02                rts
