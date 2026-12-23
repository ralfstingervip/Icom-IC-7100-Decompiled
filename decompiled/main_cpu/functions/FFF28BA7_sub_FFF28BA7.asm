; ============================================================================
; Function: sub_FFF28BA7
; Address:  0xFFF28BA7 - 0xFFF28BE6 (size=63 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1BC49 (sub_FFF1B9B1) [Code_Near_Call]
; ============================================================================

sub_FFF28BA7:
  ; XREF IN: 0xFFF1BC49(Code_Near_Call)
  FFF28BA7  FB42B8D50000      mov.l   #byte_D5B8, r4  ; XREF OUT: 0x0000D5B8:byte_D5B8
  FFF28BAD  5845              movu.b  [r4], r5
  FFF28BAF  FB3202D60000      mov.l   #byte_D602, r3  ; XREF OUT: 0x0000D602:byte_D602
  FFF28BB5  F83400            mov.b   #0, [r3]
  FFF28BB8  6105              cmp     #0, r5
  FFF28BBA  212B              bne.b   loc_FFF28BE5  ; XREF OUT: 0xFFF28BE5:loc_FFF28BE5
  FFF28BBC  FB5206D90000      mov.l   #byte_D906, r5  ; XREF OUT: 0x0000D906:byte_D906
  FFF28BC2  F457              btst    #7, [r5].b
  FFF28BC4  2121              bne.b   loc_FFF28BE5  ; XREF OUT: 0xFFF28BE5:loc_FFF28BE5
  FFF28BC6  F456              btst    #6, [r5].b
  FFF28BC8  211D              bne.b   loc_FFF28BE5  ; XREF OUT: 0xFFF28BE5:loc_FFF28BE5
  FFF28BCA  FB42B7D50000      mov.l   #byte_D5B7, r4  ; XREF OUT: 0x0000D5B7:byte_D5B7
  FFF28BD0  5845              movu.b  [r4], r5
  FFF28BD2  6105              cmp     #0, r5
  FFF28BD4  2111              bne.b   loc_FFF28BE5  ; XREF OUT: 0xFFF28BE5:loc_FFF28BE5
  FFF28BD6  FB42B3C20000      mov.l   #byte_C2B3, r4  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF28BDC  594581            movu.b  81h[r4], r5
  FFF28BDF  6105              cmp     #0, r5
  FFF28BE1  14                beq.s   loc_FFF28BE5  ; XREF OUT: 0xFFF28BE5:loc_FFF28BE5
  FFF28BE2  F83401            mov.b   #1, [r3]
loc_FFF28BE5:
  ; XREF IN: 0xFFF28BBA(Code_Near_Jump), 0xFFF28BC4(Code_Near_Jump), 0xFFF28BC8(Code_Near_Jump), 0xFFF28BD4(Code_Near_Jump), 0xFFF28BE1(Code_Near_Jump)
  FFF28BE5  02                rts
