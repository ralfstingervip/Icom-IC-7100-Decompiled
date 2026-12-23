; ============================================================================
; Function: sub_FFF4A59D
; Address:  0xFFF4A59D - 0xFFF4A5D5 (size=56 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF46BD2 (sub_FFF46A7B) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF4A428 (sub_FFF4A428) [Code_Near_Call]
;   -> 0xFFF4A49F (sub_FFF4A49F) [Code_Near_Call]
; ============================================================================

sub_FFF4A59D:
  ; XREF IN: 0xFFF46BD2(Code_Near_Call)
  FFF4A59D  7EA6              push.l  r6
  FFF4A59F  FB42A40C0000      mov.l   #byte_CA4, r4  ; XREF OUT: 0x00000CA4:byte_CA4
  FFF4A5A5  5845              movu.b  [r4], r5
  FFF4A5A7  EF16              mov.l   r1, r6
  FFF4A5A9  6105              cmp     #0, r5
  FFF4A5AB  2027              beq.b   loc_FFF4A5D2  ; XREF OUT: 0xFFF4A5D2:loc_FFF4A5D2
  FFF4A5AD  3C4101            mov.b   #1, 1[r4]
  FFF4A5B0  716209            add     #9, r6, r2
  FFF4A5B3  FB12A60C0000      mov.l   #byte_CA6, r1  ; XREF OUT: 0x00000CA6:byte_CA6
  FFF4A5B9  396FFE            bsr.w   sub_FFF4A428  ; XREF OUT: 0xFFF4A428:sub_FFF4A428
  FFF4A5BC  716212            add     #12h, r6, r2
  FFF4A5BF  FB12AA0C0000      mov.l   #byte_CAA, r1  ; XREF OUT: 0x00000CAA:byte_CAA
  FFF4A5C5  39DAFE            bsr.w   sub_FFF4A49F  ; XREF OUT: 0xFFF4A49F:sub_FFF4A49F
  FFF4A5C8  FB42A40C0000      mov.l   #byte_CA4, r4  ; XREF OUT: 0x00000CA4:byte_CA4
  FFF4A5CE  E5640903          mov.l   24h[r6], 0Ch[r4]
loc_FFF4A5D2:
  ; XREF IN: 0xFFF4A5AB(Code_Near_Jump)
  FFF4A5D2  3F6601            rtsd    #4, r6-r6
