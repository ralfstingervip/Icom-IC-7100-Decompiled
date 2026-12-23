; ============================================================================
; Function: sub_FFF0F189
; Address:  0xFFF0F189 - 0xFFF0F1BF (size=54 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF0F1DA (sub_FFF0F1D8) [Code_Near_Call]
;   <- 0xFFF0F26C (sub_FFF0F26C) [Code_Near_Call]
;   <- 0xFFF0F2A3 (sub_FFF0F289) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF435AA (sub_FFF435AA) [Code_Near_Call]
; ============================================================================

sub_FFF0F189:
  ; XREF IN: 0xFFF0F1DA(Code_Near_Call), 0xFFF0F26C(Code_Near_Call), 0xFFF0F2A3(Code_Near_Call)
  FFF0F189  7EA6              push.l  r6
  FFF0F18B  FB42E08C0000      mov.l   #byte_8CE0, r4  ; XREF OUT: 0x00008CE0:byte_8CE0
  FFF0F191  B04D              movu.b  1[r4], r5
  FFF0F193  6606              mov.l   #0, r6
  FFF0F195  6105              cmp     #0, r5
  FFF0F197  2123              bne.b   loc_FFF0F1BA  ; XREF OUT: 0xFFF0F1BA:loc_FFF0F1BA
  FFF0F199  FB42B3C20000      mov.l   #byte_C2B3, r4  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF0F19F  B34D              movu.b  0Dh[r4], r5
  FFF0F1A1  6105              cmp     #0, r5
  FFF0F1A3  2117              bne.b   loc_FFF0F1BA  ; XREF OUT: 0xFFF0F1BA:loc_FFF0F1BA
  FFF0F1A5  05054403          bsr.a   sub_FFF435AA  ; XREF OUT: 0xFFF435AA:sub_FFF435AA
  FFF0F1A9  6101              cmp     #0, r1
  FFF0F1AB  210F              bne.b   loc_FFF0F1BA  ; XREF OUT: 0xFFF0F1BA:loc_FFF0F1BA
  FFF0F1AD  FB4287DA0000      mov.l   #byte_DA87, r4  ; XREF OUT: 0x0000DA87:byte_DA87
  FFF0F1B3  5845              movu.b  [r4], r5
  FFF0F1B5  6125              cmp     #2, r5
  FFF0F1B7  13                beq.s   loc_FFF0F1BA  ; XREF OUT: 0xFFF0F1BA:loc_FFF0F1BA
  FFF0F1B8  6616              mov.l   #1, r6
loc_FFF0F1BA:
  ; XREF IN: 0xFFF0F197(Code_Near_Jump), 0xFFF0F1A3(Code_Near_Jump), 0xFFF0F1AB(Code_Near_Jump), 0xFFF0F1B7(Code_Near_Jump)
  FFF0F1BA  EF61              mov.l   r6, r1
  FFF0F1BC  3F6601            rtsd    #4, r6-r6
