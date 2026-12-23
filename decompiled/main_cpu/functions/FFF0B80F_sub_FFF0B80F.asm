; ============================================================================
; Function: sub_FFF0B80F
; Address:  0xFFF0B80F - 0xFFF0B833 (size=36 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF4DF0E (sub_FFF4DF0E) [Code_Near_Call]
; ============================================================================

sub_FFF0B80F:
  ; XREF IN: 0xFFF7DCF8(Data_Offset)
  FFF0B80F  7EA6              push.l  r6
  FFF0B811  FB5297C70000      mov.l   #byte_C797, r5  ; XREF OUT: 0x0000C797:byte_C797
  FFF0B817  5852              movu.b  [r5], r2
  FFF0B819  EF16              mov.l   r1, r6
  FFF0B81B  6102              cmp     #0, r2
  FFF0B81D  18                bne.s   loc_FFF0B825  ; XREF OUT: 0xFFF0B825:loc_FFF0B825
  FFF0B81E  7545FF            mov.l   #-1, r5
  FFF0B821  FD2065            mov.b   r5, [r6+]
  FFF0B824  0A                bra.s   loc_FFF0B82E  ; XREF OUT: 0xFFF0B82E:loc_FFF0B82E
loc_FFF0B825:
  ; XREF IN: 0xFFF0B81D(Code_Near_Jump)
  FFF0B825  EF61              mov.l   r6, r1
  FFF0B827  05E72604          bsr.a   sub_FFF4DF0E  ; XREF OUT: 0xFFF4DF0E:sub_FFF4DF0E
  FFF0B82B  716614            add     #14h, r6, r6
loc_FFF0B82E:
  ; XREF IN: 0xFFF0B824(Code_Near_Jump)
  FFF0B82E  EF61              mov.l   r6, r1
  FFF0B830  3F6601            rtsd    #4, r6-r6
