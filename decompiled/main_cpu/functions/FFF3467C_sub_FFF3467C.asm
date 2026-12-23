; ============================================================================
; Function: sub_FFF3467C
; Address:  0xFFF3467C - 0xFFF34697 (size=27 bytes, chunks=1)
; Callees (3):
;   -> 0xFFF2C73D (sub_FFF2C73D) [Code_Near_Call]
;   -> 0xFFF54E36 (sub_FFF54E36) [Code_Near_Call]
;   -> 0xFFF4A2BD (sub_FFF4A2BD) [Code_Near_Call]
; ============================================================================

sub_FFF3467C:
  ; XREF IN: 0xFFF34668(Data_Offset)
  FFF3467C  7EA6              push.l  r6
  FFF3467E  EF16              mov.l   r1, r6
  FFF34680  05BD80FF          bsr.a   sub_FFF2C73D  ; XREF OUT: 0xFFF2C73D:sub_FFF2C73D
  FFF34684  05B20702          bsr.a   sub_FFF54E36  ; XREF OUT: 0xFFF54E36:sub_FFF54E36
  FFF34688  6101              cmp     #0, r1
  FFF3468A  15                beq.s   loc_FFF3468F  ; XREF OUT: 0xFFF3468F:loc_FFF3468F
  FFF3468B  05325C01          bsr.a   sub_FFF4A2BD  ; XREF OUT: 0xFFF4A2BD:sub_FFF4A2BD
loc_FFF3468F:
  ; XREF IN: 0xFFF3468A(Code_Near_Jump)
  FFF3468F  F86403            mov.b   #3, [r6]
  FFF34692  6621              mov.l   #2, r1
  FFF34694  3F6601            rtsd    #4, r6-r6
