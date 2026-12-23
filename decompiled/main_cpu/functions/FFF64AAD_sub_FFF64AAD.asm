; ============================================================================
; Function: sub_FFF64AAD
; Address:  0xFFF64AAD - 0xFFF64ADB (size=46 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF5E3C2 (sub_FFF5E2CC) [Code_Near_Call]
;   <- 0xFFF5F333 (sub_FFF5F2D9) [Code_Near_Call]
;   <- 0xFFF64A5B (sub_FFF64A05) [Code_Near_Call]
;   <- 0xFFF64A65 (sub_FFF64A05) [Code_Near_Call]
; ============================================================================

sub_FFF64AAD:
  ; XREF IN: 0xFFF5E3C2(Code_Near_Call), 0xFFF5F333(Code_Near_Call), 0xFFF64A5B(Code_Near_Call), 0xFFF64A65(Code_Near_Call)
  FFF64AAD  5B11              movu.b  r1, r1
  FFF64AAF  6101              cmp     #0, r1
  FFF64AB1  2129              bne.b   loc_FFF64ADA  ; XREF OUT: 0xFFF64ADA:loc_FFF64ADA
  FFF64AB3  FB4250190000      mov.l   #byte_1950, r4  ; XREF OUT: 0x00001950:byte_1950
  FFF64AB9  F84601            mov.l   #1, [r4]
  FFF64ABC  FB4278190000      mov.l   #byte_1978, r4  ; XREF OUT: 0x00001978:byte_1978
  FFF64AC2  F84500            mov.w   #0, [r4]
  FFF64AC5  3E4140            mov.l   #40h, 4[r4] ; '@'
  FFF64AC8  3E4200            mov.l   #0, 8[r4]
  FFF64ACB  3C4C03            mov.b   #3, 0Ch[r4]
  FFF64ACE  F94604FF          mov.l   #-1, 10h[r4]
  FFF64AD2  3E4500            mov.l   #0, 14h[r4]
  FFF64AD5  F9490C6060        mov.w   #6060h, 18h[r4]
loc_FFF64ADA:
  ; XREF IN: 0xFFF64AB1(Code_Near_Jump)
  FFF64ADA  02                rts
