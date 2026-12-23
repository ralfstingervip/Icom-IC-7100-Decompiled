; ============================================================================
; Function: sub_FFF6587F
; Address:  0xFFF6587F - 0xFFF65898 (size=25 bytes, chunks=1)
; Callees (3):
;   -> 0xFFF10EC0 (sub_FFF10EC0) [Code_Near_Call]
;   -> 0xFFF6596A (sub_FFF6596A) [Code_Near_Call]
;   -> 0xFFF659C9 (sub_FFF659C9) [Code_Near_Call]
; ============================================================================

sub_FFF6587F:
  ; XREF IN: 0xFFF658F1(Data_Offset)
  FFF6587F  7EA6              push.l  r6
  FFF65881  EF16              mov.l   r1, r6
  FFF65883  053DB6FA          bsr.a   sub_FFF10EC0  ; XREF OUT: 0xFFF10EC0:sub_FFF10EC0
  FFF65887  39E300            bsr.w   sub_FFF6596A  ; XREF OUT: 0xFFF6596A:sub_FFF6596A
  FFF6588A  393F01            bsr.w   sub_FFF659C9  ; XREF OUT: 0xFFF659C9:sub_FFF659C9
  FFF6588D  6101              cmp     #0, r1
  FFF6588F  14                beq.s   loc_FFF65893  ; XREF OUT: 0xFFF65893:loc_FFF65893
  FFF65890  F86410            mov.b   #10h, [r6]
loc_FFF65893:
  ; XREF IN: 0xFFF6588F(Code_Near_Jump)
  FFF65893  6621              mov.l   #2, r1
  FFF65895  3F6601            rtsd    #4, r6-r6
