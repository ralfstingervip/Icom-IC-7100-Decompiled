; ============================================================================
; Function: sub_FFF60D43
; Address:  0xFFF60D43 - 0xFFF60D5A (size=23 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF79322 (sub_FFF79322) [Code_Near_Call]
; ============================================================================

sub_FFF60D43:
  ; XREF IN: 0xFFF876D4(Data_Offset)
  FFF60D43  A902              mov.l   arg_C[sp], r2
  FFF60D45  A889              mov.l   arg_8[sp], r1
  FFF60D47  05DB8501          bsr.a   sub_FFF79322  ; XREF OUT: 0xFFF79322:sub_FFF79322
  FFF60D4B  6101              cmp     #0, r1
  FFF60D4D  2B05              ble.b   loc_FFF60D52  ; XREF OUT: 0xFFF60D52:loc_FFF60D52
  FFF60D4F  6601              mov.l   #0, r1
  FFF60D51  02                rts
loc_FFF60D52:
  ; XREF IN: 0xFFF60D4D(Code_Near_Jump)
  FFF60D52  6101              cmp     #0, r1
  FFF60D54  1D                bne.s   loc_FFF60D59  ; XREF OUT: 0xFFF60D59:loc_FFF60D59
  FFF60D55  FB1A7EB9          mov.l   #-4682h, r1
loc_FFF60D59:
  ; XREF IN: 0xFFF60D54(Code_Near_Jump)
  FFF60D59  02                rts
