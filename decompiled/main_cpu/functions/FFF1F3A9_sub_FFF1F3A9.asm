; ============================================================================
; Function: sub_FFF1F3A9
; Address:  0xFFF1F3A9 - 0xFFF1F3DE (size=53 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF1D6DD (sub_FFF1D6DD) [Code_Near_Call]
;   -> 0xFFF1EC50 (sub_FFF1EC50) [Code_Near_Call]
; ============================================================================

sub_FFF1F3A9:
  ; XREF IN: 0xFFF7F68C(Data_Offset)
  FFF1F3A9  7EA6              push.l  r6
  FFF1F3AB  3932E3            bsr.w   sub_FFF1D6DD  ; XREF OUT: 0xFFF1D6DD:sub_FFF1D6DD
  FFF1F3AE  6626              mov.l   #2, r6
  FFF1F3B0  6151              cmp     #5, r1
  FFF1F3B2  2127              bne.b   loc_FFF1F3D9  ; XREF OUT: 0xFFF1F3D9:loc_FFF1F3D9
  FFF1F3B4  FB4208AB0000      mov.l   #byte_AB08, r4  ; XREF OUT: 0x0000AB08:byte_AB08
  FFF1F3BA  5845              movu.b  [r4], r5
  FFF1F3BC  FB12DEF3F1FF      mov.l   #sub_FFF1F3DE, r1  ; XREF OUT: 0xFFF1F3DE:sub_FFF1F3DE
  FFF1F3C2  FB2226F4F1FF      mov.l   #sub_FFF1F426, r2  ; XREF OUT: 0xFFF1F426:sub_FFF1F426
  FFF1F3C8  6604              mov.l   #0, r4
  FFF1F3CA  7543C8            mov.l   #-38h, r3
  FFF1F3CD  755530            cmp     #30h, r5 ; '0'
  FFF1F3D0  14                beq.s   loc_FFF1F3D4  ; XREF OUT: 0xFFF1F3D4:loc_FFF1F3D4
  FFF1F3D1  75437D            mov.l   #7Dh, r3 ; '}'
loc_FFF1F3D4:
  ; XREF IN: 0xFFF1F3D0(Code_Near_Jump)
  FFF1F3D4  397CF8            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
  FFF1F3D7  6616              mov.l   #1, r6
loc_FFF1F3D9:
  ; XREF IN: 0xFFF1F3B2(Code_Near_Jump)
  FFF1F3D9  EF61              mov.l   r6, r1
  FFF1F3DB  3F6601            rtsd    #4, r6-r6
