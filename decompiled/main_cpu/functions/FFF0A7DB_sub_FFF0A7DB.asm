; ============================================================================
; Function: sub_FFF0A7DB
; Address:  0xFFF0A7DB - 0xFFF0A7F9 (size=30 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF0E479 (sub_FFF0E479) [Code_Near_Call]
; ============================================================================

sub_FFF0A7DB:
  ; XREF IN: 0xFFF7DB3C(Data_Offset)
  FFF0A7DB  FB52EAD50000      mov.l   #byte_D5EA, r5  ; XREF OUT: 0x0000D5EA:byte_D5EA
  FFF0A7E1  B251              movu.b  8[r5], r1
  FFF0A7E3  64F1              and     #0Fh, r1
  FFF0A7E5  05943C00          bsr.a   sub_FFF0E479  ; XREF OUT: 0xFFF0E479:sub_FFF0E479
  FFF0A7E9  6615              mov.l   #1, r5
  FFF0A7EB  6141              cmp     #4, r1
  FFF0A7ED  11                beq.s   loc_FFF0A7F6  ; XREF OUT: 0xFFF0A7F6:loc_FFF0A7F6
  FFF0A7EE  6161              cmp     #6, r1
  FFF0A7F0  16                beq.s   loc_FFF0A7F6  ; XREF OUT: 0xFFF0A7F6:loc_FFF0A7F6
  FFF0A7F1  6151              cmp     #5, r1
  FFF0A7F3  13                beq.s   loc_FFF0A7F6  ; XREF OUT: 0xFFF0A7F6:loc_FFF0A7F6
  FFF0A7F4  6605              mov.l   #0, r5
loc_FFF0A7F6:
  ; XREF IN: 0xFFF0A7ED(Code_Near_Jump), 0xFFF0A7F0(Code_Near_Jump), 0xFFF0A7F3(Code_Near_Jump)
  FFF0A7F6  EF51              mov.l   r5, r1
  FFF0A7F8  02                rts
