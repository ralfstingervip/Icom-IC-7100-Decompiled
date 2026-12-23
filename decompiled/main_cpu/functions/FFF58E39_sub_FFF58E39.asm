; ============================================================================
; Function: sub_FFF58E39
; Address:  0xFFF58E39 - 0xFFF58E4E (size=21 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF4BC75 (sub_FFF4BC48) [Code_Near_Call]
;   <- 0xFFF4BD07 (sub_FFF4BC48) [Code_Near_Call]
;   <- 0xFFF4BD87 (sub_FFF4BD5F) [Code_Near_Call]
;   <- 0xFFF4BDB8 (sub_FFF4BD9F) [Code_Near_Call]
; ============================================================================

sub_FFF58E39:
  ; XREF IN: 0xFFF4BC75(Code_Near_Call), 0xFFF4BD07(Code_Near_Call), 0xFFF4BD87(Code_Near_Call), 0xFFF4BDB8(Code_Near_Call)
  FFF58E39  FB4299C70000      mov.l   #byte_C799, r4  ; XREF OUT: 0x0000C799:byte_C799
  FFF58E3F  5F11              movu.w  r1, r1
  FFF58E41  FED145            movu.w  [r1, r4], r5
  FFF58E44  FB326E430000      mov.l   #byte_436E, r3  ; XREF OUT: 0x0000436E:byte_436E
  FFF58E4A  FED531            movu.w  [r5, r3], r1
  FFF58E4D  02                rts
