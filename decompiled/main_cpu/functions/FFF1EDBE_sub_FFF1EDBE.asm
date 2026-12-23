; ============================================================================
; Function: sub_FFF1EDBE
; Address:  0xFFF1EDBE - 0xFFF1EDE8 (size=42 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF24565 (sub_FFF24565) [Code_Near_Call]
;   -> 0xFFF3C0ED (sub_FFF3C0ED) [Code_Near_Call]
; ============================================================================

sub_FFF1EDBE:
  ; XREF IN: 0xFFF1ED97(Data_Offset)
  FFF1EDBE  7EA6              push.l  r6
  FFF1EDC0  39A557            bsr.w   sub_FFF24565  ; XREF OUT: 0xFFF24565:sub_FFF24565
  FFF1EDC3  6646              mov.l   #4, r6
  FFF1EDC5  6101              cmp     #0, r1
  FFF1EDC7  15                beq.s   loc_FFF1EDCC  ; XREF OUT: 0xFFF1EDCC:loc_FFF1EDCC
  FFF1EDC8  6626              mov.l   #2, r6
  FFF1EDCA  2E19              bra.b   loc_FFF1EDE3  ; XREF OUT: 0xFFF1EDE3:loc_FFF1EDE3
loc_FFF1EDCC:
  ; XREF IN: 0xFFF1EDC7(Code_Near_Jump)
  FFF1EDCC  FB4282B90000      mov.l   #byte_B982, r4  ; XREF OUT: 0x0000B982:byte_B982
  FFF1EDD2  5A45B105          movu.b  5B1h[r4], r5
  FFF1EDD6  75411E            mov.l   #1Eh, r1
  FFF1EDD9  6105              cmp     #0, r5
  FFF1EDDB  1C                bne.s   loc_FFF1EDDF  ; XREF OUT: 0xFFF1EDDF:loc_FFF1EDDF
  FFF1EDDC  75411D            mov.l   #1Dh, r1
loc_FFF1EDDF:
  ; XREF IN: 0xFFF1EDDB(Code_Near_Jump)
  FFF1EDDF  050ED301          bsr.a   sub_FFF3C0ED  ; XREF OUT: 0xFFF3C0ED:sub_FFF3C0ED
loc_FFF1EDE3:
  ; XREF IN: 0xFFF1EDCA(Code_Near_Jump)
  FFF1EDE3  EF61              mov.l   r6, r1
  FFF1EDE5  3F6601            rtsd    #4, r6-r6
