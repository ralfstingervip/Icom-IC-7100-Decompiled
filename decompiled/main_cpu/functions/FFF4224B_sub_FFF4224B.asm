; ============================================================================
; Function: sub_FFF4224B
; Address:  0xFFF4224B - 0xFFF4228C (size=65 bytes, chunks=1)
; Callees (3):
;   -> 0xFFF3A18B (sub_FFF3A18B) [Code_Near_Call]
;   -> 0xFFF42300 (sub_FFF42300) [Code_Near_Call]
;   -> 0xFFF1EC50 (sub_FFF1EC50) [Code_Near_Call]
; ============================================================================

sub_FFF4224B:
  ; XREF IN: 0xFFF7F594(Data_Offset)
  FFF4224B  7EA6              push.l  r6
  FFF4224D  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF42253  F55732            btst    #7, 32h[r5].b
  FFF42256  17                beq.s   loc_FFF4225D  ; XREF OUT: 0xFFF4225D:loc_FFF4225D
  FFF42257  05347FFF          bsr.a   sub_FFF3A18B  ; XREF OUT: 0xFFF3A18B:sub_FFF3A18B
  FFF4225B  2E1A              bra.b   loc_FFF42275  ; XREF OUT: 0xFFF42275:loc_FFF42275
loc_FFF4225D:
  ; XREF IN: 0xFFF42256(Code_Near_Jump)
  FFF4225D  FB520FD60000      mov.l   #byte_D60F, r5  ; XREF OUT: 0x0000D60F:byte_D60F
  FFF42263  5851              movu.b  [r5], r1
  FFF42265  399B00            bsr.w   sub_FFF42300  ; XREF OUT: 0xFFF42300:sub_FFF42300
  FFF42268  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF4226E  F55232            btst    #2, 32h[r5].b
  FFF42271  14                beq.s   loc_FFF42275  ; XREF OUT: 0xFFF42275:loc_FFF42275
  FFF42272  6616              mov.l   #1, r6
  FFF42274  0B                bra.s   loc_FFF42277  ; XREF OUT: 0xFFF42277:loc_FFF42277
loc_FFF42275:
  ; XREF IN: 0xFFF4225B(Code_Near_Jump), 0xFFF42271(Code_Near_Jump)
  FFF42275  6626              mov.l   #2, r6
loc_FFF42277:
  ; XREF IN: 0xFFF42274(Code_Near_Jump)
  FFF42277  6602              mov.l   #0, r2
  FFF42279  FB120BEDF1FF      mov.l   #sub_FFF1ED0B, r1  ; XREF OUT: 0xFFF1ED0B:sub_FFF1ED0B
  FFF4227F  6614              mov.l   #1, r4
  FFF42281  EF23              mov.l   r2, r3
  FFF42283  05CDC9FD          bsr.a   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
  FFF42287  EF61              mov.l   r6, r1
  FFF42289  3F6601            rtsd    #4, r6-r6
