; ============================================================================
; Function: sub_FFF215BA
; Address:  0xFFF215BA - 0xFFF215E0 (size=38 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF0E479 (sub_FFF0E479) [Code_Near_Call]
;   -> 0xFFF3C0ED (sub_FFF3C0ED) [Code_Near_Call]
; ============================================================================

sub_FFF215BA:
  ; XREF IN: 0xFFF2152B(Data_Offset)
  FFF215BA  FB52EAD50000      mov.l   #byte_D5EA, r5  ; XREF OUT: 0x0000D5EA:byte_D5EA
  FFF215C0  B251              movu.b  8[r5], r1
  FFF215C2  64F1              and     #0Fh, r1
  FFF215C4  05B5CEFE          bsr.a   sub_FFF0E479  ; XREF OUT: 0xFFF0E479:sub_FFF0E479
  FFF215C8  FB42BEB5F9FF      mov.l   #unk_FFF9B5BE, r4  ; XREF OUT: 0xFFF9B5BE:unk_FFF9B5BE
  FFF215CE  FEC145            movu.b  [r1, r4], r5
  FFF215D1  6621              mov.l   #2, r1
  FFF215D3  7C15              btst    #1, r5
  FFF215D5  12                beq.s   loc_FFF215DF  ; XREF OUT: 0xFFF215DF:loc_FFF215DF
  FFF215D6  75411F            mov.l   #1Fh, r1
  FFF215D9  0514AB01          bsr.a   sub_FFF3C0ED  ; XREF OUT: 0xFFF3C0ED:sub_FFF3C0ED
  FFF215DD  6641              mov.l   #4, r1
loc_FFF215DF:
  ; XREF IN: 0xFFF215D5(Code_Near_Jump)
  FFF215DF  02                rts
