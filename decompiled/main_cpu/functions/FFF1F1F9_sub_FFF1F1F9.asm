; ============================================================================
; Function: sub_FFF1F1F9
; Address:  0xFFF1F1F9 - 0xFFF1F256 (size=93 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF1D708 (sub_FFF1D708) [Code_Near_Call]
;   -> 0xFFF1EC50 (sub_FFF1EC50) [Code_Near_Call]
; ============================================================================

sub_FFF1F1F9:
  ; XREF IN: 0xFFF7F42C(Data_Offset)
  FFF1F1F9  7EA6              push.l  r6
  FFF1F1FB  390DE5            bsr.w   sub_FFF1D708  ; XREF OUT: 0xFFF1D708:sub_FFF1D708
  FFF1F1FE  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF1F204  6626              mov.l   #2, r6
  FFF1F206  F457              btst    #7, [r5].b
  FFF1F208  2020              beq.b   loc_FFF1F228  ; XREF OUT: 0xFFF1F228:loc_FFF1F228
  FFF1F20A  FB4208AB0000      mov.l   #byte_AB08, r4  ; XREF OUT: 0x0000AB08:byte_AB08
  FFF1F210  5845              movu.b  [r4], r5
  FFF1F212  755530            cmp     #30h, r5 ; '0'
  FFF1F215  213C              bne.b   loc_FFF1F251  ; XREF OUT: 0xFFF1F251:loc_FFF1F251
  FFF1F217  6602              mov.l   #0, r2
  FFF1F219  FB120BEDF1FF      mov.l   #sub_FFF1ED0B, r1  ; XREF OUT: 0xFFF1ED0B:sub_FFF1ED0B
  FFF1F21F  6614              mov.l   #1, r4
  FFF1F221  EF23              mov.l   r2, r3
  FFF1F223  392DFA            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
  FFF1F226  2E2B              bra.b   loc_FFF1F251  ; XREF OUT: 0xFFF1F251:loc_FFF1F251
loc_FFF1F228:
  ; XREF IN: 0xFFF1F208(Code_Near_Jump)
  FFF1F228  6101              cmp     #0, r1
  FFF1F22A  2127              bne.b   loc_FFF1F251  ; XREF OUT: 0xFFF1F251:loc_FFF1F251
  FFF1F22C  FB4208AB0000      mov.l   #byte_AB08, r4  ; XREF OUT: 0x0000AB08:byte_AB08
  FFF1F232  5845              movu.b  [r4], r5
  FFF1F234  FB1256F2F1FF      mov.l   #sub_FFF1F256, r1  ; XREF OUT: 0xFFF1F256:sub_FFF1F256
  FFF1F23A  FB226EF2F1FF      mov.l   #sub_FFF1F26E, r2  ; XREF OUT: 0xFFF1F26E:sub_FFF1F26E
  FFF1F240  6604              mov.l   #0, r4
  FFF1F242  7543C8            mov.l   #-38h, r3
  FFF1F245  755530            cmp     #30h, r5 ; '0'
  FFF1F248  14                beq.s   loc_FFF1F24C  ; XREF OUT: 0xFFF1F24C:loc_FFF1F24C
  FFF1F249  75437D            mov.l   #7Dh, r3 ; '}'
loc_FFF1F24C:
  ; XREF IN: 0xFFF1F248(Code_Near_Jump)
  FFF1F24C  3904FA            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
  FFF1F24F  6616              mov.l   #1, r6
loc_FFF1F251:
  ; XREF IN: 0xFFF1F215(Code_Near_Jump), 0xFFF1F226(Code_Near_Jump), 0xFFF1F22A(Code_Near_Jump)
  FFF1F251  EF61              mov.l   r6, r1
  FFF1F253  3F6601            rtsd    #4, r6-r6
