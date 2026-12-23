; ============================================================================
; Function: sub_FFF57C58
; Address:  0xFFF57C58 - 0xFFF57C7C (size=36 bytes, chunks=1)
; Callers (5):
;   <- 0xFFF57EDE (sub_FFF57EA9) [Code_Near_Call]
;   <- 0xFFF57F37 (sub_FFF57EA9) [Code_Near_Call]
;   <- 0xFFF57F67 (sub_FFF57EA9) [Code_Near_Call]
;   <- 0xFFF57FA4 (sub_FFF57EA9) [Code_Near_Call]
;   <- 0xFFF57FCF (sub_FFF57EA9) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF35CF7 (sub_FFF35CF7) [Code_Near_Call]
;   -> 0xFFF35D14 (sub_FFF35D14) [Code_Near_Jump]
; ============================================================================

sub_FFF57C58:
  ; XREF IN: 0xFFF57EDE(Code_Near_Call), 0xFFF57F37(Code_Near_Call), 0xFFF57F67(Code_Near_Call), 0xFFF57FA4(Code_Near_Call), 0xFFF57FCF(Code_Near_Call)
  FFF57C58  7EA6              push.l  r6
  FFF57C5A  5B16              movu.b  r1, r6
  FFF57C5C  059BE0FD          bsr.a   sub_FFF35CF7  ; XREF OUT: 0xFFF35CF7:sub_FFF35CF7
  FFF57C60  6156              cmp     #5, r6
  FFF57C62  2814              bge.b   loc_FFF57C76  ; XREF OUT: 0xFFF57C76:loc_FFF57C76
  FFF57C64  FB421CF70000      mov.l   #byte_F71C, r4  ; XREF OUT: 0x0000F71C:byte_F71C
  FFF57C6A  4B64              add     r6, r4
  FFF57C6C  5845              movu.b  [r4], r5
  FFF57C6E  6105              cmp     #0, r5
  FFF57C70  2B06              ble.b   loc_FFF57C76  ; XREF OUT: 0xFFF57C76:loc_FFF57C76
  FFF57C72  6015              sub     #1, r5
  FFF57C74  C345              mov.b   r5, [r4]
loc_FFF57C76:
  ; XREF IN: 0xFFF57C62(Code_Near_Jump), 0xFFF57C70(Code_Near_Jump)
  FFF57C76  7EB6              pop     r6
  FFF57C78  049CE0FD          bra.a   sub_FFF35D14  ; XREF OUT: 0xFFF35D14:sub_FFF35D14
