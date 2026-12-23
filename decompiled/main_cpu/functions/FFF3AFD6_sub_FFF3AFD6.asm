; ============================================================================
; Function: sub_FFF3AFD6
; Address:  0xFFF3AFD6 - 0xFFF3B01E (size=72 bytes, chunks=1)
; Callees (5):
;   -> 0xFFF36DD6 (sub_FFF36DD6) [Code_Near_Call]
;   -> 0xFFF3AC31 (sub_FFF3AC31) [Code_Near_Call]
;   -> 0xFFF3A18B (sub_FFF3A18B) [Code_Near_Call]
;   -> 0xFFF3AC5E (sub_FFF3AC5E) [Code_Near_Jump]
;   -> 0xFFF3AC31 (sub_FFF3AC31) [Code_Near_Jump]
; ============================================================================

sub_FFF3AFD6:
  ; XREF IN: 0xFFF86100(Data_Offset)
  FFF3AFD6  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF3AFDC  F55732            btst    #7, 32h[r5].b
  FFF3AFDF  200E              beq.b   loc_FFF3AFED  ; XREF OUT: 0xFFF3AFED:loc_FFF3AFED
  FFF3AFE1  FB5221D90000      mov.l   #byte_D921, r5  ; XREF OUT: 0x0000D921:byte_D921
  FFF3AFE7  5854              movu.b  [r5], r4
  FFF3AFE9  6104              cmp     #0, r4
  FFF3AFEB  202F              beq.b   loc_FFF3B01A  ; XREF OUT: 0xFFF3B01A:loc_FFF3B01A
loc_FFF3AFED:
  ; XREF IN: 0xFFF3AFDF(Code_Near_Jump)
  FFF3AFED  05E9BDFF          bsr.a   sub_FFF36DD6  ; XREF OUT: 0xFFF36DD6:sub_FFF36DD6
  FFF3AFF1  6101              cmp     #0, r1
  FFF3AFF3  2011              beq.b   loc_FFF3B004  ; XREF OUT: 0xFFF3B004:loc_FFF3B004
  FFF3AFF5  053CFCFF          bsr.a   sub_FFF3AC31  ; XREF OUT: 0xFFF3AC31:sub_FFF3AC31
  FFF3AFF9  FB42AC080000      mov.l   #byte_8AC, r4  ; XREF OUT: 0x000008AC:byte_8AC
  FFF3AFFF  F9444E01          mov.b   #1, 4Eh[r4]
  FFF3B003  02                rts
loc_FFF3B004:
  ; XREF IN: 0xFFF3AFF3(Code_Near_Jump)
  FFF3B004  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF3B00A  F55732            btst    #7, 32h[r5].b
  FFF3B00D  15                beq.s   loc_FFF3B012  ; XREF OUT: 0xFFF3B012:loc_FFF3B012
  FFF3B00E  057DF1FF          bsr.a   sub_FFF3A18B  ; XREF OUT: 0xFFF3A18B:sub_FFF3A18B
loc_FFF3B012:
  ; XREF IN: 0xFFF3B00D(Code_Near_Jump)
  FFF3B012  6602              mov.l   #0, r2
  FFF3B014  EF21              mov.l   r2, r1
  FFF3B016  0448FCFF          bra.a   sub_FFF3AC5E  ; XREF OUT: 0xFFF3AC5E:sub_FFF3AC5E
loc_FFF3B01A:
  ; XREF IN: 0xFFF3AFEB(Code_Near_Jump)
  FFF3B01A  0417FCFF          bra.a   sub_FFF3AC31  ; XREF OUT: 0xFFF3AC31:sub_FFF3AC31
