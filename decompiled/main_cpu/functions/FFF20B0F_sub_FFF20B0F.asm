; ============================================================================
; Function: sub_FFF20B0F
; Address:  0xFFF20B0F - 0xFFF20B49 (size=58 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF1EC50 (sub_FFF1EC50) [Code_Near_Call]
; ============================================================================

sub_FFF20B0F:
  ; XREF IN: 0xFFF7F3AC(Data_Offset)
  FFF20B0F  7EA6              push.l  r6
  FFF20B11  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF20B17  6616              mov.l   #1, r6
  FFF20B19  F457              btst    #7, [r5].b
  FFF20B1B  2015              beq.b   loc_FFF20B30  ; XREF OUT: 0xFFF20B30:loc_FFF20B30
  FFF20B1D  6602              mov.l   #0, r2
  FFF20B1F  FB120BEDF1FF      mov.l   #sub_FFF1ED0B, r1  ; XREF OUT: 0xFFF1ED0B:sub_FFF1ED0B
  FFF20B25  6614              mov.l   #1, r4
  FFF20B27  EF23              mov.l   r2, r3
  FFF20B29  3927E1            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
  FFF20B2C  6626              mov.l   #2, r6
  FFF20B2E  2E16              bra.b   loc_FFF20B44  ; XREF OUT: 0xFFF20B44:loc_FFF20B44
loc_FFF20B30:
  ; XREF IN: 0xFFF20B1B(Code_Near_Jump)
  FFF20B30  FB22630BF2FF      mov.l   #sub_FFF20B63, r2  ; XREF OUT: 0xFFF20B63:sub_FFF20B63
  FFF20B36  FB12490BF2FF      mov.l   #sub_FFF20B49, r1  ; XREF OUT: 0xFFF20B49:sub_FFF20B49
  FFF20B3C  6604              mov.l   #0, r4
  FFF20B3E  7543C8            mov.l   #-38h, r3
  FFF20B41  390FE1            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
loc_FFF20B44:
  ; XREF IN: 0xFFF20B2E(Code_Near_Jump)
  FFF20B44  EF61              mov.l   r6, r1
  FFF20B46  3F6601            rtsd    #4, r6-r6
