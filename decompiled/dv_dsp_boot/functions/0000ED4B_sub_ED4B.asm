; ============================================================================
; Function: sub_ED4B
; Address:  0x0000ED4B - 0x0000ED68 (size=29 bytes, chunks=1)
; Callers (1):
;   <- 0x0000E559 (sub_E51A) [Code_Near_Call]
; Callees (2):
;   -> 0x0000EA2B (sub_EA2B) [Code_Near_Call]
;   -> 0x0000ECCB (sub_ECCB) [Code_Near_Call]
; ============================================================================

sub_ED4B:
  ; XREF IN: 0x0000E559(Code_Near_Call)
  0000ED4B  4EFF              aadd    #-1, SP
  0000ED4D  20                nop
  0000ED4E  20                nop
  0000ED4F  A931002C12        mov     *(#word_5824), AR1  ; XREF OUT: 0x00005824:word_5824
  0000ED54  9609              xcc     AR1 == #0
  0000ED56  E63100002C13      mov     #0, *(#word_5826)  ; XREF OUT: 0x00005826:word_5826
  0000ED5C  6189              bcc     loc_ED61, AR1 == #0  ; XREF OUT: 0x0000ED61:loc_ED61
  0000ED5E  08FCCA            call    sub_EA2B  ; XREF OUT: 0x0000EA2B:sub_EA2B
loc_ED61:
  ; XREF IN: 0x0000ED5C(Code_Near_Jump)
  0000ED61  08FF67            call    sub_ECCB  ; XREF OUT: 0x0000ECCB:sub_ECCB
  0000ED64  4E01              aadd    #1, SP
  0000ED66  4804              ret
