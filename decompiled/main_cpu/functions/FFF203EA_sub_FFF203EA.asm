; ============================================================================
; Function: sub_FFF203EA
; Address:  0xFFF203EA - 0xFFF2040D (size=35 bytes, chunks=1)
; Callees (3):
;   -> 0xFFF4CB27 (sub_FFF4CB27) [Code_Near_Call]
;   -> 0xFFF2026D (sub_FFF2026D) [Code_Near_Call]
;   -> 0xFFF20231 (sub_FFF20231) [Code_Near_Call]
; ============================================================================

sub_FFF203EA:
  ; XREF IN: 0xFFF7F2A4(Data_Offset)
  FFF203EA  FB3282B90000      mov.l   #byte_B982, r3  ; XREF OUT: 0x0000B982:byte_B982
  FFF203F0  5A34B105          movu.b  5B1h[r3], r4
  FFF203F4  6625              mov.l   #2, r5
  FFF203F6  6104              cmp     #0, r4
  FFF203F8  2012              beq.b   loc_FFF2040A  ; XREF OUT: 0xFFF2040A:loc_FFF2040A
  FFF203FA  052DC702          bsr.a   sub_FFF4CB27  ; XREF OUT: 0xFFF4CB27:sub_FFF4CB27
  FFF203FE  6111              cmp     #1, r1
  FFF20400  1D                bne.s   loc_FFF20405  ; XREF OUT: 0xFFF20405:loc_FFF20405
  FFF20401  396CFE            bsr.w   sub_FFF2026D  ; XREF OUT: 0xFFF2026D:sub_FFF2026D
  FFF20404  0C                bra.s   loc_FFF20408  ; XREF OUT: 0xFFF20408:loc_FFF20408
loc_FFF20405:
  ; XREF IN: 0xFFF20400(Code_Near_Jump)
  FFF20405  392CFE            bsr.w   sub_FFF20231  ; XREF OUT: 0xFFF20231:sub_FFF20231
loc_FFF20408:
  ; XREF IN: 0xFFF20404(Code_Near_Jump)
  FFF20408  EF15              mov.l   r1, r5
loc_FFF2040A:
  ; XREF IN: 0xFFF203F8(Code_Near_Jump)
  FFF2040A  EF51              mov.l   r5, r1
  FFF2040C  02                rts
