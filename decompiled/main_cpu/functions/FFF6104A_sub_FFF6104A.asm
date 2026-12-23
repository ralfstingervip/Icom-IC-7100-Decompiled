; ============================================================================
; Function: sub_FFF6104A
; Address:  0xFFF6104A - 0xFFF61071 (size=39 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF78395 (sub_FFF78395) [Code_Near_Call]
; ============================================================================

sub_FFF6104A:
  ; XREF IN: 0xFFF87704(Data_Offset)
  FFF6104A  6040              sub     #4, sp
  FFF6104C  FB526BF0F9FF      mov.l   #aFat, r5; "fat"  ; XREF OUT: 0xFFF9F06B:aFat
  FFF61052  E050              mov.l   [r5], 4+var_4[sp]
  FFF61054  A984              mov.l   4+arg_10[sp], r4
  FFF61056  A90A              mov.l   4+arg_C[sp], r2
  FFF61058  A901              mov.l   4+arg_8[sp], r1
  FFF6105A  753424            or      #24h, r4 ; '$'
  FFF6105D  EF03              mov.l   sp, r3
  FFF6105F  05367301          bsr.a   sub_FFF78395  ; XREF OUT: 0xFFF78395:sub_FFF78395
  FFF61063  6101              cmp     #0, r1
  FFF61065  1A                bne.s   loc_FFF6106F  ; XREF OUT: 0xFFF6106F:loc_FFF6106F
  FFF61066  FB32A4170000      mov.l   #byte_17A4, r3  ; XREF OUT: 0x000017A4:byte_17A4
  FFF6106C  F83601            mov.l   #1, [r3]
loc_FFF6106F:
  ; XREF IN: 0xFFF61065(Code_Near_Jump)
  FFF6106F  6701              rtsd    #1
