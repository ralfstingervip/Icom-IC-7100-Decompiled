; ============================================================================
; Function: sub_FFF22B57
; Address:  0xFFF22B57 - 0xFFF22B64 (size=13 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF22792 (sub_FFF22762) [Code_Near_Call]
;   <- 0xFFF22885 (sub_FFF2283B) [Code_Near_Call]
;   <- 0xFFF22909 (sub_FFF228EB) [Code_Near_Call]
;   <- 0xFFF22AEF (sub_FFF22AE5) [Code_Near_Call]
; ============================================================================

sub_FFF22B57:
  ; XREF IN: 0xFFF22792(Code_Near_Call), 0xFFF22885(Code_Near_Call), 0xFFF22909(Code_Near_Call), 0xFFF22AEF(Code_Near_Call)
  FFF22B57  6604              mov.l   #0, r4
  FFF22B59  0C                bra.s   loc_FFF22B5D  ; XREF OUT: 0xFFF22B5D:loc_FFF22B5D
loc_FFF22B5A:
  ; XREF IN: 0xFFF22B61(Code_Near_Jump)
  FFF22B5A  FD2014            mov.b   r4, [r1+]
loc_FFF22B5D:
  ; XREF IN: 0xFFF22B59(Code_Near_Jump)
  FFF22B5D  5815              movu.b  [r1], r5
  FFF22B5F  61F5              cmp     #0Fh, r5
  FFF22B61  20F9              beq.b   loc_FFF22B5A  ; XREF OUT: 0xFFF22B5A:loc_FFF22B5A
  FFF22B63  02                rts
