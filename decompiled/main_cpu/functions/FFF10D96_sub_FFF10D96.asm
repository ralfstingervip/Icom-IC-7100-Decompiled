; ============================================================================
; Function: sub_FFF10D96
; Address:  0xFFF10D96 - 0xFFF10DB6 (size=32 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF0FA13 (sub_FFF0F95F) [Code_Near_Call]
;   <- 0xFFF10B81 (sub_FFF10B63) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF10D67 (sub_FFF10D67) [Code_Near_Call]
; ============================================================================

sub_FFF10D96:
  ; XREF IN: 0xFFF0FA13(Code_Near_Call), 0xFFF10B81(Code_Near_Call)
  FFF10D96  5B22              movu.b  r2, r2
  FFF10D98  39CFFF            bsr.w   sub_FFF10D67  ; XREF OUT: 0xFFF10D67:sub_FFF10D67
  FFF10D9B  6101              cmp     #0, r1
  FFF10D9D  2018              beq.b   loc_FFF10DB5  ; XREF OUT: 0xFFF10DB5:loc_FFF10DB5
  FFF10D9F  FB525D8D0000      mov.l   #byte_8D5D, r5  ; XREF OUT: 0x00008D5D:byte_8D5D
  FFF10DA5  F457              btst    #7, [r5].b
  FFF10DA7  210E              bne.b   loc_FFF10DB5  ; XREF OUT: 0xFFF10DB5:loc_FFF10DB5
  FFF10DA9  FB42598D0000      mov.l   #byte_8D59, r4  ; XREF OUT: 0x00008D59:byte_8D59
  FFF10DAF  5845              movu.b  [r4], r5
  FFF10DB1  6015              sub     #1, r5
  FFF10DB3  C345              mov.b   r5, [r4]
loc_FFF10DB5:
  ; XREF IN: 0xFFF10D9D(Code_Near_Jump), 0xFFF10DA7(Code_Near_Jump)
  FFF10DB5  02                rts
