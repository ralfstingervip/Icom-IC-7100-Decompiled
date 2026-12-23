; ============================================================================
; Function: sub_FFF1F2A9
; Address:  0xFFF1F2A9 - 0xFFF1F2E7 (size=62 bytes, chunks=1)
; Callees (3):
;   -> 0xFFF1D6DD (sub_FFF1D6DD) [Code_Near_Call]
;   -> 0xFFF1EC50 (sub_FFF1EC50) [Code_Near_Call]
;   -> 0xFFF24EDF (sub_FFF24EDF) [Code_Near_Call]
; ============================================================================

sub_FFF1F2A9:
  ; XREF IN: 0xFFF7F434(Data_Offset)
  FFF1F2A9  7EA6              push.l  r6
  FFF1F2AB  3932E4            bsr.w   sub_FFF1D6DD  ; XREF OUT: 0xFFF1D6DD:sub_FFF1D6DD
  FFF1F2AE  6626              mov.l   #2, r6
  FFF1F2B0  6101              cmp     #0, r1
  FFF1F2B2  2130              bne.b   loc_FFF1F2E2  ; XREF OUT: 0xFFF1F2E2:loc_FFF1F2E2
  FFF1F2B4  FB4208AB0000      mov.l   #byte_AB08, r4  ; XREF OUT: 0x0000AB08:byte_AB08
  FFF1F2BA  5845              movu.b  [r4], r5
  FFF1F2BC  FB120BEDF1FF      mov.l   #sub_FFF1ED0B, r1  ; XREF OUT: 0xFFF1ED0B:sub_FFF1ED0B
  FFF1F2C2  FB22E7F2F1FF      mov.l   #sub_FFF1F2E7, r2  ; XREF OUT: 0xFFF1F2E7:sub_FFF1F2E7
  FFF1F2C8  6604              mov.l   #0, r4
  FFF1F2CA  7543C8            mov.l   #-38h, r3
  FFF1F2CD  755530            cmp     #30h, r5 ; '0'
  FFF1F2D0  14                beq.s   loc_FFF1F2D4  ; XREF OUT: 0xFFF1F2D4:loc_FFF1F2D4
  FFF1F2D1  75437D            mov.l   #7Dh, r3 ; '}'
loc_FFF1F2D4:
  ; XREF IN: 0xFFF1F2D0(Code_Near_Jump)
  FFF1F2D4  397CF9            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
  FFF1F2D7  754264            mov.l   #64h, r2 ; 'd'
  FFF1F2DA  6631              mov.l   #3, r1
  FFF1F2DC  05035C00          bsr.a   sub_FFF24EDF  ; XREF OUT: 0xFFF24EDF:sub_FFF24EDF
  FFF1F2E0  6616              mov.l   #1, r6
loc_FFF1F2E2:
  ; XREF IN: 0xFFF1F2B2(Code_Near_Jump)
  FFF1F2E2  EF61              mov.l   r6, r1
  FFF1F2E4  3F6601            rtsd    #4, r6-r6
