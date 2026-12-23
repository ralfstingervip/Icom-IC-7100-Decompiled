; ============================================================================
; Function: sub_FFF156E3
; Address:  0xFFF156E3 - 0xFFF15713 (size=48 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF23C41 (sub_FFF23C03) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF158E9 (sub_FFF158E9) [Code_Near_Call]
; ============================================================================

sub_FFF156E3:
  ; XREF IN: 0xFFF23C41(Code_Near_Call)
  FFF156E3  7EA6              push.l  r6
  FFF156E5  FB5250050000      mov.l   #byte_550, r5  ; XREF OUT: 0x00000550:byte_550
  FFF156EB  FB32E4050000      mov.l   #byte_5E4, r3  ; XREF OUT: 0x000005E4:byte_5E4
  FFF156F1  595694            movu.b  94h[r5], r6
  FFF156F4  B03D              movu.b  1[r3], r5
  FFF156F6  6614              mov.l   #1, r4
  FFF156F8  6185              cmp     #8, r5
  FFF156FA  2214              bgeu.b  loc_FFF1570E  ; XREF OUT: 0xFFF1570E:loc_FFF1570E
  FFF156FC  F83407            mov.b   #7, [r3]
  FFF156FF  5B11              movu.b  r1, r1
  FFF15701  39E801            bsr.w   sub_FFF158E9  ; XREF OUT: 0xFFF158E9:sub_FFF158E9
  FFF15704  FB32E4050000      mov.l   #byte_5E4, r3  ; XREF OUT: 0x000005E4:byte_5E4
  FFF1570A  C336              mov.b   r6, [r3]
  FFF1570C  EF14              mov.l   r1, r4
loc_FFF1570E:
  ; XREF IN: 0xFFF156FA(Code_Near_Jump)
  FFF1570E  EF41              mov.l   r4, r1
  FFF15710  3F6601            rtsd    #4, r6-r6
