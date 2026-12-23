; ============================================================================
; Function: sub_FFF39056
; Address:  0xFFF39056 - 0xFFF39076 (size=32 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF3755C (sub_FFF3755C) [Code_Near_Call]
;   -> 0xFFF659E5 (sub_FFF659E5) [Code_Near_Call]
; ============================================================================

sub_FFF39056:
  ; XREF IN: 0xFFF814EC(Data_Offset)
  FFF39056  7EA6              push.l  r6
  FFF39058  EF16              mov.l   r1, r6
  FFF3905A  FB123290F3FF      mov.l   #sub_FFF39032, r1  ; XREF OUT: 0xFFF39032:sub_FFF39032
  FFF39060  39FCE4            bsr.w   sub_FFF3755C  ; XREF OUT: 0xFFF3755C:sub_FFF3755C
  FFF39063  0582C902          bsr.a   sub_FFF659E5  ; XREF OUT: 0xFFF659E5:sub_FFF659E5
  FFF39067  6101              cmp     #0, r1
  FFF39069  15                beq.s   loc_FFF3906E  ; XREF OUT: 0xFFF3906E:loc_FFF3906E
  FFF3906A  F86402            mov.b   #2, [r6]
  FFF3906D  0C                bra.s   loc_FFF39071  ; XREF OUT: 0xFFF39071:loc_FFF39071
loc_FFF3906E:
  ; XREF IN: 0xFFF39069(Code_Near_Jump)
  FFF3906E  F86401            mov.b   #1, [r6]
loc_FFF39071:
  ; XREF IN: 0xFFF3906D(Code_Near_Jump)
  FFF39071  6611              mov.l   #1, r1
  FFF39073  3F6601            rtsd    #4, r6-r6
