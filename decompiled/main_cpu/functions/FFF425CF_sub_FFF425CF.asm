; ============================================================================
; Function: sub_FFF425CF
; Address:  0xFFF425CF - 0xFFF425F8 (size=41 bytes, chunks=1)
; Callers (10):
;   <- 0xFFF04CD5 (sub_FFF04CD1) [Code_Near_Call]
;   <- 0xFFF04D6B (sub_FFF04D5B) [Code_Near_Call]
;   <- 0xFFF04D98 (sub_FFF04D5B) [Code_Near_Call]
;   <- 0xFFF0A02A (sub_FFF0A010) [Code_Near_Call]
;   <- 0xFFF0A918 (sub_FFF0A918) [Code_Near_Jump]
;   <- 0xFFF1EEC0 (sub_FFF1EEBE) [Code_Near_Call]
;   <- 0xFFF259C0 (sub_FFF259BC) [Code_Near_Call]
;   <- 0xFFF42889 (sub_FFF42830) [Code_Near_Call]
;   <- 0xFFF429C6 (sub_FFF429AC) [Code_Near_Call]
;   <- 0xFFF42A73 (sub_FFF42A6F) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF3F694 (sub_FFF3F694) [Code_Near_Call]
; ============================================================================

sub_FFF425CF:
  ; XREF IN: 0xFFF04CD5(Code_Near_Call), 0xFFF04D6B(Code_Near_Call), 0xFFF04D98(Code_Near_Call), 0xFFF0A02A(Code_Near_Call), 0xFFF0A918(Code_Near_Jump), 0xFFF1EEC0(Code_Near_Call), 0xFFF259C0(Code_Near_Call), 0xFFF42889(Code_Near_Call), ... (+2)
  FFF425CF  7EA6              push.l  r6
  FFF425D1  05C3D0FF          bsr.a   sub_FFF3F694  ; XREF OUT: 0xFFF3F694:sub_FFF3F694
  FFF425D5  6606              mov.l   #0, r6
  FFF425D7  6101              cmp     #0, r1
  FFF425D9  2118              bne.b   loc_FFF425F1  ; XREF OUT: 0xFFF425F1:loc_FFF425F1
  FFF425DB  FB42E8D50000      mov.l   #byte_D5E8, r4  ; XREF OUT: 0x0000D5E8:byte_D5E8
  FFF425E1  5845              movu.b  [r4], r5
  FFF425E3  755515            cmp     #15h, r5
  FFF425E6  2A0B              bgt.b   loc_FFF425F1  ; XREF OUT: 0xFFF425F1:loc_FFF425F1
  FFF425E8  FB5294DA0000      mov.l   #byte_DA94, r5  ; XREF OUT: 0x0000DA94:byte_DA94
  FFF425EE  F456              btst    #6, [r5].b
  FFF425F0  1B                bne.s   loc_FFF425F3  ; XREF OUT: 0xFFF425F3:loc_FFF425F3
loc_FFF425F1:
  ; XREF IN: 0xFFF425D9(Code_Near_Jump), 0xFFF425E6(Code_Near_Jump)
  FFF425F1  6616              mov.l   #1, r6
loc_FFF425F3:
  ; XREF IN: 0xFFF425F0(Code_Near_Jump)
  FFF425F3  EF61              mov.l   r6, r1
  FFF425F5  3F6601            rtsd    #4, r6-r6
