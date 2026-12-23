; ============================================================================
; Function: sub_FFF22606
; Address:  0xFFF22606 - 0xFFF22640 (size=58 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF1EC50 (sub_FFF1EC50) [Code_Near_Call]
;   -> 0xFFF22640 (sub_FFF22640) [Code_Near_Call]
; ============================================================================

sub_FFF22606:
  ; XREF IN: 0xFFF7F384(Data_Offset)
  FFF22606  7EA6              push.l  r6
  FFF22608  FB4282B90000      mov.l   #byte_B982, r4  ; XREF OUT: 0x0000B982:byte_B982
  FFF2260E  5A45B105          movu.b  5B1h[r4], r5
  FFF22612  6616              mov.l   #1, r6
  FFF22614  6105              cmp     #0, r5
  FFF22616  15                beq.s   loc_FFF2261B  ; XREF OUT: 0xFFF2261B:loc_FFF2261B
  FFF22617  6626              mov.l   #2, r6
  FFF22619  2E22              bra.b   loc_FFF2263B  ; XREF OUT: 0xFFF2263B:loc_FFF2263B
loc_FFF2261B:
  ; XREF IN: 0xFFF22616(Code_Near_Jump)
  FFF2261B  FB4208AB0000      mov.l   #byte_AB08, r4  ; XREF OUT: 0x0000AB08:byte_AB08
  FFF22621  5845              movu.b  [r4], r5
  FFF22623  755530            cmp     #30h, r5 ; '0'
  FFF22626  2112              bne.b   loc_FFF22638  ; XREF OUT: 0xFFF22638:loc_FFF22638
  FFF22628  6602              mov.l   #0, r2
  FFF2262A  FB124026F2FF      mov.l   #sub_FFF22640, r1  ; XREF OUT: 0xFFF22640:sub_FFF22640
  FFF22630  6614              mov.l   #1, r4
  FFF22632  EF23              mov.l   r2, r3
  FFF22634  391CC6            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
  FFF22637  0C                bra.s   loc_FFF2263B  ; XREF OUT: 0xFFF2263B:loc_FFF2263B
loc_FFF22638:
  ; XREF IN: 0xFFF22626(Code_Near_Jump)
  FFF22638  390800            bsr.w   sub_FFF22640  ; XREF OUT: 0xFFF22640:sub_FFF22640
loc_FFF2263B:
  ; XREF IN: 0xFFF22619(Code_Near_Jump), 0xFFF22637(Code_Near_Jump)
  FFF2263B  EF61              mov.l   r6, r1
  FFF2263D  3F6601            rtsd    #4, r6-r6
