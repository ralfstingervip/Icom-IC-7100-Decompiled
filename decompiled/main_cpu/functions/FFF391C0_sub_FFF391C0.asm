; ============================================================================
; Function: sub_FFF391C0
; Address:  0xFFF391C0 - 0xFFF391E0 (size=32 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF3755C (sub_FFF3755C) [Code_Near_Call]
;   -> 0xFFF659E5 (sub_FFF659E5) [Code_Near_Call]
; ============================================================================

sub_FFF391C0:
  ; XREF IN: 0xFFF8157C(Data_Offset), 0xFFF8166C(Data_Offset)
  FFF391C0  7EA6              push.l  r6
  FFF391C2  EF16              mov.l   r1, r6
  FFF391C4  FB129A91F3FF      mov.l   #sub_FFF3919A, r1  ; XREF OUT: 0xFFF3919A:sub_FFF3919A
  FFF391CA  3992E3            bsr.w   sub_FFF3755C  ; XREF OUT: 0xFFF3755C:sub_FFF3755C
  FFF391CD  0518C802          bsr.a   sub_FFF659E5  ; XREF OUT: 0xFFF659E5:sub_FFF659E5
  FFF391D1  6101              cmp     #0, r1
  FFF391D3  15                beq.s   loc_FFF391D8  ; XREF OUT: 0xFFF391D8:loc_FFF391D8
  FFF391D4  F86402            mov.b   #2, [r6]
  FFF391D7  0C                bra.s   loc_FFF391DB  ; XREF OUT: 0xFFF391DB:loc_FFF391DB
loc_FFF391D8:
  ; XREF IN: 0xFFF391D3(Code_Near_Jump)
  FFF391D8  F86401            mov.b   #1, [r6]
loc_FFF391DB:
  ; XREF IN: 0xFFF391D7(Code_Near_Jump)
  FFF391DB  6611              mov.l   #1, r1
  FFF391DD  3F6601            rtsd    #4, r6-r6
