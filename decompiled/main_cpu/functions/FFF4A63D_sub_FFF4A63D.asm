; ============================================================================
; Function: sub_FFF4A63D
; Address:  0xFFF4A63D - 0xFFF4A675 (size=56 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF46BDD (sub_FFF46A7B) [Code_Near_Jump]
; Callees (2):
;   -> 0xFFF4A428 (sub_FFF4A428) [Code_Near_Call]
;   -> 0xFFF4A49F (sub_FFF4A49F) [Code_Near_Call]
; ============================================================================

sub_FFF4A63D:
  ; XREF IN: 0xFFF46BDD(Code_Near_Jump)
  FFF4A63D  7EA6              push.l  r6
  FFF4A63F  FB42B40C0000      mov.l   #byte_CB4, r4  ; XREF OUT: 0x00000CB4:byte_CB4
  FFF4A645  5845              movu.b  [r4], r5
  FFF4A647  EF16              mov.l   r1, r6
  FFF4A649  6105              cmp     #0, r5
  FFF4A64B  2027              beq.b   loc_FFF4A672  ; XREF OUT: 0xFFF4A672:loc_FFF4A672
  FFF4A64D  3C4101            mov.b   #1, 1[r4]
  FFF4A650  716209            add     #9, r6, r2
  FFF4A653  FB12B60C0000      mov.l   #byte_CB6, r1  ; XREF OUT: 0x00000CB6:byte_CB6
  FFF4A659  39CFFD            bsr.w   sub_FFF4A428  ; XREF OUT: 0xFFF4A428:sub_FFF4A428
  FFF4A65C  716212            add     #12h, r6, r2
  FFF4A65F  FB12BA0C0000      mov.l   #byte_CBA, r1  ; XREF OUT: 0x00000CBA:byte_CBA
  FFF4A665  393AFE            bsr.w   sub_FFF4A49F  ; XREF OUT: 0xFFF4A49F:sub_FFF4A49F
  FFF4A668  FB42B40C0000      mov.l   #byte_CB4, r4  ; XREF OUT: 0x00000CB4:byte_CB4
  FFF4A66E  E5640903          mov.l   24h[r6], 0Ch[r4]
loc_FFF4A672:
  ; XREF IN: 0xFFF4A64B(Code_Near_Jump)
  FFF4A672  3F6601            rtsd    #4, r6-r6
