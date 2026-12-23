; ============================================================================
; Function: sub_FFF64ADB
; Address:  0xFFF64ADB - 0xFFF64B09 (size=46 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF5E623 (sub_FFF5E522) [Code_Near_Call]
;   <- 0xFFF5F32D (sub_FFF5F2D9) [Code_Near_Call]
;   <- 0xFFF64A56 (sub_FFF64A05) [Code_Near_Call]
;   <- 0xFFF64A60 (sub_FFF64A05) [Code_Near_Call]
; ============================================================================

sub_FFF64ADB:
  ; XREF IN: 0xFFF5E623(Code_Near_Call), 0xFFF5F32D(Code_Near_Call), 0xFFF64A56(Code_Near_Call), 0xFFF64A60(Code_Near_Call)
  FFF64ADB  5B11              movu.b  r1, r1
  FFF64ADD  6101              cmp     #0, r1
  FFF64ADF  2129              bne.b   loc_FFF64B08  ; XREF OUT: 0xFFF64B08:loc_FFF64B08
  FFF64AE1  FB4254190000      mov.l   #byte_1954, r4  ; XREF OUT: 0x00001954:byte_1954
  FFF64AE7  F84601            mov.l   #1, [r4]
  FFF64AEA  FB42B4190000      mov.l   #byte_19B4, r4  ; XREF OUT: 0x000019B4:byte_19B4
  FFF64AF0  F84500            mov.w   #0, [r4]
  FFF64AF3  3E4140            mov.l   #40h, 4[r4] ; '@'
  FFF64AF6  3E4200            mov.l   #0, 8[r4]
  FFF64AF9  3C4C03            mov.b   #3, 0Ch[r4]
  FFF64AFC  F94604FF          mov.l   #-1, 10h[r4]
  FFF64B00  3E4500            mov.l   #0, 14h[r4]
  FFF64B03  F9490C4020        mov.w   #2040h, 18h[r4]
loc_FFF64B08:
  ; XREF IN: 0xFFF64ADF(Code_Near_Jump)
  FFF64B08  02                rts
