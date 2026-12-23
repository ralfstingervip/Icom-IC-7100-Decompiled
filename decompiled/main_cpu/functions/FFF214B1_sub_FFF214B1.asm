; ============================================================================
; Function: sub_FFF214B1
; Address:  0xFFF214B1 - 0xFFF214CF (size=30 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF0B647 (sub_FFF0B635) [Code_Near_Call]
;   <- 0xFFF21609 (sub_FFF215E0) [Code_Near_Call]
; ============================================================================

sub_FFF214B1:
  ; XREF IN: 0xFFF0B647(Code_Near_Call), 0xFFF21609(Code_Near_Call)
  FFF214B1  FB32C5B5F9FF      mov.l   #unk_FFF9B5C5, r3  ; XREF OUT: 0xFFF9B5C5:unk_FFF9B5C5
  FFF214B7  5B11              movu.b  r1, r1
  FFF214B9  FEC135            movu.b  [r1, r3], r5
  FFF214BC  6604              mov.l   #0, r4
  FFF214BE  7555FF            cmp     #-1, r5
  FFF214C1  280B              bge.b   loc_FFF214CC  ; XREF OUT: 0xFFF214CC:loc_FFF214CC
  FFF214C3  FB329AC10000      mov.l   #byte_C19A, r3  ; XREF OUT: 0x0000C19A:byte_C19A
  FFF214C9  FEC534            movu.b  [r5, r3], r4
loc_FFF214CC:
  ; XREF IN: 0xFFF214C1(Code_Near_Jump)
  FFF214CC  EF41              mov.l   r4, r1
  FFF214CE  02                rts
