; ============================================================================
; Function: sub_FFF1117C
; Address:  0xFFF1117C - 0xFFF1118A (size=14 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF11039 (sub_FFF11039) [Code_Near_Call]
; ============================================================================

sub_FFF1117C:
  ; XREF IN: 0xFFF23AC7(Data_Offset)
  FFF1117C  39BDFE            bsr.w   sub_FFF11039  ; XREF OUT: 0xFFF11039:sub_FFF11039
  FFF1117F  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF11185  F054              bset    #4, [r5].b
  FFF11187  6601              mov.l   #0, r1
  FFF11189  02                rts
