; ============================================================================
; Function: sub_FFF23090
; Address:  0xFFF23090 - 0xFFF230D0 (size=64 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF1EC50 (sub_FFF1EC50) [Code_Near_Call]
; ============================================================================

sub_FFF23090:
  ; XREF IN: 0xFFF7F544(Data_Offset)
  FFF23090  7EA6              push.l  r6
  FFF23092  FB42E08C0000      mov.l   #byte_8CE0, r4  ; XREF OUT: 0x00008CE0:byte_8CE0
  FFF23098  B04D              movu.b  1[r4], r5
  FFF2309A  6626              mov.l   #2, r6
  FFF2309C  6105              cmp     #0, r5
  FFF2309E  201B              beq.b   loc_FFF230B9  ; XREF OUT: 0xFFF230B9:loc_FFF230B9
  FFF230A0  FB52E08C0000      mov.l   #byte_8CE0, r5  ; XREF OUT: 0x00008CE0:byte_8CE0
  FFF230A6  F056              bset    #6, [r5].b
  FFF230A8  6602              mov.l   #0, r2
  FFF230AA  FB120BEDF1FF      mov.l   #sub_FFF1ED0B, r1  ; XREF OUT: 0xFFF1ED0B:sub_FFF1ED0B
  FFF230B0  6614              mov.l   #1, r4
  FFF230B2  EF23              mov.l   r2, r3
  FFF230B4  399CBB            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
  FFF230B7  2E14              bra.b   loc_FFF230CB  ; XREF OUT: 0xFFF230CB:loc_FFF230CB
loc_FFF230B9:
  ; XREF IN: 0xFFF2309E(Code_Near_Jump)
  FFF230B9  FB22D030F2FF      mov.l   #sub_FFF230D0, r2  ; XREF OUT: 0xFFF230D0:sub_FFF230D0
  FFF230BF  6604              mov.l   #0, r4
  FFF230C1  754325            mov.l   #25h, r3 ; '%'
  FFF230C4  EF21              mov.l   r2, r1
  FFF230C6  398ABB            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
  FFF230C9  6616              mov.l   #1, r6
loc_FFF230CB:
  ; XREF IN: 0xFFF230B7(Code_Near_Jump)
  FFF230CB  EF61              mov.l   r6, r1
  FFF230CD  3F6601            rtsd    #4, r6-r6
