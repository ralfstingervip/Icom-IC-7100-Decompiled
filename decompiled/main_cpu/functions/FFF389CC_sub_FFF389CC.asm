; ============================================================================
; Function: sub_FFF389CC
; Address:  0xFFF389CC - 0xFFF389F3 (size=39 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF522DE (sub_FFF522DE) [Code_Near_Call]
;   -> 0xFFF3755C (sub_FFF3755C) [Code_Near_Call]
; ============================================================================

sub_FFF389CC:
  ; XREF IN: 0xFFF80B8C(Data_Offset)
  FFF389CC  7EA6              push.l  r6
  FFF389CE  EF16              mov.l   r1, r6
  FFF389D0  050E9901          bsr.a   sub_FFF522DE  ; XREF OUT: 0xFFF522DE:sub_FFF522DE
  FFF389D4  6101              cmp     #0, r1
  FFF389D6  210F              bne.b   loc_FFF389E5  ; XREF OUT: 0xFFF389E5:loc_FFF389E5
  FFF389D8  FB12C189F3FF      mov.l   #sub_FFF389C1, r1  ; XREF OUT: 0xFFF389C1:sub_FFF389C1
  FFF389DE  397EEB            bsr.w   sub_FFF3755C  ; XREF OUT: 0xFFF3755C:sub_FFF3755C
  FFF389E1  F86401            mov.b   #1, [r6]
  FFF389E4  0A                bra.s   loc_FFF389EE  ; XREF OUT: 0xFFF389EE:loc_FFF389EE
loc_FFF389E5:
  ; XREF IN: 0xFFF389D6(Code_Near_Jump)
  FFF389E5  FB12C889F3FF      mov.l   #sub_FFF389C8, r1  ; XREF OUT: 0xFFF389C8:sub_FFF389C8
  FFF389EB  3971EB            bsr.w   sub_FFF3755C  ; XREF OUT: 0xFFF3755C:sub_FFF3755C
loc_FFF389EE:
  ; XREF IN: 0xFFF389E4(Code_Near_Jump)
  FFF389EE  6611              mov.l   #1, r1
  FFF389F0  3F6601            rtsd    #4, r6-r6
