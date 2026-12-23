; ============================================================================
; Function: sub_FFF39160
; Address:  0xFFF39160 - 0xFFF39180 (size=32 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF3755C (sub_FFF3755C) [Code_Near_Call]
;   -> 0xFFF659E5 (sub_FFF659E5) [Code_Near_Call]
; ============================================================================

sub_FFF39160:
  ; XREF IN: 0xFFF8154C(Data_Offset)
  FFF39160  7EA6              push.l  r6
  FFF39162  EF16              mov.l   r1, r6
  FFF39164  FB124291F3FF      mov.l   #sub_FFF39142, r1  ; XREF OUT: 0xFFF39142:sub_FFF39142
  FFF3916A  39F2E3            bsr.w   sub_FFF3755C  ; XREF OUT: 0xFFF3755C:sub_FFF3755C
  FFF3916D  0578C802          bsr.a   sub_FFF659E5  ; XREF OUT: 0xFFF659E5:sub_FFF659E5
  FFF39171  6101              cmp     #0, r1
  FFF39173  15                beq.s   loc_FFF39178  ; XREF OUT: 0xFFF39178:loc_FFF39178
  FFF39174  F86402            mov.b   #2, [r6]
  FFF39177  0C                bra.s   loc_FFF3917B  ; XREF OUT: 0xFFF3917B:loc_FFF3917B
loc_FFF39178:
  ; XREF IN: 0xFFF39173(Code_Near_Jump)
  FFF39178  F86401            mov.b   #1, [r6]
loc_FFF3917B:
  ; XREF IN: 0xFFF39177(Code_Near_Jump)
  FFF3917B  6611              mov.l   #1, r1
  FFF3917D  3F6601            rtsd    #4, r6-r6
