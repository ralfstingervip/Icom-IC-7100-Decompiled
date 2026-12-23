; ============================================================================
; Function: sub_1208E
; Address:  0x0001208E - 0x0001209C (size=14 bytes, chunks=1)
; Callers (1):
;   <- 0x0001454E (sub_14515) [Code_Near_Call]
; Callees (1):
;   -> 0x00011F4C (sub_11F4C) [Code_Near_Call]
; ============================================================================

sub_1208E:
  ; XREF IN: 0x0001454E(Code_Near_Call)
  0001208E  4EFF              aadd    #-1, SP
  00012090  A531004A0D        mov     *(#word_941A), T1  ; XREF OUT: 0x0000941A:word_941A
  00012095  08FEB4            call    sub_11F4C  ; XREF OUT: 0x00011F4C:sub_11F4C
  00012098  4E01              aadd    #1, SP
  0001209A  4804              ret
